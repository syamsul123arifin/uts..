import 'package:flutter/material.dart';

void main() {
  runApp(EduApp());
}

class EduApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Edukatif',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  final List<Widget> _pages = [
    HomePage(),
    MateriPage(),
    QuizPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: "Materi"),
          BottomNavigationBarItem(icon: Icon(Icons.quiz), label: "Quiz"),
        ],
      ),
    );
  }
}

//
// 🏠 HALAMAN HOME
//
class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Beranda'),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.school, color: Colors.teal, size: 80),
              SizedBox(height: 20),
              Text(
                "ahlan wasahlan bii khudurikum",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 15),
              Text(
                "Belajar jadi lebih menyenangkan dengan materi singkat dan kuis interaktif.",
                style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 30),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Pilih menu MATERI di bawah!")),
                  );
                },
                icon: Icon(Icons.menu_book, color: Colors.white),
                label: Text(
                  "Mulai Belajar",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//
// 📘 HALAMAN MATERI
//
class MateriPage extends StatelessWidget {
  final List<Map<String, String>> materiList = [
    {
      'judul': 'Pentingnya Gizi Seimbang',
      'gambar': 'https://cdn-icons-png.flaticon.com/512/2921/2921222.png',
      'deskripsi':
          'Gizi seimbang membantu tubuh tumbuh optimal, mencegah penyakit, '
              'dan menjaga energi agar dapat belajar serta beraktivitas dengan baik.',
      'detail':
          'Gizi seimbang adalah kunci kesehatan jangka panjang. '
              'Tubuh membutuhkan berbagai jenis nutrisi seperti karbohidrat, protein, lemak, vitamin, dan mineral. '
              'Jika salah satu zat gizi kurang, tubuh bisa mengalami gangguan fungsi dan rentan terhadap penyakit.'
    },
    {
      'judul': 'Manfaat Aktivitas Fisik',
      'gambar': 'https://cdn-icons-png.flaticon.com/512/706/706195.png',
      'deskripsi':
          'Aktivitas fisik teratur meningkatkan metabolisme dan memperkuat sistem imun.',
      'detail':
          'Berolahraga secara rutin minimal 30 menit sehari membantu jantung bekerja lebih efisien, '
              'meningkatkan sirkulasi darah, dan menjaga berat badan ideal. '
              'Selain itu, aktivitas fisik juga baik untuk kesehatan mental karena merangsang hormon endorfin.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Materi Pembelajaran'),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: materiList.length,
        itemBuilder: (context, index) {
          final item = materiList[index];
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailMateriPage(
                    judul: item['judul']!,
                    gambar: item['gambar']!,
                    detail: item['detail']!,
                  ),
                ),
              );
            },
            child: Card(
              margin: EdgeInsets.only(bottom: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 5,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    Image.network(item['gambar']!, height: 80),
                    SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['judul']!,
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.teal[700]),
                          ),
                          SizedBox(height: 8),
                          Text(
                            item['deskripsi']!,
                            style:
                                TextStyle(fontSize: 14, color: Colors.grey[700]),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

//
// 📄 HALAMAN DETAIL MATERI
//
class DetailMateriPage extends StatelessWidget {
  final String judul;
  final String gambar;
  final String detail;

  const DetailMateriPage({
    required this.judul,
    required this.gambar,
    required this.detail,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(judul),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(gambar, height: 180),
            ),
            SizedBox(height: 20),
            Text(
              judul,
              style: TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 15),
            Text(
              detail,
              style: TextStyle(fontSize: 16, color: Colors.grey[800]),
              textAlign: TextAlign.justify,
            ),
          ],
        ),
      ),
    );
  }
}

//
// 🧠 HALAMAN QUIZ
//
class QuizPage extends StatefulWidget {
  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int _score = 0;
  int _currentQuestion = 0;

  final List<Map<String, Object>> _questions = [
    {
      'question': 'Apa manfaat utama dari gizi seimbang?',
      'options': ['Menambah berat badan', 'Menjaga kesehatan tubuh', 'Membuat cepat lelah'],
      'answer': 'Menjaga kesehatan tubuh'
    },
    {
      'question': 'Berapa lama waktu minimal untuk olahraga setiap hari?',
      'options': ['10 menit', '30 menit', '1 jam'],
      'answer': '30 menit'
    },
    {
      'question': 'Makanan mana yang paling kaya protein?',
      'options': ['Roti', 'Ayam', 'Nasi'],
      'answer': 'Ayam'
    },
  ];

  void _answerQuestion(String selected) {
    if (selected == _questions[_currentQuestion]['answer']) {
      _score++;
    }

    setState(() {
      _currentQuestion++;
    });
  }

  void _resetQuiz() {
    setState(() {
      _score = 0;
      _currentQuestion = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Kuis Edukatif'),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _currentQuestion < _questions.length
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  LinearProgressIndicator(
                    value: (_currentQuestion + 1) / _questions.length,
                    color: Colors.teal,
                    backgroundColor: Colors.teal.shade50,
                  ),
                  SizedBox(height: 30),
                  Text(
                    _questions[_currentQuestion]['question'] as String,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),
                  ...(_questions[_currentQuestion]['options'] as List<String>).map((option) {
                    return Container(
                      margin: EdgeInsets.only(bottom: 10),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal.shade600,
                          padding: EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () => _answerQuestion(option),
                        child: Text(option,
                            style: TextStyle(fontSize: 16, color: Colors.white)),
                      ),
                    );
                  }),
                ],
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.emoji_events, color: Colors.amber, size: 100),
                  SizedBox(height: 20),
                  Text(
                    "Skor Kamu: $_score / ${_questions.length}",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                    ),
                    onPressed: _resetQuiz,
                    icon: Icon(Icons.refresh, color: Colors.white),
                    label: Text("Ulangi Kuis",
                        style: TextStyle(color: Colors.white, fontSize: 16)),
                  ),
                ],
              ),
      ),
    );
  }
}
