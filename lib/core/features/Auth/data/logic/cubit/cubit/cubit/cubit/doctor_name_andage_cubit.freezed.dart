// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'doctor_name_andage_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DoctorNameAndageState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DoctorNameAndageState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DoctorNameAndageState()';
}


}

/// @nodoc
class $DoctorNameAndageStateCopyWith<$Res>  {
$DoctorNameAndageStateCopyWith(DoctorNameAndageState _, $Res Function(DoctorNameAndageState) __);
}


/// Adds pattern-matching-related methods to [DoctorNameAndageState].
extension DoctorNameAndageStatePatterns on DoctorNameAndageState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  Loading,TResult Function( _Success value)?  Success,TResult Function( _Failure value)?  Failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when Loading != null:
return Loading(_that);case _Success() when Success != null:
return Success(_that);case _Failure() when Failure != null:
return Failure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  Loading,required TResult Function( _Success value)  Success,required TResult Function( _Failure value)  Failure,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return Loading(_that);case _Success():
return Success(_that);case _Failure():
return Failure(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  Loading,TResult? Function( _Success value)?  Success,TResult? Function( _Failure value)?  Failure,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when Loading != null:
return Loading(_that);case _Success() when Success != null:
return Success(_that);case _Failure() when Failure != null:
return Failure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  Loading,TResult Function( List<DoctorNameAndAge> doctor)?  Success,TResult Function( String errormessage)?  Failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when Loading != null:
return Loading();case _Success() when Success != null:
return Success(_that.doctor);case _Failure() when Failure != null:
return Failure(_that.errormessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  Loading,required TResult Function( List<DoctorNameAndAge> doctor)  Success,required TResult Function( String errormessage)  Failure,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return Loading();case _Success():
return Success(_that.doctor);case _Failure():
return Failure(_that.errormessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  Loading,TResult? Function( List<DoctorNameAndAge> doctor)?  Success,TResult? Function( String errormessage)?  Failure,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when Loading != null:
return Loading();case _Success() when Success != null:
return Success(_that.doctor);case _Failure() when Failure != null:
return Failure(_that.errormessage);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements DoctorNameAndageState {
  const _Initial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DoctorNameAndageState.initial()';
}


}




/// @nodoc


class _Loading implements DoctorNameAndageState {
  const _Loading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DoctorNameAndageState.Loading()';
}


}




/// @nodoc


class _Success implements DoctorNameAndageState {
  const _Success( List<DoctorNameAndAge> doctor): _doctor = doctor;
  

 final  List<DoctorNameAndAge> _doctor;
 List<DoctorNameAndAge> get doctor {
  if (_doctor is EqualUnmodifiableListView) return _doctor;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_doctor);
}


/// Create a copy of DoctorNameAndageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuccessCopyWith<_Success> get copyWith => __$SuccessCopyWithImpl<_Success>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Success&&const DeepCollectionEquality().equals(other.doctor, _doctor));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_doctor));
}

@override
String toString() {
    return 'DoctorNameAndageState.Success(doctor: $doctor)';
}


}

/// @nodoc
abstract mixin class _$SuccessCopyWith<$Res> implements $DoctorNameAndageStateCopyWith<$Res> {
  factory _$SuccessCopyWith(_Success value, $Res Function(_Success) _then) = __$SuccessCopyWithImpl;
@useResult
$Res call({
 List<DoctorNameAndAge> doctor
});




}
/// @nodoc
class __$SuccessCopyWithImpl<$Res>
    implements _$SuccessCopyWith<$Res> {
  __$SuccessCopyWithImpl(this._self, this._then);

  final _Success _self;
  final $Res Function(_Success) _then;

/// Create a copy of DoctorNameAndageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? doctor = null,}) {
  return _then(_Success(
null == doctor ? _self._doctor : doctor // ignore: cast_nullable_to_non_nullable
as List<DoctorNameAndAge>,
  ));
}


}

/// @nodoc


class _Failure implements DoctorNameAndageState {
  const _Failure(this.errormessage);
  

 final  String errormessage;

/// Create a copy of DoctorNameAndageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FailureCopyWith<_Failure> get copyWith => __$FailureCopyWithImpl<_Failure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Failure&&(identical(other.errormessage, errormessage) || other.errormessage == errormessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,errormessage);
}

@override
String toString() {
    return 'DoctorNameAndageState.Failure(errormessage: $errormessage)';
}


}

/// @nodoc
abstract mixin class _$FailureCopyWith<$Res> implements $DoctorNameAndageStateCopyWith<$Res> {
  factory _$FailureCopyWith(_Failure value, $Res Function(_Failure) _then) = __$FailureCopyWithImpl;
@useResult
$Res call({
 String errormessage
});




}
/// @nodoc
class __$FailureCopyWithImpl<$Res>
    implements _$FailureCopyWith<$Res> {
  __$FailureCopyWithImpl(this._self, this._then);

  final _Failure _self;
  final $Res Function(_Failure) _then;

/// Create a copy of DoctorNameAndageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? errormessage = null,}) {
  return _then(_Failure(
null == errormessage ? _self.errormessage : errormessage // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
