import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import '../models/service_model.dart';

class ServicesSection extends StatelessComponent {
  const ServicesSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(id: 'services', classes: 'section', [
      div(classes: 'container', [
        div(classes: 'section-header', [
          div(classes: 'section-badge', [Component.text('Business-Driven Solutions')]),
          h2([Component.text('Services Designed to Drive Efficiency & Growth')]),
          p(classes: 'section-subtitle', [
            Component.text(
              'Focusing on real business outcomes: saving time, reducing costs, and eliminating operational friction.',
            ),
          ]),
        ]),
        div(
          classes: 'services-grid',
          ServiceModel.services.map((service) => div(classes: 'card service-card', [
                div([
                  div(classes: 'service-icon-box', [
                    Component.text(_getIconEmoji(service.iconSvg)),
                  ]),
                  h3(classes: 'service-title', [Component.text(service.title)]),
                  div(
                    styles: Styles(
                      fontSize: 0.825.rem,
                      fontWeight: FontWeight.bold,
                      margin: Margin.only(bottom: 12.px),
                      raw: {'color': '#005d90'},
                    ),
                    [Component.text(service.category)],
                  ),
                  p(classes: 'service-desc', [Component.text(service.description)]),
                  div(classes: 'service-outcomes-header', [Component.text('Key Capabilities')]),
                  ul(
                    classes: 'service-benefits-list',
                    service.benefits.map((item) => li(classes: 'service-benefit-item', [
                          span(styles: Styles(raw: {'color': '#059669'}), [Component.text('✓ ')]),
                          span([Component.text(item)]),
                        ])).toList(),
                  ),
                ]),
                div(
                  styles: Styles(
                    margin: Margin.only(top: 24.px),
                    padding: Padding.only(top: 16.px),
                    raw: {'border-top': '1px solid #e2e8f0'},
                  ),
                  [
                    div(classes: 'service-outcomes-header', [Component.text('Expected Business Outcomes')]),
                    ...service.outcomes.map((outcome) => div(
                          styles: Styles(
                            fontSize: 0.9.rem,
                            fontWeight: FontWeight.w600,
                            margin: Margin.only(top: 6.px),
                            raw: {'color': '#006875'},
                          ),
                          [Component.text('⚡ $outcome')],
                        )),
                  ],
                ),
              ])).toList(),
        ),
      ]),
    ]);
  }

  static String _getIconEmoji(String iconKey) {
    switch (iconKey) {
      case 'code':
        return '🌐';
      case 'desktop':
        return '🖥️';
      case 'cpu':
        return '⚡';
      case 'sparkles':
        return '🧠';
      case 'server':
        return '🚀';
      case 'compass':
        return '🎯';
      default:
        return '💡';
    }
  }
}
