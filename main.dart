void main() {
  // 1. تعريف قائمة قابلة لأن تكون null
  List<String>? studentNames;

  // 7. التعامل مع حالة null قبل الإسناد
  if (studentNames == null) {
    print('القائمة حاليًا null، هنضيف لها أسماء...');
  }

  // 2. إسناد 5 أسماء طلاب على الأقل
  studentNames = ['kamal','adaham','omar', 'ahmed', 'omar'];

  // 3 و 4. إضافة اسم وحذف اسم
  studentNames.add('ahmed');
  studentNames.remove('omar');

  // 5. طباعة عدد الطلاب بأمان
  print('عدد الطلاب: ${studentNames?.length ?? 0}');

  // 6. طباعة اسم أول طالب بأمان
  final firstStudent =
      (studentNames != null && studentNames.isNotEmpty)
          ? studentNames.first
          : 'لا يوجد طلاب';
  print('أول طالب: $firstStudent');

  // اختبار حالة null بدون كراش
  studentNames = null;
  print('بعد التفريغ - العدد: ${studentNames?.length ?? 0}');
  final afterClear =
      (studentNames != null && studentNames.isNotEmpty)
          ? studentNames.first
          : 'القائمة null';
  print('بعد التفريغ - الأول: $afterClear');
}
 
 void () {
  // 1. تعريف Set يقبل null
  Set<int>? numbers;

  // 6. التعامل مع حالة null بأمان قبل التهيئة
  if (numbers == null) {
    print('الـ Set حاليًا null، هنعمل له تهيئة...');
    numbers = <int>{};
  }

  // 2. إضافة الأرقام (بما فيها التكرارات)
  numbers.addAll([10, 20, 30, 10, 40, 20]);

  // 3. طباعة الـ Set وملاحظة عدم وجود تكرار
  print('محتوى الـ Set: $numbers'); // {10, 20, 30, 40}

  // 4. التحقق من وجود الرقم 30
  final has30 = numbers.contains(30);
  print('هل 30 موجود؟ $has30');

  // 5. حذف الرقم 20
  final removed20 = numbers.remove(20);
  print('تم حذف 20؟ $removed20');
  print('بعد الحذف: $numbers');

  // اختبار إضافي لحالة null مع safe call
  numbers = null;
  print('بعد التفريغ - هل 30 موجود؟ ${numbers?.contains(30) ?? false}');
}
void main() {
  // 1. تعريف Map يقبل null
  Map<String, double>? productPrices;

  // 2. تهيئة الخريطة وإضافة 3 منتجات بأسعارهم
  productPrices = {
    'Laptop': 25000.0,
    'Mouse': 450.0,
    'Keyboard': 1200.0,
  };

  // 3. طباعة كل أسماء المنتجات (المفاتيح)
  print('Products: ${productPrices.keys}');

  // 4. طباعة سعر منتج محدد
  print('Laptop price: ${productPrices['Laptop'] ?? 0.0}');

  // 5. تجربة الوصول لمنتج غير موجود
  print('Monitor price (raw): ${productPrices['Monitor']}'); // null

  // 6. قيمة افتراضية 0.0 عند عدم وجود المنتج أو لو الـ Map بقى null
  print('Monitor price (safe): ${productPrices['Monitor'] ?? 0.0}');

  productPrices = null;
  print('After null - Laptop price: ${productPrices?['Laptop'] ?? 0.0}');
}



void greetUser(String? name) {
  if (name != null && name.trim().isNotEmpty) {
    print('Hello, $name!');
  } else {
    print('Hello, Guest!');
  }
}

void main() {
  greetUser('Omar');
  greetUser('Sara');
  greetUser(null);
}
