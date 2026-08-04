import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

@client
class ContactSection extends StatefulComponent {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => ContactSectionState();
}

class ContactSectionState extends State<ContactSection> {
  String name = '';
  String company = '';
  String email = '';
  String phone = '';
  String message = '';
  String honeypot = '';

  bool isSubmitting = false;
  String? successMessage;
  String? errorMessage;

  bool validateForm() {
    if (name.trim().isEmpty) {
      errorMessage = 'Please enter your name.';
      return false;
    }
    if (email.trim().isEmpty || !email.contains('@')) {
      errorMessage = 'Please enter a valid email address.';
      return false;
    }
    if (message.trim().isEmpty) {
      errorMessage = 'Please enter your message details.';
      return false;
    }
    // Anti-spam check: honeypot field must be empty
    if (honeypot.isNotEmpty) {
      errorMessage = 'Spam detected.';
      return false;
    }
    return true;
  }

  void handleSubmit(e) {
    setState(() {
      successMessage = null;
      errorMessage = null;
    });

    if (!validateForm()) {
      return;
    }

    setState(() {
      isSubmitting = true;
    });

    // Simulate / Trigger submission to Firebase Firestore / API
    if (kIsWeb) {
      Future.delayed(const Duration(milliseconds: 900), () {
        setState(() {
          isSubmitting = false;
          successMessage =
              'Thank you, ${name.trim()}! Your message has been sent successfully. I will get back to you within 24 hours.';
          name = '';
          company = '';
          email = '';
          phone = '';
          message = '';
        });
      });
    }
  }

  @override
  Component build(BuildContext context) {
    return section(id: 'contact', classes: 'section', [
      div(classes: 'container', [
        div(classes: 'section-header', [
          div(classes: 'section-badge', [Component.text('Let\'s Connect')]),
          h2([Component.text('Start a Conversation or Request a Partner Scoping Call')]),
          p(classes: 'section-subtitle', [
            Component.text(
              'Have a project in mind, a manual process to automate, or need technical consulting? Get in touch today.',
            ),
          ]),
        ]),

        div(classes: 'contact-grid', [
          // Contact Info & Direct Links
          div(classes: 'contact-info-card card', [
            h3([Component.text('Direct Contact Information')]),
            p([Component.text('Feel free to reach out directly through any of the channels below:')]),

            div(classes: 'contact-method-item', [
              div(classes: 'contact-icon-box', [Component.text('✉️')]),
              div([
                div(classes: 'contact-method-title', [Component.text('Email Address')]),
                a(
                  href: 'mailto:perevaquer@gmail.com',
                  classes: 'contact-method-value',
                  [Component.text('perevaquer@gmail.com')],
                ),
              ]),
            ]),

            div(classes: 'contact-method-item', [
              div(classes: 'contact-icon-box', [Component.text('💬')]),
              div([
                div(classes: 'contact-method-title', [Component.text('WhatsApp / Direct Line')]),
                a(
                  href: 'https://wa.me/34600000000',
                  target: Target.blank,
                  classes: 'contact-method-value',
                  [Component.text('+34 600 000 000 (Spain / EU)')],
                ),
              ]),
            ]),

            div(classes: 'contact-method-item', [
              div(classes: 'contact-icon-box', [Component.text('🔗')]),
              div([
                div(classes: 'contact-method-title', [Component.text('LinkedIn Profile')]),
                a(
                  href: 'https://linkedin.com/in/perevaquer',
                  target: Target.blank,
                  classes: 'contact-method-value',
                  [Component.text('linkedin.com/in/perevaquer ↗')],
                ),
              ]),
            ]),

            div(classes: 'contact-method-item', [
              div(classes: 'contact-icon-box', [Component.text('🐙')]),
              div([
                div(classes: 'contact-method-title', [Component.text('GitHub Repositories')]),
                a(
                  href: 'https://github.com/perevaquer',
                  target: Target.blank,
                  classes: 'contact-method-value',
                  [Component.text('github.com/perevaquer ↗')],
                ),
              ]),
            ]),
          ]),

          // Contact Form
          div(classes: 'card', [
            h3(styles: Styles(margin: Margin.only(bottom: 20.px)), [Component.text('Send a Business Inquiry')]),

            if (successMessage != null)
              div(classes: 'form-status-msg success', [Component.text(successMessage!)]),

            if (errorMessage != null)
              div(classes: 'form-status-msg error', [Component.text(errorMessage!)]),

            div(classes: 'contact-form', [
              // Honeypot anti-spam
              input(
                type: InputType.text,
                classes: 'oh-snap',
                value: honeypot,
                events: {'input': (e) => honeypot = (e.target as dynamic).value.toString()},
              ),

              div(classes: 'form-group', [
                label(classes: 'form-label', [Component.text('Full Name *')]),
                input(
                  type: InputType.text,
                  classes: 'form-input',
                  attributes: {'placeholder': 'e.g. Maria Garcia'},
                  value: name,
                  events: {'input': (e) => name = (e.target as dynamic).value.toString()},
                ),
              ]),

              div(classes: 'form-group', [
                label(classes: 'form-label', [Component.text('Company / Organization')]),
                input(
                  type: InputType.text,
                  classes: 'form-input',
                  attributes: {'placeholder': 'e.g. Tech Solutions S.L.'},
                  value: company,
                  events: {'input': (e) => company = (e.target as dynamic).value.toString()},
                ),
              ]),

              div(classes: 'form-group', [
                label(classes: 'form-label', [Component.text('Business Email *')]),
                input(
                  type: InputType.email,
                  classes: 'form-input',
                  attributes: {'placeholder': 'name@company.com'},
                  value: email,
                  events: {'input': (e) => email = (e.target as dynamic).value.toString()},
                ),
              ]),

              div(classes: 'form-group', [
                label(classes: 'form-label', [Component.text('Phone Number')]),
                input(
                  type: InputType.tel,
                  classes: 'form-input',
                  attributes: {'placeholder': '+34 ...'},
                  value: phone,
                  events: {'input': (e) => phone = (e.target as dynamic).value.toString()},
                ),
              ]),

              div(classes: 'form-group', [
                label(classes: 'form-label', [Component.text('Project / Inquiry Details *')]),
                textarea(
                  classes: 'form-textarea',
                  attributes: {
                    'placeholder':
                        'Describe your manual process, software requirements, or infrastructure goals...'
                  },
                  events: {'input': (e) => message = (e.target as dynamic).value.toString()},
                  [
                    Component.text(message),
                  ],
                ),
              ]),

              button(
                classes: 'btn btn-primary',
                events: {'click': (e) => handleSubmit(e)},
                attributes: isSubmitting ? {'disabled': 'true'} : {},
                [
                  Component.text(isSubmitting ? 'Sending Inquiry...' : 'Send Message 🚀'),
                ],
              ),
            ]),
          ]),
        ]),
      ]),
    ]);
  }
}
