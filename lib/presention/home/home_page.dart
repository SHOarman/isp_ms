import 'package:flutter/material.dart';
import 'package:isp_ms/core/constants/app_colors.dart';
import 'package:isp_ms/core/constants/app_strings.dart';
import 'package:isp_ms/presention/home/controller/home_controller.dart';
import 'package:isp_ms/presention/home/widgets/about_section.dart';
import 'package:isp_ms/presention/home/widgets/footer_section.dart';
import 'package:isp_ms/presention/home/widgets/hero_section.dart';
import 'package:isp_ms/presention/home/widgets/navbar_section.dart';
import 'package:isp_ms/presention/home/widgets/packages_section.dart';

/// Main landing page driven by [HomeController] without StatefulWidget.
class HomePage extends StatelessWidget {
  HomePage({super.key});

  final HomeController _controller = HomeController();

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        final isBn = _controller.isBn;

        return Scaffold(
          key: _controller.scaffoldKey,
          endDrawer: Drawer(
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Padding(
                    padding: EdgeInsets.all(20),
                    child: Text(
                      AppStrings.brandName,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    title: Text(AppStrings.navHome(isBn)),
                    onTap: () {
                      Navigator.pop(context);
                      _controller.scrollToSection(0);
                    },
                  ),
                  ListTile(
                    title: Text(AppStrings.navPackages(isBn)),
                    onTap: () {
                      Navigator.pop(context);
                      _controller.scrollToSection(1);
                    },
                  ),
                  ListTile(
                    title: Text(AppStrings.navAbout(isBn)),
                    onTap: () {
                      Navigator.pop(context);
                      _controller.scrollToSection(2);
                    },
                  ),
                  ListTile(
                    title: Text(AppStrings.navContact(isBn)),
                    onTap: () {
                      Navigator.pop(context);
                      _controller.scrollToSection(3);
                    },
                  ),
                ],
              ),
            ),
          ),
          body: Column(
            children: [
              NavbarSection(
                isBn: isBn,
                activeIndex: _controller.activeNavIndex,
                onNavTap: _controller.scrollToSection,
                onToggleLanguage: _controller.toggleLanguage,
                onContactTap: () => _controller.scrollToSection(3),
                onMenuTap: _controller.openDrawer,
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      HeroSection(
                        key: _controller.homeKey,
                        isBn: isBn,
                        onViewPackagesTap: () => _controller.scrollToSection(1),
                      ),
                      PackagesSection(
                        key: _controller.packagesKey,
                        isBn: isBn,
                      ),
                      AboutSection(
                        key: _controller.aboutKey,
                        isBn: isBn,
                        isHighlighted: _controller.activeNavIndex == 2,
                      ),
                      FooterSection(
                        key: _controller.contactKey,
                        isBn: isBn,
                        isHighlighted: _controller.activeNavIndex == 3,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
