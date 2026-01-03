import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/welcome_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/working_video_player.dart';
import 'data/content_data.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const VPlayApp());
}

// Netflix Color Theme
class NetflixColors {
  static const Color netflixRed = Color(0xFFE50914);
  static const Color netflixBlack = Color(0xFF141414);
  static const Color netflixDarkGray = Color(0xFF2D2D2D);
  static const Color netflixWhite = Colors.white;
}

class VPlayApp extends StatelessWidget {
  const VPlayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'VPlay - Safe Streaming',
      // 🎨 NETFLIX THEME
      theme: ThemeData.dark().copyWith(
        primaryColor: NetflixColors.netflixRed,
        scaffoldBackgroundColor: NetflixColors.netflixBlack,
        appBarTheme: const AppBarTheme(
          backgroundColor: NetflixColors.netflixBlack,
          foregroundColor: NetflixColors.netflixWhite,
          elevation: 0,
          centerTitle: false,
        ),
        // FIXED: Remove cardTheme entirely or use CardThemeData
        textTheme: const TextTheme(
          displayLarge: TextStyle(color: NetflixColors.netflixWhite, fontSize: 28, fontWeight: FontWeight.bold),
          displayMedium: TextStyle(color: NetflixColors.netflixWhite, fontSize: 24, fontWeight: FontWeight.w600),
          displaySmall: TextStyle(color: NetflixColors.netflixWhite, fontSize: 20),
          bodyLarge: TextStyle(color: NetflixColors.netflixWhite, fontSize: 16),
          bodyMedium: TextStyle(color: Colors.white70, fontSize: 14),
          bodySmall: TextStyle(color: Colors.grey, fontSize: 12),
        ),
        iconTheme: const IconThemeData(color: NetflixColors.netflixWhite),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: NetflixColors.netflixRed,
            foregroundColor: NetflixColors.netflixWhite,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
        // FIXED: Updated ColorScheme to remove deprecated 'background'
        colorScheme: const ColorScheme.dark(
          primary: NetflixColors.netflixRed,
          secondary: NetflixColors.netflixRed,
          surface: NetflixColors.netflixDarkGray,
          onSurface: NetflixColors.netflixWhite,
          // Remove 'background' as it's deprecated
        ),
      ),
      home: const AppNavigator(),
    );
  }
}

class AppNavigator extends StatefulWidget {
  const AppNavigator({super.key});

  @override
  State<AppNavigator> createState() => _AppNavigatorState();
}

class _AppNavigatorState extends State<AppNavigator> {
  String currentScreen = 'splash';
  String userName = 'Alex';
  VideoContent? selectedVideo;

  void switchScreen(String screen) {
    setState(() {
      currentScreen = screen;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget screen;

    switch (currentScreen) {
      case 'splash':
        screen = SplashScreen(onComplete: () => switchScreen('onboarding'));
        break;

      case 'onboarding':
        screen = OnboardingScreen(onComplete: () => switchScreen('welcome'));
        break;

      case 'welcome':
        screen = WelcomeScreen(
          onSignUp: () => switchScreen('signup'),
          onLogin: () => switchScreen('login'),
        );
        break;

      case 'signup':
        screen = SignUpScreen(
          onComplete: () => switchScreen('home'),
          onBack: () => switchScreen('welcome'),
        );
        break;

      case 'login':
        screen = LoginScreen(
          onLogin: () => switchScreen('home'),
          onForgotPassword: () => switchScreen('forgot_password'),
          onBack: () => switchScreen('welcome'),
        );
        break;

      case 'home':
        screen = HomeScreen(
          userName: userName,
          onVideoSelect: (video) {
            selectedVideo = video;
            switchScreen('video');
          },
          onSettingsClick: () => switchScreen('settings'),
          onExploreClick: () => switchScreen('explore'),
        );
        break;

      case 'explore':
        screen = ExploreScreen(
          onVideoSelect: (video) {
            selectedVideo = video;
            switchScreen('video');
          },
          onBack: () => switchScreen('home'),
        );
        break;

      case 'video':
        screen = WorkingVideoPlayer(
          videoTitle: selectedVideo?.title ?? 'Premium Content',
          videoId: selectedVideo?.youtubeVideoId ?? 'kNOhDnS_yqU',
        );
        break;

      case 'settings':
        screen = SettingsScreen(onBack: () => switchScreen('home'));
        break;

      case 'forgot_password':
        screen = Scaffold(
          appBar: AppBar(
            title: const Text('Reset Password'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => switchScreen('login'),
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Reset Your Password',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Enter your email address and we\'ll send you a link to reset your password.',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
                const SizedBox(height: 30),
                TextField(
                  decoration: InputDecoration(
                    labelText: 'Email Address',
                    filled: true,
                    fillColor: NetflixColors.netflixDarkGray,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(4),
                      borderSide: BorderSide.none,
                    ),
                    prefixIcon: const Icon(Icons.email),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: const Text('Password reset link sent to your email'),
                          backgroundColor: NetflixColors.netflixRed,
                        ),
                      );
                      Future.delayed(const Duration(seconds: 2), () {
                        switchScreen('login');
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: NetflixColors.netflixRed,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    child: const Text('Send Reset Link'),
                  ),
                ),
              ],
            ),
          ),
        );
        break;

      default:
        screen = SplashScreen(onComplete: () => switchScreen('onboarding'));
    }

    return Scaffold(
      body: screen,
      bottomNavigationBar: currentScreen != 'splash' &&
              currentScreen != 'onboarding' &&
              currentScreen != 'welcome' &&
              currentScreen != 'signup' &&
              currentScreen != 'login'
          ? Container(
              height: 70,
              decoration: const BoxDecoration(
                color: NetflixColors.netflixBlack,
                border: Border(top: BorderSide(color: NetflixColors.netflixDarkGray, width: 0.5)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildNavItem(Icons.home, 'Home', 'home'),
                  _buildNavItem(Icons.explore, 'Explore', 'explore'),
                  _buildNavItem(Icons.play_arrow, 'Play', 'video'),
                  _buildNavItem(Icons.settings, 'Settings', 'settings'),
                ],
              ),
            )
          : null,
    );
  }

  Widget _buildNavItem(IconData icon, String label, String screenName) {
    final bool isActive = currentScreen == screenName;
    return GestureDetector(
      onTap: () {
        if (screenName == 'video' && selectedVideo == null) {
          selectedVideo = ContentDatabase.allContent.firstWhere(
            (video) => video.title == 'The Lion King',
            orElse: () => ContentDatabase.allContent.first,
          );
        }
        switchScreen(screenName);
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isActive ? NetflixColors.netflixRed : Colors.grey,
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isActive ? NetflixColors.netflixRed : Colors.grey,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}