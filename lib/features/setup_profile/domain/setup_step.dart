class SetupOption {
  const SetupOption(this.label, {this.imageAsset});

  final String label;
  final String? imageAsset;
}

class SetupStep {
  const SetupStep({
    required this.question,
    required this.options,
    this.subtitle,
    this.imageAsset,
  });

  final String question;
  final String? subtitle;
  final String? imageAsset;
  final List<SetupOption> options;

  bool get isYesNo =>
      options.length == 2 &&
      options.first.label == 'No' &&
      options.last.label == 'Yes';

  bool get hasOptionImages => options.any((o) => o.imageAsset != null);
}
