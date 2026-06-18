/// Outcome of an in-app hosted payment session.
enum PaymentStatus {
  /// Gateway redirected to a success/approved callback URL.
  success,

  /// Gateway redirected to a failed/declined/error callback URL.
  failed,

  /// User dismissed the WebView (back button / close) before completing,
  /// or the gateway redirected to a cancel callback URL.
  canceled,
}

/// Immutable result returned by the payment WebView to the checkout flow.
class PaymentResult {
  final PaymentStatus status;

  /// Human readable reason, shown on the failure screen when available.
  final String? reason;

  const PaymentResult({required this.status, this.reason});

  const PaymentResult.success() : this(status: PaymentStatus.success);

  const PaymentResult.failed([String? reason])
      : this(status: PaymentStatus.failed, reason: reason);

  const PaymentResult.canceled([String? reason])
      : this(status: PaymentStatus.canceled, reason: reason);

  bool get isSuccess => status == PaymentStatus.success;
}
