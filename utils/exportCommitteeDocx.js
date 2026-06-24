const {
  Document,
  Packer,
  Paragraph,
  Table,
  TableRow,
  TableCell,
  TextRun,
  HeadingLevel,
  WidthType,
  AlignmentType
} = require('docx');

/**
 * Generate DOCX berisi daftar panitia sebuah event dan pipe ke response.
 * @param {Object} event - data event (minimal punya field title)
 * @param {Array} members - daftar anggota panitia (id, name, role, is_leader)
 * @param {Object} res - Express response object
 */
async function exportCommitteeDocx(event, members, res) {
  const headerRow = new TableRow({
    children: ['No', 'Nama', 'Peran', 'Ketua?'].map(
      (text) =>
        new TableCell({
          children: [
            new Paragraph({
              children: [new TextRun({ text, bold: true })]
            })
          ]
        })
    )
  });

  const dataRows = (members && members.length > 0
    ? members
    : []
  ).map(
    (member, index) =>
      new TableRow({
        children: [
          String(index + 1),
          member.name || '-',
          member.role || '-',
          member.is_leader ? 'Ya' : '-'
        ].map(
          (text) =>
            new TableCell({
              children: [new Paragraph(text)]
            })
        )
      })
  );

  const tableRows = [headerRow, ...dataRows];

  const children = [
    new Paragraph({
      heading: HeadingLevel.HEADING_1,
      alignment: AlignmentType.CENTER,
      children: [new TextRun({ text: 'Daftar Panitia Event' })]
    }),
    new Paragraph({
      alignment: AlignmentType.CENTER,
      children: [
        new TextRun({ text: event.title || event.name || '-', bold: true })
      ]
    }),
    new Paragraph({ text: '' })
  ];

  if (!members || members.length === 0) {
    children.push(
      new Paragraph('Belum ada anggota panitia untuk event ini.')
    );
  } else {
    children.push(
      new Table({
        width: { size: 100, type: WidthType.PERCENTAGE },
        rows: tableRows
      })
    );
  }

  const doc = new Document({
    sections: [
      {
        children
      }
    ]
  });

  const buffer = await Packer.toBuffer(doc);

  res.setHeader(
    'Content-Type',
    'application/vnd.openxmlformats-officedocument.wordprocessingml.document'
  );
  res.setHeader(
    'Content-Disposition',
    `attachment; filename="Panitia-${event.id}.docx"`
  );

  res.end(buffer);
}

module.exports = exportCommitteeDocx;
