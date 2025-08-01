import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:math_expressions/math_expressions.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _controller = TextEditingController();
  final TextEditingController _ansController = TextEditingController();

  String result = "";

  final buttons = [
    {"type": "number", "text": "7"},
    {"type": "number", "text": "8"},
    {"type": "number", "text": "9"},
    {"type": "operator", "text": "/"},
    {"type": "number", "text": "4"},
    {"type": "number", "text": "5"},
    {"type": "number", "text": "6"},
    {"type": "operator", "text": "*"},
    {"type": "number", "text": "1"},
    {"type": "number", "text": "2"},
    {"type": "number", "text": "3"},
    {"type": "operator", "text": "-"},
    {"type": "number", "text": "."},
    {"type": "number", "text": "0"},
    {"type": "operator", "text": "="},
    {"type": "operator", "text": "+"},
  ];

  final actions = [
    {
      "icon": Icons.copy,
      "foreground": Color(0xff2b638b),
      "action": (controller) {
        Clipboard.setData(ClipboardData(text: controller.text));
      },
    },
    {
      "icon": Icons.clear,
      "foreground": Color(0xffba1a1a),
      "action": (controller) {
        controller.clear();
        controller.selection = TextSelection.fromPosition(TextPosition(offset: 0));

      },
    },
    {
      "icon": Icons.backspace,
      "foreground": Color(0xfffaf00f),
      "action": (controller) {
        if (controller.text.isNotEmpty) {
          controller.text = controller.text.substring(0, controller.text.length - 1);
        }
      },
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Column(
              children: [
                _buildInputDisplay(context),
                SizedBox(height: 5),
                AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  height: 2.0,
                  color: Theme.of(context).colorScheme.primary.withAlpha(25),
                ),
              ],
            ),

            TextField(
              controller: _ansController,
              readOnly: true,
              showCursor: false,
              decoration: InputDecoration(
                border: InputBorder.none,
                isCollapsed: true,
                contentPadding: EdgeInsets.symmetric(horizontal: 8.0),
                fillColor: Theme.of(context).colorScheme.secondaryContainer.withAlpha(80),
                hint: Text(
                  "Answer",
                  textAlign: TextAlign.right,
                  style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withAlpha(50), fontSize: 20),
                ),
              ),
              textAlign: TextAlign.end,
              style: TextStyle(
                height: 1.0,
                fontSize: 20,
                color: Theme.of(context).colorScheme.onSurface.withAlpha(200),
              ),
            ),

            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: actions.map((action) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5.0),
                      child: IconButton(
                        icon: Icon(action["icon"] as IconData?, size: 32, color: action["foreground"] as Color?),
                        onPressed: () {
                          (action["action"] as Function)(_controller);
                          setState(() {});
                        },
                        color: Theme.of(context).colorScheme.secondary,
                        style: ButtonStyle(
                          backgroundColor: WidgetStateProperty.all<Color>(
                            Theme.of(context).colorScheme.tertiaryFixedDim.withAlpha(16),
                          ),
                          padding: WidgetStateProperty.all<EdgeInsets>(EdgeInsets.all(26)),
                        ),
                      ),
                    );
                  }).toList(),
                ),

                SizedBox(height: 10),

                GridView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 1.0,
                  ),
                  itemCount: buttons.length,
                  itemBuilder: (context, index) {
                    final button = buttons[index];
                    return TextButton(
                      onPressed: () {
                        switch (button["type"]) {
                          case "number":
                            _controller.text += button["text"]!;
                            break;
                          case "operator":
                            switch (button["text"]) {
                              case "=":
                                calculateResult();
                                _showResult();
                                break;
                              case "+":
                              case "-":
                              case "*":
                              case "/":
                                if (_controller.text.isNotEmpty &&
                                    _controller.text[_controller.text.length - 1] == button["text"]) {
                                  _controller.text = _controller.text.substring(0, _controller.text.length - 1);
                                }
                                _controller.text += " ${button["text"]!} ";
                                break;
                              default:
                                // Handle other operators if needed
                                break;
                            }
                            break;
                        }

                        calculateResult();
                      },
                      style: ButtonStyle(
                        foregroundColor: button["type"]! != "operator"
                            ? WidgetStateProperty.all<Color>(Theme.of(context).colorScheme.primary)
                            : WidgetStateProperty.all<Color>(Theme.of(context).colorScheme.onSurface),
                        backgroundColor: WidgetStateProperty.all<Color>(
                          Theme.of(context).colorScheme.secondaryContainer.withAlpha(80),
                        ),
                      ),
                      child: Text(
                        buttons[index]["text"]!,
                        style: TextStyle(fontSize: 28, fontWeight: FontWeight.w600),
                        textAlign: TextAlign.center,
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputDisplay(BuildContext context) {
    return Container(
      alignment: Alignment.centerRight,
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 8.0),
      child: AutoSizeText(
        _controller.text.isEmpty ? '0' : _controller.text,
        maxLines: 2,
        minFontSize: 24,
        style: TextStyle(fontSize: 48, color: Theme.of(context).colorScheme.tertiary, fontWeight: FontWeight.w500),
        textAlign: TextAlign.end,
      ),
    );
  }

  void calculateResult() {
    setState(() {
      setState(() {
        result = _calculateExpression(_controller.text);
      });
      _ansController.text = result;

      _controller.selection = TextSelection.fromPosition(TextPosition(offset: _controller.text.length));
    });
  }

  String _calculateExpression(String expression) {
    try {
      // Replace visual operators with ones the parser understands
      expression = expression.replaceAll('×', '*');
      expression = expression.replaceAll('÷', '/');

      // Create the parser and define the expression
      GrammarParser p = GrammarParser();
      Expression exp = p.parse(expression);

      // Evaluate the expression
      ContextModel cm = ContextModel();
      double result = exp.evaluate(EvaluationType.REAL, cm);

      if (result == result.toInt()) {
        return result.toInt().toString();
      } else {
        return result.toString();
      }
    } catch (e) {
      return 'Error';
    }
  }

  void _showResult() {
    _controller.text = result;
    _ansController.clear();
  }
}
