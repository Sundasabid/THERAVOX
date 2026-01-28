import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'dart:ui' as ui;
import 'dart:html' as html;
import 'package:theravoxprofile/first.dart';
import 'package:theravoxprofile/pages/homePage.dart';

class ai extends StatefulWidget {
  const ai({super.key});

  @override
  State<ai> createState() => _aiState();
}

class _aiState extends State<ai> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AI Voice Chat Preview',
      home: Scaffold(
        body: kIsWeb
            ? const WebIframeView()
            : const Center(child: Text("Please run this on Chrome (Web).")),
      ),
    );
  }
}

class WebIframeView extends StatelessWidget {
  const WebIframeView({super.key});

  @override
  Widget build(BuildContext context) {
    const String viewID = 'iframeElement';
    final double appBarHeight = 60.0; // Adjust this to match your desired "app bar" height

    // ignore: undefined_prefixed_name
    ui.platformViewRegistry.registerViewFactory(
      viewID,
          (int viewId) => html.IFrameElement()
        ..src = 'index-3.html'
        ..style.border = 'none'
        ..style.width = '100%'
        ..style.height = 'calc(100% - ${appBarHeight}px)' // Iframe takes the rest of the height
        ..style.position = 'absolute'
        ..style.top = '${appBarHeight}px' // Position the iframe below the "app bar"
        ..style.left = '0',
    );

    return Stack(
      children: [
        const HtmlElementView(viewType: viewID),

        // "App Bar" container
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: appBarHeight,
          child: Container(
            color: Colors.black,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 16.0),
                child: GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => tHeravox()),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: Offset(2, 2),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(12),
                    child: const Icon(
                      Icons.arrow_back,
                      color: Colors.black,
                      size: 24,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}