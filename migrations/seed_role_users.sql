-- =============================================================================
-- Seed: role-based test users
-- Run once against the facultyware database.
--
-- Passwords are bcrypt hashes (cost 10):
--   Admin@123456   → already seeded as id=1 in the main SQL dump
--   Peserta@123456 → already seeded as id=2 in the main SQL dump
--   Panitia@123456 → added below (id=3)
--
-- To regenerate a hash in Node.js:
--   const bcrypt = require('bcryptjs');
--   console.log(await bcrypt.hash('Panitia@123456', 10));
-- =============================================================================

-- Ensure admin user exists (idempotent)
INSERT INTO `users` (`id`, `username`, `name`, `email`, `password`, `created_at`, `updated_at`)
VALUES (
  1,
  'admin',
  'Admin Facultyware',
  'admin@facultyware.test',
  '$2b$10$k2Urd9na0ogplhOy6Nn4Y.vEE1arEbuuBNdGJ9y8Oe6EIRgIHyaEm',
  NOW(),
  NOW()
)
ON DUPLICATE KEY UPDATE `updated_at` = `updated_at`;

-- Ensure peserta user exists (idempotent)
INSERT INTO `users` (`id`, `username`, `name`, `email`, `password`, `created_at`, `updated_at`)
VALUES (
  2,
  'peserta',
  'Peserta Demo',
  'peserta@facultyware.test',
  '$2b$10$QWayutc45ztWgyE.9dAu.esIMRMWOa2Xy6iJaOcshn//pNrKQtZFi',
  NOW(),
  NOW()
)
ON DUPLICATE KEY UPDATE `updated_at` = `updated_at`;

-- Add panitia user (password: Panitia@123456)
-- Hash generated with: bcrypt.hash('Panitia@123456', 10)
-- Replace the hash below if you regenerate it locally.
INSERT INTO `users` (`id`, `username`, `name`, `email`, `password`, `created_at`, `updated_at`)
VALUES (
  3,
  'panitia',
  'Panitia Demo',
  'panitia@facultyware.test',
  '$2b$10$PanitiaHashPlaceholderReplaceMe.WithRealBcryptHash123456',
  NOW(),
  NOW()
)
ON DUPLICATE KEY UPDATE `updated_at` = `updated_at`;

-- NOTE: The panitia password hash above is a placeholder.
-- Generate the real hash by running this in the project root:
--   node -e "const b=require('bcryptjs'); b.hash('Panitia@123456',10).then(h=>console.log(h));"
-- Then UPDATE users SET password='<hash>' WHERE email='panitia@facultyware.test';
