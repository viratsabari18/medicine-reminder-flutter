import 'package:equatable/equatable.dart';
import 'package:medicine_reminder/domain/enums/occurrence_status.dart';

abstract class HistoryEvent extends Equatable {
  const HistoryEvent();

  @override
  List<Object?> get props => [];
}

class LoadHistory extends HistoryEvent {
  const LoadHistory();
}

class SearchHistory extends HistoryEvent {
  final String query;
  const SearchHistory(this.query);
  @override
  List<Object?> get props => [query];
}

class FilterHistory extends HistoryEvent {
  final OccurrenceStatus? filter;
  const FilterHistory(this.filter);
  @override
  List<Object?> get props => [filter];
}

class FilterHistoryByDate extends HistoryEvent {
  final DateTime? date;
  const FilterHistoryByDate(this.date);
  @override
  List<Object?> get props => [date];
}