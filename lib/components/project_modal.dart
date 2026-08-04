import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import '../models/project_model.dart';

class ProjectModal extends StatelessComponent {
  final ProjectModel? project;
  final VoidCallback onClose;

  const ProjectModal({
    required this.project,
    required this.onClose,
    super.key,
  });

  @override
  Component build(BuildContext context) {
    final isOpen = project != null;
    final proj = project;

    return div(
      classes: 'modal-overlay ${isOpen ? 'open' : ''}',
      events: {
        'click': (e) {
          onClose();
        }
      },
      [
        if (proj != null)
          div(
            classes: 'modal-container',
            events: {
              'click': (e) {
                // Keep modal open
              }
            },
            [
              button(
                classes: 'modal-close-btn',
                events: {'click': (e) => onClose()},
                attributes: {'aria-label': 'Close modal'},
                [Component.text('✕')],
              ),
              div(
                classes: 'badge',
                styles: Styles(margin: Margin.only(bottom: 16.px)),
                [Component.text(proj.category)],
              ),
              h2(styles: Styles(margin: Margin.only(bottom: 16.px)), [Component.text(proj.title)]),
              p(styles: Styles(fontSize: 1.1.rem, margin: Margin.only(bottom: 24.px)), [Component.text(proj.description)]),
              div(
                styles: Styles(
                  padding: Padding.all(20.px),
                  radius: BorderRadius.all(Radius.circular(8.px)),
                  margin: Margin.only(bottom: 24.px),
                  raw: {'background-color': '#f1f3ff'},
                ),
                [
                  h4(styles: Styles(margin: Margin.only(bottom: 10.px)), [Component.text('Technical & Architectural Details')]),
                  p(styles: Styles(fontSize: 0.95.rem, raw: {'color': '#404850'}), [Component.text(proj.fullDetails)]),
                ],
              ),
              h4(styles: Styles(margin: Margin.only(bottom: 12.px)), [Component.text('Technologies Used')]),
              div(
                classes: 'project-tags',
                styles: Styles(margin: Margin.only(bottom: 32.px)),
                proj.techStack.map((tech) => div(classes: 'badge', [Component.text(tech)])).toList(),
              ),
              div(classes: 'hero-ctas', [
                a(
                  href: proj.liveDemoUrl,
                  target: Target.blank,
                  classes: 'btn btn-primary btn-sm',
                  [Component.text('View Live / Contact'), Component.text(' ↗')],
                ),
                a(
                  href: proj.githubUrl,
                  target: Target.blank,
                  classes: 'btn btn-ghost btn-sm',
                  [Component.text('GitHub Repository'), Component.text(' ↗')],
                ),
              ]),
            ],
          ),
      ],
    );
  }
}
