const ExcelJS = require('exceljs');

/**
 * Ambil teks polos dari sebuah cell ExcelJS.
 * ExcelJS kadang mengembalikan value bukan string biasa, melainkan
 * object seperti { richText: [...] }, { text, hyperlink }, { result },
 * atau Date, tergantung formatting cell di file aslinya. Fungsi ini
 * menormalkan semua kemungkinan itu menjadi string biasa.
 */
function cellToText(value) {
  if (value === undefined || value === null) return '';

  if (value instanceof Date) {
    return value.toISOString().slice(0, 10);
  }

  if (typeof value === 'object') {
    if (Array.isArray(value.richText)) {
      return value.richText.map((part) => part.text || '').join('');
    }

    if (typeof value.text === 'string') {
      return value.text;
    }

    if (value.result !== undefined) {
      return cellToText(value.result);
    }

    if (value.hyperlink) {
      return String(value.hyperlink);
    }

    return '';
  }

  return String(value);
}

function normalizeHeader(text) {
  return cellToText(text).toLowerCase().trim().replace(/\s+/g, ' ');
}

const NAME_HEADERS = ['nama', 'name', 'nama lengkap', 'nama panitia'];
const ROLE_HEADERS = ['peran', 'role', 'jabatan', 'posisi', 'jabatan panitia', 'peran panitia'];
const LEADER_HEADERS = ['ketua', 'is_leader', 'is leader', 'leader', 'pimpinan', 'penanggung jawab'];

function matchColumn(header, candidates) {
  if (!header) return false;
  if (candidates.includes(header)) return true;
  return candidates.some((c) => header.includes(c));
}

/**
 * Parse buffer file (.xlsx/.xls/.csv) berisi daftar panitia menjadi array objek.
 * Format kolom yang didukung (header tidak case-sensitive, urutan kolom fleksibel):
 *   - Nama / Name / Nama Lengkap   (wajib)
 *   - Peran / Role / Jabatan       (opsional, default "Panitia")
 *   - Ketua / Is Leader            (opsional: "ya"/"yes"/"1"/"true"/"v"/"x" dianggap ketua)
 *
 * Kalau baris pertama tidak terdeteksi sebagai header sama sekali
 * (misalnya file tanpa header), kolom diasumsikan berurutan:
 * Nama, Peran, Ketua — dan baris pertama tetap dianggap data.
 *
 * @param {Buffer} buffer - isi file dari multer (req.file.buffer)
 * @param {string} originalName - nama file asli, untuk deteksi CSV vs Excel
 * @returns {Promise<Array<{name: string, role: string, is_leader: boolean}>>}
 */
async function parseCommitteeFile(buffer, originalName) {
  const workbook = new ExcelJS.Workbook();
  const isCsv = /\.csv$/i.test(originalName || '');

  if (isCsv) {
    await workbook.csv.read(require('stream').Readable.from(buffer));
  } else {
    await workbook.xlsx.load(buffer);
  }

  const sheet = workbook.worksheets[0];
  if (!sheet) {
    return [];
  }

  const rows = [];
  let headerMap = null;

  sheet.eachRow((row, rowNumber) => {
    const rawValues = Array.isArray(row.values) ? row.values.slice(1) : [];
    const values = rawValues.map((v) => cellToText(v).trim());

    if (rowNumber === 1) {
      headerMap = {};

      values.forEach((header, idx) => {
        const key = normalizeHeader(header);
        if (headerMap.name === undefined && matchColumn(key, NAME_HEADERS)) headerMap.name = idx;
        if (headerMap.role === undefined && matchColumn(key, ROLE_HEADERS)) headerMap.role = idx;
        if (headerMap.is_leader === undefined && matchColumn(key, LEADER_HEADERS)) headerMap.is_leader = idx;
      });

      if (headerMap.name !== undefined) {
        // Header row asli terdeteksi, baris ini dilewati (bukan data).
        return;
      }

      // Tidak ada kolom "Nama" yang terdeteksi di baris pertama -> anggap
      // file ini TIDAK punya header, pakai urutan kolom default, dan baris
      // pertama ini tetap diproses sebagai data di bawah.
      headerMap = { name: 0, role: 1, is_leader: 2 };
    }

    if (!headerMap || headerMap.name === undefined) {
      return;
    }

    const name = values[headerMap.name] || '';
    const role = headerMap.role !== undefined ? values[headerMap.role] || '' : '';
    const leaderRaw =
      headerMap.is_leader !== undefined ? (values[headerMap.is_leader] || '').toLowerCase().trim() : '';
    const is_leader = ['ya', 'yes', '1', 'true', 'v', 'x'].includes(leaderRaw);

    if (name) {
      rows.push({ name, role, is_leader });
    }
  });

  return rows;
}

module.exports = parseCommitteeFile;
