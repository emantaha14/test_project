import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pop_course/core/common_widgets/default_loading_widget.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/features/cart_section/presentation/cubit/cart/cart_cubit.dart';
import 'package:pop_course/features/cart_section/presentation/cubit/remove_item_from_cart/remove_item_from_cart_cubit.dart';
import 'package:pop_course/features/cart_section/presentation/widgets/cart_appbar.dart';
import 'package:pop_course/features/home/presentation/cubit/create_order/create_order_cubit.dart';
import 'package:pop_course/features/home/widgets/price_column.dart';
import 'package:pop_course/features/lesson_by_id/presentation/widgets/empty_widget.dart';
import '../../../../config/constants/assets_manager.dart';
import '../../../../config/constants/strings_manager.dart';
import '../../../../config/theme/color_manager.dart';
import '../../../../config/theme/styles_manager.dart';
import '../../../../core/app/di.dart';
import '../../../../core/common_widgets/custom_toast.dart';
import '../../../home/data/models/create_order_model.dart';
import '../../../home/widgets/course_item_container.dart';
import '../../domain/entities/payment_result.dart';
import '../cubit/cart/cart_state.dart';
import 'payment_failed_screen.dart';
import 'payment_success_screen.dart';
import 'payment_webview_page.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  /// Guards the whole create-order → pay → result flow so a single checkout
  /// can never spawn two payment WebViews / orders.
  bool _isPaymentInProgress = false;

  /// Creates the order's payment session in an in-app WebView and routes the
  /// user to the success or failure screen based on the gateway redirect.
  Future<void> _startHostedPayment(CreateOrderModel order) async {
    if (_isPaymentInProgress) return;

    final paymentUrl = order.paymentUrl?.trim() ?? '';
    if (paymentUrl.isEmpty) {
      showToast(
        'Could not start the payment. Please try again.',
        backgroundColor: ColorManager.error,
      );
      return;
    }

    _isPaymentInProgress = true;

    // Capture the order total now, before the cart is refreshed/cleared after
    // a successful payment, so it can be shown on the success screen.
    String? total;
    final cartState = context.read<CartCubit>().state;
    if (cartState is CartSuccessState) {
      total = cartState.myCartModel.data?.total;
    }

    // Push onto the root navigator so the payment flow covers the whole screen
    // (including the home shell's bottom navigation bar) while the WebView is up.
    final navigator = Navigator.of(context, rootNavigator: true);
    final result = await navigator.push<PaymentResult>(
      MaterialPageRoute(
        builder: (_) => PaymentWebViewPage(
          paymentUrl: paymentUrl,
          orderId: order.orderId,
        ),
      ),
    );

    _isPaymentInProgress = false;
    if (!mounted) return;

    // A completed payment empties the cart server-side; resync either way.
    context.read<CartCubit>().getMyCart();

    final outcome = result ?? const PaymentResult.canceled();
    if (outcome.isSuccess) {
      navigator.push(
        MaterialPageRoute(
          builder: (_) =>
              PaymentSuccessScreen(orderId: order.orderId, total: total),
        ),
      );
    } else {
      navigator.push(
        MaterialPageRoute(
          builder: (_) => PaymentFailedScreen(reason: outcome.reason),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => sl<RemoveItemFromCartCubit>(),
        ),
        BlocProvider(
          create: (context) => sl<CreateOrderCubit>(),
        ),
      ],
      child: Scaffold(
        body: SafeArea(
          child: BlocBuilder<CartCubit, CartState>(
            builder: (context, state) {
              if (state is CartLoadingState) {
                return const DefaultLoadingWidget();
              }
              if (state is CartSuccessState) {
                final items = state.myCartModel.data?.items;
                return items?.isEmpty ?? false
                    ? const Column(
                        children: [
                          CartAppbar(),
                          Expanded(child: EmptyWidget(text: 'Cart is Empty'))
                        ],
                      )
                    : SingleChildScrollView(
                        child: Column(
                          children: [
                            const CartAppbar(),
                            DefaultSizedBox.vertical(13.h),
                            ListView.builder(
                              itemCount: items?.length,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                return Column(
                                  children: [
                                    BlocListener<RemoveItemFromCartCubit,
                                        RemoveItemFromCartState>(
                                      listener: (context, removeState) {
                                        if (removeState
                                            is RemoveItemFromCartSuccessState) {
                                          showToast(
                                              "Item removed from cart successfully");
                                          context.read<CartCubit>().getMyCart();
                                        } else if (removeState
                                            is RemoveItemFromCartErrorState) {
                                          showToast(removeState.failure.error,
                                              backgroundColor:
                                                  ColorManager.error);
                                        } else if (removeState
                                            is RemoveItemFromCartLoadingState) {
                                          showToast("Loading...",
                                              backgroundColor:
                                                  ColorManager.primary);
                                        }
                                      },
                                      child: CourseItemContainer(
                                        onTap: () {
                                          context
                                              .read<RemoveItemFromCartCubit>()
                                              .removeItemFromCart(
                                                itemId: items?[index].cartItemId??"",
                                              );
                                        },
                                        item: items![index],
                                      ),
                                    ),
                                    if (index != items.length - 1)
                                      Divider(
                                        thickness: 1,
                                        color: Colors.black.withOpacity(0.24),
                                        height: 0,
                                      ),
                                  ],
                                );
                              },
                            ),
                            DefaultSizedBox.vertical(22.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(ImageAssets.bagIcon),
                                DefaultSizedBox.horizontal(11.2.w),
                                Text(
                                  AppStrings.checkout,
                                  style: getMediumStyle(
                                    color: ColorManager.primary,
                                    fontSize: 25.77.sp,
                                  ),
                                )
                              ],
                            ),
                            DefaultSizedBox.vertical(42.h),
                            const PriceColumn(),
                            DefaultSizedBox.vertical(36.h),
                            SizedBox(
                              width: 374.w,
                              height: 65.h,
                              child: BlocBuilder<CreateOrderCubit,
                                  CreateOrderState>(
                                builder: (context, state) {
                                  return ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      disabledBackgroundColor:
                                          ColorManager.primary.withOpacity(0.5),
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(10.r),
                                      ),
                                      backgroundColor: ColorManager.primary,
                                    ),
                                    onPressed: (state
                                                is CreateOrderLoadingState ||
                                            _isPaymentInProgress)
                                        ? null
                                        : () {
                                            context
                                                .read<CreateOrderCubit>()
                                                .createNewOrder();
                                          },
                                    child: state is CreateOrderLoadingState
                                        ? SizedBox(
                                            width: 24.w,
                                            height: 24.w,
                                            child:
                                                const CircularProgressIndicator(
                                              color: Colors.white,
                                              strokeWidth: 3,
                                            ),
                                          )
                                        : Text(
                                            AppStrings.proceed,
                                            style: getSemiBoldStyle(
                                              color: ColorManager.white,
                                              fontSize: 19.sp,
                                            ),
                                          ),
                                  );
                                },
                              ),
                            ),
                            DefaultSizedBox.vertical(15.h),
                            BlocConsumer<CreateOrderCubit, CreateOrderState>(
                              builder: (context, state) {
                                return Container();
                              },
                              listener: (context, state) {
                                if (state is CreateOrderSuccessState) {
                                  _startHostedPayment(state.createOrderModel);
                                } else if (state is CreateOrderErrorState) {
                                  showToast(state.failure.error,
                                      backgroundColor: ColorManager.error);
                                }
                              },
                            ),
                            DefaultSizedBox.vertical(48.h),
                          ],
                        ),
                      );
              } else if (state is CartErrorState) {
                return Center(
                  child: Text(
                    state.failure.error,
                    style: getMediumStyle(
                      color: ColorManager.error,
                      fontSize: 18.sp,
                    ),
                  ),
                );
              }
              return Container();
            },
          ),
        ),
      ),
    );
  }
}
