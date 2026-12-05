import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'units.dart';

class ConverterPage extends StatefulWidget {
  const ConverterPage({super.key, required this.category});

  final UnitCategory category;

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  late Unit _from;
  late Unit _to;
  final TextEditingController _controller = TextEditingController(text: '1');

  UnitCategory get _category => widget.category;

  @override
  void initState() {
    super.initState();
    final pair = defaultPairs[_category.id] ?? const <int>[0, 1];
    final fromIndex = pair.isNotEmpty && pair[0] < _category.units.length ? pair[0] : 0;
    final toIndex = pair.length > 1 && pair[1] < _category.units.length ? pair[1] : 1;
    _from = _category.units[fromIndex];
    _to = _category.units[toIndex];
    _controller.addListener(_onInputChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_onInputChanged);
    _controller.dispose();
    super.dispose();
  }

  void _onInputChanged() => setState(() {});

  double? get _input => parseInput(_controller.text);

  double? get _result {
    final value = _input;
    if (value == null) return null;
    return _category.convert(value, _from, _to);
  }

  void _swap() {
    setState(() {
      final previousFrom = _from;
      _from = _to;
      _to = previousFrom;
    });
  }

  Future<void> _copyResult() async {
    final result = _result;
    if (result == null) return;
    final text = '${formatValue(result)} ${_to.symbol}';
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Copied $text')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final result = _result;
    final hasInput = _controller.text.trim().isNotEmpty;

    return Scaffold(
      appBar: AppBar(title: Text(_category.name)),
      body: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => FocusScope.of(context).unfocus(),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
          children: <Widget>[
            _InputCard(
              controller: _controller,
              from: _from,
              units: _category.units,
              onFromChanged: (unit) => setState(() => _from = unit),
            ),
            const SizedBox(height: 6),
            Center(
              child: IconButton.filledTonal(
                tooltip: 'Swap units',
                onPressed: _swap,
                icon: const Icon(Icons.swap_vert),
              ),
            ),
            const SizedBox(height: 6),
            Card(
              elevation: 0,
              margin: EdgeInsets.zero,
              color: scheme.primaryContainer,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 16, 12, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Text(
                          'Result',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.4,
                            color: scheme.onPrimaryContainer.withValues(alpha: 0.75),
                          ),
                        ),
                        const Spacer(),
                        _UnitDropdown(
                          units: _category.units,
                          value: _to,
                          onChanged: (unit) => setState(() => _to = unit),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: <Widget>[
                        Expanded(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Text(
                              result == null ? (hasInput ? '—' : '0') : formatValue(result),
                              maxLines: 1,
                              style: TextStyle(
                                fontSize: 42,
                                height: 1.05,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -1,
                                color: scheme.onPrimaryContainer,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        IconButton(
                          tooltip: 'Copy result',
                          onPressed: result == null ? null : _copyResult,
                          icon: const Icon(Icons.copy_rounded),
                          color: scheme.onPrimaryContainer,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      result == null
                          ? 'Enter a number to convert.'
                          : '${_from.symbol} to ${_to.symbol}',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: scheme.onPrimaryContainer.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            _QuickTable(category: _category, from: _from),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Icon(Icons.lock_outline, size: 15, color: scheme.onSurfaceVariant),
                const SizedBox(width: 6),
                Text(
                  'Conversions run on your device.',
                  style: TextStyle(fontSize: 12.5, color: scheme.onSurfaceVariant),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InputCard extends StatelessWidget {
  const _InputCard({
    required this.controller,
    required this.from,
    required this.units,
    required this.onFromChanged,
  });

  final TextEditingController controller;
  final Unit from;
  final List<Unit> units;
  final ValueChanged<Unit> onFromChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: scheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.55)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 14, 14, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Value',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.4,
                color: scheme.onSurfaceVariant,
              ),
            ),
            TextField(
              controller: controller,
              keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.allow(RegExp(r'[0-9.\-]')),
              ],
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w700, letterSpacing: -0.5),
              decoration: InputDecoration(
                hintText: '0',
                border: InputBorder.none,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 6),
                suffixText: from.symbol,
                suffixStyle: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ),
            Divider(height: 18, color: scheme.outlineVariant.withValues(alpha: 0.6)),
            Row(
              children: <Widget>[
                Text('From', style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant)),
                const Spacer(),
                _UnitDropdown(units: units, value: from, onChanged: onFromChanged),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _UnitDropdown extends StatelessWidget {
  const _UnitDropdown({
    required this.units,
    required this.value,
    required this.onChanged,
  });

  final List<Unit> units;
  final Unit value;
  final ValueChanged<Unit> onChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 190),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<Unit>(
          value: value,
          isDense: true,
          isExpanded: true,
          borderRadius: BorderRadius.circular(14),
          dropdownColor: scheme.surface,
          style: TextStyle(
            fontFamily: 'Roboto',
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: scheme.onSurface,
          ),
          items: <DropdownMenuItem<Unit>>[
            for (final unit in units)
              DropdownMenuItem<Unit>(
                value: unit,
                child: Text(
                  '${unit.name} (${unit.symbol})',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
          ],
          onChanged: (unit) {
            if (unit != null) onChanged(unit);
          },
        ),
      ),
    );
  }
}

class _QuickTable extends StatelessWidget {
  const _QuickTable({required this.category, required this.from});

  final UnitCategory category;
  final Unit from;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: scheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.55)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              '1 ${from.symbol} in other units',
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, letterSpacing: 0.2),
            ),
            const SizedBox(height: 6),
            for (final unit in category.units)
              if (unit.id != from.id)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          unit.name,
                          style: TextStyle(fontSize: 13.5, color: scheme.onSurfaceVariant),
                        ),
                      ),
                      Text(
                        compactValue(category.convert(1, from, unit)),
                        style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(width: 6),
                      SizedBox(
                        width: 46,
                        child: Text(
                          unit.symbol,
                          style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
          ],
        ),
      ),
    );
  }
}
