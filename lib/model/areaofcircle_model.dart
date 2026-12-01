class AreaofcircleModel {
  final double radius;
 
  AreaofcircleModel({required this.radius});
 
  double calculate() {
    return 3.14 * radius * radius;
  }
}