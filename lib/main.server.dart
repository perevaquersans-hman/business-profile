import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';

import 'app.dart';
import 'config/seo_config.dart';
import 'main.server.options.dart';

void main() {
  Jaspr.initializeApp(
    options: defaultServerOptions,
  );

  runApp(Document(
    title: SeoConfig.metaTitle,
    head: [
      // SEO Meta Tags
      meta(attributes: {'name': 'description', 'content': SeoConfig.metaDescription}),
      meta(attributes: {'name': 'keywords', 'content': SeoConfig.keywords.join(', ')}),
      meta(attributes: {'name': 'author', 'content': 'Pere Vaquer Sans'}),
      meta(attributes: {'name': 'viewport', 'content': 'width=device-width, initial-scale=1.0'}),
      link(rel: 'canonical', href: SeoConfig.canonicalUrl),

      // Open Graph Tags
      meta(attributes: {'property': 'og:title', 'content': SeoConfig.metaTitle}),
      meta(attributes: {'property': 'og:description', 'content': SeoConfig.metaDescription}),
      meta(attributes: {'property': 'og:type', 'content': 'website'}),
      meta(attributes: {'property': 'og:url', 'content': SeoConfig.canonicalUrl}),
      meta(attributes: {'property': 'og:image', 'content': SeoConfig.ogImageUrl}),

      // Twitter Card Tags
      meta(attributes: {'name': 'twitter:card', 'content': 'summary_large_image'}),
      meta(attributes: {'name': 'twitter:title', 'content': SeoConfig.metaTitle}),
      meta(attributes: {'name': 'twitter:description', 'content': SeoConfig.metaDescription}),
      meta(attributes: {'name': 'twitter:image', 'content': SeoConfig.ogImageUrl}),

      // Google Fonts
      link(
        rel: 'preconnect',
        href: 'https://fonts.googleapis.com',
      ),
      link(
        rel: 'preconnect',
        href: 'https://fonts.gstatic.com',
        attributes: {'crossorigin': 'anonymous'},
      ),
      link(
        rel: 'stylesheet',
        href:
            'https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&family=Montserrat:wght@500;600;700;800&family=Fira+Code:wght@400;500&display=swap',
      ),

      // Coastal Logic CSS
      link(rel: 'stylesheet', href: 'styles.css'),

      // JSON-LD Structured Data Schema
      script(
        content: SeoConfig.generateJsonLd(),
        attributes: {'type': 'application/ld+json'}
      ),
    ],
    body: const App(),
  ));
}
