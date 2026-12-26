import 'package:islami_app/core/assets_manager.dart';
import 'package:islami_app/core/colors_manager.dart';
import 'package:islami_app/feature/home/hadith_tab/hadith_tab.dart';
import 'package:islami_app/feature/home/quran_tab/quran_tab.dart';
import 'package:islami_app/feature/home/radio_tab/provider/radio_provider.dart';
import 'package:islami_app/feature/home/radio_tab/radio_tab.dart';
import 'package:islami_app/feature/home/sebha_tab/sebha_tab.dart';
import 'package:islami_app/feature/home/time_tab/time_tab.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Widget> theTabs = [
    QuranTab(),
    HadithTab(),
    SebhaTab(),

    ChangeNotifierProvider(create: (_) => RadioProvider(), child: RadioTab()),
    TimeTab(),
  ];

  int theCurrentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.black,
      bottomNavigationBar: _bottomNavigationBar(),
      body: theTabs[theCurrentIndex],
    );
  }

  BottomNavigationBar _bottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: theCurrentIndex,
      backgroundColor: ColorsManager.gold,
      selectedIconTheme: IconThemeData(color: ColorsManager.white),
      type: BottomNavigationBarType.fixed,
      showSelectedLabels: true,
      selectedItemColor: ColorsManager.white,
      showUnselectedLabels: false,

      selectedLabelStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
      items: [
        BottomNavigationBarItem(
          icon: Image.asset(IconsManager.quranIcon),
          label: "Quran",
        ),
        BottomNavigationBarItem(
          icon: Image.asset(IconsManager.hadithIcon),
          label: "Hadith",
        ),
        BottomNavigationBarItem(
          icon: Image.asset(IconsManager.sebhaIcon),
          label: "Sebha",
        ),
        BottomNavigationBarItem(
          icon: Image.asset(IconsManager.radioIcon),
          label: "Radio",
        ),
        BottomNavigationBarItem(
          icon: Image.asset(IconsManager.timeIcon),
          label: "Time",
        ),
      ],
      onTap: (index) {
        setState(() {
          theCurrentIndex = index;
        });
      },
    );
  }
}
