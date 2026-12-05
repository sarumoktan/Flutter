 
import 'package:material_ui/material_ui.dart';
 
class MyTextFormFiledWidget extends StatelessWidget {
  const new({
    super.key,
    required this.controller,
    required this.labelText,
    required this.errorText,
    this.isObscure = false,
  });
 
  final TextEditingController controller;
  final String labelText;
  final String errorText;
  final bool isObscure; //hide garna tya lekhekeo haru like in password
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: isObscure,
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: labelText,
        border: OutlineInputBorder(),
        prefixIcon: Icon(Icons.numbers),  //for agadi ko lai
        suffixIcon: IconButton(onPressed: (){controller.clear();}, //pacahdi ko lagi remove garna
         icon: Icon(Icons.clear),),
         enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(
            color: const Color.fromARGB(255, 155, 39, 176),
          ),
         ),
          focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(
            color: const Color.fromARGB(255, 155, 39, 176),
          ),
         ),
         errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(
            color: const Color.fromARGB(255, 176, 39, 39),
          ),
         ),
         focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(
            color: const Color.fromARGB(255, 176, 39, 39),
          )
         )
        ),
        cursorColor: Colors.purple,
        validator: (value){
          //validation
 
   if (value==null || value.isEmpty){
                    return errorText;
                  }
                  return null;
}
       
    );
  }
}