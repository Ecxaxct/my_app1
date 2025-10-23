class Mensaje {
  final String texto;
  final DateTime fecha;
  final bool esMio;
  final String? fileUrl;
  final String? fileName;
  final String? fileMime;

  Mensaje({
    required this.texto,
    required this.fecha,
    required this.esMio,
    this.fileUrl,
    this.fileName,
    this.fileMime,
  });
}