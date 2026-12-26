// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../sleep_timer_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SleepTimerState {

 bool get isActive; Duration get remaining; SleepTimerMode get mode; int get presetMinutes; Duration get customDuration; bool get isFading; bool get endOfChapter; bool get gentleFadeOut;
/// Create a copy of SleepTimerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SleepTimerStateCopyWith<SleepTimerState> get copyWith => _$SleepTimerStateCopyWithImpl<SleepTimerState>(this as SleepTimerState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SleepTimerState&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.remaining, remaining) || other.remaining == remaining)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.presetMinutes, presetMinutes) || other.presetMinutes == presetMinutes)&&(identical(other.customDuration, customDuration) || other.customDuration == customDuration)&&(identical(other.isFading, isFading) || other.isFading == isFading)&&(identical(other.endOfChapter, endOfChapter) || other.endOfChapter == endOfChapter)&&(identical(other.gentleFadeOut, gentleFadeOut) || other.gentleFadeOut == gentleFadeOut));
}


@override
int get hashCode => Object.hash(runtimeType,isActive,remaining,mode,presetMinutes,customDuration,isFading,endOfChapter,gentleFadeOut);

@override
String toString() {
  return 'SleepTimerState(isActive: $isActive, remaining: $remaining, mode: $mode, presetMinutes: $presetMinutes, customDuration: $customDuration, isFading: $isFading, endOfChapter: $endOfChapter, gentleFadeOut: $gentleFadeOut)';
}


}

/// @nodoc
abstract mixin class $SleepTimerStateCopyWith<$Res>  {
  factory $SleepTimerStateCopyWith(SleepTimerState value, $Res Function(SleepTimerState) _then) = _$SleepTimerStateCopyWithImpl;
@useResult
$Res call({
 bool isActive, Duration remaining, SleepTimerMode mode, int presetMinutes, Duration customDuration, bool isFading, bool endOfChapter, bool gentleFadeOut
});




}
/// @nodoc
class _$SleepTimerStateCopyWithImpl<$Res>
    implements $SleepTimerStateCopyWith<$Res> {
  _$SleepTimerStateCopyWithImpl(this._self, this._then);

  final SleepTimerState _self;
  final $Res Function(SleepTimerState) _then;

/// Create a copy of SleepTimerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isActive = null,Object? remaining = null,Object? mode = null,Object? presetMinutes = null,Object? customDuration = null,Object? isFading = null,Object? endOfChapter = null,Object? gentleFadeOut = null,}) {
  return _then(_self.copyWith(
isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,remaining: null == remaining ? _self.remaining : remaining // ignore: cast_nullable_to_non_nullable
as Duration,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as SleepTimerMode,presetMinutes: null == presetMinutes ? _self.presetMinutes : presetMinutes // ignore: cast_nullable_to_non_nullable
as int,customDuration: null == customDuration ? _self.customDuration : customDuration // ignore: cast_nullable_to_non_nullable
as Duration,isFading: null == isFading ? _self.isFading : isFading // ignore: cast_nullable_to_non_nullable
as bool,endOfChapter: null == endOfChapter ? _self.endOfChapter : endOfChapter // ignore: cast_nullable_to_non_nullable
as bool,gentleFadeOut: null == gentleFadeOut ? _self.gentleFadeOut : gentleFadeOut // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SleepTimerState].
extension SleepTimerStatePatterns on SleepTimerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SleepTimerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SleepTimerState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SleepTimerState value)  $default,){
final _that = this;
switch (_that) {
case _SleepTimerState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SleepTimerState value)?  $default,){
final _that = this;
switch (_that) {
case _SleepTimerState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isActive,  Duration remaining,  SleepTimerMode mode,  int presetMinutes,  Duration customDuration,  bool isFading,  bool endOfChapter,  bool gentleFadeOut)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SleepTimerState() when $default != null:
return $default(_that.isActive,_that.remaining,_that.mode,_that.presetMinutes,_that.customDuration,_that.isFading,_that.endOfChapter,_that.gentleFadeOut);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isActive,  Duration remaining,  SleepTimerMode mode,  int presetMinutes,  Duration customDuration,  bool isFading,  bool endOfChapter,  bool gentleFadeOut)  $default,) {final _that = this;
switch (_that) {
case _SleepTimerState():
return $default(_that.isActive,_that.remaining,_that.mode,_that.presetMinutes,_that.customDuration,_that.isFading,_that.endOfChapter,_that.gentleFadeOut);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isActive,  Duration remaining,  SleepTimerMode mode,  int presetMinutes,  Duration customDuration,  bool isFading,  bool endOfChapter,  bool gentleFadeOut)?  $default,) {final _that = this;
switch (_that) {
case _SleepTimerState() when $default != null:
return $default(_that.isActive,_that.remaining,_that.mode,_that.presetMinutes,_that.customDuration,_that.isFading,_that.endOfChapter,_that.gentleFadeOut);case _:
  return null;

}
}

}

/// @nodoc


class _SleepTimerState implements SleepTimerState {
  const _SleepTimerState({this.isActive = false, this.remaining = Duration.zero, this.mode = SleepTimerMode.preset, this.presetMinutes = 0, this.customDuration = Duration.zero, this.isFading = false, this.endOfChapter = false, this.gentleFadeOut = true});
  

@override@JsonKey() final  bool isActive;
@override@JsonKey() final  Duration remaining;
@override@JsonKey() final  SleepTimerMode mode;
@override@JsonKey() final  int presetMinutes;
@override@JsonKey() final  Duration customDuration;
@override@JsonKey() final  bool isFading;
@override@JsonKey() final  bool endOfChapter;
@override@JsonKey() final  bool gentleFadeOut;

/// Create a copy of SleepTimerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SleepTimerStateCopyWith<_SleepTimerState> get copyWith => __$SleepTimerStateCopyWithImpl<_SleepTimerState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SleepTimerState&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.remaining, remaining) || other.remaining == remaining)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.presetMinutes, presetMinutes) || other.presetMinutes == presetMinutes)&&(identical(other.customDuration, customDuration) || other.customDuration == customDuration)&&(identical(other.isFading, isFading) || other.isFading == isFading)&&(identical(other.endOfChapter, endOfChapter) || other.endOfChapter == endOfChapter)&&(identical(other.gentleFadeOut, gentleFadeOut) || other.gentleFadeOut == gentleFadeOut));
}


@override
int get hashCode => Object.hash(runtimeType,isActive,remaining,mode,presetMinutes,customDuration,isFading,endOfChapter,gentleFadeOut);

@override
String toString() {
  return 'SleepTimerState(isActive: $isActive, remaining: $remaining, mode: $mode, presetMinutes: $presetMinutes, customDuration: $customDuration, isFading: $isFading, endOfChapter: $endOfChapter, gentleFadeOut: $gentleFadeOut)';
}


}

/// @nodoc
abstract mixin class _$SleepTimerStateCopyWith<$Res> implements $SleepTimerStateCopyWith<$Res> {
  factory _$SleepTimerStateCopyWith(_SleepTimerState value, $Res Function(_SleepTimerState) _then) = __$SleepTimerStateCopyWithImpl;
@override @useResult
$Res call({
 bool isActive, Duration remaining, SleepTimerMode mode, int presetMinutes, Duration customDuration, bool isFading, bool endOfChapter, bool gentleFadeOut
});




}
/// @nodoc
class __$SleepTimerStateCopyWithImpl<$Res>
    implements _$SleepTimerStateCopyWith<$Res> {
  __$SleepTimerStateCopyWithImpl(this._self, this._then);

  final _SleepTimerState _self;
  final $Res Function(_SleepTimerState) _then;

/// Create a copy of SleepTimerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isActive = null,Object? remaining = null,Object? mode = null,Object? presetMinutes = null,Object? customDuration = null,Object? isFading = null,Object? endOfChapter = null,Object? gentleFadeOut = null,}) {
  return _then(_SleepTimerState(
isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,remaining: null == remaining ? _self.remaining : remaining // ignore: cast_nullable_to_non_nullable
as Duration,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as SleepTimerMode,presetMinutes: null == presetMinutes ? _self.presetMinutes : presetMinutes // ignore: cast_nullable_to_non_nullable
as int,customDuration: null == customDuration ? _self.customDuration : customDuration // ignore: cast_nullable_to_non_nullable
as Duration,isFading: null == isFading ? _self.isFading : isFading // ignore: cast_nullable_to_non_nullable
as bool,endOfChapter: null == endOfChapter ? _self.endOfChapter : endOfChapter // ignore: cast_nullable_to_non_nullable
as bool,gentleFadeOut: null == gentleFadeOut ? _self.gentleFadeOut : gentleFadeOut // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
