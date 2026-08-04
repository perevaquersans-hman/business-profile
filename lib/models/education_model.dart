class EducationModel {
  final String title;
  final String category; // Official Degree vs Certification
  final String institution;
  final String year;
  final String description;

  const EducationModel({
    required this.title,
    required this.category,
    required this.institution,
    required this.year,
    required this.description,
  });

  static const List<EducationModel> degrees = [
    EducationModel(
      title: 'Higher Technician in Networked Systems Administration (ASIR)',
      category: 'Official Higher Vocational Education',
      institution: 'Ministry of Education & Vocational Training (Spain)',
      year: 'Official Degree',
      description:
          'Specialized in network infrastructure, Windows/Linux server administration, database systems (SQL, PostgreSQL, Oracle), security protocols, and virtualization.',
    ),
    EducationModel(
      title: 'Higher Technician in Multiplatform Application Development (DAM)',
      category: 'Official Higher Vocational Education',
      institution: 'Ministry of Education & Vocational Training (Spain)',
      year: 'Official Degree',
      description:
          'Focused on desktop software architecture, object-oriented programming (Java, C#, .NET), mobile app development, data management, and software design patterns.',
    ),
    EducationModel(
      title: 'Higher Technician in Web Application Development (DAW)',
      category: 'Official Higher Vocational Education',
      institution: 'Ministry of Education & Vocational Training (Spain)',
      year: 'Official Degree',
      description:
          'Advanced full-stack web architecture, modern frontend frameworks (JavaScript, TypeScript, Dart, HTML5/CSS3), web services, REST APIs, and web deployment.',
    ),
  ];

  static const List<EducationModel> certifications = [
    EducationModel(
      title: 'Artificial Intelligence & Generative AI',
      category: 'Specialization',
      institution: 'Professional AI Training',
      year: 'Specialized',
      description: 'Generative AI workflows, prompt engineering, RAG knowledge bases, and AI process automation.',
    ),
    EducationModel(
      title: 'DevOps & Containerization (Docker, CI/CD)',
      category: 'Specialization',
      institution: 'Cloud & Infrastructure Training',
      year: 'Specialized',
      description: 'Docker containerization, CI/CD pipeline automation, server hardening, and deployment management.',
    ),
    EducationModel(
      title: 'Business & Project Management',
      category: 'Specialization',
      institution: 'Management & Operations Training',
      year: 'Specialized',
      description: 'Agile methodologies, process optimization, requirement scoping, and technology partner strategy.',
    ),
  ];
}
