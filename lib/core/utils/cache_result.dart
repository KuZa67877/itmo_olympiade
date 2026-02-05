class CacheResult<T> {
  const CacheResult({required this.data, required this.fromCache});
  final T data;
  final bool fromCache;
}
