
import 'package:material_ui/material_ui.dart';
import 'package:second_flutter_app/model/arithmetic_model.dart';
import 'package:second_flutter_app/widgets/my_button_widget.dart';
import 'package:second_flutter_app/widgets/my_textformfield_widget.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {

  //dashboard ko text box ma  user le lekheko number ex add :5
  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();

  // Suru ma user le button click garnu agadi answer null (khali) huncha, tesaile nullable (String?) banaiyeko ho.
  String? result;

  // Space between widgets Duita widget (jastai text field ra button) ko bichma 8 pixel ko khali thau (space) rakhna banaiyeko variable ho.
  //Fayda: Barambar SizedBox(height: 8) lekhnu ko satta sidhai gap lekhe pugcha.
  final gap = const SizedBox(height: 8);

  // Form key for validation......... Form widget lai chinnako lagi banaiyeko unique ID (key) ho.
  //Kaam: Yesle form bhitra ka sabai TextFormField haru ma user le data bhareko cha ki chaina bhanera check (validate) garna madat garcha.

  final _globalKey = GlobalKey<FormState>();

  // Calculation function Kun button thicheko ho ('+', '-', '/', '*') bhanera chinna pathaiyeko parameter ho.
  void calculate(String operator) {

    // Check form validation ...Yadi user le kunai box khali chodeko cha bhane, error message
    // dekhauncha ra return garera function lai tyahi rokcha (tala ko calculation chaldaina).
    if (!_globalKey.currentState!.validate()) return;

    // Convert String into double
    final first = double.parse(firstController.text.trim());
    final second = double.parse(secondController.text.trim());

    //dashboard ko text box ma  user le lekheko number ex add :5
    //Ti number harulai ArithmeticModel ma pathaune
    final ArithmeticModel arithmeticModel = ArithmeticModel(
      first: first,
      second: second,
    );

    //// Calculation garna model call garne ra answer lini
    final answer = arithmeticModel.calculate(operator);

    //ani UI ma answer dekhauna
    setState(() {
      if (answer == null) {
        result = operator == '/'
            ? "Cannot divide by zero"
            : "Unknown operator";
      } else {
        result = "$answer";
      }
    });
  }

  // Dispose controllers
  @override
  void dispose() {
    firstController.dispose();
    secondController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 149, 168, 183),

      appBar: AppBar(
        title: const Text("Arithmetic Operation"),
        centerTitle: true,
      ),

      body: Form(
        key: _globalKey,
        child: Padding(
          padding: const EdgeInsets.all(8),

          child: SingleChildScrollView(
            child: Column(
              children: [

                MyTextFormFiledWidget(
                  controller: firstController,
                  labelText: "Enter first no",
                  errorText: "Please enter first no",
                ),

                gap,

                MyTextFormFiledWidget(
                  controller: secondController,
                  labelText: "Enter second no",
                  errorText: "Please enter second no",
                ),

                MyButtonWidget(
                  text: "Add",
                  onPressed: () => calculate('+'),
                ),

                gap,

                MyButtonWidget(
                  text: "Subtract",
                  onPressed: () => calculate('-'),
                ),

                gap,

                MyButtonWidget(
                  text: "Divide",
                  onPressed: () => calculate('/'),
                ),

                gap,

                MyButtonWidget(
                  text: "Multiply",
                  onPressed: () => calculate('*'),
                ),

                gap,

                Text(
                  result ?? "Result will appear here",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
