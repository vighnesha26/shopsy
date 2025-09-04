abstract class CartEvent{}
class CartAddEvent extends CartEvent{}
class IncrementQuantity extends CartEvent {
  final int index;
  IncrementQuantity(this.index);
}

class DecrementQuantity extends CartEvent {
  final int index;
  DecrementQuantity(this.index);
}
class RemoveFromCart extends CartEvent {
  final int index;
  RemoveFromCart(this.index);
}