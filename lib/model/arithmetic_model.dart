class ArithmeticModel {
  final double first;
  final double second;
  ArithmeticModel({required this.first, required this.second});
  //add
  double add()=>first + second;
  //calculation logic lai ui bata chutauna
  double subtract() => first-second;
  double multiply() => first*second;
  double? divide(){
    if (second == 0)return null;
    return first/second;
  }
  double? calculate(String operator){
     switch(operator){
              case '+':
            return add(); // Operator anusar method call garera calculate bhayeko result return garna.
             
               case '-':
              return subtract();
             
               case '/':
               return divide();
             
           
               case '*':
              return multiply();
             
              default:
              return null;
             
             }
           
             
  }
}
 