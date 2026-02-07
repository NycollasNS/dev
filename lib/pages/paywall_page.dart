import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../services/premium_service.dart';

class PaywallPage extends StatelessWidget {
  const PaywallPage({super.key, this.afterRoute});
  final String? afterRoute;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('DocMei Premium')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Desbloqueie exportação em PDF',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              Text('Assine para gerar e compartilhar documentos ilimitados.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: cs.outline)),
              const SizedBox(height: 18),

              _feature(context, Icons.picture_as_pdf_outlined, 'PDF profissional'),
              _feature(context, Icons.share_outlined, 'Compartilhar no WhatsApp'),
              _feature(context, Icons.lock_open_outlined, 'Sem login, tudo local'),
              const SizedBox(height: 18),

              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.stars_rounded, color: cs.primary),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('R\$ 29,90 / mês', style: Theme.of(context).textTheme.titleLarge),
                            const SizedBox(height: 4),
                            Text('7 dias grátis (quando estiver publicado na Play Store)',
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: cs.outline)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const Spacer(),

              FilledButton.icon(
                onPressed: () async {
                  // SIMULA compra para teste (depois substitui por compra real)
                  await PremiumService.setPremium(true);
                  if (!context.mounted) return;

                  if (afterRoute != null) {
                    context.go(afterRoute!);
                  } else {
                    Navigator.of(context).pop();
                  }
                },
                icon: const Icon(Icons.lock_open_outlined),
                label: const Text('Ativar Premium (teste)'),
              ),
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Agora não'),
              ),
              const SizedBox(height: 8),
              Text('Obs.: Esta tela está em modo teste. A compra real será via Play Billing.',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(color: cs.outline)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _feature(BuildContext context, IconData icon, String text) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: cs.primaryContainer,
            ),
            child: Icon(icon, size: 18, color: cs.onPrimaryContainer),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: Theme.of(context).textTheme.bodyMedium)),
        ],
      ),
    );
  }
}
