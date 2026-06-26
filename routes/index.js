var express = require("express");
var router = express.Router();
const indexController = require("../controllers/indexController");
const { isAuthenticated } = require("../middlewares/auth");

/* GET home page. */
router.get("/", indexController.index);

router.get("/home", isAuthenticated, indexController.home);

// Legacy single login — now redirects to role selection
router.get("/login", indexController.loginPage);
router.post("/login", indexController.login);

// Role selection page
router.get("/login-select", indexController.loginSelectPage);

// Admin login
router.get("/login-admin", indexController.loginAdminPage);
router.post("/login-admin", indexController.loginAdmin);

// Peserta login
router.get("/login-peserta", indexController.loginPesertaPage);
router.post("/login-peserta", indexController.loginPeserta);

// Panitia login
router.get("/login-panitia", indexController.loginPanitiaPage);
router.post("/login-panitia", indexController.loginPanitia);

router.get("/logout", indexController.logout);

module.exports = router;
