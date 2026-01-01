import 'dart:math';

import 'package:device_info_lite/device_info_lite_method_channel.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:device_info_lite/device_info_lite.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String _platformVersion = 'Unknown';
  final _deviceInfoLitePlugin = DeviceInfoLite();
  String text = "MY TEXT";
  double fontSize = 70.0;

  @override
  void initState() {
    super.initState();
    initPlatformState();
  }

  // Platform messages are asynchronous, so we initialize in an async method.
  Future<void> initPlatformState() async {
    String platformVersion;
    // Platform messages may fail, so we use a try/catch PlatformException.
    // We also handle the message potentially returning null.
    try {
      platformVersion =
          await _deviceInfoLitePlugin.getPlatformVersion() ??
          'Unknown platform version';
    } on PlatformException {
      platformVersion = 'Failed to get platform version.';
    }

    // If the widget was removed from the tree while the asynchronous platform
    // message was in flight, we want to discard the reply rather than calling
    // setState to update our non-existent appearance.
    if (!mounted) return;

    setState(() {
      _platformVersion = platformVersion;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Plugin example app')),
        body: Center(
          child: Column(
            children: [
              Flexible(child: NativeText(text: text, fontSize: 70)),
              Text("Non native : ${text}"),
              TextField(
                onChanged: (value) {
                  setState(() {
                    text = value;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CounterWidget extends StatefulWidget {
  const CounterWidget({super.key});

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

int _myHeaveComputation(int initial) {
  int max = initial;
  for (int i = 0; i < 10000000000; i++) {
    max = Random().nextInt(5000);
  }
  return max;
}

class _CounterWidgetState extends State<CounterWidget> {
  final _count = ValueNotifier(0);
  final _isComputing = ValueNotifier(false);

  Future<void> _heavyComputation() async {
    _isComputing.value = true;
    final result = await compute(_myHeaveComputation, _count.value);
    _isComputing.value = false;
    _count.value = result;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircularProgressIndicator(),
        MyExpensiveWidget(),
        // NativeText(text: "THIS IS MY TEXT"),
        ValueListenableBuilder(
          valueListenable: _count,
          builder: (context, value, child) => Text('Count: $value'),
        ),
        ValueListenableBuilder(
          valueListenable: _isComputing,
          builder: (context, isComputing, child) => ElevatedButton(
            onPressed: isComputing
                ? null
                : () {
                    _heavyComputation();
                  },
            child: isComputing
                ? const CircularProgressIndicator()
                : const Text('Random Int Thousands Time'),
          ),
        ),
      ],
    );
  }
}

class MyExpensiveWidget extends StatelessWidget {
  const MyExpensiveWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
