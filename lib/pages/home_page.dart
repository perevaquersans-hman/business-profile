import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/about_section.dart';
import '../components/contact_section.dart';
import '../components/footer.dart';
import '../components/hero_section.dart';
import '../components/navbar.dart';
import '../components/projects_section.dart';
import '../components/resume_section.dart';
import '../components/services_section.dart';
import '../components/success_stories_section.dart';

class HomePage extends StatelessComponent {
  const HomePage({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'portfolio-app', [
      const Navbar(),
      main_([
        const HeroSection(),
        const AboutSection(),
        const ServicesSection(),
        const ProjectsSection(),
        const SuccessStoriesSection(),
        const ResumeSection(),
        const ContactSection(),
      ]),
      const Footer(),
    ]);
  }
}
