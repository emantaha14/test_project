import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
part 'index_state.dart';

class IndexCubit extends Cubit<int> {
  IndexCubit() : super(0);

  void indexEqualsOne() => emit(1);

  void indexEqualsZero()=> emit(0);
}
