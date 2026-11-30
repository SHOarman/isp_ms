# MS SJ ENTERPRISE — ISP Website (`isp_ms`)

A responsive Flutter Web landing page for **MS SJ ENTERPRISE**, an Internet Service Provider (ISP) based in Ukhiya, Cox's Bazar.

---

## Features

- **Bilingual Support (`EN | বাংলা`)**: Instant language toggle in the top navigation bar across all sections.
- **Controller-Based Stateless Architecture**: Built with `StatelessWidget`s powered by `HomeController` (`ChangeNotifier` + `ListenableBuilder`) and `ValueNotifier` — no `StatefulWidget` used.
- **Responsive Layout**: Adapts cleanly across Desktop (`>= 1024px`, 4-column pricing grid), Tablet (`600px–1023px`, 2-column grid), and Mobile (`< 600px`, 1-column grid with navigation drawer).
- **Animated Web Pre-Loader**: Custom real-time 4-bar Wi-Fi connecting animation (`1 → 2 → 3 → 4`) in `web/index.html` replacing the default white loading screen, plus a matching reusable `WifiConnectingLoader` widget.
- **Smooth Section Navigation & Active Highlight**: Clicking **Home**, **Packages**, **About Us**, or **Contact** smoothly scrolls to the target section and highlights the active section.
- **Clickable Contact Actions**:
  - Phone numbers (`09611 289289`, `01898 840641`, `01898 840642`) launch the device dialer (`tel:`).
  - Email addresses (`contact@mssjenterprise.com`, `mssjenterprise@gmail.com`) launch the email client (`mailto:`).
- **Custom Branding & Icons**: Custom PNG icons across navbar, hero, package cards, footer, and browser favicon/PWA icons.

---

## Internet Packages

| Plan (BN) | Plan (EN) | Speed | Monthly Price |
| :--- | :--- | :---: | :---: |
| স্টার্টার প্ল্যান | Starter Plan | 20 Mbps | ৳520/month |
| ইকোনমি প্ল্যান | Economy Plan | 35 Mbps | ৳730/month |
| লাইট প্ল্যান | Lite Plan | 36 Mbps | ৳840/month |
| বেসিক প্ল্যান | Basic Plan | 50 Mbps | ৳1,050/month |
| স্ট্যান্ডার্ড প্ল্যান | Standard Plan | 60 Mbps | ৳1,570/month |
| অ্যাডভান্স প্ল্যান | Advance Plan | 70 Mbps | ৳2,100/month |
| স্মার্ট প্ল্যান | Smart Plan | 80 Mbps | ৳2,625/month |
| প্রিমিয়াম প্ল্যান | Premium Plan | 90 Mbps | ৳3,150/month |
| হাই স্পিড প্ল্যান | High Speed Plan | 100 Mbps | ৳3,670/month |
| আল্ট্রা প্ল্যান | Ultra Plan | 110 Mbps | ৳4,200/month |
| ম্যাক্স প্ল্যান | Max Plan | 140 Mbps | ৳6,300/month |

---

## Project Structure

```text
lib/
├── main.dart                                  # App entry point & MaterialApp setup
├── core/
│   ├── constants/
│   │   ├── app_assets.dart                    # PNG icon asset paths
│   │   ├── app_colors.dart                    # Brand & UI color palette
│   │   └── app_strings.dart                   # Localized Bengali & English strings
│   ├── data/
│   │   └── packages_data.dart                 # 11 internet package definitions
│   └── theme/
│       └── app_theme.dart                     # Material 3 theme & Hind Siliguri font
├── general_widget/
│   ├── hover_card.dart                        # Stateless web hover elevation card
│   ├── primary_button.dart                    # Branded CTA button
│   ├── section_title.dart                     # Centered heading with side dividers
│   └── wifi_connecting_loader.dart            # Stateless 4-bar Wi-Fi loader widget
├── presention/
│   ├── models/
│   │   └── internet_package_model.dart        # Package data model
│   └── home/
│       ├── controller/
│       │   └── home_controller.dart           # ChangeNotifier for state & scrolling
│       ├── home_page.dart                     # Main landing page
│       └── widgets/
│           ├── navbar_section.dart            # Top bar, links, EN|বাংলা toggle, CTA
│           ├── hero_section.dart              # Headline, subtitle, CTA, router art
│           ├── packages_section.dart          # Responsive pricing grid
│           ├── package_card.dart              # Individual package card
│           ├── about_section.dart             # About Us section with highlight
│           └── footer_section.dart            # Address, clickable phones & emails
└── utils/
    ├── launcher_helper.dart                   # tel: and mailto: URL launchers
    └── responsive.dart                        # Desktop/tablet/mobile breakpoints

assets/
├── icon/                                      # PNG & SVG icons
└── backround/                                 # Background assets

web/
├── index.html                                 # Animated Wi-Fi web pre-loader
├── favicon.png                                # Browser tab Wi-Fi icon
└── icons/                                     # PWA icons
```

---

## Tech Stack & Packages

- **Flutter** (SDK `^3.9.2`)
- [`google_fonts`](https://pub.dev/packages/google_fonts) — `Hind Siliguri` for crisp Bengali & English typography
- [`url_launcher`](https://pub.dev/packages/url_launcher) — Click-to-call (`tel:`) and click-to-email (`mailto:`)
- [`flutter_svg`](https://pub.dev/packages/flutter_svg) — SVG rendering support

---

## Getting Started

1. **Install dependencies:**
   ```bash
   flutter pub get
   ```

2. **Run on Chrome (Web):**
   ```bash
   flutter run -d chrome
   ```

3. **Build for Web production:**
   ```bash
   flutter build web --release
   ```

4. **Run static analysis & tests:**
   ```bash
   flutter analyze
   flutter test
   ```

---

## Contact Information

- **Address:** Chowdhury market, Faliapara road, Walapalong, Ukhiya, Cox's Bazar
- **Contact Numbers:** `09611 289289`, `01898 840641`
- **Billing Number:** `01898 840642`
- **Email:** `contact@mssjenterprise.com`, `mssjenterprise@gmail.com`
