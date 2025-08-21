import 'dart:io'; // penting
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  WebViewController controller = WebViewController();

  @override
  void initState() {
    super.initState();
    controller
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(
          "https://wpa-app-wjzu-rmtsmfpcp-razha90s-projects.vercel.app"));
  }

  @override
  Widget build(BuildContext context) {
    if (!Platform.isAndroid) {
      return const Scaffold(
        body: Center(
          child: Text("WebView hanya tersedia di Android."),
        ),
      );
    }

    return Scaffold(
        appBar: AppBar(title: const Text("WebView")),
        body: WebViewWidget(controller: controller));
  }
}
// import 'package:animated_splash_screen/animated_splash_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:page_transition/page_transition.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'dart:io'; // penting
// import 'package:webview_flutter/webview_flutter.dart';

// Future main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Permission.camera.request();
//   await Permission.microphone.request();
//   SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: SplashScreen(),
//       title: 'PKNSDUNIMED',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//     );
//   }
// }

// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});

//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return AnimatedSplashScreen(
//       splash: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Image.asset('assets/splash.png', width: 200),
//           SizedBox(height: 20),
//           Text(
//             'PKNSDUNIMED',
//             style: TextStyle(
//               fontSize: 24,
//               fontWeight: FontWeight.bold,
//               color: Colors.blue,
//             ),
//           ),
//         ],
//       ),
//       nextScreen: Home(),
//       splashTransition: SplashTransition.scaleTransition,
//       splashIconSize: 300,
//       pageTransitionType: PageTransitionType.leftToRight,
//     );
//   }
// }

// class Home extends StatefulWidget {
//   const Home({super.key});

//   @override
//   State<Home> createState() => _HomeState();
// }

// class _HomeState extends State<Home> {
//   WebViewController controller = WebViewController();

//   @override
//   void initState() {
//     super.initState();
//     controller
//       ..setNavigationDelegate(NavigationDelegate(
//         onProgress: (int progress) {},
//         onPageStarted: (String url) {},
//         onPageFinished: (String url) {},
//         onHttpError: (HttpResponseError error) {
//           final statusCode = error.response?.statusCode;

//           if (statusCode != null && statusCode >= 400) {}
//         },
//         onWebResourceError: (WebResourceError error) {},
//         onNavigationRequest: (NavigationRequest request) {
//           return NavigationDecision.navigate;
//         },
//       ))
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..loadRequest(Uri.parse("http://pknsdunimed.id"));
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (!Platform.isAndroid) {
//       return const Scaffold(
//         body: Center(
//           child: Text("WebView hanya tersedia di Android."),
//         ),
//       );
//     }

//     Future<void> refreshPage() async {
//       await controller.reload(); // melakukan reload halaman
//     }

//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         top: true,
//         child: RefreshIndicator(
//           displacement: 10,
//           onRefresh: refreshPage,
//           child: SizedBox(
//             height: MediaQuery.of(context).size.height,
//             child: ope(
//               canPop: false,
//               onPopInvokedWithResult: (didPop, result) {
//                 controller.goBack();
//               },
//               child: WebViewWidget(controller: controller),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
