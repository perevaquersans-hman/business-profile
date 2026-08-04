class ServiceModel {
  final String id;
  final String category;
  final String title;
  final String description;
  final List<String> benefits;
  final List<String> outcomes;
  final String iconSvg;

  const ServiceModel({
    required this.id,
    required this.category,
    required this.title,
    required this.description,
    required this.benefits,
    required this.outcomes,
    required this.iconSvg,
  });

  static const List<ServiceModel> services = [
    ServiceModel(
      id: 'custom-web-dev',
      category: 'Custom Web Development',
      title: 'Enterprise Web & Cloud Portals',
      description:
          'High-performance corporate websites, SaaS platforms, and secure internal business management portals built with modern architectures.',
      benefits: [
        'Custom web applications tailored to exact business logic',
        'Scalable responsive design optimized for desktop and mobile',
        'Seamless API integration with existing enterprise systems',
        'Built-in security, analytics, and role-based access control'
      ],
      outcomes: [
        'Eliminates platform limitations of off-the-shelf software',
        'Boosts operational throughput and user engagement',
        'Reduces reliance on fragmented third-party SaaS subscriptions'
      ],
      iconSvg: 'code',
    ),
    ServiceModel(
      id: 'desktop-apps',
      category: 'Desktop Applications',
      title: 'Native Windows & Desktop Utilities',
      description:
          'Robust, secure desktop applications and internal administration tools engineered for high productivity and offline reliability.',
      benefits: [
        'High-performance desktop apps using C#, .NET, and Flutter',
        'Direct system access for specialized hardware & network peripherals',
        'Automated installer packages and background updates',
        'Deep integration with Windows Server & Active Directory'
      ],
      outcomes: [
        'Empowers staff with dedicated internal management utilities',
        'Ensures offline continuity for critical operations',
        'Accelerates complex bulk processing tasks'
      ],
      iconSvg: 'desktop',
    ),
    ServiceModel(
      id: 'process-automation',
      category: 'Process Automation',
      title: 'Workflow & PowerShell Automation',
      description:
          'End-to-end automation scripts, background jobs, document processing, and system data synchronization that eliminate repetitive tasks.',
      benefits: [
        'Advanced PowerShell & Golang automation scripts',
        'Automated scheduled report generation and distribution',
        'Cross-platform data synchronization (SQL, APIs, CSVs)',
        'Automated document extraction, OCR, and classification'
      ],
      outcomes: [
        'Saves dozens of manual work hours every week',
        'Eliminates human data entry and copy-paste errors',
        'Provides real-time, automated business reports'
      ],
      iconSvg: 'cpu',
    ),
    ServiceModel(
      id: 'ai-solutions',
      category: 'Artificial Intelligence',
      title: 'AI Assistants & Process Intelligence',
      description:
          'Custom GenAI assistants, automated chatbots, semantic search over internal documentation, and intelligent process enhancement.',
      benefits: [
        'RAG (Retrieval-Augmented Generation) knowledge base search',
        'Automated customer & internal employee support chatbots',
        'Intelligent document summarization and data extraction',
        'Custom AI workflow integration tailored to enterprise data'
      ],
      outcomes: [
        'Instant answers to complex internal documentation queries',
        'Drastically reduces support ticket queue resolution times',
        'Transforms unstructured business data into actionable insights'
      ],
      iconSvg: 'sparkles',
    ),
    ServiceModel(
      id: 'devops-infrastructure',
      category: 'DevOps & Infrastructure',
      title: 'Docker, CI/CD & Server Management',
      description:
          'Modern containerization, automated CI/CD deployment pipelines, Linux/Windows Server hardening, and Firebase cloud management.',
      benefits: [
        'Docker containerization for consistent environment parity',
        'Automated build, test, and release pipelines (Git, GitHub Actions)',
        'Server administration (Linux & Windows Server environments)',
        'Firebase Hosting, Firestore, and Serverless deployment'
      ],
      outcomes: [
        'Zero-downtime deployments and rapid release cycles',
        'Enhanced infrastructure security and disaster recovery',
        'Lower cloud server maintenance and operating costs'
      ],
      iconSvg: 'server',
    ),
    ServiceModel(
      id: 'technical-consulting',
      category: 'Technical Consulting',
      title: 'Architecture & Digital Transformation',
      description:
          'Strategic technical leadership, legacy system modernization advice, security audits, and technology stack optimization.',
      benefits: [
        'System architecture design & scalability assessments',
        'Legacy code refactoring and modernization roadmaps',
        'Database design & performance tuning (PostgreSQL, MySQL, Oracle)',
        'DevOps adoption and IT process optimization strategy'
      ],
      outcomes: [
        'Clear, risk-mitigated technical implementation roadmap',
        'Eliminates technical debt and system bottlenecks',
        'Maximizes ROI on enterprise software investments'
      ],
      iconSvg: 'compass',
    ),
  ];
}
