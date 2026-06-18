import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../../config/theme/color_manager.dart';
import '../../../../config/theme/styles_manager.dart';
import '../../../../core/common_widgets/default_sized_box.dart';
import '../../domain/entities/payment_result.dart';

/// Hosted payment experience rendered inside an in-app WebView.
///
/// Loads the gateway [paymentUrl], lets the user enter Visa/Mastercard
/// details, and watches every navigation for the gateway's success / failure
/// / cancel callback URLs. As soon as a terminal URL is detected the page pops
/// itself returning a [PaymentResult] to the checkout flow.
class PaymentWebViewPage extends StatefulWidget {
  final String paymentUrl;
  final String orderId;

  const PaymentWebViewPage({
    super.key,
    required this.paymentUrl,
    required this.orderId,
  });

  @override
  State<PaymentWebViewPage> createState() => _PaymentWebViewPageState();
}

class _PaymentWebViewPageState extends State<PaymentWebViewPage> {
  late final WebViewController _controller;

  /// Whether the WebView is still loading the current page.
  bool _isLoading = true;

  /// Load progress (0-100) used by the linear indicator.
  int _progress = 0;

  /// True once a fatal navigation error occurred (invalid URL / no network).
  bool _hasError = false;
  String _errorMessage = '';

  /// Guards against emitting more than one terminal result (a single payment
  /// can redirect through several success URLs in a row).
  bool _completed = false;

  @override
  void initState() {
    super.initState();
    _initController();
  }

  void _initController() {
    final uri = Uri.tryParse(widget.paymentUrl);
    if (uri == null || !uri.hasScheme) {
      // Invalid payment URL — fail fast instead of opening a blank WebView.
      _hasError = true;
      _errorMessage = 'Invalid payment link received. Please try again.';
      _isLoading = false;
      return;
    }

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.white)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (progress) {
            if (!mounted) return;
            setState(() => _progress = progress);
          },
          onPageStarted: (url) {
            if (!mounted) return;
            // Catch redirects that complete without a full navigation request.
            if (_maybeFinish(url)) return;
            setState(() {
              _isLoading = true;
              _hasError = false;
            });
          },
          onPageFinished: (url) {
            if (!mounted) return;
            if (_maybeFinish(url)) return;
            setState(() => _isLoading = false);
          },
          onUrlChange: (change) {
            final url = change.url;
            if (url != null) _maybeFinish(url);
          },
          onNavigationRequest: (request) {
            if (_maybeFinish(request.url)) {
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
          onWebResourceError: (error) {
            // Sub-resource failures (images, trackers) must not abort payment;
            // only surface errors for the main document.
            if (error.isForMainFrame == false) return;
            if (!mounted || _completed) return;
            setState(() {
              _isLoading = false;
              _hasError = true;
              _errorMessage = _friendlyError(error);
            });
          },
        ),
      )
      ..loadRequest(uri);
  }

  /// Inspects [url] for the gateway's terminal callback keywords and, when a
  /// match is found, pops the page with the corresponding [PaymentResult].
  /// Returns true when the payment flow has concluded.
  bool _maybeFinish(String url) {
    final result = _detectResult(url);
    if (result == null) return false;
    _finish(result);
    return true;
  }

  PaymentResult? _detectResult(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null) return null;

    // Match on the URL path (with query/fragment as a fallback) as the gateway
    // redirects to .../success, .../failed, .../cancel, .../declined, etc.
    final haystack =
        '${uri.path} ${uri.query} ${uri.fragment}'.toLowerCase();

    if (_containsAny(haystack, const ['cancel'])) {
      return const PaymentResult.canceled('You canceled the payment.');
    }
    if (_containsAny(
        haystack, const ['success', 'approved', 'completed', 'paid'])) {
      return const PaymentResult.success();
    }
    if (_containsAny(
        haystack, const ['fail', 'declin', 'reject', 'error', 'unsuccess'])) {
      return const PaymentResult.failed(
          'Your payment was declined or could not be completed.');
    }
    return null;
  }

  bool _containsAny(String value, List<String> keywords) =>
      keywords.any(value.contains);

  String _friendlyError(WebResourceError error) {
    switch (error.errorType) {
      case WebResourceErrorType.hostLookup:
      case WebResourceErrorType.connect:
      case WebResourceErrorType.timeout:
      case WebResourceErrorType.io:
        return 'Network error. Please check your connection and try again.';
      default:
        return 'Unable to load the payment page. Please try again.';
    }
  }

  void _finish(PaymentResult result) {
    if (_completed || !mounted) return;
    _completed = true;
    Navigator.of(context).pop(result);
  }

  void _retry() {
    setState(() {
      _hasError = false;
      _isLoading = true;
      _progress = 0;
    });
    _controller.reload();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        // Hardware/AppBar back while payment is in progress = cancellation.
        _finish(const PaymentResult.canceled('You canceled the payment.'));
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: ColorManager.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.close),
            onPressed: () =>
                _finish(const PaymentResult.canceled('You canceled the payment.')),
          ),
          title: Text(
            'Secure Payment',
            style: getSemiBoldStyle(color: Colors.white, fontSize: 18.sp),
          ),
          bottom: (_isLoading && !_hasError)
              ? PreferredSize(
                  preferredSize: Size.fromHeight(3.h),
                  child: LinearProgressIndicator(
                    value: _progress == 0 ? null : _progress / 100,
                    minHeight: 3.h,
                    backgroundColor: Colors.white.withOpacity(0.25),
                    valueColor:
                        AlwaysStoppedAnimation<Color>(ColorManager.lightGreen),
                  ),
                )
              : null,
        ),
        body: SafeArea(
          top: false,
          child: _hasError ? _buildError() : _buildWebView(),
        ),
      ),
    );
  }

  Widget _buildWebView() {
    return Stack(
      children: [
        WebViewWidget(controller: _controller),
        if (_isLoading)
          Container(
            color: Colors.white,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(color: ColorManager.primary),
                  DefaultSizedBox.vertical(16.h),
                  Text(
                    'Loading secure payment…',
                    style: getMediumStyle(
                        color: ColorManager.black54, fontSize: 15.sp),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildError() {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.wifi_off_rounded,
                size: 64.r, color: ColorManager.error),
            DefaultSizedBox.vertical(20.h),
            Text(
              _errorMessage,
              textAlign: TextAlign.center,
              style:
                  getMediumStyle(color: ColorManager.black, fontSize: 17.sp),
            ),
            DefaultSizedBox.vertical(28.h),
            SizedBox(
              width: double.infinity,
              height: 56.h,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorManager.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
                onPressed: _retry,
                child: Text(
                  'Try Again',
                  style: getSemiBoldStyle(color: Colors.white, fontSize: 18.sp),
                ),
              ),
            ),
            DefaultSizedBox.vertical(12.h),
            TextButton(
              onPressed: () => _finish(
                  const PaymentResult.canceled('You canceled the payment.')),
              child: Text(
                'Cancel',
                style:
                    getMediumStyle(color: ColorManager.error, fontSize: 16.sp),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
