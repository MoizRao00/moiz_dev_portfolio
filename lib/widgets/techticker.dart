import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class InfiniteTechTicker extends StatefulWidget {
  final List<Map<String, String>> techStack;

  const InfiniteTechTicker({super.key, required this.techStack});

  @override
  State<InfiniteTechTicker> createState() => _InfiniteTechTickerState();
}

class _InfiniteTechTickerState extends State<InfiniteTechTicker> {
  late ScrollController _scrollController;
  bool _isDisposed = false;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();

    // Start the smooth continuous scroll after the first frame renders
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startInfiniteScroll();
    });
  }

  void _startInfiniteScroll() async {
    if (_isDisposed || !_scrollController.hasClients) return;

    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;
    final remainingDistance = maxScroll - currentScroll;
    
    if (remainingDistance <= 0) {
      if (!_isDisposed && _scrollController.hasClients) {
        _scrollController.jumpTo(0);
        _startInfiniteScroll();
      }
      return;
    }

    // Smoothly animate across the entire list length
    final duration = Duration(seconds: (remainingDistance / 30).clamp(1, 100).toInt());
    
    try {
      await _scrollController.animateTo(
        maxScroll,
        duration: duration,
        curve: Curves.linear, // Strictly linear, no acceleration/deceleration
      );

      // When reaching the end, reset instantly to 0 and loop
      if (!_isDisposed && _scrollController.hasClients) {
        _scrollController.jumpTo(0);
        _startInfiniteScroll();
      }
    } catch (_) {
      // Prevent crash if animation is interrupted
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Duplicate items to ensure wide screens don't run out of elements
    final repeatedList = [
      ...widget.techStack,
      ...widget.techStack,
      ...widget.techStack,
      ...widget.techStack,
    ];

    return SizedBox(
      height: 95,
      child: ListView.builder(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: repeatedList.length,
        itemBuilder: (context, index) {
          final item = repeatedList[index];
          return RepaintBoundary(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    item["asset"]!,
                    height: 48,
                    width: 48,
                    placeholderBuilder: (BuildContext context) => Container(
                      padding: const EdgeInsets.all(12),
                      width: 48,
                      height: 48,
                      child: const CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item["name"]!,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
