import 'package:garbage_out/src/features/home/domain/quick_access.dart';
import 'package:garbage_out/src/routing/route_names.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'quick_access_list.g.dart';

List<QuickAccess> quickAccessList = [
  QuickAccess(
    iconImage: 'assets/images/si_pull-request-fill.png',
    iconDescription: 'Request pickup',
    iconRoute: RouteNames.pickups.name,
  ),
  QuickAccess(
    iconImage: 'assets/images/arcticons_vtracking.png',
    iconDescription: 'Track pickup',
    iconRoute: RouteNames.myPickups.name,
  ),
  QuickAccess(
    iconImage: 'assets/images/arcticons_subscriptions.png',
    iconDescription: 'Subscription',
    iconRoute: RouteNames.bins.name,
  ),
  QuickAccess(
    iconImage: 'assets/images/simple_support.png',
    iconDescription: 'Support',
    iconRoute: RouteNames.support.name,
  ),
];

@riverpod
List<QuickAccess> quickAccessListItem(ref) => quickAccessList;
