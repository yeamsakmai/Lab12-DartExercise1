import 'dart:io';

void main() {
  stdout.write('Enter electricity usage in kWh: ');
  double usage = double.parse(stdin.readLineSync()!);
  double total = 0;

  if (usage <= 100) {
    total = usage * 150;
  } else if (usage <= 200) {
    total = (100 * 150) + ((usage - 100) * 210);
  } else if (usage <= 300) {
    total = (100 * 150) + (100 * 210) + ((usage - 200) * 300);
  } else if (usage <= 400) {
    total = (100 * 150) + (100 * 210) + (100 * 300) + ((usage - 300) * 420);
  } else if (usage <= 500) {
    total = (100 * 150) + (100 * 210) + (100 * 300) + (100 * 420) + ((usage - 400) * 520);
  } else {
    total = (100 * 150) + (100 * 210) + (100 * 300) + (100 * 420) + (100 * 520) + ((usage - 500) * 670);
  }

  print('Total electricity bill: ${total.toStringAsFixed(2)} KHR');
}
