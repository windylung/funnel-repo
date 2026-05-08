import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'data/my_funnels_repository.dart';
import 'state/my_funnels_controller.dart';
import 'features/home/home_tab.dart';

class FunnelApp extends StatefulWidget {
  const FunnelApp({super.key});

  @override
  State<FunnelApp> createState() => _FunnelAppState();
}

class _FunnelAppState extends State<FunnelApp> {
  late final MyFunnelsController _controller;

  @override
  void initState() {
    super.initState();
    _controller = MyFunnelsController(MyFunnelsRepository());
    _controller.init();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Funnel',
      theme: AppTheme.dark(),
      debugShowCheckedModeBanner: false,
      home: HomeTab(controller: _controller),
    );
  }
}
