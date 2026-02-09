/// Loading State Enum for UI states
enum LoadingState {
  initial, // Initial state
  loading, // Loading in progress
  success, // Operation successful
  error, // Operation failed
}

/// Extension for LoadingState
extension LoadingStateExtension on LoadingState {
  bool get isLoading => this == LoadingState.loading;
  bool get isSuccess => this == LoadingState.success;
  bool get isError => this == LoadingState.error;
  bool get isInitial => this == LoadingState.initial;
}
