import 'dart:io';

import 'package:adjust_sdk/adjust.dart';
import 'package:flutter/material.dart';
import 'package:test_app/command.dart';
import 'package:test_app/command_executor.dart';
import 'package:test_lib/test_lib.dart';

void main() {
  runApp(const AdjustTestApp());
}

/// main application widget for Adjust Flutter Test App
class AdjustTestApp extends StatelessWidget {
  const AdjustTestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Adjust Test App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        useMaterial3: true,
      ),
      home: const TestHomePage(),
    );
  }
}

/// home page containing the test session controls
class TestHomePage extends StatefulWidget {
  const TestHomePage({super.key});

  @override
  State<TestHomePage> createState() => _TestHomePageState();
}

class _TestHomePageState extends State<TestHomePage> {
  // configuration constants
  static const String _defaultAddress = '192.168.21.156';
  static const String _androidProtocol = 'https';
  static const String _androidPort = '8443';
  static const String _iosProtocol = 'http';
  static const String _iosPort = '8080';
  static const String _wsPort = '1987';

  // adjust brand colors
  static const Color _adjustNavy = Color(0xFF1B2951);
  static const Color _adjustNavyLight = Color(0xFF2A3A5C);

  String? _overwriteUrl;
  late String _controlUrl;
  late CommandExecutor _commandExecutor;
  String _status = 'Connecting to the test server...';

  @override
  void initState() {
    super.initState();
    _initializeTestEnvironment();
  }

  /// initialize the test environment with platform-specific URLs
  void _initializeTestEnvironment() {
    if (Platform.isAndroid) {
      _overwriteUrl = '$_androidProtocol://$_defaultAddress:$_androidPort';
    } else {
      _overwriteUrl = '$_iosProtocol://$_defaultAddress:$_iosPort';
    }
    _controlUrl = 'ws://$_defaultAddress:$_wsPort';

    // initialize command executor
    _commandExecutor = CommandExecutor(_overwriteUrl);

    // initialize test library with command handler
    TestLib.setExecuteCommandHalder(_handleTestCommand);
    TestLib.init(_overwriteUrl!, _controlUrl);

    _startTestSessionWhenServerAnswers();
  }

  /// the test session starts by itself as soon as the test server answers
  /// on iOS the first connection attempt brings up the Local Network prompt, so the app retries until it goes through
  Future<void> _startTestSessionWhenServerAnswers() async {
    final int port = int.parse(Platform.isAndroid ? _androidPort : _iosPort);
    while (true) {
      try {
        final Socket socket = await Socket.connect(_defaultAddress, port, timeout: const Duration(seconds: 2));
        socket.destroy();
        break;
      } catch (_) {
        await Future.delayed(const Duration(seconds: 1));
      }
    }

    if (mounted) {
      setState(() {
        _status = 'Test session is running';
      });
    }
    _startTestSession();
  }

  /// handle incoming test commands
  void _handleTestCommand(dynamic callArgs) {
    print('[AdjustTestApp]: Command handler triggered');
    final command = Command(callArgs);
    print('[AdjustTestApp]: Executing ${command.className}.${command.methodName}');
    _commandExecutor.executeCommand(command);
  }

  /// start a new test session
  void _startTestSession() {
    Adjust.getSdkVersion().then((sdkVersion) {
      print('[AdjustTestApp]: Starting test session with SDK version: $sdkVersion');
      // TestLib.addTestDirectory("getters");
      TestLib.startTestSession(sdkVersion);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Adjust Test App',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: _adjustNavy,
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [_adjustNavy, _adjustNavyLight],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
                             children: [
                 // app icon or logo space
                 Container(
                   width: 80,
                   height: 80,
                   decoration: BoxDecoration(
                     color: Colors.white.withOpacity(0.1),
                     borderRadius: BorderRadius.circular(16),
                   ),
                   child: const Icon(
                     Icons.science_outlined,
                     size: 40,
                     color: Colors.white,
                   ),
                 ),
                 const SizedBox(height: 32),
                 
                 // title and description
                 const Text(
                   'Test Session',
                   style: TextStyle(
                     fontSize: 28,
                     fontWeight: FontWeight.bold,
                     color: Colors.white,
                   ),
                 ),
                 const SizedBox(height: 8),
                 Text(
                   _status,
                   textAlign: TextAlign.center,
                   style: TextStyle(
                     fontSize: 16,
                     color: Colors.white.withOpacity(0.8),
                     height: 1.4,
                   ),
                 ),
                 const SizedBox(height: 40),

                 // connection info
                 _buildConnectionInfo(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// build connection information display
  Widget _buildConnectionInfo() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.info_outline,
                size: 16,
                color: Colors.white.withOpacity(0.7),
              ),
              const SizedBox(width: 8),
              Text(
                'Connection Info',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.white.withOpacity(0.9),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _buildInfoRow('Platform', Platform.isAndroid ? 'Android' : 'iOS'),
          _buildInfoRow('Test URL', _overwriteUrl ?? 'Not set'),
          _buildInfoRow('Control URL', _controlUrl),
        ],
      ),
    );
  }

  /// build an information row
  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              '$label:',
              style: TextStyle(
                fontSize: 12,
                color: Colors.white.withOpacity(0.6),
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 12,
                color: Colors.white.withOpacity(0.8),
                fontFamily: 'monospace',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
