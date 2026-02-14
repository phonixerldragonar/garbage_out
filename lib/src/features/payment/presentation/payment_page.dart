import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garbage_out/src/common_widgets/drop_down_field.dart';
import 'package:garbage_out/src/common_widgets/horizontal_or_bar.dart';
import 'package:garbage_out/src/common_widgets/switch_btn.dart';
import 'package:garbage_out/src/common_widgets/txt_btn.dart';
import 'package:garbage_out/src/common_widgets/txt_form_field.dart';
import 'package:garbage_out/src/constant/padding_constant.dart';
import 'package:garbage_out/src/features/payment/presentation/paymentType.dart';
import 'package:garbage_out/src/routing/route_names.dart';
import 'package:go_router/go_router.dart';

import '../../../constant/color_constant.dart';
import '../../../constant/gap_constant.dart';

class PaymentPage extends ConsumerStatefulWidget {
  const PaymentPage({super.key});

  @override
  ConsumerState<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends ConsumerState<PaymentPage> {
  PaymentType? selectedPayment;

  void _onPaymentSelected(PaymentType payment) {
    setState(() {
      selectedPayment = payment;
    });

    context.goNamed(
      RouteNames.paymentDetails.name,
      extra: payment,
    );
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
                    fontSize: 18,
                    color: paintGreen,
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
                  ),
                  ModeOfPay(
                    paySymbol: 'Telcel Cash',
                    isSelected: selectedPayment == PaymentType.teleCelCash,
                    onChanged: () => _onPaymentSelected(PaymentType.teleCelCash),
                  ),
                  ModeOfPay(
                    paySymbol: 'Mtm MoMo',
                    isSelected: selectedPayment == PaymentType.mtmMomo,
                    onChanged: () => _onPaymentSelected(PaymentType.mtmMomo),
                  ),
                  ModeOfPay(
                    paySymbol: 'MasterCard',
                    isSelected: selectedPayment == PaymentType.mastercard,
                    onChanged: () => _onPaymentSelected(PaymentType.mastercard),
                  ),
                ],
              ),

              gph20,
              Row(
                children: [
                  SwitchBtn(),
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
              TxtBtn(
                onPressed: () {},
                addText: 'Confirm',
                backgroundColor: lightGrey,
                borderColor: lightGrey,
                txtColor: paintGreen,
                withIcon: false,
              ),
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
  });

  final String paySymbol;
  final bool isSelected;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        //Image.asset(paySymbol),
        Text(
          paySymbol,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        gph10,
        SwitchBtn(
          switchValue: isSelected,
          onChanged: (_) => onChanged(),
        ),
      ],
    );
  }
}


