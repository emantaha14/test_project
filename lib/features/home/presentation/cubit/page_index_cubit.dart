import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';


class PageIndexCubit extends Cubit<int> {
  PageIndexCubit() : super(0);

  void setPage(int index) => emit(index);

  void firstPage() => emit(0);

  void secondPage() => emit(1);

  void thirdPage() => emit(2);
}
