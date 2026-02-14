import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garbage_out/src/common_widgets/horizontal_bar.dart';
import 'package:garbage_out/src/constant/color_constant.dart';
import 'package:garbage_out/src/constant/gap_constant.dart';
import 'package:garbage_out/src/constant/padding_constant.dart';
import 'package:garbage_out/src/routing/route_names.dart';
import 'package:go_router/go_router.dart';

class SupportPage extends ConsumerStatefulWidget {
  const SupportPage({super.key});

  @override
  ConsumerState createState() => _SupportPageState();
}

class _SupportPageState extends ConsumerState<SupportPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () => context.goNamed(RouteNames.home.name), icon: Icon(Icons.arrow_back_ios)),
        title: Row(
          children: [
            Image.asset('assets/images/person-support.png'),
            gpw10,
            Text('Customer Support')
          ],
        ),
      ),
      body: SafeArea(child: SingleChildScrollView(padding: pdAll20, child: Column(
        children: [
          SupportContainer(),
        ],
      ),)),
    );
  }
}


class SupportContainer extends StatelessWidget {
  const SupportContainer({super.key, this.supportNumber = '+233 20 456 5682', this.supportEmail = 'samuelali1200gmail.com'});

  final String supportNumber;
  final String supportEmail;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: pdAll10,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: lightGreen
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.grey,
                child: Icon(Icons.phone, color: grayGreen,),
              ),
              gpw20,
              Text(supportNumber, style: TextStyle(color: darkGreen),)
            ],
          ),
          Row(
            children: [
              Expanded(child: HorizontalBar(barMargin: EdgeInsets.symmetric(vertical: 10),))
            ],
          ),
          Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.grey,
                child: Icon(Icons.email_outlined, color: grayGreen,),
              ),
              gpw20,
              Text(supportEmail, style: TextStyle(color: darkGreen),)
            ],
          ),
        ],
      ),
    );
  }
}
