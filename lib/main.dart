import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  runApp(const PortfolioWebViewApp());
}

class PortfolioWebViewApp extends StatelessWidget {
  const PortfolioWebViewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PortfolioWebViewPage(),
    );
  }
}

class PortfolioWebViewPage extends StatefulWidget {
  const PortfolioWebViewPage({super.key});

  @override
  State<PortfolioWebViewPage> createState() => _PortfolioWebViewPageState();
}

class _PortfolioWebViewPageState extends State<PortfolioWebViewPage> {
  late final WebViewController _controller;
  int _loadingProgress = 0;

  @override
  void initState() {
    super.initState();
    _controller =
        WebViewController()
          ..setJavaScriptMode(JavaScriptMode.unrestricted)
          ..setNavigationDelegate(
            NavigationDelegate(
              onProgress: (progress) {
                if (!mounted) return;
                setState(() {
                  _loadingProgress = progress;
                });
              },
            ),
          )
          ..loadRequest(Uri.parse('https://aminjafari.me'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('aminjafari.me'),
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (_loadingProgress < 100)
            LinearProgressIndicator(value: _loadingProgress / 100),
        ],
      ),
    );
  }
}
