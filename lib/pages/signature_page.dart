import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:signature/signature.dart';
import '../models/receipt.dart';

class SignaturePage extends StatefulWidget {
  const SignaturePage({super.key, required this.receipt});
  final Receipt receipt;

  @override
  State<SignaturePage> createState() => _SignaturePageState();
}

class _SignaturePageState extends State<SignaturePage> {
  final _controller = SignatureController(
    penStrokeWidth: 3,
    exportBackgroundColor: Colors.white,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _continue() async {
    if (_controller.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Faça a assinatura antes de continuar.')));
      return;
    }
    final Uint8List? png = await _controller.toPngBytes();
    if (png == null) return;

    final updated = widget.receipt.copyWith(signaturePngBytes: png);
    if (!mounted) return;
    context.go('/recibo/preview', extra: updated);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Assinatura')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Assine abaixo', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 12),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: cs.outlineVariant),
                    color: cs.surface,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Signature(controller: _controller, backgroundColor: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  OutlinedButton.icon(
                    onPressed: () => _controller.clear(),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Limpar'),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: _continue,
                      icon: const Icon(Icons.picture_as_pdf_outlined),
                      label: const Text('Prévia do PDF'),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
