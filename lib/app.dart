import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/live_streaming/presentation/bloc/live_stream_bloc.dart';
import 'features/live_streaming/presentation/bloc/webrtc_bloc.dart';
import 'features/live_streaming/presentation/pages/home_page.dart';
import 'injection_container.dart' as di;

/// Main App Widget
class LiveStreamApp extends StatelessWidget {
  const LiveStreamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => di.sl<LiveStreamBloc>(),
        ),
        BlocProvider(
          create: (_) => di.sl<WebRTCBloc>(),
        ),
      ],
      child: MaterialApp(
        title: 'Live Stream App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          brightness: Brightness.light,
          useMaterial3: true,
        ),
        darkTheme: ThemeData(
          primarySwatch: Colors.blue,
          brightness: Brightness.dark,
          useMaterial3: true,
        ),
        themeMode: ThemeMode.system,
        home: const HomePage(),
      ),
    );
  }
}
