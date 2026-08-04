import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import '../models/education_model.dart';

class AboutSection extends StatelessComponent {
  const AboutSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(id: 'about', classes: 'section section-alt', [
      div(classes: 'container', [
        div(classes: 'section-header', [
          div(classes: 'section-badge', [Component.text('Who I Am & What I Do')]),
          h2([Component.text('Empowering Businesses Through Engineering Excellence')]),
          p(classes: 'section-subtitle', [
            Component.text(
              'Bridging the gap between software development, system administration, and intelligent automation.',
            ),
          ]),
        ]),
        div(classes: 'about-grid', [
          // Profile Column
          div(classes: 'profile-card', [
            div(classes: 'profile-avatar-wrapper', [
              // SVG Avatar illustration representing high-tech professional profile
              svg(
                attributes: {
                  'viewBox': '0 0 100 100',
                  'width': '100%',
                  'height': '100%',
                  'fill': 'none'
                },
                [
                  circle([], attributes: {'cx': '50', 'cy': '50', 'r': '48', 'fill': '#005d90'}),
                  circle([], attributes: {'cx': '50', 'cy': '36', 'r': '18', 'fill': '#f9f9ff'}),
                  path(
                    [],
                    attributes: {'d': 'M 20 82 C 20 62, 35 52, 50 52 C 65 52, 80 62, 80 82 Z', 'fill': '#9cecfb'},
                  ),
                ],
              ),
            ]),
            h3(classes: 'profile-name', [Component.text('Pere Vaquer Sans')]),
            p(classes: 'profile-role', [Component.text('Software Developer & Systems Administrator')]),
            div(classes: 'profile-meta', [
              div(classes: 'profile-meta-item', [
                span([Component.text('🎓 Education:')]),
                strong([Component.text('ASIR + DAM + DAW Triple Higher Technician')]),
              ]),
              div(classes: 'profile-meta-item', [
                span([Component.text('🏢 Position:')]),
                span([Component.text('Public Organization Dev & SysAdmin')]),
              ]),
              div(classes: 'profile-meta-item', [
                span([Component.text('📍 Location:')]),
                span([Component.text('Spain / Europe (Remote Available)')]),
              ]),
              div(classes: 'profile-meta-item', [
                span([Component.text('🌐 Languages:')]),
                span([Component.text('Spanish, Catalan, English')]),
              ]),
            ]),
          ]),

          // Bio & Education Timeline Column
          div(classes: 'about-content-col', [
            h3(styles: Styles(margin: Margin.only(bottom: 16.px)), [Component.text('Professional Background')]),
            p(classes: 'about-bio', [
              Component.text(
                'I am a Software Developer and Systems Administrator with extensive experience across public and private technology environments. My passion lies in solving complex business inefficiencies by creating custom software, automating manual workflows, hardening server infrastructure, and implementing practical Artificial Intelligence solutions.\n\nUnlike traditional specialists who focus on a single isolated layer, my comprehensive background allows me to understand the complete technology lifecycle—from low-level server networking and database optimization up to modern web apps and AI assistants.',
              ),
            ]),

            // Official Academic Education Timeline
            div(classes: 'education-timeline', [
              div(classes: 'timeline-title', [
                span([Component.text('📜')]),
                h4([Component.text('Official Education & Degrees')]),
              ]),
              div(
                classes: 'timeline-items',
                EducationModel.degrees.map((edu) => div(classes: 'timeline-item', [
                      div(classes: 'timeline-degree', [Component.text(edu.title)]),
                      div(classes: 'timeline-inst', [Component.text(edu.institution)]),
                      div(classes: 'timeline-desc', [Component.text(edu.description)]),
                    ])).toList(),
              ),
            ]),

            // Specialization Badges
            div(styles: Styles(margin: Margin.only(top: 32.px)), [
              h4(styles: Styles(margin: Margin.only(bottom: 16.px)), [Component.text('Specialized Training & Certifications')]),
              div(classes: 'hero-badges-list', [
                ...EducationModel.certifications.map((cert) => div(classes: 'hero-badge-item', [
                      span([Component.text('✨')]),
                      span([Component.text(cert.title)]),
                    ])),
              ]),
            ]),
          ]),
        ]),
      ]),
    ]);
  }
}
