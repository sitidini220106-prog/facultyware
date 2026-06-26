const bcrypt = require("bcryptjs");
const db = require("../lib/db");

// ---------------------------------------------------------------------------
// Role definitions
// ---------------------------------------------------------------------------

const ROLE_CONFIG = {
  admin: {
    view: "login-admin",
    title: "Login Admin",
    permissions: [
      "manage_events",
      "manage_users",
      "manage_committee",
      "manage_certificates",
      "manage_reports",
      "manage_attendance",
    ],
    redirect: "/home",
  },
  peserta: {
    view: "login-peserta",
    title: "Login Peserta",
    permissions: ["view_events", "register_events", "view_certificates"],
    redirect: "/home",
  },
  panitia: {
    view: "login-panitia",
    title: "Login Panitia",
    permissions: [
      "manage_attendance",
      "manage_checkins",
      "view_events",
      "view_registrations",
    ],
    redirect: "/home",
  },
};

// ---------------------------------------------------------------------------
// Shared helpers
// ---------------------------------------------------------------------------

const index = (req, res) => {
  return res.redirect("/login");
};

const home = (req, res) => {
  return res.render("home", {
    title: "Home",
    user: req.session?.username || req.session?.name || "User",
    currentUser: req.session?.user || null,
  });
};

// ---------------------------------------------------------------------------
// Original single login (kept for backward compatibility)
// ---------------------------------------------------------------------------

const loginPage = (req, res) => {
  if (req.session && req.session.userId) {
    return res.redirect("/home");
  }

  // Redirect to role selection instead of the old single form
  return res.redirect("/login-select");
};

const login = async (req, res, next) => {
  const identifier = (
    req.body.username ||
    req.body.email ||
    req.body.name ||
    ""
  ).trim();

  const password = req.body.password || "";

  try {
    if (!identifier || !password) {
      return res.status(400).render("login", {
        title: "Login",
        error: "Email/nama dan password wajib diisi",
        oldInput: identifier,
      });
    }

    const [rows] = await db.query(
      `
      SELECT
        u.id,
        u.name,
        u.email,
        u.password,
        e.id AS employee_id,
        e.status AS employee_status
      FROM users u
      LEFT JOIN employees e ON e.id = u.id
      WHERE u.email = ? OR u.name = ?
      LIMIT 1
      `,
      [identifier, identifier]
    );

    if (!rows || rows.length === 0) {
      return res.status(401).render("login", {
        title: "Login",
        error: "Email/nama atau password salah",
        oldInput: identifier,
      });
    }

    const user = rows[0];

    let isPasswordValid = false;

    if (user.password && String(user.password).startsWith("$2")) {
      isPasswordValid = await bcrypt.compare(password, user.password);
    } else {
      isPasswordValid = password === user.password;
    }

    if (!isPasswordValid) {
      return res.status(401).render("login", {
        title: "Login",
        error: "Email/nama atau password salah",
        oldInput: identifier,
      });
    }

    req.session.userId = user.id;
    req.session.user_id = user.id;
    req.session.username = user.name;
    req.session.name = user.name;
    req.session.email = user.email;
    req.session.employeeId = user.employee_id || null;
    req.session.employee_id = user.employee_id || null;

    req.session.user = {
      id: user.id,
      userId: user.id,
      user_id: user.id,
      name: user.name,
      username: user.name,
      email: user.email,
      employeeId: user.employee_id || null,
      employee_id: user.employee_id || null,
      role: "admin",
      permissions: [
        "manage_events",
        "manage_users",
        "manage_committee",
        "manage_certificates",
        "manage_reports",
        "manage_attendance",
      ],
    };

    return req.session.save((err) => {
      if (err) {
        return next(err);
      }

      return res.redirect("/home");
    });
  } catch (err) {
    return next(err);
  }
};

// ---------------------------------------------------------------------------
// Role selection page
// ---------------------------------------------------------------------------

const loginSelectPage = (req, res) => {
  if (req.session && req.session.userId) {
    return res.redirect("/home");
  }

  return res.render("login-select", {
    title: "Pilih Role Login",
  });
};

// ---------------------------------------------------------------------------
// Generic role-aware login handler factory
// ---------------------------------------------------------------------------

/**
 * Build a GET handler that renders the role-specific login form.
 */
const makeLoginPageHandler = (role) => (req, res) => {
  if (req.session && req.session.userId) {
    return res.redirect("/home");
  }

  const config = ROLE_CONFIG[role];

  return res.render(config.view, {
    title: config.title,
    error: null,
    oldInput: "",
  });
};

/**
 * Build a POST handler that authenticates a user for the given role.
 */
const makeLoginHandler = (role) => async (req, res, next) => {
  const config = ROLE_CONFIG[role];

  const identifier = (
    req.body.username ||
    req.body.email ||
    req.body.name ||
    ""
  ).trim();

  const password = req.body.password || "";

  const renderError = (status, message) =>
    res.status(status).render(config.view, {
      title: config.title,
      error: message,
      oldInput: identifier,
    });

  try {
    if (!identifier || !password) {
      return renderError(400, "Email/nama dan password wajib diisi");
    }

    const [rows] = await db.query(
      `
      SELECT
        u.id,
        u.name,
        u.email,
        u.password,
        e.id AS employee_id,
        e.status AS employee_status
      FROM users u
      LEFT JOIN employees e ON e.id = u.id
      WHERE u.email = ? OR u.name = ?
      LIMIT 1
      `,
      [identifier, identifier]
    );

    if (!rows || rows.length === 0) {
      return renderError(401, "Email/nama atau password salah");
    }

    const user = rows[0];

    let isPasswordValid = false;

    if (user.password && String(user.password).startsWith("$2")) {
      isPasswordValid = await bcrypt.compare(password, user.password);
    } else {
      isPasswordValid = password === user.password;
    }

    if (!isPasswordValid) {
      return renderError(401, "Email/nama atau password salah");
    }

    // Populate session
    req.session.userId = user.id;
    req.session.user_id = user.id;
    req.session.username = user.name;
    req.session.name = user.name;
    req.session.email = user.email;
    req.session.role = role;
    req.session.employeeId = user.employee_id || null;
    req.session.employee_id = user.employee_id || null;

    req.session.user = {
      id: user.id,
      userId: user.id,
      user_id: user.id,
      name: user.name,
      username: user.name,
      email: user.email,
      employeeId: user.employee_id || null,
      employee_id: user.employee_id || null,
      role,
      permissions: config.permissions,
    };

    return req.session.save((err) => {
      if (err) return next(err);
      return res.redirect(config.redirect);
    });
  } catch (err) {
    return next(err);
  }
};

// ---------------------------------------------------------------------------
// Role-specific page & POST handlers (exported individually)
// ---------------------------------------------------------------------------

const loginAdminPage = makeLoginPageHandler("admin");
const loginAdmin = makeLoginHandler("admin");

const loginPesertaPage = makeLoginPageHandler("peserta");
const loginPeserta = makeLoginHandler("peserta");

const loginPanitiaPage = makeLoginPageHandler("panitia");
const loginPanitia = makeLoginHandler("panitia");

// ---------------------------------------------------------------------------
// Logout
// ---------------------------------------------------------------------------

const logout = (req, res, next) => {
  if (!req.session) {
    return res.redirect("/login");
  }

  req.session.destroy((err) => {
    if (err) {
      return next(err);
    }

    return res.redirect("/login");
  });
};

module.exports = {
  index,
  home,
  loginPage,
  login,
  loginSelectPage,
  loginAdminPage,
  loginAdmin,
  loginPesertaPage,
  loginPeserta,
  loginPanitiaPage,
  loginPanitia,
  logout,
};