class SeoConfig {
  static const String siteName = 'Pere Vaquer Sans | Software Developer & Systems Administrator';
  static const String metaTitle =
      'Pere Vaquer Sans | Custom Software, Automation, DevOps & AI Solutions';
  static const String metaDescription =
      'Professional Software Developer and Systems Administrator helping businesses save time, automate manual processes, optimize infrastructure, and deploy AI solutions.';
  static const String canonicalUrl = 'https://perevaquer.web.app/';
  static const String ogImageUrl = 'https://perevaquer.web.app/images/og_preview.png';

  static const List<String> keywords = [
    'Pere Vaquer Sans',
    'Software Developer',
    'Systems Administrator',
    'ASIR',
    'DAM',
    'DAW',
    'Custom Software Development',
    'Process Automation',
    'PowerShell Development',
    'DevOps Consultant',
    'Artificial Intelligence Solutions',
    'Firebase Developer',
    'Java Developer',
    'Dart Developer',
    'Jaspr',
    'Flutter',
    'C# .NET Developer',
    'Docker',
    'Digital Transformation',
    'Spain Software Developer',
    'Europe IT Consultant'
  ];

  /// Generates complete JSON-LD Structured Metadata for Person, ProfessionalService & WebSite
  static String generateJsonLd() {
    return '''
{
  "@context": "https://schema.org",
  "@graph": [
    {
      "@type": "Person",
      "@id": "$canonicalUrl#person",
      "name": "Pere Vaquer Sans",
      "jobTitle": "Software Developer and Systems Administrator",
      "url": "$canonicalUrl",
      "sameAs": [
        "https://github.com/perevaquer",
        "https://linkedin.com/in/perevaquer"
      ],
      "knowsAbout": [
        "Software Development",
        "Systems Administration",
        "Process Automation",
        "DevOps",
        "Artificial Intelligence",
        "Java",
        "JavaScript",
        "TypeScript",
        "Dart",
        "Flutter",
        "C#",
        ".NET",
        "Golang",
        "PowerShell",
        "Docker",
        "Firebase",
        "Linux",
        "Windows Server"
      ],
      "hasCredential": [
        {
          "@type": "EducationalOccupationalCredential",
          "name": "Higher Technician in Networked Systems Administration (ASIR)"
        },
        {
          "@type": "EducationalOccupationalCredential",
          "name": "Higher Technician in Multiplatform Application Development (DAM)"
        },
        {
          "@type": "EducationalOccupationalCredential",
          "name": "Higher Technician in Web Application Development (DAW)"
        }
      ]
    },
    {
      "@type": "ProfessionalService",
      "@id": "$canonicalUrl#service",
      "name": "Pere Vaquer Sans - Technology Partner & Software Solutions",
      "url": "$canonicalUrl",
      "priceRange": "\$\$",
      "description": "$metaDescription",
      "areaServed": ["ES", "EU"],
      "provider": {
        "@id": "$canonicalUrl#person"
      },
      "serviceType": [
        "Custom Software Development",
        "Process Automation",
        "Artificial Intelligence Solutions",
        "DevOps & Infrastructure",
        "Desktop Applications",
        "Technical Consulting"
      ]
    },
    {
      "@type": "WebSite",
      "@id": "$canonicalUrl#website",
      "url": "$canonicalUrl",
      "name": "$siteName",
      "description": "$metaDescription",
      "inLanguage": "en"
    }
  ]
}
''';
  }
}
