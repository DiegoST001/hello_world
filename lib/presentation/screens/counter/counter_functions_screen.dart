import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CounterFunctionsScreen extends StatefulWidget {
  const CounterFunctionsScreen({super.key});

  @override
  State<CounterFunctionsScreen> createState() => _CounterFunctionsScreenState();
}

class _CounterFunctionsScreenState extends State<CounterFunctionsScreen> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter Functions'),
        centerTitle: true,
        actions: [
          IconButton(
            enableFeedback: true,
            onPressed: () {
              // Feedback.forTap(context);
              HapticFeedback.lightImpact();
              setState(() {
                counter = 0;
              });
            },
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$counter',
              style: const TextStyle(
                fontSize: 160,
                fontWeight: FontWeight.w100,
              ),
            ),
            Text(
              counter == 0 ? '' : (counter == 1 ? 'click' : 'clicks'),
              style: const TextStyle(fontSize: 25),
            ),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        spacing: 16,
        children: [
          /*
          counter != 0
              ? FloatingActionButton(
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                  shape: const CircleBorder(),
                  onPressed: () {
                    setState(() {
                      counter = 0;
                    });
                  },
                  child: const Icon(Icons.restart_alt),
                )
              : const SizedBox.shrink(),*/

          // FloatingActionButton(
          //   shape: const CircleBorder(),
          //   onPressed: () {
          //     counter > 0
          //         ? setState(() {
          //             counter--;
          //           })
          //         : null;
          //   },
          //   child: const Icon(Icons.exposure_neg_1),
          // ),}
          CustomButton(
            icon: Icons.restart_alt_outlined,
            isActive: counter != 0,
            backgroundColor: const Color.fromARGB(255, 255, 0, 0),
            onPressed: () {
              setState(() {
                counter = 0;
              });
            },
          ),

          CustomButton(
            icon: Icons.exposure_neg_1,
            isActive: counter > 0,
            onPressed: () {
              setState(() {
                counter--;
              });
            },
          ),
          CustomButton(
            icon: Icons.plus_one_rounded,
            isActive: true,
            onPressed: () {
              setState(() {
                counter++;
              });
            },
          ),
        ],
      ),
    );
  }
}

class CustomButton extends StatelessWidget {
  final IconData icon;
  final bool isActive;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final VoidCallback? onPressed;

  const CustomButton({
    super.key,
    required this.icon,
    required this.isActive,
    this.onPressed,
    this.backgroundColor,
    this.foregroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final Color defaultBg = backgroundColor ?? Colors.black;
    final Color defaultFg = foregroundColor ?? Colors.white;

    return isActive
        ? FloatingActionButton(
            shape: const CircleBorder(),
            // enableFeedback: true,
            elevation: 3.5,
            onPressed: () {
              // Feedback.forTap(context);
              HapticFeedback.lightImpact();
              onPressed?.call();
            },
            backgroundColor: defaultBg,
            foregroundColor: defaultFg,
            child: Icon(icon),
          )
        : const SizedBox.shrink();
  }
}
