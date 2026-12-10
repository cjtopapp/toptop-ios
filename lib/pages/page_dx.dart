import 'package:flutter/material.dart';
import 'page_select.dart';
import 'toptop.dart';
import 'reservation_webview.dart';

class PageDx extends StatefulWidget {
  const PageDx({super.key});
  @override
  State<PageDx> createState() => _PageDxState();
}

class _PageDxState extends State<PageDx> {
  bool showTimeButtons = false;
  String? visibleTime;
  String? visibleTimeButton;

  void showBarUpper() => setState(() {
    visibleTime = 'bar_upper.png';
    visibleTimeButton = 'time_dx.png';
    showTimeButtons = true;
  });

  void showBarBack() => setState(() {
    visibleTime = 'bar_back.png';
    visibleTimeButton = 'time_back.png';
    showTimeButtons = true;
  });

  void showBarJp() => setState(() {
    visibleTime = 'bar_jp.png';
    visibleTimeButton = 'time_jp.png';
    showTimeButtons = true;
  });

  void hideVisibleTime() => setState(() {
    visibleTime = null;
    visibleTimeButton = null;
    showTimeButtons = false;
  });

// reserve   // 2.1.2
  void _showReservationModal(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: EdgeInsets.zero,
          child: const ReservationWebView(),
        );
      },
    );
  }
// reserve   // 2.1.2

  @override
  Widget build(BuildContext context) {
    const baseWidth = 375;
    const baseHeight = 665;
    final widthRatio = MediaQuery.of(context).size.width / baseWidth;
    final heightRatio = MediaQuery.of(context).size.height / baseHeight;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [

          Positioned(
            left: 40 * widthRatio,   // size box toptop
            top: 40 * heightRatio,
            child: GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PageSelect()),
              ),
              child: SizedBox(
                width: 200 * widthRatio,
                height: 50 * heightRatio,
                child: Image.asset(
                  'assets/images/logo.png',
                  cacheWidth: (200 * widthRatio * 2.5).round().clamp(1, 4096).toInt(),
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),

// reserve   // 2.1.2
          Positioned(
            left: 250 * widthRatio,   // size box toptop
            top: 40 * heightRatio,
            child: GestureDetector(
              onTap: () => _showReservationModal(context),  // ← 변경됨
              child: SizedBox(
                width: 85 * widthRatio,
                height: 50 * heightRatio,
                child: Image.asset(
                  'assets/images/logo_toptop.png',
                  cacheWidth: (85 * widthRatio * 2.5).round().clamp(1, 4096).toInt(),
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
// reserve   // 2.1.2

          Positioned(
            left: 290 * widthRatio,
            top: 580 * heightRatio,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: SizedBox(
                width: 70 * widthRatio,
                height: 70 * heightRatio,
                child: Image.asset(
                  'assets/images/back.png',
                  cacheWidth: (70 * widthRatio * 2.5).round().clamp(1, 4096).toInt(),
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          Positioned(
            left: (375 * widthRatio - 300 * widthRatio) / 2,   // sizebox #3
            top: 200 * heightRatio,
            child: GestureDetector(
              onTap: showBarUpper,
              child: SizedBox(
                width: 300 * widthRatio,
                height: 40 * heightRatio,
                child: Image.asset(
                  'assets/images/bar_upper.png',
                  cacheWidth: (300 * widthRatio * 2.5).round().clamp(1, 4096).toInt(),
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          Positioned(
            left: (375 * widthRatio - 300 * widthRatio) / 2,   // sizebox #3
            top: 275 * heightRatio,
            child: GestureDetector(
              onTap: showBarBack,
              child: SizedBox(
                width: 300 * widthRatio,
                height: 40 * heightRatio,
                child: Image.asset(
                  'assets/images/bar_back.png',
                  cacheWidth: (300 * widthRatio * 2.5).round().clamp(1, 4096).toInt(),
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          Positioned(
            left: (375 * widthRatio - 300 * widthRatio) / 2,   // sizebox #3
            top: 350 * heightRatio,
            child: GestureDetector(
              onTap: showBarJp,
              child: SizedBox(
                width: 300 * widthRatio,
                height: 40 * heightRatio,
                child: Image.asset(
                  'assets/images/bar_jp.png',
                  cacheWidth: (300 * widthRatio * 2.5).round().clamp(1, 4096).toInt(),
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          if (visibleTime != null)
            Positioned(
              left: (375 * widthRatio - 320 * widthRatio) / 2,   // sizebox #3
              top: 100 * heightRatio,   // sizebox #3
              child: GestureDetector(
                onTap: hideVisibleTime,
                child: SizedBox(
                  width: 320 * widthRatio,   // sizebox #3
                  height: 460 * heightRatio,   // sizebox #3
                  child: Image.asset(
                    'assets/images/$visibleTime',
                    cacheWidth: (320 * widthRatio * 2.5).round().clamp(1, 4096).toInt(),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          if (showTimeButtons && visibleTimeButton != null)
            Positioned(
              left: (375 * widthRatio - 320 * widthRatio) / 2,   // sizebox #3
              top: 100 * heightRatio,   // sizebox #3
              child: GestureDetector(
                onTap: hideVisibleTime,
                child: SizedBox(
                  width: 320 * widthRatio,   // sizebox #3
                  height: 460 * heightRatio,   // sizebox #3
                  child: Image.asset(
                    'assets/images/$visibleTimeButton',
                    cacheWidth: (320 * widthRatio * 2.5).round().clamp(1, 4096).toInt(),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}