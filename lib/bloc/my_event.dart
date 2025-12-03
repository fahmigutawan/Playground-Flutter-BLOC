abstract class MyEvent {}

class LoadProducts extends MyEvent {
  final int page;
  LoadProducts({required this.page});
}