import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'models/resource.dart';
import 'data/repository.dart';

void main() {
  runApp(const VirginiaHendersonApp());
}

class VirginiaHendersonApp extends StatelessWidget {
  const VirginiaHendersonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Teori Virginia Henderson',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const MainScreen(),
      },
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const TheoryScreen(),
    const ResourcesScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 600;

    if (isWide) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              extended: MediaQuery.of(context).size.width > 800,
              selectedIndex: _selectedIndex,
              onDestinationSelected: (int index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
              destinations: const [
                NavigationRailDestination(
                  icon: Icon(Icons.psychology_outlined),
                  selectedIcon: Icon(Icons.psychology),
                  label: Text('Teori 14 Kebutuhan'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.library_books_outlined),
                  selectedIcon: Icon(Icons.library_books),
                  label: Text('Jurnal & E-Book'),
                ),
              ],
            ),
            const VerticalDivider(thickness: 1, width: 1),
            Expanded(child: _pages[_selectedIndex]),
          ],
        ),
      );
    }

    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.psychology),
            label: 'Teori',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.library_books),
            label: 'Sumber Referensi',
          ),
        ],
      ),
    );
  }
}

class TheoryScreen extends StatelessWidget {
  const TheoryScreen({super.key});

  final List<String> needs = const [
    '1. Bernapas secara normal',
    '2. Makan dan minum yang cukup',
    '3. Eliminasi limbah tubuh',
    '4. Bergerak dan mempertahankan postur yang diinginkan',
    '5. Tidur dan istirahat',
    '6. Memilih pakaian yang sesuai; berpakaian dan melepas pakaian',
    '7. Mempertahankan suhu tubuh dalam kisaran normal',
    '8. Menjaga kebersihan tubuh dan melindungi kulit',
    '9. Menghindari bahaya lingkungan dan menghindari melukai orang lain',
    '10. Berkomunikasi dengan orang lain dalam mengekspresikan emosi, kebutuhan, ketakutan, atau pendapat',
    '11. Beribadah sesuai dengan keyakinan',
    '12. Bekerja dengan cara yang memberikan rasa pencapaian',
    '13. Bermain atau berpartisipasi dalam berbagai bentuk rekreasi',
    '14. Belajar, menemukan, atau memuaskan rasa ingin tahu yang mengarah pada perkembangan dan kesehatan yang normal'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Teori Virginia Henderson'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            int crossAxisCount = constraints.maxWidth > 800 ? 3 : (constraints.maxWidth > 500 ? 2 : 1);
            
            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Card(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      child: const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '14 Kebutuhan Dasar Manusia',
                              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Teori keperawatan Virginia Henderson berfokus pada pentingnya meningkatkan kemandirian pasien agar proses penyembuhan menjadi lebih cepat. Berikut adalah 14 kebutuhan dasar manusia menurut teorinya.',
                              style: TextStyle(fontSize: 16),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  sliver: SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      mainAxisSpacing: 12.0,
                      crossAxisSpacing: 12.0,
                      childAspectRatio: 3.5,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        return Card(
                          elevation: 2,
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                CircleAvatar(
                                  backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
                                  child: Text('${index + 1}'),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    needs[index].substring(needs[index].indexOf(' ') + 1),
                                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      childCount: needs.length,
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 32)),
              ],
            );
          },
        ),
      ),
    );
  }
}

class ResourcesScreen extends StatelessWidget {
  const ResourcesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Sumber Referensi'),
          centerTitle: true,
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.article), text: 'Jurnal'),
              Tab(icon: Icon(Icons.book), text: 'E-Book'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ResourceList(resources: DataRepository.getJournals()),
            ResourceList(resources: DataRepository.getEbooks()),
          ],
        ),
      ),
    );
  }
}

class ResourceList extends StatelessWidget {
  final List<Resource> resources;

  const ResourceList({super.key, required this.resources});

  Future<void> _launchUrl(String urlString, BuildContext context) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Tidak dapat membuka tautan')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: resources.length,
      itemBuilder: (context, index) {
        final resource = resources[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 16.0),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      resource.type == ResourceType.journal ? Icons.article : Icons.book,
                      color: Theme.of(context).colorScheme.primary,
                      size: 32,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            resource.title,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${resource.author} (${resource.year})',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[700],
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  resource.description,
                  style: const TextStyle(fontSize: 14),
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerRight,
                  child: FilledButton.icon(
                    onPressed: () => _launchUrl(resource.link, context),
                    icon: const Icon(Icons.open_in_new, size: 18),
                    label: const Text('Buka Tautan'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
