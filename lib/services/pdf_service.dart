import 'dart:io';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/project.dart';
import '../models/estimate_item.dart';
import '../models/settings.dart';
import 'calculation_service.dart';

class PdfService {
  static Future<void> generateOfferPdf(
    Project project,
    List<EstimateItem> items,
    AppSettings settings,
  ) async {
    final pdf = pw.Document();

    final netto = CalculationService.calculateTotalNetto(items, settings);
    final brutto = CalculationService.calculateTotalBrutto(netto, settings.defaultVat);

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Header(level: 0, text: 'Angebot: ${project.name}'),
              pw.Text('Kunde: ${project.clientName}'),
              pw.Text('Adresse: ${project.objectAddress}'),
              pw.SizedBox(height: 20),
              pw.TableHelper.fromTextArray(
                headers: ['Position', 'Menge', 'Einheit', 'Gesamt Netto'],
                data: items.map((item) {
                  return [
                    item.title,
                    item.quantity.toString(),
                    item.unit,
                    '${item.totalNetto.toStringAsFixed(2)} ${settings.currency}'
                  ];
                }).toList(),
              ),
              pw.SizedBox(height: 20),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.end,
                children: [
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Text('Gesamt Netto: ${netto.toStringAsFixed(2)} ${settings.currency}'),
                      pw.Text('zzgl. ${settings.defaultVat}% MwSt: ${(brutto - netto).toStringAsFixed(2)} ${settings.currency}'),
                      pw.Divider(),
                      pw.Text('Gesamt Brutto: ${brutto.toStringAsFixed(2)} ${settings.currency}',
                          style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );

    await Printing.layoutPdf(onLayout: (PdfPageFormat format) async => pdf.save());
  }
}
