import 'package:flutter/material.dart';
import 'package:garbage_out/src/constant/padding_constant.dart';
import 'package:garbage_out/src/features/payment/presentation/at_money_detail.dart';
import 'package:garbage_out/src/features/payment/presentation/mastercard_detail.dart';
import 'package:garbage_out/src/features/payment/presentation/mtm_momo_detail.dart';
import 'package:garbage_out/src/features/payment/presentation/paymentType.dart';
import 'package:garbage_out/src/features/payment/presentation/tele_cel_detail.dart';
import 'package:go_router/go_router.dart';

class PaymentDetailPage extends StatefulWidget {
  const PaymentDetailPage({super.key, required this.payment});

  final PaymentType payment;

  @override
  State<PaymentDetailPage> createState() => _PaymentDetailPageState();
}

class _PaymentDetailPageState extends State<PaymentDetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios_new),
        ),
        title: const Text(
          'Payment Details',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: pdAll20,
          child: Column(
            children: [
              switch (widget.payment) {
                PaymentType.atMoney => const AtMoneyDetail(),
                PaymentType.teleCelCash => const TeleCelDetail(),
                PaymentType.mtmMomo => const MtmMomoDetail(),
                PaymentType.mastercard => const MastercardDetail(),
              },
            ],
          ),
        ),
      ),
    );
  }
}
