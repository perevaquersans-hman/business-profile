// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/server.dart';
import 'package:my_website/components/contact_section.dart' as _contact_section;
import 'package:my_website/components/navbar.dart' as _navbar;
import 'package:my_website/components/projects_section.dart'
    as _projects_section;
import 'package:my_website/components/resume_section.dart' as _resume_section;
import 'package:my_website/constants/theme.dart' as _theme;

/// Default [ServerOptions] for use with your Jaspr project.
///
/// Use this to initialize Jaspr **before** calling [runApp].
///
/// Example:
/// ```dart
/// import 'main.server.options.dart';
///
/// void main() {
///   Jaspr.initializeApp(
///     options: defaultServerOptions,
///   );
///
///   runApp(...);
/// }
/// ```
ServerOptions get defaultServerOptions => ServerOptions(
  clientId: 'main.client.dart.js',
  clients: {
    _contact_section.ContactSection:
        ClientTarget<_contact_section.ContactSection>('contact_section'),
    _navbar.Navbar: ClientTarget<_navbar.Navbar>('navbar'),
    _projects_section.ProjectsSection:
        ClientTarget<_projects_section.ProjectsSection>('projects_section'),
    _resume_section.ResumeSection: ClientTarget<_resume_section.ResumeSection>(
      'resume_section',
    ),
  },
  styles: () => [..._theme.styles],
);
