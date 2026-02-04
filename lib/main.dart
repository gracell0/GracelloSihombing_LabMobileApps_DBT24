import 'package:flutter/material.dart';

void main() {
  runApp(const StemPrasmulApp());
}

class StemPrasmulApp extends StatelessWidget {
  const StemPrasmulApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'STEM Prasmul',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFB91C2E)),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void showBottomMenu() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF3A3A3A),
      isScrollControlled: false,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      builder: (BuildContext context) {
        return Container(
          decoration: const BoxDecoration(color: Color(0xFF3A3A3A)),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildMenuItem('PROGRAMS'),
                _buildMenuItem('ADMISSION'),
                _buildMenuItem('PEOPLE'),
                _buildMenuItem('LABORATORY'),
                _buildMenuItem('CAMPUS LIFE'),
                _buildMenuItem('OFFICE & SERVICES'),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildMenuItem(String title) {
    return InkWell(
      onTap: () {
        Navigator.pop(context);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('$title clicked')));
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 18),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: Color(0xFF4A4A4A), width: 1),
          ),
        ),
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            letterSpacing: 0.8,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(50),
        child: AppBar(
          backgroundColor: const Color(0xFFB91C2E),
          elevation: 2,
          title: Image.network(
            'https://lms.prasetiyamulya.ac.id/pluginfile.php/1/theme_moove/logo/1770083072/logo_upm_biru.png',
            height: 35,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(
                Icons.school,
                size: 30,
                color: Colors.white,
              );
            },
          ),
          actions: [
            IconButton(
              icon: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 28,
                    height: 2.5,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Container(
                    width: 28,
                    height: 2.5,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Container(
                    width: 28,
                    height: 2.5,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ],
              ),
              onPressed: showBottomMenu,
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Logo Section
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 20),
              child: Center(
                child: Image.network(
                  'https://lms.prasetiyamulya.ac.id/pluginfile.php/1/theme_moove/logo/1770083072/logo_upm_biru.png',
                  width: MediaQuery.of(context).size.width * 0.9,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.school,
                      size: 100,
                      color: Color(0xFF1A1A5E),
                    );
                  },
                ),
              ),
            ),

            // Content Wrapper
            Padding(
              padding: const EdgeInsets.all(30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Vision Section
                  const Text(
                    'VISION',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    'A globally recognized School for STEMpreneur Education and Research',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF666666),
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 50),

                  // Mission Section
                  const Text(
                    'MISSION',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    'Provide quality STEM education and research for nurturing the holistic citizen graduates through:',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF666666),
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Padding(
                    padding: EdgeInsets.only(left: 18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '1. ',
                              style: TextStyle(
                                fontSize: 13,
                                color: Color(0xFF666666),
                                height: 1.6,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                'Collaborative learning by enterprising involving interdisciplinary catalytic projects',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFF666666),
                                  height: 1.6,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '2. ',
                              style: TextStyle(
                                fontSize: 13,
                                color: Color(0xFF666666),
                                height: 1.6,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                'Innovative and impactful research to the society',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFF666666),
                                  height: 1.6,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 50),
                ],
              ),
            ),

            // Contact Section - will stick at bottom when scrolled
            Container(
              width: double.infinity,
              color: const Color(0xFF1A1A1A),
              padding: const EdgeInsets.fromLTRB(30, 30, 30, 35),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'BSD City Kavling Edutown I.1',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _buildContactText('Jl. BSD Raya Utama, BSD City 15339'),
                  _buildContactText('Kabupaten Tangerang, Indonesia'),
                  const SizedBox(height: 5),
                  _buildContactText('Tel. (021) 304-50-500'),
                  _buildContactText('Hp. (+62) 81511662005'),
                  const SizedBox(height: 5),
                  _buildContactText('info@prasetiyamulya.ac.id'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactText(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 3),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFFDDDDDD),
          fontSize: 12.5,
          height: 1.6,
        ),
      ),
    );
  }
}