import 'package:material_ui/material_ui.dart';
import 'package:second_flutter_app/model/simpleinterest_model.dart';
import 'package:second_flutter_app/widgets/my_button_widget.dart';
import 'package:second_flutter_app/widgets/my_textformfield_widget.dart';

class SimpleinterestPage extends StatefulWidget {
  const new({super.key});
 
  @override
  State<SimpleinterestPage> createState() => _SimpleinterestPageState();
}
// Principal amount, rate ra time ko input store garna controllers banayeko.
class _SimpleinterestPageState extends State<SimpleinterestPage> {
  final TextEditingController principalController = TextEditingController();
  final TextEditingController rateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
 
  String? result;
 
  final gap = SizedBox(height: 8);
 
  // Calculation
  void calculate() {
    if (!_globalKey.currentState!.validate()) return;
 
    final principal = double.parse(principalController.text.trim());
    final rate = double.parse(rateController.text.trim());
    final time = double.parse(timeController.text.trim());
 
    final SimpleinterestModel simpleinterestModel =
        SimpleinterestModel(
      principal: principal,
      rate: rate,
      time: time,
    );
 
    final answer = simpleinterestModel.calculate();
 
    setState(() {
      result = "Simple Interest : ${answer.toStringAsFixed(2)}";
    });
  }
 
 // Form ko validation check garna key create gareko.
  final _globalKey = GlobalKey<FormState>();
 
  @override
  void dispose() {
    principalController.dispose();
    rateController.dispose();
    timeController.dispose();
    super.dispose();
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 96, 133, 161),
      appBar: AppBar(
        title: Text("Simple Interest"),
        centerTitle: true,
      ),
 
      body: Form(
        key: _globalKey,
        child: Padding(
          padding: EdgeInsets.all(8),
          child: SingleChildScrollView(
            child: Column(
              children: [
                MyTextFormFiledWidget(
                  controller: principalController,
                  labelText: "Enter principal amount",
                  errorText: "Please enter principal amount",
                ),
 
                gap,
 
                MyTextFormFiledWidget(
                  controller: rateController,
                  labelText: "Enter rate",
                  errorText: "Please enter rate",
                ),
 
                gap,
 
                MyTextFormFiledWidget(
                  controller: timeController,
                  labelText: "Enter time (in years)",
                  errorText: "Please enter time",
                ),
 
                gap,
 
                MyButtonWidget(
                  text: "Calculate Interest",
                  onPressed: () => calculate(),
                ),
 
                gap,
 
                Text(
                  "$result",
                  style: TextStyle(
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