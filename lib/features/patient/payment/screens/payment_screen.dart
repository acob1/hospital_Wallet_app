import 'package:flutter/material.dart';
import 'package:health_wallet_app/app_theme.dart';

class PaymentScreen extends StatefulWidget {
  final String? amount;
  final String? description;

  const PaymentScreen({
    super.key,
    this.amount,
    this.description,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String _step = 'select'; // select | confirm | pin | success
  String? _method; // momo, voda, airtel
  final TextEditingController _phoneController = TextEditingController(text: '+233 24 ');
  String _pin = '';

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  static const List<Map<String, dynamic>> _methods = [
    {'id': 'momo', 'name': 'MTN Mobile Money', 'icon': '📱', 'color': Color(0xFFFFCC00), 'textColor': Colors.black},
    {'id': 'voda', 'name': 'Vodafone Cash', 'icon': '📱', 'color': Color(0xFFE60000), 'textColor': Colors.white},
    {'id': 'airtel', 'name': 'AirtelTigo Money', 'icon': '📱', 'color': Color(0xFFFF0000), 'textColor': Colors.white},
  ];

  String get _amount => widget.amount ?? 'GH₵ 45';
  String get _desc => widget.description ?? 'Consultation Fee';

  void _onPinDigit(String digit) {
    if (digit == '⌫') {
      setState(() => _pin = _pin.isEmpty ? '' : _pin.substring(0, _pin.length - 1));
      return;
    }
    if (_pin.length >= 4) return;
    setState(() {
      _pin += digit;
      if (_pin.length == 4) {
        Future.delayed(const Duration(milliseconds: 1500), () {
          if (mounted) setState(() => _step = 'success');
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_step == 'success') {
      return _buildSuccess();
    }
    if (_step == 'pin') {
      return _buildPinStep();
    }
    if (_step == 'confirm') {
      return _buildConfirmStep();
    }
    return _buildSelectStep();
  }

  Widget _buildSuccess() {
    String methodName = 'Mobile Money';
    for (var m in _methods) {
      if (m['id'] == _method) { methodName = m['name'] as String; break; }
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 60, 20, 100),
      child: Column(
        children: [
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              color: AppColors.greenLight,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Text('✅', style: TextStyle(fontSize: 40)),
          ),
          const SizedBox(height: 20),
          const Text(
            'Payment Successful!',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            '$_amount paid via $methodName',
            style: TextStyle(fontSize: 14, color: AppColors.sub),
            textAlign: TextAlign.center,
          ),
          Text(
            'Ref: MG-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
            style: TextStyle(fontSize: 12, color: AppColors.sub),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: const Text('Continue'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPinStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 20),
          const Text('Enter your Mobile Money PIN', style: TextStyle(fontSize: 14, color: AppColors.sub), textAlign: TextAlign.center),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(4, (i) => Container(
              margin: const EdgeInsets.symmetric(horizontal: 6),
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                border: Border.all(color: _pin.length > i ? AppColors.primary : AppColors.border, width: 2),
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: Text(_pin.length > i ? '•' : '', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            )),
          ),
          const SizedBox(height: 30),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 3,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.2,
            children: [
              '1', '2', '3', '4', '5', '6', '7', '8', '9', '', '0', '⌫',
            ].map((n) {
              if (n.isEmpty) return const SizedBox();
              return Material(
                color: n.isEmpty ? Colors.transparent : AppColors.card,
                borderRadius: BorderRadius.circular(14),
                child: InkWell(
                  onTap: () => _onPinDigit(n),
                  borderRadius: BorderRadius.circular(14),
                  child: Center(
                    child: Text(n, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
                  ),
                ),
              );
            }).toList(),
          ),
          if (_pin.length == 4)
            const Padding(
              padding: EdgeInsets.only(top: 16),
              child: Center(child: Text('Processing...', style: TextStyle(color: AppColors.green, fontWeight: FontWeight.w700))),
            ),
        ],
      ),
    );
  }

  Widget _buildConfirmStep() {
    String methodName = '';
    for (var m in _methods) {
      if (m['id'] == _method) { methodName = m['name'] as String; break; }
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8)],
            ),
            child: Column(
              children: [
                Text(_amount, style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w800, color: AppColors.primary)),
                const SizedBox(height: 4),
                Text(_desc, style: TextStyle(fontSize: 13, color: AppColors.sub)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _confirmRow('Payment Method', methodName),
          _confirmRow('Phone', _phoneController.text),
          _confirmRow('Description', _desc),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () => setState(() => _step = 'pin'),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            child: const Text('Confirm & Pay'),
          ),
        ],
      ),
    );
  }

  Widget _confirmRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: AppColors.sub, fontSize: 13)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
        ],
      ),
    );
  }

  Widget _buildSelectStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 8),
          Text(_amount, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: AppColors.primary), textAlign: TextAlign.center),
          Text(_desc, style: TextStyle(fontSize: 13, color: AppColors.sub), textAlign: TextAlign.center),
          const SizedBox(height: 24),
          const Text('Select Payment Method', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
          const SizedBox(height: 10),
          ..._methods.map((m) => _MethodTile(
                name: m['name'],
                icon: m['icon'],
                color: m['color'],
                selected: _method == m['id'],
                onTap: () => setState(() => _method = m['id']),
              )),
          if (_method != null) ...[
            const SizedBox(height: 12),
            TextField(
              controller: _phoneController,
              decoration: const InputDecoration(
                labelText: 'Mobile Money Number',
                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(14))),
              ),
              keyboardType: TextInputType.phone,
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => setState(() => _step = 'confirm'),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: const Text('Continue'),
            ),
          ],
        ],
      ),
    );
  }
}

class _MethodTile extends StatelessWidget {
  final String name;
  final String icon;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  const _MethodTile({
    required this.name,
    required this.icon,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: selected ? AppColors.primary : Colors.transparent, width: 2),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8)],
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)),
                  alignment: Alignment.center,
                  child: Text(icon, style: const TextStyle(fontSize: 20)),
                ),
                const SizedBox(width: 14),
                Expanded(child: Text(name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700))),
                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: selected ? AppColors.primary : AppColors.border, width: 2),
                    color: selected ? AppColors.primary : Colors.transparent,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
