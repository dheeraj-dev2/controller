import 'dart:async';
import 'dart:io';
import 'dart:convert';

import 'package:flutter/foundation.dart';

class DroneCommunication {
  RawDatagramSocket? _socket;
  Timer? _timer;

  // These variables store the latest values from the joysticks
  double throttle = 1000;
  double pitch = 1500;
  double roll = 1500;
  double yaw = 1500;

  final String droneIp = "192.168.4.1";
  final int port = 4210;

  // 1. Initialize the socket
  Future<void> connect() async {
    _socket = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);
    debugPrint("UDP Socket ready");
  }

  // 2. Start the heartbeat (The 50Hz Loop)
  void startHeartbeat() {
    _timer?.cancel(); // Kill any existing timer first
    _timer = Timer.periodic(const Duration(milliseconds: 20), (timer) {
      _sendPacket();
    });
  }

  void stop() {
    updateValues(1000, 1000, 1000, 1000);
    // _sendPacket();
  }

  // 3. The actual sending logic (private)
  void _sendPacket() {
    if (_socket == null) return;

    // We send the current values stored in the class
    String message =
        "${throttle.toInt()},${pitch.toInt()},${roll.toInt()},${yaw.toInt()}";
    _socket!.send(utf8.encode(message), InternetAddress(droneIp), port);

    debugPrint("DEBUG: Sending packet -> $message");
  }

  // 4. Update values (The UI calls this when joysticks move)
  void updateValues(double t, double p, double r, double y) {
    throttle = t;
    pitch = p;
    roll = r;
    yaw = y;
  }

  void dispose() {
    _timer?.cancel();
    _socket?.close();
  }
}
