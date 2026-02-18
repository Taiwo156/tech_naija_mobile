enum EventCategory {
  all('All Events'),
  online('Online'),
  inPerson('In-Person'),
  free('Free'),
  paid('Paid');

  const EventCategory(this.label);
  final String label;
}
