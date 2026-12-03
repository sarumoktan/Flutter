import 'package:material_ui/material_ui.dart';
import 'package:second_flutter_app/widgets/my_button_widget.dart';
import 'package:second_flutter_app/widgets/my_textformfield_widget.dart';

// StatefulWidget
class AreaofcirclePage extends StatefulWidget {
  const AreaofcirclePage({super.key});

  @override
  State<AreaofcirclePage> createState() => _AreaofcirclePageState();
}

class _AreaofcirclePageState extends State<AreaofcirclePage> {

  // Controller: Store radius input value
  final TextEditingController radiusController = TextEditingController();

  // Store result
  String? result;

  // Space between widgets
  final gap = const SizedBox(height: 8);

  // Form key
  final _globalKey = GlobalKey<FormState>();

  // Calculation function
  void calculate() {

    // Check validation
    if (!_globalKey.currentState!.validate()) return;

    // Convert String into double
    final radius = double.parse(radiusController.text.trim());

    // Create model object
    final AreaofcircleModel areaofcircleModel =
        AreaofcircleModel(radius: radius);

    // Call calculate method
    final answer = areaofcircleModel.calculate();

    // Update UI
    setState(() {
      result = "Area : ${answer.toStringAsFixed(2)}";
    });
  }

  // Dispose controller
  @override
  void dispose() {
    radiusController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 102, 125, 142),

      // AppBar
      appBar: AppBar(
        title: const Text("Area of Circle"),
        centerTitle: true,
      ),

      // Body
      body: Form(
        key: _globalKey,
        child: Padding(
          padding: const EdgeInsets.all(8),

          child: SingleChildScrollView(
            child: Column(
              children: [

                // Radius TextField
                MyTextFormFiledWidget(
                  controller: radiusController,
                  labelText: "Enter radius",
                  errorText: "Please enter radius",
                ),

                gap,

                // Calculate Button
                MyButtonWidget(
                  text: "Calculate Area",
                  onPressed: () => calculate(),
                ),

                gap,

                // Display Result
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

// Model class
class AreaofcircleModel {

  // Variable
  final double radius;

  // Constructor
  AreaofcircleModel({
    required this.radius,
  });

  // Calculation method
  double calculate() {
    return 3.14 * radius * radius;
  }
}
