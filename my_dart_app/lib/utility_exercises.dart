// lib/utility_exercises.dart

import 'package:intl/intl.dart';

// Định nghĩa class Product cho Bài 7
class Product {
  final String name;
  final String category;
  final double price;

  Product(this.name, this.category, {this.price = 0.0});

  @override
  String toString() => 'Product(name: $name, category: $category)';
}


// -------------------------------------------------------------------
// PHẦN 1: XỬ LÝ CHUỖI & ĐỊNH DẠNG (STRING MANIPULATION)
// -------------------------------------------------------------------

/// Bài 1: Chuẩn hóa tên người dùng
/// Xóa khoảng trắng thừa, viết hoa chữ cái đầu mỗi từ.
String normalizeName(String fullName) {
  if (fullName.isEmpty) return '';

  // 1. Xóa khoảng trắng thừa ở đầu/cuối và giữa các từ
  String trimmedName = fullName.trim();
  String singleSpaceName = trimmedName.replaceAll(RegExp(r'\s+'), ' ');

  // 2. Xử lý từng từ: viết hoa chữ cái đầu, các chữ còn lại viết thường
  List<String> words = singleSpaceName.split(' ');
  List<String> capitalizedWords = words.map((word) {
    if (word.isEmpty) return '';
    return word[0].toUpperCase() + word.substring(1).toLowerCase();
  }).toList();

  // 3. Nối lại thành chuỗi
  return capitalizedWords.join(' ');
}

/// Bài 2: Kiểm tra mật khẩu mạnh (Password Validator)
/// Yêu cầu: 8 ký tự, 1 hoa, 1 thường, 1 số, 1 đặc biệt.
bool validatePassword(String password) {
  if (password.isEmpty) return false;

  List<String> errors = [];
  bool isValid = true;

  if (password.length < 8) {
    errors.add('Mật khẩu phải có ít nhất 8 ký tự.');
    isValid = false;
  }
  if (!password.contains(RegExp(r'[A-Z]'))) {
    errors.add('Mật khẩu phải chứa ít nhất 1 chữ cái viết hoa.');
    isValid = false;
  }
  if (!password.contains(RegExp(r'[a-z]'))) {
    errors.add('Mật khẩu phải chứa ít nhất 1 chữ cái viết thường.');
    isValid = false;
  }
  if (!password.contains(RegExp(r'[0-9]'))) {
    errors.add('Mật khẩu phải chứa ít nhất 1 chữ số.');
    isValid = false;
  }
  if (!password.contains(RegExp(r'[@#$%^&+=!]'))) {
    errors.add('Mật khẩu phải chứa ít nhất 1 ký tự đặc biệt (@, #, $...).');
    isValid = false;
  }

  if (!isValid) {
    print('Mật khẩu yếu. Các lỗi cần khắc phục:');
    errors.forEach((e) => print('- $e'));
  } else {
    print('Mật khẩu mạnh! ✅');
  }

  return isValid;
}

/// Bài 3: Kiểm tra từ đảo (Anagram)
bool isAnagram(String s1, String s2) {
  // Hàm phụ chuẩn hóa và sắp xếp chuỗi
  String sortString(String s) {
    if (s.isEmpty) return '';
    // Chuyển về chữ thường, xóa khoảng trắng, tách ký tự, sắp xếp, nối lại.
    return s.toLowerCase().replaceAll(' ', '').split('')..sort().join();
  }

  return sortString(s1) == sortString(s2);
}


// -------------------------------------------------------------------
// PHẦN 2: XỬ LÝ MẢNG & DANH SÁCH (LIST & ARRAY)
// -------------------------------------------------------------------

/// Bài 4: Tìm số lớn thứ hai (Second Largest)
int findSecondLargest(List<int> numbers) {
  if (numbers.length < 2) {
    throw Exception('List must contain at least 2 elements.');
  }

  int max1 = numbers[0]; 
  int max2 = numbers[0];

  for (int number in numbers) {
    if (number > max1) {
      max2 = max1;
      max1 = number;
    } else if (number > max2 && number < max1) {
      max2 = number;
    }
  }

  if (max1 == max2) {
    throw Exception('All elements are the same.');
  }
  
  return max2;
}

/// Bài 5: Di chuyển số 0 (Move Zeros)
/// Di chuyển 0 về cuối, giữ nguyên thứ tự các số khác 0.
List<int> moveZeros(List<int> nums) {
  int k = 0; // Con trỏ theo dõi vị trí chèn số khác 0

  // 1. Copy các số khác 0 lên đầu list
  for (int i = 0; i < nums.length; i++) {
    if (nums[i] != 0) {
      nums[k] = nums[i];
      k++;
    }
  }

  // 2. Điền số 0 vào các vị trí còn lại
  for (int i = k; i < nums.length; i++) {
    nums[i] = 0;
  }

  return nums;
}

/// Bài 6: Tìm phần tử còn thiếu (Missing Number)
int findMissingNumber(List<int> numbers) {
  int n = numbers.length + 1; // Số lớn nhất trong dãy (nếu đủ)

  // 1. Tổng lý thuyết: Sn = n * (n + 1) / 2
  int expectedSum = (n * (n + 1) ~/ 2); // ~/ là phép chia lấy phần nguyên

  // 2. Tổng thực tế của list đã cho
  int actualSum = numbers.reduce((a, b) => a + b);

  // 3. Số bị thiếu
  return expectedSum - actualSum;
}


// -------------------------------------------------------------------
// PHẦN 3: CẤU TRÚC DỮ LIỆU & LOGIC (MAP & SET)
// -------------------------------------------------------------------

/// Bài 7: Nhóm sản phẩm theo danh mục (Grouping Data)
Map<String, List<Product>> groupProductsByCategory(List<Product> products) {
  Map<String, List<Product>> groupedMap = {};

  for (var product in products) {
    String category = product.category;

    // Nếu category đã tồn tại, thêm product vào list đó.
    // Nếu chưa tồn tại, khởi tạo list mới.
    groupedMap.update(
      category, 
      (list) {
        list.add(product);
        return list;
      },
      ifAbsent: () => [product]
    );
  }

  return groupedMap;
}

/// Bài 8: Tìm giao của hai danh sách (Intersection)
List<int> findIntersection(List<int> list1, List<int> list2) {
  // Chuyển List thành Set để tận dụng hàm intersection() và loại bỏ trùng lặp
  Set<int> set1 = Set<int>.from(list1);
  Set<int> set2 = Set<int>.from(list2);

  Set<int> intersectionSet = set1.intersection(set2);

  // Chuyển kết quả về lại List
  return intersectionSet.toList();
}


// -------------------------------------------------------------------
// PHẦN 4: THUẬT TOÁN THỰC TẾ (ADVANCED)
// -------------------------------------------------------------------

/// Bài 9: Tính số ngày công (Working Days Calculator)
/// Loại bỏ Thứ 7 và Chủ Nhật.
int calculateWorkingDays(DateTime startDate, DateTime endDate) {
  if (startDate.isAfter(endDate)) {
    return 0;
  }

  int workingDays = 0;
  DateTime currentDay = DateTime(startDate.year, startDate.month, startDate.day);

  while (currentDay.isBefore(endDate) || currentDay.isAtSameMomentAs(endDate)) {
    int dayOfWeek = currentDay.weekday; // 1=Mon, ..., 6=Sat, 7=Sun

    if (dayOfWeek != DateTime.saturday && dayOfWeek != DateTime.sunday) {
      workingDays++;
    }

    // Di chuyển sang ngày tiếp theo
    currentDay = currentDay.add(const Duration(days: 1));
  }

  return workingDays;
}

/// Bài 10: Chuyển đổi số thành chữ đọc tiền (Number to Words)
String numberToVietnameseWords(int number) {
  if (number < 0 || number >= 1000000000) {
    return 'Phạm vi hỗ trợ là [0, 999,999,999]';
  }
  if (number == 0) return 'Không';

  const Map<int, String> units = {
    0: 'không', 1: 'một', 2: 'hai', 3: 'ba', 4: 'bốn',
    5: 'năm', 6: 'sáu', 7: 'bảy', 8: 'tám', 9: 'chín'
  };
  const List<String> groupNames = ['', 'nghìn', 'triệu'];

  // Hàm đọc số có 3 chữ số
  String readHundreds(int num) {
    if (num == 0) return '';
    
    int h = num ~/ 100; // Hàng trăm
    int t = (num % 100) ~/ 10; // Hàng chục
    int u = num % 10; // Hàng đơn vị

    String result = '';

    if (h > 0) {
      result += '${units[h]} trăm';
    }

    if (t > 1) {
      result += ' ${units[t]} mươi';
    } else if (t == 1) {
      result += ' mười';
    } else if (h > 0 && u > 0) {
      result += ' lẻ';
    }

    if (u > 0) {
      String unitWord = units[u]!;
      if (u == 5 && t != 0) {
        unitWord = 'lăm';
      } else if (u == 1 && t > 0 && t != 1) {
        unitWord = 'mốt';
      }
      
      result += ' $unitWord';
    }

    return result.trim();
  }

  String finalResult = '';
  int tempNumber = number;
  int groupIndex = 0;

  while (tempNumber > 0) {
    int group = tempNumber % 1000;
    tempNumber ~/= 1000;

    String words = readHundreds(group);

    if (words.isNotEmpty) {
      String groupName = groupNames[groupIndex];
      // Đảm bảo không có khoảng trắng thừa
      finalResult = '$words ${groupName.isEmpty ? '' : groupName} $finalResult';
    }
    
    groupIndex++;
  }

  finalResult = finalResult.trim();
  // Viết hoa chữ cái đầu tiên
  return finalResult[0].toUpperCase() + finalResult.substring(1);
}