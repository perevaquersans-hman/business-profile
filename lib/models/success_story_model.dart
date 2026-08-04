class SuccessStoryModel {
  final String id;
  final String title;
  final String clientType;
  final String challenge;
  final String solution;
  final String results;
  final String keyMetric;
  final String metricLabel;

  const SuccessStoryModel({
    required this.id,
    required this.title,
    required this.clientType,
    required this.challenge,
    required this.solution,
    required this.results,
    required this.keyMetric,
    required this.metricLabel,
  });

  static const List<SuccessStoryModel> stories = [
    SuccessStoryModel(
      id: 'story-1-reporting',
      title: 'Automated Reporting & Multi-Database Aggregation',
      clientType: 'Public Administration / Operations',
      challenge:
          'Manual report generation required several hours each week, pulling data manually from fragmented legacy databases and spreadsheets, causing data entry errors and delays.',
      solution:
          'Designed and implemented an automated data pipeline using PowerShell, SQL, and scheduled tasks to automatically extract, validate, and aggregate weekly performance metrics into unified executive dashboards.',
      results:
          'Reduced manual work by 85% weekly, eliminated spreadsheet transposition errors, and provided leadership with instant Monday morning reporting.',
      keyMetric: '85%',
      metricLabel: 'Time Saved Weekly',
    ),
    SuccessStoryModel(
      id: 'story-2-ai-assistant',
      title: 'AI-Powered Internal Knowledge Assistant',
      clientType: 'Enterprise Internal Support',
      challenge:
          'Employees struggled to find internal regulations, technical IT procedures, and administrative guidelines buried inside hundreds of multi-page PDF documents.',
      solution:
          'Implemented an internal AI-powered knowledge assistant leveraging generative AI and semantic search over vector-indexed organizational documentation.',
      results:
          'Reduced internal support search times from 20 minutes to under 5 seconds, resulting in faster onboarding, higher employee productivity, and fewer IT ticket submissions.',
      keyMetric: '< 5s',
      metricLabel: 'Instant Search Access',
    ),
    SuccessStoryModel(
      id: 'story-3-system-integration',
      title: 'Platform Integration & Workflow Automation',
      clientType: 'Multi-Department Infrastructure',
      challenge:
          'Multiple independent software systems operated in isolation, requiring redundant manual data entry, creating data synchronization mismatches and operational bottlenecks.',
      solution:
          'Architected custom API connectors and automated background sync services (Docker, PowerShell, Java) that bridged legacy database systems with modern web applications.',
      results:
          'Dramatically lowered operational overhead, eliminated duplicated data entry, and ensured 100% real-time data consistency across all organizational departments.',
      keyMetric: '100%',
      metricLabel: 'Data Consistency Rate',
    ),
  ];
}
