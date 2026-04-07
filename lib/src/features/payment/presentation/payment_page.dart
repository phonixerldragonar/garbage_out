import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garbage_out/src/common_widgets/app_text_button.dart';
import 'package:garbage_out/src/common_widgets/switch_btn.dart';
import 'package:garbage_out/src/common_widgets/txt_btn.dart';
import 'package:garbage_out/src/constant/padding_constant.dart';
import 'package:garbage_out/src/features/payment/presentation/paymentType.dart';
import 'package:garbage_out/src/routing/route_names.dart';
import 'package:go_router/go_router.dart';

import '../../../common_widgets/overlap_container.dart';
import '../../../constant/color_constant.dart';
import '../../../constant/gap_constant.dart';

class PaymentPage extends ConsumerStatefulWidget {
  const PaymentPage({super.key});

  @override
  ConsumerState<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends ConsumerState<PaymentPage> {
  PaymentType? selectedPayment;
  bool _saveSwitch = false;


  void _onPaymentSelected(PaymentType payment) {
    setState(() {
      selectedPayment = payment;
    });

    context.goNamed(RouteNames.paymentDetails.name, extra: payment);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.goNamed(RouteNames.pickups.name),
          icon: const Icon(Icons.arrow_back_ios_new),
        ),
        title: Text(
          'Payment',
          style: TextStyle(fontWeight: FontWeight.bold, color: darkGreen),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: pdAll20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  'Select A Payment Method',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: darkGreen,
                  ),
                ),
              ),
              gph20,

              Wrap(
                spacing: 20,
                children: [
                  ModeOfPay(
                    paySymbol: 'At-Money',
                    isSelected: selectedPayment == PaymentType.atMoney,
                    onChanged: () => _onPaymentSelected(PaymentType.atMoney),
                    imgUrl: 'assets/images/ATM-Logo-01.png',
                  ),
                  ModeOfPay(
                    paySymbol: 'Telcel Cash',
                    isSelected: selectedPayment == PaymentType.teleCelCash,
                    onChanged: () =>
                        _onPaymentSelected(PaymentType.teleCelCash),
                    imgUrl: 'assets/images/Telecel-Cash-logo.jpeg',
                  ),
                  ModeOfPay(
                    paySymbol: 'Mtm MoMo',
                    isSelected: selectedPayment == PaymentType.mtmMomo,
                    onChanged: () => _onPaymentSelected(PaymentType.mtmMomo),
                    imgUrl: 'assets/images/MTN_logo.png',
                  ),
                  ModeOfPay(
                    paySymbol: 'MasterCard',
                    isSelected: selectedPayment == PaymentType.mastercard,
                    onChanged: () => _onPaymentSelected(PaymentType.mastercard),
                    imgUrl: 'assets/images/master_card_logo.png',
                  ),
                ],
              ),

              gph20,
              Row(
                children: [
                  SwitchBtn(
                    switchValue: _saveSwitch,
                    onChanged: (bool newValue) {
                      setState(() {
                        _saveSwitch = newValue;
                      });
                    },
                  ),
                  gpw10,
                  Expanded(
                    child: Text(
                      'Save as favourite',
                      style: TextStyle(
                        color: darkGreen,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              gph20,
              //AppTextButton(text: "Confirm", onPressed: () {}),

            ],
          ),
        ),
      ),
    );
  }
}

class ModeOfPay extends StatelessWidget {
  const ModeOfPay({
    super.key,
    required this.paySymbol,
    required this.isSelected,
    required this.onChanged,
    required this.imgUrl,
  });

  final String paySymbol;
  final bool isSelected;
  final VoidCallback onChanged;
  final String imgUrl;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        OverlapContainer(
          innerColor: Colors.grey.shade200,
          outerColor: Colors.green.shade200,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(imgUrl, width: 150, height: 120,),
              gph10,
              SwitchBtn(switchValue: isSelected, onChanged: (_) => onChanged()),
            ],
          ),
        ),
        gph20,
      ],
    );
  }
}
