mixin LoaderMixin {
  bool isLoading = false;
  void showLoading() => isLoading = true;
  void hideLoading() => isLoading = false;
}
