import 'package:get/get.dart';

/// Base Controller for all GetX controllers
/// Provides common functionality and error handling
abstract class BaseController extends GetxController {
  // Loading state
  final _isLoading = false.obs;
  bool get isLoading => _isLoading.value;

  // Error state
  final _error = RxString('');
  String? get error => _error.value.isEmpty ? null : _error.value;

  // Success state
  final _successMessage = RxString('');
  String? get successMessage =>
      _successMessage.value.isEmpty ? null : _successMessage.value;

  // Set loading state
  void setLoading(bool value) {
    _isLoading.value = value;
  }

  // Set error
  void setError(String? error) {
    _error.value = error ?? '';
  }

  // Set success message
  void setSuccessMessage(String? message) {
    _successMessage.value = message ?? '';
  }

  // Clear error
  void clearError() {
    _error.value = '';
  }

  // Clear success message
  void clearSuccessMessage() {
    _successMessage.value = '';
  }

  // Handle API errors
  void handleError(dynamic error) {
    setLoading(false);
    if (error is Exception) {
      setError(error.toString());
    } else {
      setError('An error occurred. Please try again.');
    }
  }

  @override
  void onClose() {
    clearError();
    clearSuccessMessage();
    super.onClose();
  }
}
