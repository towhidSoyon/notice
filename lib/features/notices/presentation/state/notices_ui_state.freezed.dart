// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notices_ui_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticesUiState {

 List<Notice> get notices; NoticeFilter get mainFilter; NoticeFilter? get categoryFilter; String? get expandedNoticeId; Set<String> get pendingSaveIds; Map<String, Notice> get previousNoticeStates; Set<String> get failedSaveIds; bool get isMarkingAllRead; List<Notice>? get previousNoticesBeforeMarkAll; bool get isMarkingAllReadFailed; String? get snackbarMessage; String? get retryNoticeId;
/// Create a copy of NoticesUiState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticesUiStateCopyWith<NoticesUiState> get copyWith => _$NoticesUiStateCopyWithImpl<NoticesUiState>(this as NoticesUiState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticesUiState&&const DeepCollectionEquality().equals(other.notices, notices)&&(identical(other.mainFilter, mainFilter) || other.mainFilter == mainFilter)&&(identical(other.categoryFilter, categoryFilter) || other.categoryFilter == categoryFilter)&&(identical(other.expandedNoticeId, expandedNoticeId) || other.expandedNoticeId == expandedNoticeId)&&const DeepCollectionEquality().equals(other.pendingSaveIds, pendingSaveIds)&&const DeepCollectionEquality().equals(other.previousNoticeStates, previousNoticeStates)&&const DeepCollectionEquality().equals(other.failedSaveIds, failedSaveIds)&&(identical(other.isMarkingAllRead, isMarkingAllRead) || other.isMarkingAllRead == isMarkingAllRead)&&const DeepCollectionEquality().equals(other.previousNoticesBeforeMarkAll, previousNoticesBeforeMarkAll)&&(identical(other.isMarkingAllReadFailed, isMarkingAllReadFailed) || other.isMarkingAllReadFailed == isMarkingAllReadFailed)&&(identical(other.snackbarMessage, snackbarMessage) || other.snackbarMessage == snackbarMessage)&&(identical(other.retryNoticeId, retryNoticeId) || other.retryNoticeId == retryNoticeId));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(notices),mainFilter,categoryFilter,expandedNoticeId,const DeepCollectionEquality().hash(pendingSaveIds),const DeepCollectionEquality().hash(previousNoticeStates),const DeepCollectionEquality().hash(failedSaveIds),isMarkingAllRead,const DeepCollectionEquality().hash(previousNoticesBeforeMarkAll),isMarkingAllReadFailed,snackbarMessage,retryNoticeId);

@override
String toString() {
  return 'NoticesUiState(notices: $notices, mainFilter: $mainFilter, categoryFilter: $categoryFilter, expandedNoticeId: $expandedNoticeId, pendingSaveIds: $pendingSaveIds, previousNoticeStates: $previousNoticeStates, failedSaveIds: $failedSaveIds, isMarkingAllRead: $isMarkingAllRead, previousNoticesBeforeMarkAll: $previousNoticesBeforeMarkAll, isMarkingAllReadFailed: $isMarkingAllReadFailed, snackbarMessage: $snackbarMessage, retryNoticeId: $retryNoticeId)';
}


}

/// @nodoc
abstract mixin class $NoticesUiStateCopyWith<$Res>  {
  factory $NoticesUiStateCopyWith(NoticesUiState value, $Res Function(NoticesUiState) _then) = _$NoticesUiStateCopyWithImpl;
@useResult
$Res call({
 List<Notice> notices, NoticeFilter mainFilter, NoticeFilter? categoryFilter, String? expandedNoticeId, Set<String> pendingSaveIds, Map<String, Notice> previousNoticeStates, Set<String> failedSaveIds, bool isMarkingAllRead, List<Notice>? previousNoticesBeforeMarkAll, bool isMarkingAllReadFailed, String? snackbarMessage, String? retryNoticeId
});




}
/// @nodoc
class _$NoticesUiStateCopyWithImpl<$Res>
    implements $NoticesUiStateCopyWith<$Res> {
  _$NoticesUiStateCopyWithImpl(this._self, this._then);

  final NoticesUiState _self;
  final $Res Function(NoticesUiState) _then;

/// Create a copy of NoticesUiState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notices = null,Object? mainFilter = null,Object? categoryFilter = freezed,Object? expandedNoticeId = freezed,Object? pendingSaveIds = null,Object? previousNoticeStates = null,Object? failedSaveIds = null,Object? isMarkingAllRead = null,Object? previousNoticesBeforeMarkAll = freezed,Object? isMarkingAllReadFailed = null,Object? snackbarMessage = freezed,Object? retryNoticeId = freezed,}) {
  return _then(NoticesUiState(
notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,mainFilter: null == mainFilter ? _self.mainFilter : mainFilter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,categoryFilter: freezed == categoryFilter ? _self.categoryFilter : categoryFilter // ignore: cast_nullable_to_non_nullable
as NoticeFilter?,expandedNoticeId: freezed == expandedNoticeId ? _self.expandedNoticeId : expandedNoticeId // ignore: cast_nullable_to_non_nullable
as String?,pendingSaveIds: null == pendingSaveIds ? _self.pendingSaveIds : pendingSaveIds // ignore: cast_nullable_to_non_nullable
as Set<String>,previousNoticeStates: null == previousNoticeStates ? _self.previousNoticeStates : previousNoticeStates // ignore: cast_nullable_to_non_nullable
as Map<String, Notice>,failedSaveIds: null == failedSaveIds ? _self.failedSaveIds : failedSaveIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,previousNoticesBeforeMarkAll: freezed == previousNoticesBeforeMarkAll ? _self.previousNoticesBeforeMarkAll : previousNoticesBeforeMarkAll // ignore: cast_nullable_to_non_nullable
as List<Notice>?,isMarkingAllReadFailed: null == isMarkingAllReadFailed ? _self.isMarkingAllReadFailed : isMarkingAllReadFailed // ignore: cast_nullable_to_non_nullable
as bool,snackbarMessage: freezed == snackbarMessage ? _self.snackbarMessage : snackbarMessage // ignore: cast_nullable_to_non_nullable
as String?,retryNoticeId: freezed == retryNoticeId ? _self.retryNoticeId : retryNoticeId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticesUiState].
extension NoticesUiStatePatterns on NoticesUiState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticesUiState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticesUiState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticesUiState value)  $default,){
final _that = this;
switch (_that) {
case _NoticesUiState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticesUiState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticesUiState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeFilter mainFilter,  NoticeFilter? categoryFilter,  String? expandedNoticeId,  Set<String> pendingSaveIds,  Map<String, Notice> previousNoticeStates,  Set<String> failedSaveIds,  bool isMarkingAllRead,  List<Notice>? previousNoticesBeforeMarkAll,  bool isMarkingAllReadFailed,  String? snackbarMessage,  String? retryNoticeId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticesUiState() when $default != null:
return $default(_that.notices,_that.mainFilter,_that.categoryFilter,_that.expandedNoticeId,_that.pendingSaveIds,_that.previousNoticeStates,_that.failedSaveIds,_that.isMarkingAllRead,_that.previousNoticesBeforeMarkAll,_that.isMarkingAllReadFailed,_that.snackbarMessage,_that.retryNoticeId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeFilter mainFilter,  NoticeFilter? categoryFilter,  String? expandedNoticeId,  Set<String> pendingSaveIds,  Map<String, Notice> previousNoticeStates,  Set<String> failedSaveIds,  bool isMarkingAllRead,  List<Notice>? previousNoticesBeforeMarkAll,  bool isMarkingAllReadFailed,  String? snackbarMessage,  String? retryNoticeId)  $default,) {final _that = this;
switch (_that) {
case _NoticesUiState():
return $default(_that.notices,_that.mainFilter,_that.categoryFilter,_that.expandedNoticeId,_that.pendingSaveIds,_that.previousNoticeStates,_that.failedSaveIds,_that.isMarkingAllRead,_that.previousNoticesBeforeMarkAll,_that.isMarkingAllReadFailed,_that.snackbarMessage,_that.retryNoticeId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Notice> notices,  NoticeFilter mainFilter,  NoticeFilter? categoryFilter,  String? expandedNoticeId,  Set<String> pendingSaveIds,  Map<String, Notice> previousNoticeStates,  Set<String> failedSaveIds,  bool isMarkingAllRead,  List<Notice>? previousNoticesBeforeMarkAll,  bool isMarkingAllReadFailed,  String? snackbarMessage,  String? retryNoticeId)?  $default,) {final _that = this;
switch (_that) {
case _NoticesUiState() when $default != null:
return $default(_that.notices,_that.mainFilter,_that.categoryFilter,_that.expandedNoticeId,_that.pendingSaveIds,_that.previousNoticeStates,_that.failedSaveIds,_that.isMarkingAllRead,_that.previousNoticesBeforeMarkAll,_that.isMarkingAllReadFailed,_that.snackbarMessage,_that.retryNoticeId);case _:
  return null;

}
}

}

/// @nodoc


class _NoticesUiState extends NoticesUiState {
  const _NoticesUiState({required  List<Notice> notices, this.mainFilter = NoticeFilter.all, this.categoryFilter, this.expandedNoticeId,  Set<String> pendingSaveIds = const <String>{},  Map<String, Notice> previousNoticeStates = const <String, Notice>{},  Set<String> failedSaveIds = const <String>{}, this.isMarkingAllRead = false,  List<Notice>? previousNoticesBeforeMarkAll, this.isMarkingAllReadFailed = false, this.snackbarMessage, this.retryNoticeId}): _notices = notices,_pendingSaveIds = pendingSaveIds,_previousNoticeStates = previousNoticeStates,_failedSaveIds = failedSaveIds,_previousNoticesBeforeMarkAll = previousNoticesBeforeMarkAll,super._();
  

 final  List<Notice> _notices;
@override List<Notice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}

@override@JsonKey() final  NoticeFilter mainFilter;
@override final  NoticeFilter? categoryFilter;
@override final  String? expandedNoticeId;
 final  Set<String> _pendingSaveIds;
@override@JsonKey() Set<String> get pendingSaveIds {
  if (_pendingSaveIds is EqualUnmodifiableSetView) return _pendingSaveIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_pendingSaveIds);
}

 final  Map<String, Notice> _previousNoticeStates;
@override@JsonKey() Map<String, Notice> get previousNoticeStates {
  if (_previousNoticeStates is EqualUnmodifiableMapView) return _previousNoticeStates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_previousNoticeStates);
}

 final  Set<String> _failedSaveIds;
@override@JsonKey() Set<String> get failedSaveIds {
  if (_failedSaveIds is EqualUnmodifiableSetView) return _failedSaveIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_failedSaveIds);
}

@override@JsonKey() final  bool isMarkingAllRead;
 final  List<Notice>? _previousNoticesBeforeMarkAll;
@override List<Notice>? get previousNoticesBeforeMarkAll {
  final value = _previousNoticesBeforeMarkAll;
  if (value == null) return null;
  if (_previousNoticesBeforeMarkAll is EqualUnmodifiableListView) return _previousNoticesBeforeMarkAll;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey() final  bool isMarkingAllReadFailed;
@override final  String? snackbarMessage;
@override final  String? retryNoticeId;

/// Create a copy of NoticesUiState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticesUiStateCopyWith<_NoticesUiState> get copyWith => __$NoticesUiStateCopyWithImpl<_NoticesUiState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticesUiState&&const DeepCollectionEquality().equals(other._notices, _notices)&&(identical(other.mainFilter, mainFilter) || other.mainFilter == mainFilter)&&(identical(other.categoryFilter, categoryFilter) || other.categoryFilter == categoryFilter)&&(identical(other.expandedNoticeId, expandedNoticeId) || other.expandedNoticeId == expandedNoticeId)&&const DeepCollectionEquality().equals(other._pendingSaveIds, _pendingSaveIds)&&const DeepCollectionEquality().equals(other._previousNoticeStates, _previousNoticeStates)&&const DeepCollectionEquality().equals(other._failedSaveIds, _failedSaveIds)&&(identical(other.isMarkingAllRead, isMarkingAllRead) || other.isMarkingAllRead == isMarkingAllRead)&&const DeepCollectionEquality().equals(other._previousNoticesBeforeMarkAll, _previousNoticesBeforeMarkAll)&&(identical(other.isMarkingAllReadFailed, isMarkingAllReadFailed) || other.isMarkingAllReadFailed == isMarkingAllReadFailed)&&(identical(other.snackbarMessage, snackbarMessage) || other.snackbarMessage == snackbarMessage)&&(identical(other.retryNoticeId, retryNoticeId) || other.retryNoticeId == retryNoticeId));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_notices),mainFilter,categoryFilter,expandedNoticeId,const DeepCollectionEquality().hash(_pendingSaveIds),const DeepCollectionEquality().hash(_previousNoticeStates),const DeepCollectionEquality().hash(_failedSaveIds),isMarkingAllRead,const DeepCollectionEquality().hash(_previousNoticesBeforeMarkAll),isMarkingAllReadFailed,snackbarMessage,retryNoticeId);

@override
String toString() {
  return 'NoticesUiState(notices: $notices, mainFilter: $mainFilter, categoryFilter: $categoryFilter, expandedNoticeId: $expandedNoticeId, pendingSaveIds: $pendingSaveIds, previousNoticeStates: $previousNoticeStates, failedSaveIds: $failedSaveIds, isMarkingAllRead: $isMarkingAllRead, previousNoticesBeforeMarkAll: $previousNoticesBeforeMarkAll, isMarkingAllReadFailed: $isMarkingAllReadFailed, snackbarMessage: $snackbarMessage, retryNoticeId: $retryNoticeId)';
}


}

/// @nodoc
abstract mixin class _$NoticesUiStateCopyWith<$Res> implements $NoticesUiStateCopyWith<$Res> {
  factory _$NoticesUiStateCopyWith(_NoticesUiState value, $Res Function(_NoticesUiState) _then) = __$NoticesUiStateCopyWithImpl;
@override @useResult
$Res call({
 List<Notice> notices, NoticeFilter mainFilter, NoticeFilter? categoryFilter, String? expandedNoticeId, Set<String> pendingSaveIds, Map<String, Notice> previousNoticeStates, Set<String> failedSaveIds, bool isMarkingAllRead, List<Notice>? previousNoticesBeforeMarkAll, bool isMarkingAllReadFailed, String? snackbarMessage, String? retryNoticeId
});




}
/// @nodoc
class __$NoticesUiStateCopyWithImpl<$Res>
    implements _$NoticesUiStateCopyWith<$Res> {
  __$NoticesUiStateCopyWithImpl(this._self, this._then);

  final _NoticesUiState _self;
  final $Res Function(_NoticesUiState) _then;

/// Create a copy of NoticesUiState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notices = null,Object? mainFilter = null,Object? categoryFilter = freezed,Object? expandedNoticeId = freezed,Object? pendingSaveIds = null,Object? previousNoticeStates = null,Object? failedSaveIds = null,Object? isMarkingAllRead = null,Object? previousNoticesBeforeMarkAll = freezed,Object? isMarkingAllReadFailed = null,Object? snackbarMessage = freezed,Object? retryNoticeId = freezed,}) {
  return _then(_NoticesUiState(
notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,mainFilter: null == mainFilter ? _self.mainFilter : mainFilter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,categoryFilter: freezed == categoryFilter ? _self.categoryFilter : categoryFilter // ignore: cast_nullable_to_non_nullable
as NoticeFilter?,expandedNoticeId: freezed == expandedNoticeId ? _self.expandedNoticeId : expandedNoticeId // ignore: cast_nullable_to_non_nullable
as String?,pendingSaveIds: null == pendingSaveIds ? _self._pendingSaveIds : pendingSaveIds // ignore: cast_nullable_to_non_nullable
as Set<String>,previousNoticeStates: null == previousNoticeStates ? _self._previousNoticeStates : previousNoticeStates // ignore: cast_nullable_to_non_nullable
as Map<String, Notice>,failedSaveIds: null == failedSaveIds ? _self._failedSaveIds : failedSaveIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,previousNoticesBeforeMarkAll: freezed == previousNoticesBeforeMarkAll ? _self._previousNoticesBeforeMarkAll : previousNoticesBeforeMarkAll // ignore: cast_nullable_to_non_nullable
as List<Notice>?,isMarkingAllReadFailed: null == isMarkingAllReadFailed ? _self.isMarkingAllReadFailed : isMarkingAllReadFailed // ignore: cast_nullable_to_non_nullable
as bool,snackbarMessage: freezed == snackbarMessage ? _self.snackbarMessage : snackbarMessage // ignore: cast_nullable_to_non_nullable
as String?,retryNoticeId: freezed == retryNoticeId ? _self.retryNoticeId : retryNoticeId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
