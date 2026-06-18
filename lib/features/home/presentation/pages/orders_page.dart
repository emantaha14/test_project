import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pop_course/core/common_widgets/default_loading_widget.dart';
import 'package:pop_course/features/auth/widgets/error_text.dart';
import 'package:pop_course/features/home/presentation/cubit/my_orders/my_orders_cubit.dart';
import 'package:pop_course/features/home/widgets/account_appbar.dart';
import 'package:pop_course/features/home/widgets/empty_orders_widget.dart';
import 'package:pop_course/features/home/widgets/order_id_container.dart';
import '../../../../config/constants/strings_manager.dart';
import '../../../../config/theme/color_manager.dart';
import '../../../../core/app/di.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<MyOrdersCubit>()..getMyOrders(),
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const AccountAppbar(
                  title: AppStrings.yourOrders,
                ),
                BlocBuilder<MyOrdersCubit, MyOrdersState>(
                  builder: (context, state) {
                    if (state is MyOrdersSuccessState) {
                      if (state.myOrdersResponse.data.isEmpty) {
                        return const EmptyOrdersWidget();
                      }
                      return ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.zero,
                        itemBuilder: (context, index) {
                          return Container(
                            color: index.isEven
                                ? ColorManager.primary.withOpacity(0.04)
                                : ColorManager.white,
                            child: OrderIdContainer(
                              orderData: state.myOrdersResponse.data[index],
                            ),
                          );
                        },
                        itemCount: state.myOrdersResponse.data.length,
                      );
                    } else if (state is MyOrdersErrorState) {
                      return Center(
                        child: ErrorText(text: state.failure.error),
                      );
                    } else if (state is MyOrdersLoadingState) {
                      return const DefaultLoadingWidget();
                    }
                    return Container();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
