class ProjectModel {
  final String id;
  final String title;
  final String category; // Web Development, Desktop Applications, Automation, Artificial Intelligence, DevOps, Open Source
  final String description;
  final String fullDetails;
  final List<String> techStack;
  final String githubUrl;
  final String liveDemoUrl;
  final String imageSvg;

  const ProjectModel({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.fullDetails,
    required this.techStack,
    required this.githubUrl,
    required this.liveDemoUrl,
    required this.imageSvg,
  });

  static const List<ProjectModel> projects = [
    ProjectModel(
      id: 'auto-report-engine',
      title: 'Automated Enterprise Reporting System',
      category: 'Automation',
      description:
          'Powershell and Golang pipeline that aggregates multi-database stats and auto-generates executive PDF dashboards.',
      fullDetails:
          'This automated solution extracts raw transactional data from Oracle, MySQL, and PostgreSQL servers on a scheduled basis. It compiles key performance metrics into structured reports, generates sanitized PDFs, and distributes them via encrypted email to enterprise stakeholders.',
      techStack: ['PowerShell', 'Golang', 'PostgreSQL', 'Windows Server', 'Docker'],
      githubUrl: 'https://github.com/perevaquer',
      liveDemoUrl: 'https://perevaquer.web.app/#contact',
      imageSvg: 'report',
    ),
    ProjectModel(
      id: 'ai-knowledge-assistant',
      title: 'AI Internal Docs Knowledge Base Assistant',
      category: 'Artificial Intelligence',
      description:
          'GenAI-powered semantic search and Q&A bot for internal organizational procedures and tech manuals.',
      fullDetails:
          'Integrated RAG vector pipeline indexing hundreds of internal PDF manuals and server administration guides. Employees can query procedures in natural language and receive instantaneous, contextual answers with exact citation links.',
      techStack: ['TypeScript', 'Dart', 'Firebase', 'Vector DB', 'Generative AI API'],
      githubUrl: 'https://github.com/perevaquer',
      liveDemoUrl: 'https://perevaquer.web.app/#contact',
      imageSvg: 'ai-brain',
    ),
    ProjectModel(
      id: 'jaspr-firebase-portal',
      title: 'Jaspr Enterprise Cloud Architecture',
      category: 'Web Development',
      description:
          'Ultra-fast static and hydrated Jaspr Dart web app deployed on Firebase Hosting with zero server overhead.',
      fullDetails:
          'A modern single-page architecture built with Jaspr (Dart) featuring full SSR/static generation, instant hydration, dark/light theme switching, and optimized JSON-LD SEO schema integration.',
      techStack: ['Dart', 'Jaspr', 'Firebase Hosting', 'Firestore', 'CSS3'],
      githubUrl: 'https://github.com/perevaquer',
      liveDemoUrl: 'https://perevaquer.web.app',
      imageSvg: 'web-cloud',
    ),
    ProjectModel(
      id: 'net-desktop-manager',
      title: 'Windows System Administration Suite',
      category: 'Desktop Applications',
      description:
          'C# .NET WPF utility for managing Active Directory users, bulk network drives, and server backups.',
      fullDetails:
          'A custom desktop GUI utility developed to streamline system administrator tasks across high-density Windows Server environments. Includes background queue processing, PowerShell API wrappers, and audit logs.',
      techStack: ['C#', '.NET', 'WPF', 'PowerShell', 'Windows Server'],
      githubUrl: 'https://github.com/perevaquer',
      liveDemoUrl: 'https://perevaquer.web.app/#contact',
      imageSvg: 'desktop-gear',
    ),
    ProjectModel(
      id: 'docker-cicd-pipeline',
      title: 'Multi-Environment Containerized CI/CD Stack',
      category: 'DevOps',
      description:
          'Automated Docker build, security scanning, and deployment pipeline for web services and cron workers.',
      fullDetails:
          'Infrastructure-as-code repository defining containerized development, staging, and production environments. Features automated linting, vulnerability scanning, static asset bundling, and zero-downtime deployment scripts.',
      techStack: ['Docker', 'Linux', 'Git', 'Bash', 'Firebase'],
      githubUrl: 'https://github.com/perevaquer',
      liveDemoUrl: 'https://perevaquer.web.app/#contact',
      imageSvg: 'devops-pipe',
    ),
    ProjectModel(
      id: 'open-source-automation-tools',
      title: 'Open Source System Scripting Utilities',
      category: 'Open Source',
      description:
          'Collection of open-source PowerShell scripts and Java utilities for automated server health checks and cleanup.',
      fullDetails:
          'A suite of public open-source utilities helping sysadmins automate disk cleanup, network diagnostics, database backups, and environment configuration checks across Linux and Windows environments.',
      techStack: ['PowerShell', 'Java', 'Linux', 'Git', 'Shell'],
      githubUrl: 'https://github.com/perevaquer',
      liveDemoUrl: 'https://github.com/perevaquer',
      imageSvg: 'open-source',
    ),
  ];
}
