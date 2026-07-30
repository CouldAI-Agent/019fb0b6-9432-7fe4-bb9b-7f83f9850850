import '../models/resource.dart';

class DataRepository {
  static List<Resource> get resources => [
    // Journals
    Resource(
      title: 'Penerapan Teori Keperawatan Virginia Henderson dalam Asuhan Keperawatan Pasien Stroke',
      author: 'Sari, N. & Budi, A.',
      year: '2021',
      description: 'Jurnal ini membahas bagaimana 14 komponen kebutuhan dasar manusia menurut Virginia Henderson diaplikasikan untuk pemulihan pasien pasca stroke.',
      type: ResourceType.journal,
      link: 'https://scholar.google.com/',
    ),
    Resource(
      title: 'Analisis Kebutuhan Dasar Pasien Kritis Berdasarkan Pendekatan Virginia Henderson',
      author: 'Wijaya, K. et al.',
      year: '2022',
      description: 'Studi cross-sectional di ICU yang menganalisis pemenuhan kebutuhan dasar pasien dengan pendekatan teori Henderson.',
      type: ResourceType.journal,
      link: 'https://scholar.google.com/',
    ),
    Resource(
      title: 'Efektivitas Asuhan Keperawatan Gerontik Berbasis Teori Virginia Henderson',
      author: 'Lestari, M. P.',
      year: '2020',
      description: 'Penelitian mengenai peningkatan kualitas hidup lansia dengan intervensi keperawatan menggunakan 14 kebutuhan dasar.',
      type: ResourceType.journal,
      link: 'https://scholar.google.com/',
    ),
    
    // E-Books
    Resource(
      title: 'Falsafah dan Teori Keperawatan',
      author: 'Asmadi',
      year: '2008',
      description: 'Buku komprehensif yang membahas berbagai teori keperawatan dasar, termasuk bab khusus mengenai pandangan Virginia Henderson.',
      type: ResourceType.ebook,
      link: 'https://books.google.com/',
    ),
    Resource(
      title: 'Konsep Dasar Keperawatan (Edisi Revisi)',
      author: 'Potter & Perry',
      year: '2017',
      description: 'Buku teks standar global yang mencakup sejarah dan evolusi teori keperawatan, dengan analisis mendalam tentang model Henderson.',
      type: ResourceType.ebook,
      link: 'https://books.google.com/',
    ),
    Resource(
      title: 'Nursing Theories and Nursing Practice',
      author: 'Marlaine C. Smith',
      year: '2019',
      description: 'Referensi internasional yang mengulas aplikasi praktis dari teori Henderson dalam lingkungan medis modern.',
      type: ResourceType.ebook,
      link: 'https://books.google.com/',
    ),
  ];

  static List<Resource> getJournals() {
    return resources.where((r) => r.type == ResourceType.journal).toList();
  }

  static List<Resource> getEbooks() {
    return resources.where((r) => r.type == ResourceType.ebook).toList();
  }
}
