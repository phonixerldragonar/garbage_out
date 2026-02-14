import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'home_repository.g.dart';

class HomeRepository {
  const HomeRepository(this.ref);

  final Ref ref;


}



@riverpod
HomeRepository homeRepository(ref) => HomeRepository(ref);
