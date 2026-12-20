import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/services/tts_service.dart';
import '../../../core/theme/app_theme.dart';
import '../../home/presentation/home_screen.dart';
import '../data/setup_profile_data.dart';
import '../domain/setup_step.dart';

class SetupProfileScreen extends StatefulWidget {
  const SetupProfileScreen({required this.ttsService, super.key});

  final TtsService ttsService;

  @override
  State<SetupProfileScreen> createState() => _SetupProfileScreenState();
}

class _SetupProfileScreenState extends State<SetupProfileScreen> {
  int _index = 0;
  final Map<int, String> _answers = {};
  Timer? _advanceTimer;

  SetupStep get _step => setupProfileSteps[_index];
  bool get _isLast => _index == setupProfileSteps.length - 1;

  @override
  void dispose() {
    _advanceTimer?.cancel();
    super.dispose();
  }

  void _select(String label) {
    setState(() => _answers[_index] = label);
    _advanceTimer?.cancel();
    _advanceTimer = Timer(const Duration(milliseconds: 400), _next);
  }

  void _next() {
    if (!mounted) return;
    if (_isLast) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => HomeScreen(ttsService: widget.ttsService),
        ),
      );
    } else {
      setState(() => _index++);
    }
  }

  void _back() {
    _advanceTimer?.cancel();
    if (_index > 0) {
      setState(() => _index--);
    } else {
      Navigator.of(context).maybePop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final width = size.width;
    final height = size.height;
    final step = _step;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: (width * 0.06).clamp(18.0, 32.0),
          ),
          child: Column(
            children: [
              SizedBox(height: height * 0.014),
              Row(
                children: [
                  _BackButton(onTap: _back),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: (_index + 1) / setupProfileSteps.length,
                        minHeight: 8,
                        color: AppColors.green,
                        backgroundColor: const Color(0xFFD8F3DC),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '${_index + 1}/${setupProfileSteps.length}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColors.darkGreen,
                    ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.032),
              if (step.subtitle != null) ...[
                Text(
                  step.subtitle!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: AppColors.darkGreen,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 20),
              ],
              Text(
                step.question,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: (width * 0.066).clamp(23.0, 30.0),
                  fontWeight: FontWeight.w900,
                  color: AppColors.darkGreen,
                  height: 1.25,
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: _StepBody(
                  step: step,
                  onSelect: _select,
                  selected: _answers[_index],
                ),
              ),
              SizedBox(height: height * 0.027),
            ],
          ),
        ),
      ),
    );
  }
}

class _BackButton extends StatelessWidget {
  const _BackButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          border: Border.all(color: AppColors.green, width: 2),
          boxShadow: const [
            BoxShadow(
              color: Color(0xFFB9F2B0),
              blurRadius: 10,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: const Icon(Icons.arrow_back, color: Colors.black87),
      ),
    );
  }
}

class _StepBody extends StatelessWidget {
  const _StepBody({
    required this.step,
    required this.onSelect,
    required this.selected,
  });

  final SetupStep step;
  final ValueChanged<String> onSelect;
  final String? selected;

  @override
  Widget build(BuildContext context) {
    if (step.hasOptionImages) {
      return _OptionCards(step: step, onSelect: onSelect, selected: selected);
    }
    return Column(
      children: [
        if (step.imageAsset != null)
          Expanded(child: Image.asset(step.imageAsset!, fit: BoxFit.contain))
        else
          const Spacer(),
        const SizedBox(height: 20),
        if (step.isYesNo)
          Row(
            children: [
              Expanded(
                child: _Pill(
                  label: 'No',
                  isNo: true,
                  selected: selected == 'No',
                  onTap: () => onSelect('No'),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _Pill(
                  label: 'Yes',
                  selected: selected == 'Yes',
                  onTap: () => onSelect('Yes'),
                ),
              ),
            ],
          )
        else
          ...step.options.map(
            (o) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: _Pill(
                label: o.label,
                selected: selected == o.label,
                onTap: () => onSelect(o.label),
              ),
            ),
          ),
      ],
    );
  }
}

class _OptionCards extends StatelessWidget {
  const _OptionCards({
    required this.step,
    required this.onSelect,
    required this.selected,
  });

  final SetupStep step;
  final ValueChanged<String> onSelect;
  final String? selected;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final width = size.width;
    final height = size.height;
    final options = step.options;
    if (options.length == 3) {
      return Column(
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: _Card(
                    option: options[0],
                    selected: selected == options[0].label,
                    onTap: () => onSelect(options[0].label),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _Card(
                    option: options[1],
                    selected: selected == options[1].label,
                    onTap: () => onSelect(options[1].label),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.1),
              child: _Card(
                option: options[2],
                selected: selected == options[2].label,
                onTap: () => onSelect(options[2].label),
              ),
            ),
          ),
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < options.length; i++) ...[
          if (i > 0) const SizedBox(width: 16),
          Expanded(
            child: SizedBox(
              height: (height * 0.34).clamp(240.0, 330.0),
              child: _Card(
                option: options[i],
                selected: selected == options[i].label,
                onTap: () => onSelect(options[i].label),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({
    required this.option,
    required this.selected,
    required this.onTap,
  });

  final SetupOption option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFE4F8E0) : Colors.white,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: AppColors.green, width: selected ? 3 : 1.5),
          boxShadow: const [
            BoxShadow(
              color: Color(0xFFD8F3DC),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Expanded(
              child: Image.asset(option.imageAsset!, fit: BoxFit.contain),
            ),
            const SizedBox(height: 8),
            Text(
              option.label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: AppColors.darkGreen,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({
    required this.label,
    required this.selected,
    required this.onTap,
    this.isNo = false,
  });

  final String label;
  final bool selected;
  final bool isNo;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isNo ? Colors.red : AppColors.darkGreen;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
        decoration: BoxDecoration(
          color: selected
              ? (isNo ? const Color(0xFFFFE3E3) : const Color(0xFFE4F8E0))
              : Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: isNo ? Colors.red : AppColors.green,
            width: selected ? 3 : 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: isNo ? const Color(0xFFFFCDD2) : const Color(0xFFD8F3DC),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
      ),
    );
  }
}
