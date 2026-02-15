enum Endpints {
  character('/api/character'),
  location('/api/location'),
  episode('/api/episode');

  final String path;

  const Endpints(this.path);
}
