import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'theme/app_theme.dart';
import 'pages/home_page.dart';
import 'pages/receipt_form_page.dart';
import 'pages/signature_page.dart';
import 'pages/receipt_preview_page.dart';
import 'pages/paywall_page.dart';
import 'models/receipt.dart';

void main() {
  runApp(const DocMeiApp());
}

class DocMeiApp extends StatelessWidget {
  const DocMeiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'DocMei',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      routerConfig: _router,
    );
  }
}

final _router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomePage(),
    ),

    // PAYWALL
    GoRoute(
      path: '/paywall',
      builder: (context, state) {
        // pode vir null ou uma rota para voltar depois
        final after = state.extra as String?;
        return PaywallPage(afterRoute: after);
      },
    ),

    // RECIBO (completo)
    GoRoute(
      path: '/recibo',
      builder: (context, state) => const ReceiptFormPage(),
    ),
    GoRoute(
      path: '/recibo/assinatura',
      builder: (context, state) => SignaturePage(receipt: state.extra as Receipt),
    ),
    GoRoute(
      path: '/recibo/preview',
      builder: (context, state) => ReceiptPreviewPage(receipt: state.extra as Receipt),
    ),

    // PLACEHOLDERS (depois implementamos)
    GoRoute(
      path: '/orcamento',
      builder: (context, state) => const _SoonPage(title: 'Orçamento'),
    ),
    GoRoute(
      path: '/contrato',
      builder: (context, state) => const _SoonPage(title: 'Contrato'),
    ),
  ],
);

class _SoonPage extends StatelessWidget {
  const _SoonPage({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: const SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Text('Em breve. Vamos implementar após o Recibo estar 100%.'),
        ),
      ),
    );
  }
}
