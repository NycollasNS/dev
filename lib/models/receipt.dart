class Receipt {
  Receipt({
    required this.providerName,
    required this.providerDoc,
    required this.clientName,
    required this.clientDoc,
    required this.description,
    required this.amountCents,
    required this.dateIso,
    this.signaturePngBytes,
  });

  final String providerName;
  final String providerDoc; // CPF/CNPJ texto
  final String clientName;
  final String clientDoc; // CPF/CNPJ texto
  final String description;
  final int amountCents;
  final String dateIso; // yyyy-MM-dd
  final List<int>? signaturePngBytes;

  Receipt copyWith({List<int>? signaturePngBytes}) => Receipt(
        providerName: providerName,
        providerDoc: providerDoc,
        clientName: clientName,
        clientDoc: clientDoc,
        description: description,
        amountCents: amountCents,
        dateIso: dateIso,
        signaturePngBytes: signaturePngBytes ?? this.signaturePngBytes,
      );
}
