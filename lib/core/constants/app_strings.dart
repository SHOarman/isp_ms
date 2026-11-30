/// Localized strings supporting Bengali (bn) and English (en) toggle.
class AppStrings {
  AppStrings._();

  static const String brandName = 'MS SJ ENTERPRISE';
  static const String brandTagline =
      "Internet Service Provider | Ukhiya, Cox's Bazar";

  static String navHome(bool isBn) => isBn ? 'হোম' : 'Home';
  static String navPackages(bool isBn) => isBn ? 'প্যাকেজ' : 'Packages';
  static String navAbout(bool isBn) => isBn ? 'আমাদের সম্পর্কে' : 'About Us';
  static String navContact(bool isBn) => isBn ? 'যোগাযোগ' : 'Contact';
  static String contactUsBtn(bool isBn) => isBn ? 'যোগাযোগ করুন' : 'Contact Us';

  static String heroTitle(bool isBn) =>
      isBn ? 'সহজ ও নির্ভরযোগ্য ইন্টারনেট' : 'Simple & Reliable Internet';
  static String heroSubtitle(bool isBn) => isBn
      ? 'বাসা ও পরিবেশের জন্য স্থিতিশীল ইন্টারনেট সেবা'
      : 'Stable internet service for home and environment';
  static String viewPackagesBtn(bool isBn) =>
      isBn ? 'প্যাকেজ দেখুন' : 'View Packages';

  static String packagesSectionTitle(bool isBn) =>
      isBn ? 'ইন্টারনেট প্যাকেজ' : 'Internet Packages';

  static List<String> defaultFeatures(bool isBn) => isBn
      ? const [
          'সেরা ও দ্রুত সেবা',
          'ভালো মানের ইন্টারনেট',
          'দ্রুত ও নির্ভরযোগ্য সার্ভিস',
          'দামের সঙ্গে ৫% ভ্যাট অন্তর্ভুক্ত',
        ]
      : const [
          'Best & Fast Service',
          'Good Quality Internet',
          'Fast & Reliable Service',
          'Price includes 5% VAT',
        ];

  static String addressTitle(bool isBn) => isBn ? 'ঠিকানা' : 'Address';
  static const String addressValue =
      "Chowdhury market, Faliapara road,\nWalapalong, Ukhiya, Cox's Bazar";

  static String contactNumberTitle(bool isBn) =>
      isBn ? 'যোগাযোগের নম্বর' : 'Contact Number';
  static const String contactNumbers = '09611 289289\n01898 840641';

  static String billingNumberTitle(bool isBn) =>
      isBn ? 'বিলিং নম্বর' : 'Billing Number';
  static const String billingNumber = '01898 840642';

  static String emailTitle(bool isBn) => isBn ? 'ইমেইল' : 'Email';
  static const String emailAddresses =
      'contact@mssjenterprise.com\nmssjenterprise@gmail.com';

  static String aboutSectionTitle(bool isBn) =>
      isBn ? 'আমাদের সম্পর্কে' : 'About Us';
  static String aboutParagraph1(bool isBn) => isBn
      ? 'MS SJ Enterprise উখিয়া, কক্সবাজারে বাসা ও ব্যবসার জন্য নির্ভরযোগ্য ব্রডব্যান্ড ইন্টারনেট সেবা প্রদান করে। আমরা গ্রাহকদের প্রয়োজন অনুযায়ী বিভিন্ন গতির প্যাকেজ, স্থিতিশীল সংযোগ এবং সহায়ক কাস্টমার সাপোর্ট দেওয়ার চেষ্টা করি।'
      : "MS SJ Enterprise provides reliable broadband internet service for homes and businesses in Ukhiya, Cox's Bazar. We strive to offer packages at various speeds, stable connections, and helpful customer support tailored to our customers' needs.";
  static String aboutParagraph2(bool isBn) => isBn
      ? 'আমাদের লক্ষ্য হলো সহজ প্যাকেজ ও মানসম্মত সেবার মাধ্যমে ঘরে এবং কর্মস্থলে নিরবচ্ছিন্ন ইন্টারনেট পৌঁছে দেওয়া।'
      : 'Our goal is to deliver uninterrupted internet to homes and workplaces through simple packages and quality service.';
}
