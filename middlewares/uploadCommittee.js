const multer = require('multer');

// Memory storage: file tidak disimpan ke disk, langsung diparse di controller.
// Ini khusus untuk import data panitia dari Excel/CSV.
const storage = multer.memoryStorage();

const allowedTypes = [
  'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet', // .xlsx
  'application/vnd.ms-excel', // .xls
  'text/csv',
  'application/csv',
];

const fileFilter = (req, file, cb) => {
  const isAllowedMime = allowedTypes.includes(file.mimetype);
  const isAllowedExt = /\.(xlsx|xls|csv)$/i.test(file.originalname);

  if (isAllowedMime || isAllowedExt) {
    cb(null, true);
  } else {
    cb(new Error('Format file harus XLSX, XLS, atau CSV'), false);
  }
};

const uploadCommitteeFile = multer({
  storage,
  fileFilter,
  limits: {
    fileSize: 2 * 1024 * 1024, // 2MB cukup untuk daftar panitia
  },
});

module.exports = { uploadCommitteeFile };
