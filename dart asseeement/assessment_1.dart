// Task 3: Function to demonstrate Final vs Const
DateTime getCurrentTime() => DateTime.now();

void main() {
  // Task 1: late keyword
  // اخترنا late لأننا نعرف أن المتغير سيتم تهيئته قبل الاستخدام، 
  // ولكن ليس بالضرورة لحظة الإعلان عنه (مثلاً انتظار بيانات من مستخدم).
  late String userProfile;
  userProfile = "Ali Abdullah Saeed - Flutter Developer";
  print("Profile: $userProfile");

  // Task 2: const vs final
  const String appVersion = "1.0.0+1"; // ثابته تماماً وقت التجميع (Compile-time)
  final DateTime loginTime = DateTime.now(); // تُحدد قيمتها وقت التشغيل (Run-time)
  
  print("Version: $appVersion, Login: $loginTime");

  // Task 3: Difference
  final time1 = getCurrentTime(); // مقبول: لأن final ترضى بقيم وقت التشغيل.
  // const time2 = getCurrentTime(); // خطأ: const تتطلب قيمة معروفة وقت التجميع فقط.
  print("Final time: $time1");
}