 
import 'package:material_ui/material_ui.dart';
import 'package:second_flutter_app/pages/area_of_circle_page.dart';
import 'package:second_flutter_app/pages/arithmetic_page.dart';
import 'package:second_flutter_app/pages/simple_interest_page.dart';

//navigation
class DashboardPage extends StatelessWidget {
  const new({super.key});
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"), centerTitle: true,
      ),
  body: Padding(
    padding: .all(8),
    child: Column(
     children: [
      SizedBox(
        width: double.infinity,
        child: ElevatedButton(onPressed: (){
          //navigation  push bhaneko chai yeuta screen mathi arko screen stack garna lai
          Navigator.push(context,
          MaterialPageRoute(builder: (context) => ArithmeticPage()),
          );
        }, child: Text("Arithmetic")),
      ),
      SizedBox(
        width: double.infinity,
        child: ElevatedButton(onPressed: (){
           Navigator.push(context,
          MaterialPageRoute(builder: (context) => SimpleinterestPage()),
          );
        }, child: Text("Simple Interest")),
      ),
      SizedBox(
        width: double.infinity,
        child: ElevatedButton(onPressed: (){ Navigator.push(context,
          MaterialPageRoute(builder: (context) => AreaofcirclePage()), //navigate huna
          );}, child: Text("Area of Circle")),
      ),
     ],
    ),
  )
    );
  }
}