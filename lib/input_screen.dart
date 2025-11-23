import 'package:flutter/material.dart';
import 'preview_screen.dart';

class InputScreen extends StatefulWidget {
  const InputScreen({super.key});

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  final TextEditingController _textController = TextEditingController();
  double _fontSize = 20.0;


  final String _robotIconUrl = 'https://emojiisland.com/cdn/shop/products/Robot_Emoji_Icon_abe1111a-1293-4668-bdf9-9ceb05cff58e_large.png?v=1571606090';

  Future<void> _navigateToPreview(BuildContext context) async {

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PreviewScreen(
          text: _textController.text,
          fontSize: _fontSize,
        ),
      ),
    );


    if (!mounted) return;


    if (result == 'ok') {
      _showDialog('Cool!');
    } else if (result == 'cancel') {
      _showDialog('Let’s try something else');
    } else {

      _showDialog("Don't know what to say");
    }
  }


  void _showDialog(String message) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(

        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            Image.network(
              _robotIconUrl,
              height: 80,
            ),
            const SizedBox(height: 20),

            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Лаба 10')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [



            TextField(
              controller: _textController,
              decoration: const InputDecoration(
                labelText: 'Введіть текст',
                border: OutlineInputBorder(),
              ),
              maxLines: null,
            ),
            const SizedBox(height: 30),


            Text('Розмір шрифту: ${_fontSize.toInt()}'),
            Slider(
              value: _fontSize,
              min: 10,
              max: 100,
              onChanged: (newSize) {
                setState(() => _fontSize = newSize);
              },
            ),
            const SizedBox(height: 30),


            ElevatedButton(
              onPressed: () {

                if (_textController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Будь ласка, введіть текст!'))
                  );
                } else {
                  _navigateToPreview(context);
                }
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text('Preview', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}