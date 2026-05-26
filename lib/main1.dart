import 'package:draw_your_image/draw_your_image.dart';
import 'package:flutter/material.dart';

main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'My App', home: MyDrawingPage());
  }
}

class MyDrawingPage extends StatefulWidget {
  @override
  _MyDrawingPageState createState() => _MyDrawingPageState();
}

class _MyDrawingPageState extends State<MyDrawingPage> {
  /// Store all the strokes on app side as state
  List<Stroke> _strokes = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Draw Your Image Example')),
      body: IgnorePointer(
        ignoring: true,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: SizedBox(
                height:
                    constraints.maxHeight, // make the drawing area scrollable
                child: Draw(
                  strokeColor: Colors.red,
                  strokes: _strokes, // pass strokes via
                  onStrokeDrawn: (stroke) {
                    // store new drawn stroke and rebuild
                    debugPrint(
                      'New stroke drawn: ${stroke.color} ${stroke.points.map((e) => '(${e.position}, ${e.orientation})').join(', ')}',
                    );
                    setState(() {
                      _strokes = [..._strokes, stroke];
                    });
                  },
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // clear all strokes and rebuild
          setState(() {
            if (_strokes.isNotEmpty) {
              _strokes.removeLast();
            }
          });
        },
        child: const Icon(Icons.undo),
      ),
      bottomNavigationBar: ElevatedButton(
        onPressed: () {
          // clear all strokes and rebuild
          setState(() {
            _strokes = [];
          });
        },
        child: const Text('Clear'),
      ),
    );
  }
}
