SR LIVE Android starter project

এটি SR LIVE-এর প্রাথমিক UI ডেমো প্রজেক্ট। লাইভ স্ট্রিমিং, ভিডিও কল,
সার্ভার, লগইন, কয়েন এবং bKash/Nagad/Rocket পেমেন্ট এখনো সংযুক্ত নয়।

APK বানানোর সহজ উপায় (কম্পিউটার):
1. Flutter SDK এবং Android Studio ইনস্টল করুন।
2. এই ফোল্ডারটি খুলে Terminal-এ চালান:
   flutter pub get
   flutter build apk --release
3. APK পাবেন:
   build/app/outputs/flutter-apk/app-release.apk

GitHub Actions দিয়ে:
1. ZIP-টি GitHub-এ নতুন repository-তে upload করুন।
2. Actions tab খুলুন।
3. "Build SR LIVE APK" workflow নির্বাচন করে Run workflow চাপুন।
4. কাজ শেষ হলে Artifacts থেকে sr-live-release-apk.zip নামিয়ে APK বের করুন।
