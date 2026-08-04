// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/client.dart';

import 'package:my_website/components/contact_section.dart'
    deferred as _contact_section;
import 'package:my_website/components/navbar.dart' deferred as _navbar;
import 'package:my_website/components/projects_section.dart'
    deferred as _projects_section;
import 'package:my_website/components/resume_section.dart'
    deferred as _resume_section;

/// Default [ClientOptions] for use with your Jaspr project.
///
/// Use this to initialize Jaspr **before** calling [runApp].
///
/// Example:
/// ```dart
/// import 'main.client.options.dart';
///
/// void main() {
///   Jaspr.initializeApp(
///     options: defaultClientOptions,
///   );
///
///   runApp(...);
/// }
/// ```
ClientOptions get defaultClientOptions => ClientOptions(
  clients: {
    'contact_section': ClientLoader(
      (p) => _contact_section.ContactSection(),
      loader: _contact_section.loadLibrary,
    ),
    'navbar': ClientLoader(
      (p) => _navbar.Navbar(),
      loader: _navbar.loadLibrary,
    ),
    'projects_section': ClientLoader(
      (p) => _projects_section.ProjectsSection(),
      loader: _projects_section.loadLibrary,
    ),
    'resume_section': ClientLoader(
      (p) => _resume_section.ResumeSection(),
      loader: _resume_section.loadLibrary,
    ),
  },
);
