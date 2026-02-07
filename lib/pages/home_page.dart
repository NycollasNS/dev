import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../widgets/doc_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('DocMei', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 6),
              Text('Documentos profissionais em PDF, rápido e simples.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: cs.outline)),
              const SizedBox(height: 18),

              DocCard(
                title: 'Recibo',
                subtitle: 'Recibo simples com assinatura e PDF',
                icon: Icons.receipt_long_outlined,
                badge: 'MVP',
                onTap: () => context.go('/recibo'),
              ),
              const SizedBox(height: 12),

              DocCard(
                title: 'Orçamento',
                subtitle: 'Em breve: itens + total + PDF',
                icon: Icons.request_quote_outlined,
                badge: 'Em breve',
                onTap: () => context.go('/orcamento'),
              ),
              const SizedBox(height: 12),

              DocCard(
                title: 'Contrato',
                subtitle: 'Em breve: contrato básico por modelo',
                icon: Icons.description_outlined,
                badge: 'Em breve',
                onTap: () => context.go('/contrato'),
              ),

              const Spacer(),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: cs.outlineVariant),
                ),
                child: Text('Sem login • Tudo local • Compartilha no WhatsApp',
                    style: Theme.of(context).textTheme.bodySmall),
              )
            ],
          ),
        ),
      ),
    );
  }
}
