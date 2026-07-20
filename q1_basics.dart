double vatRate = 0.07;

void calcTotalPrice(int price, int qty, double discount) {
  double totalPrice = (price * qty - discount) * (1 + vatRate);
  print('Total Price: $totalPrice บาท');
  if (totalPrice > 100) {
    print('discount: ${totalPrice - 10} บาท');
  } else {
    print('No discount');
  }
}
void main() {
  final shopname = 'Dartcafe';
  print('ร้าน: $shopname');
  print('อัตราภาษี: $vatRate');
  print('-----------------------------');
  List<String> categories = ['Tea', 'Coffee', 'Juice'];
  Map<String, int> menu = {'Tea': 40, 'coffee': 60, 'juice': 55};

  print('หมวดเมนู: $categories');
  print('จำนวนหมวดหมู่ทั้งหมด: ${categories.length}');
  print('ราคาTea : ${menu['Tea']} บาท');
  print('------------------------------');

  print('เมนูราคาตั้งแต่ 50 บาทขึ้นไป');
  for (var item in menu.entries) {
    if (item.value >= 50) {
      print('${item.key} : ${item.value} บาท');
    }
  }
  print('------------------------------');
  calcTotalPrice(100, 2, 10);

  print('------------------------------');

  String? coupon = null;
  if (coupon != null) {
    print('ความยาวคูปอง: ${coupon.length}');
  } else {
    print('ความยาวคูปอง: 0');
  }

}