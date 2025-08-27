import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class GoogleSheetWebView extends StatelessWidget {
  final String url;

  const GoogleSheetWebView({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    // Create the controller
    final controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(url));

    return Scaffold(
      appBar: AppBar(title: const Text('Google Sheet')),
      body: WebViewWidget(controller: controller),
    );
  }
}
