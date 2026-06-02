enum APIPath { getAllEnglishWords }

extension APIPathExtension on APIPath {
  String? get value {
    switch (this) {
      case APIPath.getAllEnglishWords:
        return 'getAllEnglishWords';
    }
  }
}
