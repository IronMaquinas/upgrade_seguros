// image_service_mobile.dart
// ignore_for_file: unused_import

import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image/image.dart' as img;
import 'image_service_interface.dart';

class ImageService implements IImageService {
  @override
  Future<List<XFile>> compressImages(
    List<XFile> images, {
    int quality = 50,
    int minWidth = 1024, // ✅ Adicionado
  }) async {
    final List<XFile> result = [];
    // Etapa 29.1: nome único por foto (antes, duas fotos no mesmo milissegundo tinham o
    // mesmo nome e uma sobrescrevia a outra no Storage).
    final lote = DateTime.now().millisecondsSinceEpoch;
    var i = 0;

    for (final xfile in images) {
      i++;
      try {
        final file = File(xfile.path);
        final bytes = file.readAsBytesSync();
        final image = img.decodeImage(bytes);

        if (image == null) {
          result.add(xfile); // Etapa 29.1: não some com a foto que não deu para ler
          continue;
        }

        // Usa minWidth para redimensionar
        // Etapa 29.1: só reduz; foto menor que minWidth não é ampliada
        final resized = image.width > minWidth ? img.copyResize(image, width: minWidth) : image;
        final encoded = img.encodeJpg(resized, quality: quality);

        final newXFile = XFile.fromData(
          encoded,
          name: 'compressed_${lote}_$i.jpg',
          mimeType: 'image/jpeg',
        );

        result.add(newXFile);
      } catch (e) {
        result.add(xfile); // fallback
      }
    }

    return result;
  }
}