import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_joystick/flutter_joystick.dart';
import 'package:joy/done_communication.dart';
import 'package:joy/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Home(),
      themeMode: ThemeMode.dark,
      darkTheme: droneDarkTheme,
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // 1. Create an instance of your communication class
  final DroneCommunication _drone = DroneCommunication();

  double throttle = 1000;
  double pitch = 1000;
  double roll = 1000;
  double yaw = 1000;
  bool start = false;

  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([DeviceOrientation.landscapeLeft]);
  }

  // 3. ALWAYS dispose of timers and sockets when the app closes
  @override
  void dispose() {
    _drone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [_buildArmButton()],
              ),
              Row(
                children: [
                  // Left stick: Throttle (Y) and Yaw (X)
                  Expanded(
                    child: Center(
                      child: _buildJoyStick(
                        onMove: (details) {
                          setState(() {
                            throttle = scaleValue(details.y * -1);
                            yaw = scaleValue(details.x);
                          });
                          // 4. Push the new values to the communication class
                          _drone.updateValues(throttle, pitch, roll, yaw);
                        },
                      ),
                    ),
                  ),

                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "T ${throttle.toInt()}",
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        Text(
                          "P ${pitch.toInt()}",
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        Text(
                          "R ${roll.toInt()}",
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        Text(
                          "Y ${yaw.toInt()}",
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ],
                    ),
                  ),

                  // Right stick: Pitch (Y) and Roll (X)
                  Expanded(
                    child: Center(
                      child: _buildJoyStick(
                        onMove: (StickDragDetails details) {
                          setState(() {
                            pitch = scaleValue(details.y * -1);
                            roll = scaleValue(details.x);
                          });
                          // 5. Push the new values to the communication class
                          _drone.updateValues(throttle, pitch, roll, yaw);
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildArmButton() {
    return !start
        ? ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green.shade500,
            ),
            onPressed: () {
              _drone.connect().then((_) {
                _drone.startHeartbeat();
              });
              setState(() {
                start = true;
                throttle = 1000;
                pitch = 1500;
                roll = 1500;
                yaw = 1500;
              });
            },
            child: Row(
              children: [
                Icon(Icons.play_arrow, color: Colors.white),
                SizedBox(width: 4),
                Text("Start", style: Theme.of(context).textTheme.bodyLarge),
              ],
            ),
          )
        : ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () {
              _drone.stop();
              setState(() {
                start = false;
                throttle = 1000;
                pitch = 1000;
                roll = 1000;
                yaw = 1000;
              });
            },
            child: Row(
              children: [
                Icon(Icons.pause, color: Colors.white),
                SizedBox(width: 4),
                Text("Start", style: Theme.of(context).textTheme.bodyLarge),
              ],
            ),
          );
  }

  Widget _buildJoyStick({required Function(StickDragDetails) onMove}) {
    return Joystick(
      base: Container(
        width: 200,
        height: 200,
        decoration: BoxDecoration(
          color: Colors.white10,
          shape: BoxShape.circle,
          border: BoxBorder.all(color: Colors.white24, width: 2),
        ),
      ),
      listener: onMove,
    );
  }

  double scaleValue(double input) {
    return 1000 + (input + 1) * 500;
  }
}
