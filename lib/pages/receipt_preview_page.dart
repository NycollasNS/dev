import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:printing/printing.dart';

import '../models/receipt.dart';
import '../services/receipt_pdf.dart';
import '../services/premium_service.dart';

class ReceiptPreviewPage extends StatelessWidget {
  const ReceiptPreviewPage({super.key, required this.receipt});
  final Receipt receipt;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;

    final brl = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');
    final amount = brl.format(receipt.amountCents / 100.0);

    return Scaffold(
      appBar: AppBar(title: const Text('Prévia do Recibo')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _summaryCard(context, amount),
            const SizedBox(height: 14),

            // Preview PDF
            Container(
              height: 560,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: cs.outlineVariant),
              ),
              clipBehavior: Clip.antiAlias,
              child: PdfPreview(
                canChangePageFormat: false,
                canChangeOrientation: false,
                allowPrinting: false,
                pdfFileName: 'recibo_${receipt.dateIso}.pdf',
                build: (_) => ReceiptPdfService.buildPdf(receipt),
              ),
            ),

            const SizedBox(height: 14),

            // CTA principal
            FilledButton.icon(
              onPressed: () async {
                final isPremium = await PremiumService.isPremium();

                if (!isPremium) {
                  if (!context.mounted) return;
                  context.push('/paywall', extra: '/recibo/preview');
                  return;
                }

                final bytes = await ReceiptPdfService.buildPdf(receipt);
                await Printing.sharePdf(
                  bytes: bytes,
                  filename: 'recibo_${receipt.dateIso}.pdf',
                );
              },
              icon: const Icon(Icons.share_outlined),
              label: const Text('Compartilhar PDF'),
            ),

            const SizedBox(height: 10),

            // Ações secundárias
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.edit_outlined),
                    label: const Text('Editar'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      // Permite "testar" o status premium em dev se necessário
                      final isPremium = await PremiumService.isPremium();
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(isPremium ? 'Premium ATIVO' : 'Premium INATIVO'),
                        ),
                      );
                    },
                    icon: const Icon(Icons.verified_outlined),
                    label: const Text('Status'),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Text(
              'Dica: para liberar o compartilhamento, assine o DocMei Premium.',
              style: t.bodySmall?.copyWith(color: cs.outline),
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryCard(BuildContext context, String amount) {
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: cs.outlineVariant),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            cs.primaryContainer.withValues(alpha: 0.55),
            cs.surfaceContainerHighest.withValues(alpha: 0.55),
          ],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.receipt_long_outlined),
                const SizedBox(width: 10),
                Text('Resumo', style: t.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
              ],
            ),
            const SizedBox(height: 12),
            _kv('Cliente', receipt.clientName, t),
            _kv('Prestador', receipt.providerName, t),
            _kv('Valor', amount, t),
            _kv('Data', receipt.dateIso, t),
          ],
        ),
      ),
    );
  }

  Widget _kv(String k, String v, TextTheme t) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 90,
            child: Text(k, style: t.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
          ),
          Expanded(
            child: Text(v, style: t.bodyMedium),
          ),
        ],
      ),
    );
  }
}
