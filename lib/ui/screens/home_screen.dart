import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  bool isDarkMode = true;
  String selectedCategory = "All";
  String selectedLanguage = "English";

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      isDarkMode = prefs.getBool('isDarkMode') ?? true;
      selectedLanguage = prefs.getString('language') ?? "English";
    });
    print("Theme loaded: $isDarkMode");
  }

  Future<void> _toggleTheme(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      isDarkMode = value;
    });
    await prefs.setBool('isDarkMode', value);
    print("Theme saved: $value");
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      _buildHomeContent(),
      _buildFavoriteContent(),
      _buildProfileContent(),
    ];

    return Scaffold(
      backgroundColor: isDarkMode ? const Color(0xFF060E1E) : const Color(0xFFF2F2F2),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: const Color(0xFF5669FF),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favorite"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
      body: pages[_selectedIndex],
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF5669FF),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildHomeContent() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.only(top: 40, left: 20, right: 20, bottom: 15),
          decoration: const BoxDecoration(
            color: Color(0xFF5669FF),
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(25), bottomRight: Radius.circular(25)),
          ),
          child: Column(
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text("Welcome Back ✨", style: TextStyle(color: Colors.white, fontSize: 13)),
                    Text("Youssef Sobhy", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  ]),
                  Icon(Icons.notifications_none, color: Colors.white),
                ],
              ),
              const SizedBox(height: 15),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _categoryTab(Icons.grid_view, "All"),
                    _categoryTab(Icons.directions_bike, "Bike"),
                    _categoryTab(Icons.sports_basketball, "Sport"),
                    _categoryTab(Icons.cake, "Birthday"),
                    _categoryTab(Icons.book, "Booking"),
                  ],
                ),
              ),
            ],
          ),
        ),
        Expanded(child: _buildEventsList()),
      ],
    );
  }

  Widget _buildFavoriteContent() {
    return Column(
      children: [
        const SizedBox(height: 50),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: TextField(
            style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
            decoration: InputDecoration(
              hintText: "Search for Event",
              hintStyle: const TextStyle(color: Color(0xFF5669FF)),
              prefixIcon: const Icon(Icons.search, color: Color(0xFF5669FF)),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
            ),
          ),
        ),
        Expanded(child: _buildEventsList()),
      ],
    );
  }

  Widget _buildProfileContent() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          const SizedBox(height: 50),
          const CircleAvatar(radius: 60, backgroundImage: AssetImage("assets/images/profile_pic.png")),
          const SizedBox(height: 10),
          Text("Youssef Sobhy", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black)),
          const Text("youssef.sobhy@gmail.com", style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 40),

          _profileOption(
              Icons.dark_mode,
              "Dark Mode",
              trailing: Switch(
                  value: isDarkMode,
                  onChanged: (v) => _toggleTheme(v)
              )
          ),

          _profileOption(
              Icons.language,
              "Language",
              trailing: InkWell(
                onTap: () => _showLanguagePicker(),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(selectedLanguage, style: const TextStyle(color: Color(0xFF5669FF), fontWeight: FontWeight.bold)),
                    const Icon(Icons.arrow_forward_ios, size: 16, color: Color(0xFF5669FF)),
                  ],
                ),
              )
          ),
          const Spacer(),
          _profileOption(Icons.logout, "Logout", color: Colors.red),
        ],
      ),
    );
  }

  Widget _buildEventsList() {
    return ListView.builder(
      itemCount: 4,
      padding: const EdgeInsets.all(20),
      itemBuilder: (context, index) => Container(
        margin: const EdgeInsets.only(bottom: 20),
        height: 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: const DecorationImage(image: AssetImage("assets/images/sport_image.png"), fit: BoxFit.cover),
        ),
        child: Stack(
          children: [
            Positioned(top: 10, left: 10, child: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)), child: const Text("21 Jan", style: TextStyle(color: Color(0xFF5669FF), fontWeight: FontWeight.bold)))),
            const Positioned(bottom: 10, right: 10, child: Icon(Icons.favorite, color: Color(0xFF5669FF), size: 30)),
          ],
        ),
      ),
    );
  }

  void _showLanguagePicker() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        height: 200,
        child: Column(
          children: [
            const Text("Select Language", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ListTile(title: const Text("English"), onTap: () => _saveLanguage("English")),
            ListTile(title: const Text("العربية"), onTap: () => _saveLanguage("العربية")),
          ],
        ),
      ),
    );
  }

  Future<void> _saveLanguage(String lang) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      selectedLanguage = lang;
    });
    await prefs.setString('language', lang);
    Navigator.pop(context);
  }

  Widget _categoryTab(IconData icon, String label) {
    bool isSelected = selectedCategory == label;
    return GestureDetector(
      onTap: () => setState(() => selectedCategory = label),
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        decoration: BoxDecoration(color: isSelected ? Colors.white : Colors.transparent, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white)),
        child: Row(children: [Icon(icon, color: isSelected ? const Color(0xFF5669FF) : Colors.white, size: 18), const SizedBox(width: 5), Text(label, style: TextStyle(color: isSelected ? const Color(0xFF5669FF) : Colors.white))]),
      ),
    );
  }

  Widget _profileOption(IconData icon, String title, {Widget? trailing, Color? color}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(border: Border.all(color: const Color(0xFF5669FF).withOpacity(0.2)), borderRadius: BorderRadius.circular(15)),
      child: ListTile(leading: Icon(icon, color: color ?? const Color(0xFF5669FF)), title: Text(title, style: TextStyle(color: color, fontWeight: FontWeight.bold)), trailing: trailing),
    );
  }
}