import 'package:material_ui/material_ui.dart';

import '../app_theme.dart';
import 'car_artwork.dart';
import 'car_installment.dart';

class CarInputUi extends StatefulWidget {
  const CarInputUi({super.key});

  @override
  State<CarInputUi> createState() => _CarInputUiState();
}

class _CarInputUiState extends State<CarInputUi> {
  final _price = TextEditingController();
  final _down = TextEditingController();
  final _rate = TextEditingController();
  final _scroll = ScrollController();
  final _resultKey = GlobalKey();
  int _months = installmentTerms.first;
  double? _payment;

  @override
  void dispose() {
    _price.dispose();
    _down.dispose();
    _rate.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _warn(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content: Row(
        children: [
          const Icon(Icons.error_outline_rounded, color: Colors.white),
          const SizedBox(width: 10),
          Expanded(child: Text(message)),
        ],
      )),
    );
  }

  void _invalidate() {
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    if (_payment != null) setState(() => _payment = null);
  }

  void _calculate() {
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    final price = parseAmount(_price.text, allowThousands: true);
    final down = parseAmount(_down.text);
    final rate = parseAmount(_rate.text);
    if (_price.text.trim().isEmpty) {
      _warn('กรุณาป้อนราคารถ');
      return;
    }
    if (price == null || price <= 0) {
      _warn('กรุณาป้อนราคารถมากกว่า 0 บาท');
      return;
    }
    if (_down.text.trim().isEmpty) {
      _warn('กรุณาป้อนจำนวนเงินดาวน์');
      return;
    }
    if (down == null || down < 0 || down > 100) {
      _warn('กรุณาป้อนเงินดาวน์ตั้งแต่ 0 ถึง 100%');
      return;
    }
    if (_rate.text.trim().isEmpty) {
      _warn('กรุณาป้อนดอกเบี้ย');
      return;
    }
    if (rate == null || rate < 0) {
      _warn('กรุณาป้อนดอกเบี้ยตั้งแต่ 0% ขึ้นไป');
      return;
    }

    final payment = monthlyInstallment(
      price: price,
      downPercent: down,
      annualRate: rate,
      months: _months,
    );
    if (!payment.isFinite || payment >= 1e21) {
      _warn('จำนวนเงินสูงเกินไป กรุณาตรวจสอบข้อมูล');
      return;
    }
    setState(() => _payment = payment);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final result = _resultKey.currentContext;
      if (result != null) {
        Scrollable.ensureVisible(
          result,
          alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : const Duration(milliseconds: 280),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _reset() {
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    _price.clear();
    _down.clear();
    _rate.clear();
    setState(() {
      _months = installmentTerms.first;
      _payment = null;
    });
    _scroll.jumpTo(0);
  }

  Widget _field({
    required String label,
    required String hint,
    required IconData icon,
    required String unit,
    required TextEditingController controller,
  }) {
    final last = controller == _rate;
    final theme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(label, style: theme.labelMedium),
        const SizedBox(height: 7),
        Semantics(
          label: '$label $unit',
          child: TextField(
            controller: controller,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            textInputAction: last ? TextInputAction.done : TextInputAction.next,
            onSubmitted: last ? (_) => _calculate() : null,
            onChanged: (_) => _invalidate(),
            style: const TextStyle(fontSize: 17, height: 1.4, color: ink),
            decoration: InputDecoration(
              hintText: hint,
              prefixIcon: Icon(icon, size: 21, color: cobalt),
              prefixIconConstraints: const BoxConstraints(minWidth: 50),
              suffixIcon: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(unit,
                    style: theme.labelMedium!.copyWith(
                      color: slate,
                      fontSize: 14,
                    )),
              ),
              suffixIconConstraints: const BoxConstraints(),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    final compact = screen.height < 760;
    final gap = SizedBox(height: compact ? 12 : 18);
    return Scaffold(
      appBar: AppBar(
        title: const Text('CAR INSTALLMENTS'),
        toolbarHeight: 48,
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          controller: _scroll,
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            children: [
              SizedBox(
                  width: double.infinity,
                  child: _CalculatorHeader(compact: compact)),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    screen.width < 360 ? 18 : 26,
                    compact ? 0 : 6,
                    screen.width < 360 ? 18 : 26,
                    26,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _field(
                        label: 'ราคารถ',
                        hint: 'เช่น 1,299,990.00',
                        icon: Icons.directions_car_outlined,
                        unit: 'บาท',
                        controller: _price,
                      ),
                      gap,
                      _field(
                        label: 'จำนวนเงินดาวน์',
                        hint: 'เช่น 20',
                        icon: Icons.account_balance_wallet_outlined,
                        unit: '%',
                        controller: _down,
                      ),
                      gap,
                      Text('ระยะเวลาผ่อน (เดือน)',
                          style: Theme.of(context).textTheme.labelMedium),
                      const SizedBox(height: 8),
                      _TermPicker(
                        selected: _months,
                        onChanged: (months) {
                          FocusScope.of(context).unfocus();
                          if (_months == months) return;
                          _invalidate();
                          setState(() => _months = months);
                        },
                      ),
                      gap,
                      _field(
                        label: 'ดอกเบี้ยต่อปี',
                        hint: 'เช่น 2.33',
                        icon: Icons.trending_up_rounded,
                        unit: '%',
                        controller: _rate,
                      ),
                      SizedBox(height: compact ? 18 : 24),
                      ElevatedButton.icon(
                        onPressed: _calculate,
                        icon: const Icon(Icons.calculate_outlined, size: 22),
                        label: const Text('คำนวณ'),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: _reset,
                        icon: const Icon(Icons.restart_alt_rounded, size: 21),
                        label: const Text('ยกเลิก'),
                      ),
                      if (_payment case final payment?)
                        _PaymentResult(key: _resultKey, payment: payment),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CalculatorHeader extends StatelessWidget {
  const _CalculatorHeader({required this.compact});
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        const Positioned.fill(
          bottom: 28,
          child: ClipRRect(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
            child: RoadBackdrop(child: SizedBox.expand()),
          ),
        ),
        Column(
          children: [
            Text(
              'คำนวณงวดรถ',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                    color: Colors.white,
                    fontSize: 28,
                  ),
            ),
            SizedBox(height: compact ? 10 : 16),
            CarDial(size: compact ? 124 : 152),
          ],
        ),
      ],
    );
  }
}

class _TermPicker extends StatelessWidget {
  const _TermPicker({required this.selected, required this.onChanged});

  final int selected;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      children: [
        for (final row in [installmentTerms.take(3), installmentTerms.skip(3)])
          Row(
            spacing: 12,
            children: [
              for (final months in row)
                Expanded(child: _option(context, months)),
            ],
          ),
      ],
    );
  }

  Widget _option(BuildContext context, int months) {
    final active = selected == months;
    return Semantics(
      selected: active,
      label: '$months เดือน',
      child: OutlinedButton(
        onPressed: () => onChanged(months),
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 4),
          backgroundColor: active ? midnight : Colors.white,
          side: BorderSide(color: active ? midnight : hairline),
          foregroundColor: active ? Colors.white : ink,
          textStyle: Theme.of(context).textTheme.labelMedium,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
        ),
        child: ExcludeSemantics(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (active) ...[
                const Icon(Icons.check_rounded,
                    size: 18, color: Color(0xFF80D6FF)),
                const SizedBox(width: 5),
              ],
              Flexible(
                  child:
                      FittedBox(fit: BoxFit.scaleDown, child: Text('$months'))),
            ],
          ),
        ),
      ),
    );
  }
}

class _PaymentResult extends StatelessWidget {
  const _PaymentResult({super.key, required this.payment});
  final double payment;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(top: 28, bottom: 26),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('ผลค่างวดรถ',
              style: text.headlineSmall, textAlign: TextAlign.center),
          const SizedBox(height: 14),
          Semantics(
            liveRegion: true,
            child: Container(
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: midnight,
                borderRadius: BorderRadius.circular(22),
                boxShadow: const [
                  BoxShadow(
                      color: Color(0x22112D64),
                      blurRadius: 20,
                      offset: Offset(0, 8)),
                ],
              ),
              child: RoadBackdrop(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 21, horizontal: 24),
                  child: Column(
                    children: [
                      Text('ค่างวดรถ',
                          style: text.bodyMedium!.copyWith(
                            fontSize: 16,
                            color: const Color(0xFFCAD6FF),
                          )),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          payment.toStringAsFixed(2),
                          style: text.headlineSmall!.copyWith(
                            color: Colors.white,
                            fontSize: 48,
                            height: 1.4,
                          ),
                        ),
                      ),
                      Text('บาท/เดือน',
                          style: text.labelMedium!.copyWith(
                            fontSize: 15,
                            color: const Color(0xFF93DCFF),
                          )),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
