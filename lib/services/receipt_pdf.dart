import 'dart:typed_data';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../models/receipt.dart';

class ReceiptPdfService {
  static Future<Uint8List> buildPdf(Receipt r) async {
    final doc = pw.Document();

    final brl = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');
    final amount = brl.format(r.amountCents / 100.0);

    doc.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(36),
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Container(
                padding: const pw.EdgeInsets.all(14),
                decoration: pw.BoxDecoration(
                  borderRadius: pw.BorderRadius.circular(10),
                  border: pw.Border.all(color: PdfColors.grey300),
                ),
                child: pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text(
                      'DocMei',
                      style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
                    ),
                    pw.Text(
                      'RECIBO',
                      style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
                    ),
                  ],
                ),
              ),
              pw.SizedBox(height: 18),

              pw.Text('Recebi de: ${r.clientName}', style: const pw.TextStyle(fontSize: 12)),
              pw.Text('Documento: ${r.clientDoc}', style: const pw.TextStyle(fontSize: 12)),
              pw.SizedBox(height: 8),

              pw.Text('A quantia de: $amount', style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 8),

              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.all(14),
                decoration: pw.BoxDecoration(
                  color: PdfColors.grey100,
                  borderRadius: pw.BorderRadius.circular(10),
                  border: pw.Border.all(color: PdfColors.grey300),
                ),
                child: pw.Text(r.description, style: const pw.TextStyle(fontSize: 12)),
              ),

              pw.SizedBox(height: 14),
              pw.Text('Prestador: ${r.providerName}', style: const pw.TextStyle(fontSize: 12)),
              pw.Text('Documento: ${r.providerDoc}', style: const pw.TextStyle(fontSize: 12)),
              pw.SizedBox(height: 8),

              pw.Text('Data: ${r.dateIso}', style: const pw.TextStyle(fontSize: 12)),
              pw.Spacer(),

              pw.Divider(color: PdfColors.grey400),
              pw.SizedBox(height: 8),

              pw.Text('Assinatura do prestador', style: const pw.TextStyle(fontSize: 11)),
              pw.SizedBox(height: 8),

              pw.Container(
                height: 90,
                width: 220,
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.grey400),
                  borderRadius: pw.BorderRadius.circular(8),
                ),
                child: r.signaturePngBytes == null
                    ? pw.Center(
                        child: pw.Text(
                          'Sem assinatura',
                          style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
                        ),
                      )
                    : pw.Padding(
                        padding: const pw.EdgeInsets.all(8),
                        child: pw.Image(pw.MemoryImage(Uint8List.fromList(r.signaturePngBytes!))),
                      ),
              ),

              pw.SizedBox(height: 14),
              pw.Text('Gerado pelo DocMei', style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700)),
            ],
          );
        },
      ),
    );

    return doc.save();
  }
}
