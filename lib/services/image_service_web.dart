// image_service_web.dart
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'image_service_interface.dart';

class ImageService implements IImageService {
  // Etapa 29.2: sequência global — nome único mesmo em chamadas seguidas (uma foto por vez)
  static int _seq = 0;

  @override
  Future<List<XFile>> compressImages(
    List<XFile> images, {
    int quality = 50,
    int minWidth = 1024,
  }) async {
    final List<XFile> result = [];
    // Etapa 29.1: nome único por foto (antes, duas fotos no mesmo milissegundo tinham o
    // mesmo nome e uma sobrescrevia a outra no Storage).
    final lote = DateTime.now().millisecondsSinceEpoch;

    for (final xfile in images) {
      try {
        final bytes = await xfile.readAsBytes();
        final image = img.decodeImage(bytes);
        if (image == null) {
          result.add(xfile);
          continue;
        }

        // Etapa 29.1: só reduz; foto menor que minWidth não é ampliada
        final resized = image.width > minWidth ? img.copyResize(image, width: minWidth) : image;
        final encoded = img.encodeJpg(resized, quality: quality);

        result.add(XFile.fromData(
          encoded,
          name: 'compressed_${lote}_${++_seq}.jpg',
          mimeType: 'image/jpeg',
        ));
      } catch (e) {
        result.add(xfile); // fallback: original
      }
    }

    return result;
  }
}