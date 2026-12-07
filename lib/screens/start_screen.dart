import 'package:flutter/material.dart';
import 'package:project_3/screens/button_screen.dart';
import 'dart:async';
import 'package:google_fonts/google_fonts.dart';



class StartScreen extends StatefulWidget {
  const StartScreen({super.key});

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen>{
  String _selectedDistance = "day";

  final List<String> _images = [
  'lib/assets/images/travel image1.jpg',
  'lib/assets/images/travel image2.jpg',
  'lib/assets/images/travel image3.jpg',
  'lib/assets/images/travel image4.jpg',
  'lib/assets/images/travel image5.jpg',
];

int _currentImage = 0;
Timer? _imageTimer;

@override
void initState() {
  super.initState();

  _imageTimer = Timer.periodic(const Duration(seconds: 3), (_){
    setState(() {
      _currentImage = (_currentImage + 1) % _images.length;
    });
  });
}

@override
void dispose() {
  _imageTimer?.cancel();
  super.dispose();
}
  @override

  Widget build(BuildContext context) {
    final tabHeight = MediaQuery.sizeOf(context).height * 0.45;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'SideQuest',
          style: GoogleFonts.openSans(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
          centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final imageHeight = constraints.maxHeight * 0.28;

          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight,
              ),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Small slideshow image box.
                    Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 2000),
                        child: SizedBox(
                          width: double.infinity,
                          height: imageHeight * 2.5,
                          child: ClipRRect(
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 700),
                              child: SizedBox.expand(
                                key: ValueKey(_images[_currentImage]),
                                child: Image.asset(
                                  _images[_currentImage],
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Floating orange form card.
                    Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 920),
                        child: Container(
                          width: double.infinity,
                          margin: const EdgeInsets.symmetric(horizontal: 24),
                          padding: const EdgeInsets.all(28),
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 173, 76, 238),
                            borderRadius: BorderRadius.circular(28),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 16,
                                offset: Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'How Long Will You Be Gone?',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.openSans(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 16),
                              DropdownButton<String>(
                                value: _selectedDistance,
                                items: const [
                                  DropdownMenuItem(
                                    value: 'day',
                                    child: Text('3 days'),
                                  ),
                                  DropdownMenuItem(
                                    value: 'week',
                                    child: Text('1 week'),
                                  ),
                                  DropdownMenuItem(
                                    value: 'month',
                                    child: Text('1 month'),
                                  ),
                                ],
                                onChanged: (newValue) {
                                  if (newValue == null) return;

                                  setState(() {
                                    _selectedDistance = newValue;
                                  });
                                },
                              ),
                              const SizedBox(height: 16),
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => HomeScreen(
                                        preferredDistance: _selectedDistance,
                                      ),
                                    ),
                                  );
                                },
                                child: Text(
                                  'Continue',
                                  style: GoogleFonts.openSans(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}