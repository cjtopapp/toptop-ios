import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../main.dart' show appRouteObserver;
import 'page_select.dart';
import 'pro_adm.dart';
import 'toptop.dart';
import 'reservation_webview.dart';

class PageBuild extends StatefulWidget {
  const PageBuild({super.key});
  @override
  State<PageBuild> createState() => _PageBuildState();
}

class _PageBuildState extends State<PageBuild> with WidgetsBindingObserver, RouteAware {
  String? currentVideo;
  VideoPlayerController? _controller;
  bool videoVisible = false;
  bool buttonsVisible = true;
  bool showCloseButton = false;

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
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  void playVideo(String videoFile) {
    // 기존 컨트롤러가 남아 있으면 먼저 안전하게 해제
    final previous = _controller;
    _controller = null;
    previous?.dispose();

    final controller = VideoPlayerController.asset('assets/videos/$videoFile');
    _controller = controller;
    setState(() {
      videoVisible = true;
      buttonsVisible = false;
      showCloseButton = true;
      currentVideo = videoFile;
    });
    controller.initialize().then((_) {
      // 초기화 중 페이지를 떠났거나 다른 영상으로 교체된 경우 무시
      if (!mounted || _controller != controller) return;
      setState(() {
        controller.play();
      });
    });
  }

  void closeVideo() {
    final controller = _controller;
    _controller = null;
    controller?.pause();
    setState(() {
      videoVisible = false;
      buttonsVisible = true;
      showCloseButton = false;
      currentVideo = null;
    });
    // VideoPlayer 위젯이 트리에서 제거된 다음 프레임 이후에 해제
    if (controller != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => controller.dispose());
    }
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
    final c = _controller;
    if (c != null && c.value.isInitialized) c.pause();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused || state == AppLifecycleState.inactive) {
      final controller = _controller;
      if (controller != null && controller.value.isInitialized) controller.pause();
    }
  }

  @override
  void dispose() {
    appRouteObserver.unsubscribe(this);
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    _controller = null;
    super.dispose();
  }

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
          if (videoVisible && currentVideo != null && _controller != null)
            Positioned(
              left: (375 * widthRatio - 300 * widthRatio) / 2,   // sizebox #3 
              top: 150 * heightRatio,
              child: SizedBox(
                width: 300 * widthRatio,
                height: 300 * heightRatio,
                child: VideoPlayer(_controller!),
              ),
            ),
          if (buttonsVisible)
            Positioned(
              left: (375 * widthRatio - 320 * widthRatio) / 2,   // size box #3
              top: 150 * heightRatio,
              child: SizedBox(
                width: 320 * widthRatio,
                height: 320 * heightRatio,   // ### size box
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      for (var entry in {
                        'button_rest.png': 'video_rest.mp4',
                        'button_tang.png': 'video_tang.mp4',
                        'button_shampoo.png': 'video_shampoo.mp4',
                        'button_dirty.png': 'video_dirty.mp4',
                        'button_tmen.png': 'video_men.mp4',
                        'button_women.png': 'video_women.mp4',
                        'button_smoke.png': 'video_smoke.mp4',
                      }.entries)
                        Padding(
                          padding: EdgeInsets.only(bottom: 30 * heightRatio),
                          child: GestureDetector(
                            onTap: () => playVideo(entry.value),
                            child: SizedBox(
                              width: 300 * widthRatio,
                              height: 40 * heightRatio,
                              child: Image.asset(
                                'assets/images/${entry.key}',
                                cacheWidth: (300 * widthRatio * 2.5).round().clamp(1, 4096).toInt(),
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          if (showCloseButton)
            Positioned(
              left: (375 * widthRatio - 200 * widthRatio) / 2,   // sizebox #3
              top: 480 * heightRatio,
              child: GestureDetector(
                onTap: closeVideo,
                child: SizedBox(
                  width: 200 * widthRatio,
                  height: 50 * heightRatio,
                  child: Image.asset('assets/images/close_video.png', cacheWidth: (200 * widthRatio * 2.5).round().clamp(1, 4096).toInt(), fit: BoxFit.cover),
                ),
              ),
            ),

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
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProAdm()),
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