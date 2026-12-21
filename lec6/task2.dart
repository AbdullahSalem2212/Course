void main() {
  add(10, 5);
  sub(10, 5);
  div(10, 5);
  mul(10, 5);
  div(10, 0);
}

void add(int x, int y) {
  int result = x + y;
  print("the add =$result ");
}

void sub(int x, int y) {
  int result = x - y;
  print("the subtract =$result ");
}

void mul(int x, int y) {
  int result = x * y;
  print("the multiply =$result ");
}

void div(int x, int y) {
  if (y == 0) {
    print("Error can't division by zero please enter another number");
    return;
  }
  double result = x / y;
  print("the divide =$result ");
}
