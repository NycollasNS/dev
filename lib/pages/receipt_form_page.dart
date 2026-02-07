import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../models/receipt.dart';
import '../widgets/labeled_field.dart';

class ReceiptFormPage extends StatefulWidget {
  const ReceiptFormPage({super.key});
  @override
  State<ReceiptFormPage> createState() => _ReceiptFormPageState();
}

class _ReceiptFormPageState extends State<ReceiptFormPage> {
  final _formKey = GlobalKey<FormState>();

  final _providerName = TextEditingController();
  final _providerDoc = TextEditingController();
  final _clientName = TextEditingController();
  final _clientDoc = TextEditingController();
  final _description = TextEditingController();
  final _amount = TextEditingController();

  DateTime _date = DateTime.now();

  @override
  void dispose() {
    _providerName.dispose();
    _providerDoc.dispose();
    _clientName.dispose();
    _clientDoc.dispose();
    _description.dispose();
    _amount.dispose();
    super.dispose();
  }

  int _parseAmountCents(String s) {
    // aceita "1234,56" ou "1234.56" ou "1234"
    final cleaned = s
        .trim()
        .replaceAll('R\$', '')
        .replaceAll(' ', '')
        .replaceAll('.', '')
        .replaceAll(',', '.');
    final v = double.tryParse(cleaned) ?? 0.0;
    return (v * 100).round();
  }

  Future<void> _pickDate() async {
    final d = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (d != null) setState(() => _date = d);
  }

  void _goToSignature() {
    if (!_formKey.currentState!.validate()) return;

    final receipt = Receipt(
      providerName: _providerName.text.trim(),
      providerDoc: _providerDoc.text.trim(),
      clientName: _clientName.text.trim(),
      clientDoc: _clientDoc.text.trim(),
      description: _description.text.trim(),
      amountCents: _parseAmountCents(_amount.text),
      dateIso: DateFormat('yyyy-MM-dd').format(_date),
    );

    context.go('/recibo/assinatura', extra: receipt);
  }

  @override
  Widget build(BuildContext context) {
    final dateLabel = DateFormat('dd/MM/yyyy').format(_date);

    return Scaffold(
      appBar: AppBar(title: const Text('Recibo')),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text('Dados do recibo', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 14),

              LabeledField(
                label: 'Prestador',
                child: TextFormField(
                  controller: _providerName,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(hintText: 'Seu nome / empresa'),
                  validator: (v) => (v == null || v.trim().length < 3) ? 'Informe o nome do prestador' : null,
                ),
              ),
              const SizedBox(height: 12),

              LabeledField(
                label: 'CPF/CNPJ do prestador',
                child: TextFormField(
                  controller: _providerDoc,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(hintText: 'Ex: 123.456.789-00'),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Informe o documento do prestador' : null,
                ),
              ),
              const SizedBox(height: 18),

              LabeledField(
                label: 'Cliente',
                child: TextFormField(
                  controller: _clientName,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(hintText: 'Nome do cliente'),
                  validator: (v) => (v == null || v.trim().length < 3) ? 'Informe o nome do cliente' : null,
                ),
              ),
              const SizedBox(height: 12),

              LabeledField(
                label: 'CPF/CNPJ do cliente',
                child: TextFormField(
                  controller: _clientDoc,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(hintText: 'Opcional, mas recomendado'),
                ),
              ),
              const SizedBox(height: 18),

              LabeledField(
                label: 'Valor (R\$)',
                child: TextFormField(
                  controller: _amount,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(hintText: 'Ex: 250,00'),
                  validator: (v) {
                    final cents = _parseAmountCents(v ?? '');
                    return cents <= 0 ? 'Informe um valor maior que zero' : null;
                  },
                ),
              ),
              const SizedBox(height: 12),

              LabeledField(
                label: 'Data',
                child: InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: _pickDate,
                  child: InputDecorator(
                    decoration: const InputDecoration(),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(dateLabel),
                        const Icon(Icons.calendar_month_outlined),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              LabeledField(
                label: 'Descrição',
                hint: 'O que foi pago?',
                child: TextFormField(
                  controller: _description,
                  maxLines: 4,
                  decoration: const InputDecoration(hintText: 'Ex: Serviço de criação de site e manutenção.'),
                  validator: (v) => (v == null || v.trim().length < 8) ? 'Descreva o serviço/pagamento' : null,
                ),
              ),

              const SizedBox(height: 18),
              FilledButton.icon(
                onPressed: _goToSignature,
                icon: const Icon(Icons.draw_outlined),
                label: const Text('Assinar e gerar PDF'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
