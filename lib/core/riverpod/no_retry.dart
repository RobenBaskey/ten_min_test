/// Riverpod 3 retries failing providers by default. Screens that show their
/// own error state with a Retry button opt out with `retry: noRetry`, so the
/// error is shown at once instead of hidden behind silent retries.
Duration? noRetry(int retryCount, Object error) => null;
