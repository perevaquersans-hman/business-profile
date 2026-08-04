import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

@client
class Navbar extends StatefulComponent {
  const Navbar({super.key});

  @override
  State<Navbar> createState() => NavbarState();
}

class NavbarState extends State<Navbar> {
  bool isDark = false;
  bool isMobileMenuOpen = false;

  void toggleTheme() {
    setState(() {
      isDark = !isDark;
    });
  }

  void toggleMobileMenu() {
    setState(() {
      isMobileMenuOpen = !isMobileMenuOpen;
    });
  }

  @override
  Component build(BuildContext context) {
    return header(classes: 'navbar ${isDark ? 'dark-theme-active' : ''}', [
      div(classes: 'container', [
        div(classes: 'navbar-inner', [
          // Brand Logo
          a(href: '#hero', classes: 'nav-brand', [
            div(classes: 'nav-logo-icon', [Component.text('PV')]),
            span([Component.text('Pere Vaquer')]),
          ]),

          // Navigation Links
          ul(classes: 'nav-links ${isMobileMenuOpen ? 'mobile-open' : ''}', [
            li([a(href: '#hero', classes: 'nav-link active', [Component.text('Home')])]),
            li([a(href: '#about', classes: 'nav-link', [Component.text('About')])]),
            li([a(href: '#services', classes: 'nav-link', [Component.text('Services')])]),
            li([a(href: '#projects', classes: 'nav-link', [Component.text('Portfolio')])]),
            li([a(href: '#success-stories', classes: 'nav-link', [Component.text('Case Studies')])]),
            li([a(href: '#resume', classes: 'nav-link', [Component.text('CV / Resume')])]),
            li([a(href: '#contact', classes: 'nav-link', [Component.text('Contact')])]),
          ]),

          // Actions: Theme Toggler & CTA
          div(classes: 'nav-actions', [
            button(
              classes: 'theme-toggle-btn',
              events: {'click': (e) => toggleTheme()},
              attributes: {'aria-label': 'Toggle Dark/Light Mode'},
              [
                Component.text(isDark ? '☀️' : '🌙'),
              ],
            ),
            a(href: '#contact', classes: 'btn btn-primary btn-sm', [
              Component.text('Let\'s Talk'),
            ]),
          ]),
        ]),
      ]),
    ]);
  }
}
