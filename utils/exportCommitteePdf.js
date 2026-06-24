const PDFDocument = require('pdfkit');

/**
 * Generate PDF berisi daftar panitia sebuah event dan pipe ke response.
 * @param {Object} event - data event (minimal punya field title)
 * @param {Array} members - daftar anggota panitia (id, name, role, is_leader)
 * @param {Object} res - Express response object
 */
async function exportCommitteePdf(event, members, res) {
  const doc = new PDFDocument({ size: 'A4', margin: 50 });

  res.setHeader('Content-Type', 'application/pdf');
  res.setHeader(
    'Content-Disposition',
    `attachment; filename="Panitia-${event.id}.pdf"`
  );

  doc.pipe(res);

  doc
    .fontSize(16)
    .font('Helvetica-Bold')
    .text('Daftar Panitia Event', { align: 'center' });

  doc
    .fontSize(12)
    .font('Helvetica')
    .text(event.title || event.name || '-', { align: 'center' });

  doc.moveDown(1.5);

  const tableTop = doc.y;
  const colNo = 50;
  const colName = 90;
  const colRole = 320;
  const colLeader = 460;

  doc
    .font('Helvetica-Bold')
    .fontSize(10)
    .text('No', colNo, tableTop)
    .text('Nama', colName, tableTop)
    .text('Peran', colRole, tableTop)
    .text('Ketua?', colLeader, tableTop);

  doc
    .moveTo(50, tableTop + 15)
    .lineTo(545, tableTop + 15)
    .stroke();

  let rowY = tableTop + 22;
  doc.font('Helvetica').fontSize(10);

  if (!members || members.length === 0) {
    doc.text('Belum ada anggota panitia untuk event ini.', colNo, rowY);
  } else {
    members.forEach((member, index) => {
      if (rowY > 760) {
        doc.addPage();
        rowY = 50;
      }

      doc
        .text(String(index + 1), colNo, rowY)
        .text(member.name || '-', colName, rowY, { width: 220 })
        .text(member.role || '-', colRole, rowY, { width: 130 })
        .text(member.is_leader ? 'Ya' : '-', colLeader, rowY);

      rowY += 20;
    });
  }

  doc.end();
}

module.exports = exportCommitteePdf;
