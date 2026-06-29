// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'note_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$filteredNotesHash() => r'ba0c75faae4f4daafa948c82837d2cc3ecfba155';

/// See also [filteredNotes].
@ProviderFor(filteredNotes)
final filteredNotesProvider =
    AutoDisposeProvider<AsyncValue<List<NoteEntity>>>.internal(
  filteredNotes,
  name: r'filteredNotesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$filteredNotesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef FilteredNotesRef = AutoDisposeProviderRef<AsyncValue<List<NoteEntity>>>;
String _$noteListHash() => r'cbe2f8ee308997140dba04057fe24467615bd122';

/// See also [NoteList].
@ProviderFor(NoteList)
final noteListProvider =
    AutoDisposeAsyncNotifierProvider<NoteList, List<NoteEntity>>.internal(
  NoteList.new,
  name: r'noteListProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$noteListHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$NoteList = AutoDisposeAsyncNotifier<List<NoteEntity>>;
String _$searchQueryHash() => r'11eedf7922f190b7c0585e3ae9135c1d3081102b';

/// See also [SearchQuery].
@ProviderFor(SearchQuery)
final searchQueryProvider =
    AutoDisposeNotifierProvider<SearchQuery, String>.internal(
  SearchQuery.new,
  name: r'searchQueryProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$searchQueryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$SearchQuery = AutoDisposeNotifier<String>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
