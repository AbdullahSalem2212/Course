abstract interface class Insurance {
  double cost(int days, double baseCost);
}

class BasicInsurance implements Insurance {
  @override
  double cost(int days, double baseCost) => days * 10.0;
}

class FullInsurance implements Insurance {
  @override
  double cost(int days, double baseCost) => baseCost * 0.20;
}

abstract class Vehicle {
  final String id;
  final String name;
  final double dailyRate;
  bool isRented = false;

  Vehicle(this.id, this.name, this.dailyRate);

  double baseCost(int days);
}

class Car extends Vehicle {
  final int seats;
  Car(super.id, super.name, super.dailyRate, this.seats);

  @override
  double baseCost(int days) => dailyRate * days + (seats > 5 ? 15 * days : 0);
}

class Motorcycle extends Vehicle {
  final int cc;
  Motorcycle(super.id, super.name, super.dailyRate, this.cc);

  @override
  double baseCost(int days) => dailyRate * days * (days >= 3 ? 0.9 : 1.0);
}

class Truck extends Vehicle {
  final double tons;
  Truck(super.id, super.name, super.dailyRate, this.tons);

  @override
  double baseCost(int days) => dailyRate * days + (tons * 12 * days);
}

class RentalAgency {
  final List<Vehicle> vehicles = [];

  void addVehicle(Vehicle v) => vehicles.add(v);

  double? rent(String id, int days, {Insurance? insurance}) {
    final v = vehicles.where((e) => e.id == id).firstOrNull;
    if (v == null || v.isRented || days <= 0) {
      print('Cannot rent $id');
      return null;
    }

    v.isRented = true;
    final base = v.baseCost(days);
    final ins = insurance?.cost(days, base) ?? 0;
    return base + ins;
  }

  void returnVehicle(String id) {
    final v = vehicles.where((e) => e.id == id).firstOrNull;
    if (v != null) v.isRented = false;
  }
}

void main() {
  RentalAgency agency = RentalAgency();
  Car c1 = Car("C10", "Corolla", 45, 5);
  Motorcycle m1 = Motorcycle("M10", "MT_07", 30, 600);
  Truck t1 = Truck("T10", "Volvo", 100, 12);
  agency.addVehicle(c1);
  agency.addVehicle(m1);
  agency.addVehicle(t1);
  print(
    'C1 (3 days, Basic): ${agency.rent("C10", 3, insurance: BasicInsurance())}',
  );
  print('M1 (3 days, No ins): ${agency.rent("M10", 3)}');
  print(
    'T1 (2 days, Full): ${agency.rent("T10", 2, insurance: FullInsurance())}',
  );

  agency.rent("C10", 1);
  agency.returnVehicle("C10");
  print('C1 again (2 days): ${agency.rent("C10", 2)}');
}
