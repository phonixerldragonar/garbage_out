import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../common_widgets/icon_loading widget.dart';


class AsyncValueWidget<T> extends StatelessWidget {
  const AsyncValueWidget({super.key, required this.value, required this.data, required this.child});
  final AsyncValue<T> value;
  final Widget Function(T) data;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return value.when(
      data: data,
      error: (e, st) => Center(child: child),
      //     Center(child:  Text(
      //   e.toString(),
      //   style: Theme.of(context).textTheme.titleLarge!.copyWith(color: Colors.red),
      // )),
      loading: () => IconLoadingWidget(),
    );
  }
}
