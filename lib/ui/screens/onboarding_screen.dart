import 'package:eventlyapp/ui/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/settings_provider.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int currentIndex = 0;



  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<SettingsProvider>(context);
    var locale = AppLocalizations.of(context)!; //
    final List<Map<String, String>> onboardingData = [
      {"img": "group.png", "title": locale.title1, "desc": locale.desc1},
      {"img": "illusration.png", "title": locale.title2, "desc": locale.desc2},
      {"img": "illustration2.png", "title": locale.title3, "desc": locale.desc3},
      {"img": "illustraion3.png", "title": locale.title4, "desc": locale.desc4},
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Image.asset("assets/images/evently_logo.png", height: 35),
        centerTitle: true,
        actions: [
          if (currentIndex < 3)
            TextButton(
              onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LoginScreen())),
              child:const Text("Skip" , style: TextStyle(color: Color(0xFF5669FF), fontSize: 16, fontWeight: FontWeight.bold)),
            ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              onPageChanged: (index) => setState(() => currentIndex = index),
              itemCount: onboardingData.length,
              itemBuilder: (context, i) {
                return SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      Image.asset("assets/images/${onboardingData[i]['img']}", height: 300),
                      const SizedBox(height: 20),
                      Text(onboardingData[i]['title']!, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF5669FF))),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                        child: Text(onboardingData[i]['desc']!, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, color: Colors.grey)),
                      ),
                      if (i == 0) ...[
                        buildLanguageRow(provider),
                        buildThemeRow(provider),
                      ],
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: ElevatedButton(
              onPressed: () {
                if (currentIndex == 3) {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LoginScreen()));
                } else {
                  _controller.nextPage(duration: const Duration(milliseconds: 500), curve: Curves.ease);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5669FF),
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
              child: Text(currentIndex == 0 ? "Let's Start" : "Next", style: const TextStyle(color: Colors.white, fontSize: 18)),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildLanguageRow(SettingsProvider provider) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text("Language", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF5669FF))),
          Row(
            children: [
              _buildLangBtn("English", "en", provider),
              const SizedBox(width: 10),
              _buildLangBtn("Arabic", "ar", provider),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLangBtn(String label, String code, SettingsProvider provider) {
    bool isSelected = provider.appLanguage == code;
    return InkWell(
      onTap: () => provider.changeLanguage(code),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF5669FF) : Colors.transparent,
          border: Border.all(color: const Color(0xFF5669FF)),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(label, style: TextStyle(color: isSelected ? Colors.white : const Color(0xFF5669FF))),
      ),
    );
  }

  Widget buildThemeRow(SettingsProvider provider) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text("Theme", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF5669FF))),
          Row(
            children: [
              IconButton(
                icon: Icon(provider.appTheme == ThemeMode.light ? Icons.wb_sunny : Icons.wb_sunny_outlined),
                color: const Color(0xFF5669FF),
                onPressed: () => provider.changeTheme(ThemeMode.light),
              ),
              IconButton(
                icon: Icon(provider.appTheme == ThemeMode.dark ? Icons.nightlight_round : Icons.nightlight_round_outlined),
                color: const Color(0xFF5669FF),
                onPressed: () => provider.changeTheme(ThemeMode.dark),
              ),
            ],
          ),
        ],
      ),
    );
  }
}