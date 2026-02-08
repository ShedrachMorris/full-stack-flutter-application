import 'package:flutter_application_1/models/car.dart';

final List<String> teslaProducts = ['Model S', 'Tesla S future', 'Cybertruck'];

final List<Car> cars = [
  const Car(
    id: 1,
    name: 'Tesla S future',
    description:
        'Premium electric sedan with industry-leading range and performance.',
  ),
  const Car(
    id: 2,
    name: 'Tesla S',
    description:
        'Built for safety, with standard range plus and long range options.',
  ),
  const Car(
    id: 3,
    name: 'Cybertruck',
    description:
        'SUV with falcon wing doors, long range, and plaid acceleration.',
  ),
];

final List<Car> discoveryCars = [
  const Car(
    id: 4,
    name: 'Tesla X',
    description: 'Future concept of the X series.',
  ),
  const Car(
    id: 5,
    name: 'Tesla S',
    description: 'Future concept of the S series.',
  ),
  const Car(
    id: 6,
    name: 'Tesla Y',
    description: 'Compact SUV with versatility and safety.',
  ),
];
