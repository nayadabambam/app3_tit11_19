import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'แอพคำนวณรูปทรง',
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFFF0F4F8), // สีพื้นหลังโทนเย็นสบายตา
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          primary: const Color(0xFF00897B),
          secondary: const Color(0xFF00ACC1),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF00695C),
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
      ),
      home: const MenuPage(),
    );
  }
}

// หน้าเมนู (เริ่มต้นที่หน้านี้)
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('📐 เมนูคำนวณรูปทรง', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE0F2F1), Color(0xFFF0F4F8)],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // หัวข้อหน้าเมนู (ดีไซน์ทันสมัย)
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.teal.withValues(alpha:0.2),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: const Icon(Icons.calculate_outlined, size: 70, color: Color(0xFF00796B)),
                ),
                const SizedBox(height: 20),
                Text(
                  'เครื่องมือคำนวณรูปทรง',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal.shade900,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'เลือกเมนูด้านล่างเพื่อเริ่มคำนวณ',
                  style: TextStyle(fontSize: 15, color: Colors.teal.shade600),
                ),
                const SizedBox(height: 36),

                // เมนูที่ 1: พื้นที่สามเหลี่ยม
                _buildMenuCard(
                  context,
                  title: 'พื้นที่สามเหลี่ยม',
                  subtitle: 'สูตร: ½ × ฐาน × สูง',
                  icon: Icons.change_history,
                  gradientColors: [const Color(0xFF00796B), const Color(0xFF009688)],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const Calculate1Page()),
                    );
                  },
                ),
                const SizedBox(height: 20),

                // เมนูที่ 2: ปริมาตรทรงกลม
                _buildMenuCard(
                  context,
                  title: 'ปริมาตรทรงกลม',
                  subtitle: 'สูตร: ⁴/₃ × π × r³',
                  icon: Icons.circle_outlined,
                  gradientColors: [const Color(0xFF3F51B5), const Color(0xFF5C6BC0)],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const Calculate2Page()),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ฟังก์ชันสร้างการ์ดเมนูสวยๆ พร้อมเอฟเฟกต์กด
  Widget _buildMenuCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required List<Color> gradientColors,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: gradientColors[0].withValues(alpha:0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha:0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: Colors.white, size: 32),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white.withValues(alpha:0.9),
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward_ios, color: Colors.white70, size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// หน้าคำนวณ 1 (พื้นที่สามเหลี่ยม)
class Calculate1Page extends StatefulWidget {
  const Calculate1Page({super.key});

  @override
  State<Calculate1Page> createState() => _Calculate1PageState();
}

class _Calculate1PageState extends State<Calculate1Page> {
  // พื้นที่สามเหลี่ยม = 1/2 * ฐาน * สูง
  // output      = 1/2 * input1 * input2

  //===== Logic การทำงาน =====
  final baseController = TextEditingController();
  final heightController = TextEditingController();
  double area = 0;
  double base = 0;
  double height = 0;
  bool isCalculated = false; // ตัวแปรสำหรับคุมอนิเมชั่นลูกเล่น

  void calculate() {
    base = double.tryParse(baseController.text) ?? 0;
    height = double.tryParse(heightController.text) ?? 0;

    setState(() {
      area = base * height * 0.5;
      isCalculated = true;
    });

    FocusScope.of(context).unfocus(); // ซ่อนคีย์บอร์ดเมื่อกดคำนวณ
  }

  void reset() {
    setState(() {
      baseController.clear();
      heightController.clear();
      area = 0;
      base = 0;
      height = 0;
      isCalculated = false;
    });
  }

// ====== หน้าจอ =====
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('คำนวณพื้นที่สามเหลี่ยม'),
        backgroundColor: const Color(0xFF00695C),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // สูตรคำนวณ (Badge ติดไว้บนสุด)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.teal.shade100,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.functions, size: 18, color: Colors.teal.shade900),
                  const SizedBox(width: 6),
                  Text(
                    "สูตร: ½ × ฐาน × สูง",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.teal.shade900,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // การ์ดแสดงผลลัพธ์พร้อมอนิเมชั่น (ลูกเล่น)
            AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeOutBack,
              padding: const EdgeInsets.all(24.0),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isCalculated
                      ? [const Color(0xFF00796B), const Color(0xFF004D40)]
                      : [Colors.white, Colors.white],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: isCalculated
                        ? Colors.teal.withValues(alpha:0.4)
                        : Colors.black.withValues(alpha:0.06),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    "ฐาน ${base} ม.  |  สูง ${height} ม.",
                    style: TextStyle(
                      fontSize: 15,
                      color: isCalculated ? Colors.white70 : Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 300),
                    style: TextStyle(
                      fontSize: isCalculated ? 26 : 20,
                      fontWeight: FontWeight.bold,
                      color: isCalculated ? Colors.white : Colors.teal.shade800,
                    ),
                    child: Text(
                      "พื้นที่ = ${area.toStringAsFixed(2)} ตร.ม.",
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // ช่องป้อนความยาวฐาน
            TextField(
              controller: baseController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: "ความยาวฐาน (เมตร)",
                prefixIcon: const Icon(Icons.square_foot, color: Color(0xFF00796B)),
                suffixIcon: baseController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, size: 20),
                        onPressed: () => setState(() => baseController.clear()),
                      )
                    : null,
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: Colors.teal.shade100),
                ),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 16),

            // ช่องป้อนความสูง
            TextField(
              controller: heightController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: "ความสูง (เมตร)",
                prefixIcon: const Icon(Icons.height, color: Color(0xFF00796B)),
                suffixIcon: heightController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, size: 20),
                        onPressed: () => setState(() => heightController.clear()),
                      )
                    : null,
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: Colors.teal.shade100),
                ),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 28),

            // ปุ่มคำนวณและปุ่มล้างข้อมูล
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 54,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00796B),
                        foregroundColor: Colors.white,
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: calculate,
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.calculate),
                          SizedBox(width: 8),
                          Text("คำนวณ", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  height: 54,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.teal.shade800,
                      side: BorderSide(color: Colors.teal.shade300, width: 1.5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: reset,
                    child: const Icon(Icons.refresh),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// หน้าคำนวณ 2 (ปริมาตรทรงกลม)
class Calculate2Page extends StatefulWidget {
  const Calculate2Page({super.key});

  @override
  State<Calculate2Page> createState() => _Calculate2PageState();
}

class _Calculate2PageState extends State<Calculate2Page> {
  // ปริมาตรทรงกลม = 4/3 * pi * r^3
  // output = (4/3) * 3.14 * input1 * input1 * input1

  //===== Logic การทำงาน =====
  final radiusController = TextEditingController();
  double volume = 0;
  double radius = 0;
  bool isCalculated = false; // ตัวแปรสำหรับคุมอนิเมชั่นลูกเล่น

  void calculate() {
    radius = double.tryParse(radiusController.text) ?? 0;

    setState(() {
      // สูตร 4/3 * pi * r^3
      volume = (4 / 3) * 3.14159 * radius * radius * radius;
      isCalculated = true;
    });

    FocusScope.of(context).unfocus(); // ซ่อนคีย์บอร์ดเมื่อกดคำนวณ
  }

  void reset() {
    setState(() {
      radiusController.clear();
      volume = 0;
      radius = 0;
      isCalculated = false;
    });
  }

// ====== หน้าจอ =====
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('คำนวณปริมาตรทรงกลม'),
        backgroundColor: const Color(0xFF303F9F),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // สูตรคำนวณ (Badge ติดไว้บนสุด)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.indigo.shade100,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.functions, size: 18, color: Colors.indigo.shade900),
                  const SizedBox(width: 6),
                  Text(
                    "สูตร: ⁴/₃ × π × r³",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo.shade900,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // การ์ดแสดงผลลัพธ์พร้อมอนิเมชั่น (ลูกเล่น)
            AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeOutBack,
              padding: const EdgeInsets.all(24.0),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isCalculated
                      ? [const Color(0xFF3F51B5), const Color(0xFF1A237E)]
                      : [Colors.white, Colors.white],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: isCalculated
                        ? Colors.indigo.withValues(alpha:0.4)
                        : Colors.black.withValues(alpha:0.06),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    "รัศมียาว ${radius} ม.",
                    style: TextStyle(
                      fontSize: 15,
                      color: isCalculated ? Colors.white70 : Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 300),
                    style: TextStyle(
                      fontSize: isCalculated ? 26 : 20,
                      fontWeight: FontWeight.bold,
                      color: isCalculated ? Colors.white : Colors.indigo.shade800,
                    ),
                    child: Text(
                      "ปริมาตร = ${volume.toStringAsFixed(2)} ลบ.ม.",
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // ช่องป้อนความยาวรัศมี
            TextField(
              controller: radiusController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: "ความยาวรัศมี (เมตร)",
                prefixIcon: const Icon(Icons.sports_soccer, color: Color(0xFF3F51B5)),
                suffixIcon: radiusController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, size: 20),
                        onPressed: () => setState(() => radiusController.clear()),
                      )
                    : null,
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: Colors.indigo.shade100),
                ),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 28),

            // ปุ่มคำนวณและปุ่มล้างข้อมูล
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 54,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF3F51B5),
                        foregroundColor: Colors.white,
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: calculate,
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.calculate),
                          SizedBox(width: 8),
                          Text("คำนวณ", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  height: 54,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.indigo.shade800,
                      side: BorderSide(color: Colors.indigo.shade300, width: 1.5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: reset,
                    child: const Icon(Icons.refresh),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}