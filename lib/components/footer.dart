import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class Footer extends StatelessComponent {
  const Footer({super.key});

  @override
  Component build(BuildContext context) {
    return footer(classes: 'footer', [
      div(classes: 'container', [
        div(classes: 'footer-grid', [
          // Col 1: Brand & Bio Summary
          div([
            div(classes: 'footer-brand-title', [.text('Pere Vaquer Sans')]),
            p(classes: 'footer-subtitle', [
              .text(
                'Software Developer and Systems Administrator specializing in custom software, business automation, AI assistants, and DevOps solutions.',
              ),
            ]),
          ]),

          // Col 2: Quick Links
          div([
            h4(classes: 'footer-col-title', [.text('Navigation')]),
            ul(classes: 'footer-nav-list', [
              li([a(href: '#hero', [.text('Home')])]),
              li([a(href: '#about', [.text('About Me')])]),
              li([a(href: '#services', [.text('Services')])]),
              li([a(href: '#projects', [.text('Projects Portfolio')])]),
              li([a(href: '#success-stories', [.text('Success Stories')])]),
              li([a(href: '#resume', [.text('CV / Resume')])]),
              li([a(href: '#contact', [.text('Contact Me')])]),
            ]),
          ]),

          // Col 3: Specialized Services (SEO Focus)
          div([
            h4(classes: 'footer-col-title', [.text('Core Competencies')]),
            ul(classes: 'footer-nav-list', [
              li([a(href: '#services', [.text('Custom Web & SaaS Apps')])]),
              li([a(href: '#services', [.text('PowerShell Process Automation')])]),
              li([a(href: '#services', [.text('AI Assistants & GenAI Systems')])]),
              li([a(href: '#services', [.text('DevOps & Docker Containerization')])]),
              li([a(href: '#services', [.text('Linux & Windows Server Hardening')])]),
              li([a(href: '#services', [.text('Firebase Cloud Infrastructure')])]),
            ]),
          ]),
        ]),

        div(classes: 'footer-bottom', [
          div([
            .text('© 2026 Pere Vaquer Sans. All Rights Reserved. Built with Jaspr (Dart) & Deployed on Firebase Hosting.'),
          ]),
          div([
            a(
              href: '#hero',
              classes: 'btn btn-ghost btn-sm',
              [.text('Back to Top ↑')],
            ),
          ]),
        ]),
      ]),
    ]);
  }
}
