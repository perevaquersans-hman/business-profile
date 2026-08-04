import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class HeroSection extends StatelessComponent {
  const HeroSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(id: 'hero', classes: 'section', [
      div(classes: 'container', [
        div(classes: 'hero-grid', [
          // Text Column
          div(classes: 'hero-text-col', [
            div(classes: 'hero-tag', [
              span([Component.text('⚡ Technology Partner & Solutions Architect')]),
            ]),
            h1(classes: 'hero-title', [
              Component.text('Building Digital Solutions That '),
              span([Component.text('Automate Processes')]),
              Component.text(' & Drive Results'),
            ]),
            p(classes: 'hero-description', [
              Component.text(
                'Custom software development, business automation, artificial intelligence, and scalable infrastructure solutions for companies and ambitious professionals.',
              ),
            ]),
            div(classes: 'hero-ctas', [
              a(href: '#services', classes: 'btn btn-primary', [
                Component.text('View Services'),
                Component.text(' →'),
              ]),
              a(href: '#contact', classes: 'btn btn-secondary', [
                Component.text('Contact Me'),
              ]),
            ]),
            div(classes: 'hero-badges-wrapper', [
              div(classes: 'hero-badges-title', [Component.text('Core Technical Expertise')]),
              div(classes: 'hero-badges-list', [
                div(classes: 'hero-badge-item', [
                  span([Component.text('💻')]),
                  span([Component.text('Software Development')]),
                ]),
                div(classes: 'hero-badge-item', [
                  span([Component.text('⚙️')]),
                  span([Component.text('Process Automation')]),
                ]),
                div(classes: 'hero-badge-item', [
                  span([Component.text('🚀')]),
                  span([Component.text('DevOps Architecture')]),
                ]),
                div(classes: 'hero-badge-item', [
                  span([Component.text('🧠')]),
                  span([Component.text('Artificial Intelligence')]),
                ]),
                div(classes: 'hero-badge-item', [
                  span([Component.text('🖥️')]),
                  span([Component.text('Systems Administration')]),
                ]),
              ]),
            ]),
          ]),

          // Visual Interactive Column
          div(classes: 'hero-card-visual', [
            div(classes: 'hero-visual-card', [
              div(classes: 'code-window-header', [
                div(classes: 'code-dots', [
                  div(classes: 'code-dot dot-red', []),
                  div(classes: 'code-dot dot-yellow', []),
                  div(classes: 'code-dot dot-green', []),
                ]),
                span(styles: Styles(fontSize: 0.8.rem, raw: {'color': '#94a3b8'}), [
                  Component.text('business_automation.dart'),
                ]),
              ]),
              div(classes: 'code-content', [
                pre([
                  code([
                    span(classes: 'code-keyword', [Component.text('class ')]),
                    span(classes: 'code-func', [Component.text('EnterpriseWorkflow ')]),
                    Component.text('{\n  '),
                    span(classes: 'code-keyword', [Component.text('final ')]),
                    Component.text('BusinessGoal goal;\n\n  '),
                    span(classes: 'code-keyword', [Component.text('Future')]),
                    Component.text('<Result> '),
                    span(classes: 'code-func', [Component.text('optimize')]),
                    Component.text('() '),
                    span(classes: 'code-keyword', [Component.text('async ')]),
                    Component.text('{\n    '),
                    span(classes: 'code-comment', [Component.text('// Eliminate manual data entry & delays\n')]),
                    Component.text('    '),
                    span(classes: 'code-keyword', [Component.text('await ')]),
                    Component.text('ProcessAutomation.'),
                    span(classes: 'code-func', [Component.text('executeScript')]),
                    Component.text('();\n    '),
                    span(classes: 'code-keyword', [Component.text('await ')]),
                    Component.text('AiAssistant.'),
                    span(classes: 'code-func', [Component.text('queryKnowledgeBase')]),
                    Component.text('();\n\n    '),
                    span(classes: 'code-keyword', [Component.text('return ')]),
                    Component.text('Result(\n      timeSavedHours: '),
                    span(classes: 'code-string', [Component.text('85%')]),
                    Component.text(',\n      errors: '),
                    span(classes: 'code-string', [Component.text('0')]),
                    Component.text(',\n    );\n  }\n}'),
                  ]),
                ]),
              ]),
              div(classes: 'hero-floating-stat', [
                div(classes: 'stat-number', [Component.text('85%')]),
                div(classes: 'stat-label', [
                  div(styles: Styles(fontWeight: FontWeight.bold), [Component.text('Manual Work Reduced')]),
                  div([Component.text('Through Custom Automation')]),
                ]),
              ]),
            ]),
          ]),
        ]),
      ]),
    ]);
  }
}
