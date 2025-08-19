import 'package:flutter/material.dart';

class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
    );
  }
}

class LabeledDropdown extends StatelessWidget {
  final String label;
  final String hint;
  final List<String> options;
  final String? value;
  final void Function(String?)? onChanged;

  const LabeledDropdown({
    super.key,
    required this.label,
    required this.hint,
    this.options = const ['Option 1', 'Option 2', 'Option 3'],
    this.value,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.7),
                ),
          ),
        ),
        const SizedBox(height: 6),
        _OutlinedContainer(
          child: DropdownButtonFormField<String>(
            value: value,
            icon: const Icon(Icons.keyboard_arrow_down_rounded),
            decoration: const InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 12),
            ),
            hint: Text(hint),
            items: options
                .map((e) => DropdownMenuItem<String>(value: e, child: Text(e)))
                .toList(),
            onChanged: onChanged ?? (_) {},
          ),
        ),
      ],
    );
  }
}

class ToggleGroup extends StatefulWidget {
  final String title;
  const ToggleGroup({super.key, required this.title});

  @override
  State<ToggleGroup> createState() => _ToggleGroupState();
}

class _ToggleGroupState extends State<ToggleGroup> {
  bool? isYes = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(widget.title),
        const SizedBox(height: 8),
        Row(
          children: [
            _ChoiceChip(
              selected: isYes == true,
              label: 'Ja',
              selectedColor: const Color(0xFFD9FF00),
              onTap: () => setState(() => isYes = true),
            ),
            const SizedBox(width: 12),
            _ChoiceChip(
              selected: isYes == false,
              label: 'Nein',
              onTap: () => setState(() => isYes = false),
            ),
          ],
        ),
      ],
    );
  }
}

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const PrimaryButton({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: Text(label),
      ),
    );
  }
}

class _OutlinedContainer extends StatelessWidget {
  final Widget child;
  const _OutlinedContainer({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black.withOpacity(0.08)),
      ),
      child: child,
    );
  }
}

class _ChoiceChip extends StatelessWidget {
  final bool selected;
  final String label;
  final VoidCallback onTap;
  final Color? selectedColor;

  const _ChoiceChip({
    required this.selected,
    required this.label,
    required this.onTap,
    this.selectedColor,
  });

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor = selected
        ? (selectedColor ?? Theme.of(context).colorScheme.primaryContainer)
        : Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.5);
    final Color textColor = selected ? Colors.black : Colors.black.withOpacity(0.6);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          style: TextStyle(fontWeight: FontWeight.w600, color: textColor),
        ),
      ),
    );
  }
}
