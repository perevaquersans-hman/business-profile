import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import '../models/project_model.dart';
import 'project_modal.dart';

@client
class ProjectsSection extends StatefulComponent {
  const ProjectsSection({super.key});

  @override
  State<ProjectsSection> createState() => ProjectsSectionState();
}

class ProjectsSectionState extends State<ProjectsSection> {
  String selectedCategory = 'All';
  ProjectModel? selectedProject;

  final List<String> categories = [
    'All',
    'Web Development',
    'Desktop Applications',
    'Automation',
    'Artificial Intelligence',
    'DevOps',
    'Open Source',
  ];

  @override
  Component build(BuildContext context) {
    final filteredProjects = selectedCategory == 'All'
        ? ProjectModel.projects
        : ProjectModel.projects.where((item) => item.category == selectedCategory).toList();

    return section(id: 'projects', classes: 'section section-alt', [
      div(classes: 'container', [
        div(classes: 'section-header', [
          div(classes: 'section-badge', [Component.text('Proven Track Record')]),
          h2([Component.text('Featured Projects & Solutions')]),
          p(classes: 'section-subtitle', [
            Component.text(
              'Explore real-world software applications, automation pipelines, and infrastructure projects.',
            ),
          ]),
        ]),

        // Filter Bar
        div(
          classes: 'projects-filter-bar',
          categories
              .map(
                (cat) => button(
                  classes: 'filter-btn ${selectedCategory == cat ? 'active' : ''}',
                  events: {
                    'click': (e) {
                      setState(() {
                        selectedCategory = cat;
                      });
                    },
                  },
                  [Component.text(cat)],
                ),
              )
              .toList(),
        ),

        // Projects Grid
        div(
          classes: 'projects-grid',
          filteredProjects
              .map(
                (project) => div(classes: 'card project-card', [
                  div(classes: 'project-img-wrapper', [
                    // SVG Visual Graphic Placeholder
                    svg(
                      attributes: {
                        'viewBox': '0 0 400 220',
                        'width': '100%',
                        'height': '100%',
                        'fill': 'none',
                      },
                      [
                        rect(
                          attributes: {
                            'width': '400',
                            'height': '220',
                            'fill': '#161e2e',
                          },
                          [],
                        ),
                        circle(
                          attributes: {
                            'cx': '200',
                            'cy': '110',
                            'r': '70',
                            'fill': '#005d90',
                            'opacity': '0.4',
                          },
                          [],
                        ),
                        Component.element(
                          tag: 'text',
                          attributes: {
                            'x': '200',
                            'y': '115',
                            'fill': '#ffffff',
                            'font-family': 'Montserrat',
                            'font-size': '18',
                            'font-weight': 'bold',
                            'text-anchor': 'middle',
                          },
                          children: [
                            Component.text(
                              project.title.split(' ').take(2).join(' '),
                            ),
                          ],
                        ),
                      ],
                    ),
                    div(classes: 'project-category-badge', [Component.text(project.category)]),
                  ]),
                  div(classes: 'project-body', [
                    h3(classes: 'project-title', [Component.text(project.title)]),
                    p(classes: 'project-desc', [Component.text(project.description)]),
                    div(
                      classes: 'project-tags',
                      project.techStack.map((tech) => div(classes: 'badge', [Component.text(tech)])).toList(),
                    ),
                    div(classes: 'project-footer-links', [
                      button(
                        classes: 'btn btn-ghost btn-sm',
                        events: {
                          'click': (e) {
                            setState(() {
                              selectedProject = project;
                            });
                          },
                        },
                        [Component.text('Details & Arch'), Component.text(' →')],
                      ),
                      a(
                        href: project.githubUrl,
                        target: Target.blank,
                        classes: 'project-link-btn',
                        [Component.text('GitHub ↗')],
                      ),
                    ]),
                  ]),
                ]),
              )
              .toList(),
        ),

        // Project Modal
        ProjectModal(
          project: selectedProject,
          onClose: () {
            setState(() {
              selectedProject = null;
            });
          },
        ),
      ]),
    ]);
  }
}
