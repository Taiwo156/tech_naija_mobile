enum PodcastCategory {
  all('All'),
  latest('Latest'),
  popular('Popular'),
  fintech('FinTech'),
  ai('AI');

  const PodcastCategory(this.label);
  final String label;
}
