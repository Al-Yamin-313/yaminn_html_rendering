class UrlInterceptorUseCase {
  const UrlInterceptorUseCase();

  String execute(String targetUrl) {
    final normalizedUrl = targetUrl.toLowerCase();

    final isFootballContent =
        normalizedUrl.contains('football') ||
            normalizedUrl.contains('soccer');

    return isFootballContent ? '/argentina' : '/unavailable';
  }
}