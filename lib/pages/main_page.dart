import 'package:jaspr/jaspr.dart';
import 'package:jaspr/dom.dart';

class MainPage extends StatelessComponent {
  const MainPage({super.key});

  @override
  Component build(BuildContext context) {
    return body([
      header(
        classes: 'topnav',
        id: 'topnav',
        [
          div(
            classes: 'topnav-inner',
            [
              // Logo / Wordmark
              a(
                href: '#top',
                classes: 'wordmark',
                attributes: {
                  'aria-label': 'Casa Vela, home',
                },
                [
                  svg(
                    classes: 'wordmark-mark',
                    attributes: {
                      'viewBox': '0 0 32 32',
                      'fill': 'none',
                      'stroke': 'currentColor',
                      'stroke-width': '1.5',
                      'stroke-linecap': 'round',
                      'stroke-linejoin': 'round',
                      'aria-hidden': 'true',
                    },
                    [
                      path(attributes: {
                        'd':
                            'M16 4c1.4 2.8 2.8 4.2 2.8 6.6a2.8 2.8 0 0 1-5.6 0C13.2 8.2 14.6 6.8 16 4z',
                        'fill': 'currentColor',
                      },[]),
                      rect(attributes: {
                        'x': '12',
                        'y': '14',
                        'width': '8',
                        'height': '13',
                        'rx': '1.4',
                      },[]),
                      path(attributes: {
                        'd': 'M9 27h14',
                      },[]),
                    ],
                  ),
                  text('Casa Vela'),
                ],
              ),

              // Navigation
              nav(
                attributes: {
                  'aria-label': 'Primary',
                },
                [
                  ul(
                    classes: 'nav-links',
                    [
                      li([
                        a(href: '#collections', [text('Collections')]),
                      ]),
                      li([
                        a(href: '#story', [text('Story')]),
                      ]),
                      li([
                        a(href: '#process', [text('Process')]),
                      ]),
                      li([
                        a(href: '#workshops', [text('Workshops')]),
                      ]),
                      li([
                        a(href: '#contact', [text('Contact')]),
                      ]),
                    ],
                  ),
                ],
              ),

              // CTA
              a(
                href: '#collections',
                classes: 'nav-cta',
                attributes: {
                  'aria-label': 'Shop the collection',
                },
                [
                  text('Shop'),
                ],
              ),

              // Mobile menu button
              button(
                classes: 'nav-toggle',
                id: 'navToggle',
                attributes: {
                  'aria-label': 'Open menu',
                  'aria-expanded': 'false',
                  'aria-controls': 'mobileDrawer',
                },
                [
                  svg(
                    attributes: {
                      'viewBox': '0 0 24 24',
                      'fill': 'none',
                      'stroke': 'currentColor',
                      'stroke-width': '1.6',
                      'stroke-linecap': 'round',
                      'stroke-linejoin': 'round',
                      'aria-hidden': 'true',
                    },
                    [
                      path(attributes: {
                        'd': 'M4 7h16M4 12h16M4 17h16',
                      },[]),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      // Drawer backdrop
div(
  classes: 'drawer-backdrop',
  id: 'drawerBackdrop',
  attributes: {
    'hidden': '',
  },
  [],
),

// Mobile drawer
aside(
  classes: 'mobile-drawer',
  id: 'mobileDrawer',
  attributes: {
    'aria-label': 'Mobile menu',
    'aria-hidden': 'true',
  },
  [
    a(
      href: '#collections',
      classes: 'drawer-link',
      [text('Collections')],
    ),
    a(
      href: '#story',
      classes: 'drawer-link',
      [text('Story')],
    ),
    a(
      href: '#process',
      classes: 'drawer-link',
      [text('Process')],
    ),
    a(
      href: '#workshops',
      classes: 'drawer-link',
      [text('Workshops')],
    ),
    a(
      href: '#contact',
      classes: 'drawer-link',
      [text('Contact')],
    ),
    a(
      href: '#collections',
      classes: 'btn btn-primary drawer-cta',
      [text('Shop the Collection')],
    ),
  ],
),
    ]);
  }
}