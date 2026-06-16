import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

class IOSVisualizer extends StatefulWidget {
  final bool isPlaying;
  final int barCount;

  const IOSVisualizer({
    super.key,
    required this.isPlaying,
    this.barCount = 20,
  });

  @override
  State<IOSVisualizer> createState() => _IOSVisualizerState();
}

class _IOSVisualizerState extends State<IOSVisualizer>
    with SingleTickerProviderStateMixin {
      RxList<double> heights = <double>[].obs;
  late AnimationController _controller;
  final Random _random = Random();
  

  @override
  void initState() {
    super.initState();

    heights.value = List.generate(widget.barCount, (_) => 5);

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    )..addListener(_updateBars);

    if (widget.isPlaying) _controller.repeat();
  }

  void _updateBars() {
    if (!widget.isPlaying) return;

    
      
         heights.value = heights.map((h) {
        return _random.nextDouble() * 30 + 5;
      }).toList();
      
     
    
  }

  @override
  void didUpdateWidget(covariant IOSVisualizer oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.isPlaying) {
      _controller.repeat();
    } else {
      _controller.stop();
      
        
        
          heights.value = List.generate(widget.barCount, (_) => 5);
        
      
      
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(widget.barCount, (i) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.symmetric(horizontal: 2),
            width: 3,
            height: heights[i],
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(2),
            ),
          );
        }),
      ),
    );
  }
}