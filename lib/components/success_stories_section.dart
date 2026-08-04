import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import '../models/success_story_model.dart';

class SuccessStoriesSection extends StatelessComponent {
  const SuccessStoriesSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(id: 'success-stories', classes: 'section', [
      div(classes: 'container', [
        div(classes: 'section-header', [
          div(classes: 'section-badge', [.text('Measurable Business Impact')]),
          h2([.text('Success Stories & Case Studies')]),
          p(classes: 'section-subtitle', [
            .text(
              'Real-world problems solved with custom software, automation, and intelligent process engineering.',
            ),
          ]),
        ]),
        div(
          classes: 'stories-grid',
          SuccessStoryModel.stories.map((story) => div(classes: 'card story-card', [
                div(classes: 'story-header', [
                  div(classes: 'badge', [.text(story.clientType)]),
                  div(
                    styles: Styles(
                      color: Color('#005d90'),
                      fontSize: 0.85.rem,
                      fontWeight: FontWeight.bold,
                    ),
                    [.text('CASE STUDY')],
                  ),
                ]),
                h3(
                  classes: 'story-title',
                  styles: Styles(margin: Margin.only(bottom: 20.px)),
                  [.text(story.title)],
                ),

                // Challenge
                div(classes: 'story-block', [
                  div(classes: 'story-block-title', [
                    span([.text('⚠️')]),
                    span([.text('The Challenge')]),
                  ]),
                  p(styles: Styles(fontSize: 0.95.rem), [.text(story.challenge)]),
                ]),

                // Solution
                div(classes: 'story-block', [
                  div(classes: 'story-block-title', [
                    span([.text('🛠️')]),
                    span([.text('The Solution')]),
                  ]),
                  p(styles: Styles(fontSize: 0.95.rem), [.text(story.solution)]),
                ]),

                // Results
                div(classes: 'story-block', [
                  div(classes: 'story-block-title', [
                    span([.text('📈')]),
                    span([.text('Measurable Results')]),
                  ]),
                  p(
                    styles: Styles(fontSize: 0.95.rem, margin: Margin.only(bottom: 16.px)),
                    [.text(story.results)],
                  ),
                ]),

                // Metric Callout Card
                div(classes: 'story-result-box', [
                  div(styles: Styles(fontSize: 1.8.rem, fontWeight: FontWeight.bold), [.text(story.keyMetric)]),
                  div([
                    div(
                      styles: Styles(
                        fontSize: 0.8.rem,
                        raw: {'text-transform': 'uppercase'},
                      ),
                      [.text('Key Outcome')],
                    ),
                    div(
                      styles: Styles(fontSize: 0.95.rem, fontWeight: FontWeight.bold),
                      [.text(story.metricLabel)],
                    ),
                  ]),
                ]),
              ])).toList(),
        ),
      ]),
    ]);
  }
}
