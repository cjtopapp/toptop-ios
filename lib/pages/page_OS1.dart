import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../main.dart' show appRouteObserver;
import 'page_select.dart';
import 'pro_hospital.dart';
import 'toptop.dart';
import 'reservation_webview.dart';

bool showDetailOnly = false;

class PageOS1 extends StatefulWidget {
  const PageOS1({super.key});
  @override
  State<PageOS1> createState() => _PageOS1State();
}

class _PageOS1State extends State<PageOS1> with WidgetsBindingObserver, RouteAware {
  late VideoPlayerController _videoController;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _videoController = VideoPlayerController.network(
      'https://res.cloudinary.com/dvax38khk/video/upload/v1737937792/OS1_intro_d1kbpy.mp4',
    )..initialize().then((_) {
      if (!mounted) return;
      setState(() {
        _videoController.play();
      });
    });
  }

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
  void dispose() {
    appRouteObserver.unsubscribe(this);
    WidgetsBinding.instance.removeObserver(this);
    _videoController.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route != null) appRouteObserver.subscribe(this, route);
  }

  // 다른 화면이 위에 push되면 영상을 일시정지 (복귀 시 자동 재생하지 않음)
  @override
  void didPushNext() {
    final c = _videoController;
    if (c != null && c.value.isInitialized) c.pause();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused || state == AppLifecycleState.inactive) {
      if (_videoController.value.isInitialized) _videoController.pause();
    }
  }

  void enterDetailMode() => setState(() => showDetailOnly = true);
  void exitDetailMode() => setState(() => showDetailOnly = false);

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
          if (!showDetailOnly)
            Positioned(
              left: (375 * widthRatio - 320 * widthRatio) / 2,   // size box #3
              top: 330 * heightRatio,
              child: SizedBox(
                width: 320 * widthRatio,   // size box #3
                height: 240 * heightRatio,   // size box #3
                child: Image.asset(
                  'assets/images/intro_OS1.png',
                  cacheWidth: (320 * widthRatio * 2.5).round().clamp(1, 4096).toInt(),
                  fit: BoxFit.contain,
                ),
              ),
            ),
          // if (!showDetailOnly)
          //   Positioned(
          //     left: 20 * widthRatio,
          //     top: 510 * heightRatio,
          //     child: SizedBox(
          //       width: 270 * widthRatio,
          //       height: 80 * heightRatio,
          //       child: Image.asset(
          //         'assets/images/time_OS1.png',
          //         fit: BoxFit.contain,
          //       ),
          //     ),
          //   ),
          Positioned(
            left: (375 * widthRatio - 320 * widthRatio) / 2,   // size box #3
            top: 120 * heightRatio,
            child: SizedBox(
              width: 320 * widthRatio,
              height: 180 * heightRatio,
              child: _videoController.value.isInitialized
                  ? FittedBox(
                fit: BoxFit.contain,
                child: SizedBox(
                  width: 320 * widthRatio,
                  height: 180 * heightRatio,
                  child: VideoPlayer(_videoController),
                ),
              )
                  : const SizedBox.shrink(),
            ),
          ),

          Positioned(
            left: 40 * widthRatio,   // size box toptop
            top: 40 * heightRatio,
            child: GestureDetector(
              onTap: () => Navigator.pushReplacement(   // size box toptop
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
              onTap: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ProHospital()),
              ),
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
        ],
      ),
    );
  }
}