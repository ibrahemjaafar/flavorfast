abstract class NameEvent {}

class LoadNames extends NameEvent {}

class NamesUpdated extends NameEvent {
  final List<String> names;
  NamesUpdated(this.names);
}
