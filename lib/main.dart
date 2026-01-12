import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/models.dart';
import 'providers/data_provider.dart';
import 'providers/settings_provider.dart';
import 'screens/home_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/cpr_guide_screen.dart';
import 'screens/choking_guide_screen.dart';
import 'screens/choking_selection_screen.dart';
import 'screens/bleeding_guide_screen.dart';
import 'screens/bleeding_selection_screen.dart';
import 'screens/seizure_guide_screen.dart';
import 'screens/amputation_check_screen.dart';
import 'screens/settings_screen.dart';
import 'utils/constants.dart';
import 'utils/theme.dart';

void main() {
  runApp(const SOSGuideApp());
}

class SOSGuideApp extends StatelessWidget {
  const SOSGuideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DataProvider()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
      ],
      child: MaterialApp(
        title: AppStrings.appName,
        debugShowCheckedModeBanner: false,
        theme: createAppTheme(),
        initialRoute: '/',
        onGenerateRoute: _generateRoute,
      ),
    );
  }

  Route<dynamic>? _generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case '/guide':
        final situation = settings.arguments as Situation;
        return MaterialPageRoute(
          builder: (_) => GuideScreen(situation: situation),
        );
      case '/cpr_guide':
        return MaterialPageRoute(
          builder: (_) => const CprGuideScreen(),
          settings: settings, // arguments 전달을 위해 settings 추가
        );
      case '/choking_guide':
        final args =
            settings.arguments as Map<String, dynamic>? ?? {'isInfant': false};
        return MaterialPageRoute(
          builder: (_) =>
              ChokingGuideScreen(isInfantMode: args['isInfant'] as bool),
        );
      case '/choking_selection':
        return MaterialPageRoute(
          builder: (_) => const ChokingSelectionScreen(),
        );
      case '/bleeding_selection':
        return MaterialPageRoute(
          builder: (_) => const BleedingSelectionScreen(),
        );
      case '/bleeding_guide':
        final args = settings.arguments as Map<String, dynamic>?;
        final mode = args?['mode'] as BleedingMode? ?? BleedingMode.general;
        return MaterialPageRoute(
          builder: (_) => BleedingGuideScreen(initialMode: mode),
        );
      case '/setting':
      // Legacy or typo fix if needed, but 'settings' is better.
      // Keeping consistent with existing
      case '/settings':
        return MaterialPageRoute(builder: (_) => const SettingsScreen());
      case '/seizure_guide':
        return MaterialPageRoute(builder: (_) => const SeizureGuideScreen());
      case '/amputation_check':
        return MaterialPageRoute(builder: (_) => const AmputationCheckScreen());
      default:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
    }
  }
}
