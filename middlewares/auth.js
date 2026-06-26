const authMiddleware = (req, res, next) => {
  console.log("SESSION:", req.session);
  console.log("userId:", req.session.userId);
  if (!req.session.userId) {
    return res.redirect('/login');
  }
  next();
};

const isAuthenticated = authMiddleware;

/**
 * Middleware factory: only allow users whose session role matches one of the
 * provided roles. Falls back gracefully for sessions created before role
 * support was added (treats missing role as 'admin' for backward compat).
 *
 * Usage:
 *   router.get('/admin/events', isAuthenticated, requireRole('admin'), handler)
 */
const requireRole = (...roles) => (req, res, next) => {
  if (!req.session || !req.session.userId) {
    return res.redirect('/login');
  }

  // Sessions created before role support default to 'admin'
  const sessionRole =
    req.session.role ||
    req.session?.user?.role ||
    'admin';

  if (roles.includes(sessionRole)) {
    return next();
  }

  return res.status(403).render('error', {
    message: 'Anda tidak memiliki akses ke halaman ini.',
    error: { status: 403, stack: '' },
  });
};

/** Shorthand role guards */
const isAdmin   = requireRole('admin');
const isPeserta = requireRole('peserta');
const isPanitia = requireRole('panitia');

module.exports = {
  authMiddleware,
  isAuthenticated,
  requireRole,
  isAdmin,
  isPeserta,
  isPanitia,
};