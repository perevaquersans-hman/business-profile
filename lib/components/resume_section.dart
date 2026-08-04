import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

@client
class ResumeSection extends StatefulComponent {
  const ResumeSection({super.key});

  @override
  State<ResumeSection> createState() => ResumeSectionState();
}

class ResumeSectionState extends State<ResumeSection> {
  bool isFullscreen = false;

  void toggleFullscreen() {
    setState(() {
      isFullscreen = !isFullscreen;
    });
  }

  @override
  Component build(BuildContext context) {
    return section(id: 'resume', classes: 'section section-alt', [
      div(classes: 'container', [
        div(classes: 'section-header', [
          div(classes: 'section-badge', [Component.text('Curriculum Vitae')]),
          h2([Component.text('Professional Qualifications & Resume')]),
          p(classes: 'section-subtitle', [
            Component.text(
              'Inspect official credentials, educational background, technical stack, and career progression.',
            ),
          ]),
        ]),

        div(classes: 'resume-wrapper', [
          // Toolbar
          div(classes: 'resume-toolbar', [
            div(styles: Styles(display: Display.flex, alignItems: AlignItems.center, raw: {'gap': '12px'}), [
              span(styles: Styles(fontSize: 1.2.rem), [Component.text('📄')]),
              div([
                strong([Component.text('Pere_Vaquer_Sans_CV.pdf')]),
                div(styles: Styles(fontSize: 0.8.rem, raw: {'color': '#64748b'}), [
                  Component.text('Official Curriculum Vitae • Verified Credentials'),
                ]),
              ]),
            ]),

            div(styles: Styles(display: Display.flex, alignItems: AlignItems.center, raw: {'gap': '12px'}), [
              button(
                classes: 'btn btn-ghost btn-sm',
                events: {'click': (e) => toggleFullscreen()},
                [Component.text(isFullscreen ? 'Exit Fullscreen' : '⛶ Fullscreen')],
              ),
              a(
                href: 'assets/resume_pere_vaquer_sans.pdf',
                target: Target.blank,
                attributes: {'download': 'Pere_Vaquer_Sans_CV.pdf'},
                classes: 'btn btn-primary btn-sm',
                [Component.text('📥 Download PDF')],
              ),
            ]),
          ]),

          // Document Preview Container
          div(
            classes: 'resume-preview-container',
            styles: isFullscreen
                ? Styles(
                    position: Position.fixed(top: 0.px, left: 0.px, right: 0.px, bottom: 0.px),
                    height: 100.vh,
                    zIndex: ZIndex(3000),
                  )
                : null,
            [
              if (isFullscreen)
                button(
                  classes: 'modal-close-btn',
                  styles: Styles(position: Position.fixed(top: 20.px, right: 20.px), zIndex: ZIndex(3001)),
                  events: {'click': (e) => toggleFullscreen()},
                  [Component.text('✕')],
                ),

              // Embedded PDF Viewer with Fallback
              iframe(
                src: 'assets/resume_pere_vaquer_sans.pdf#toolbar=0&navpanes=0',
                classes: 'resume-iframe',
                attributes: {'title': 'Pere Vaquer Sans Resume PDF'},
                [
                  div(classes: 'resume-fallback', [
                    h3([Component.text('PDF Preview Standard View')]),
                    p([
                      Component.text(
                        'If your browser does not support inline PDF previews, you can directly download or open the document.',
                      ),
                    ]),
                    a(
                      href: 'assets/resume_pere_vaquer_sans.pdf',
                      target: Target.blank,
                      classes: 'btn btn-primary',
                      styles: Styles(margin: Margin.only(top: 16.px)),
                      [Component.text('Open Curriculum Vitae PDF')],
                    ),
                  ]),
                ],
              ),
            ],
          ),
        ]),
      ]),
    ]);
  }
}
