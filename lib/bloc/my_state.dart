import 'package:playground_bloc/model/product.dart';
import 'package:copy_with_extension/copy_with_extension.dart';

part 'my_state.g.dart';

enum MyStateNow {
  init,
  loading,
  success
}

@CopyWith()
class MyState {
  final List<Product> products;
  final MyStateNow state;

  MyState({required this.products, required this.state});
}
