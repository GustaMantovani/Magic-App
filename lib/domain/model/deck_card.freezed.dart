// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deck_card.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeckCard {

 Card get card; int get quantity;
/// Create a copy of DeckCard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeckCardCopyWith<DeckCard> get copyWith => _$DeckCardCopyWithImpl<DeckCard>(this as DeckCard, _$identity);

  /// Serializes this DeckCard to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeckCard&&(identical(other.card, card) || other.card == card)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,card,quantity);

@override
String toString() {
  return 'DeckCard(card: $card, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class $DeckCardCopyWith<$Res>  {
  factory $DeckCardCopyWith(DeckCard value, $Res Function(DeckCard) _then) = _$DeckCardCopyWithImpl;
@useResult
$Res call({
 Card card, int quantity
});


$CardCopyWith<$Res> get card;

}
/// @nodoc
class _$DeckCardCopyWithImpl<$Res>
    implements $DeckCardCopyWith<$Res> {
  _$DeckCardCopyWithImpl(this._self, this._then);

  final DeckCard _self;
  final $Res Function(DeckCard) _then;

/// Create a copy of DeckCard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? card = null,Object? quantity = null,}) {
  return _then(_self.copyWith(
card: null == card ? _self.card : card // ignore: cast_nullable_to_non_nullable
as Card,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of DeckCard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardCopyWith<$Res> get card {
  
  return $CardCopyWith<$Res>(_self.card, (value) {
    return _then(_self.copyWith(card: value));
  });
}
}


/// Adds pattern-matching-related methods to [DeckCard].
extension DeckCardPatterns on DeckCard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeckCard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeckCard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeckCard value)  $default,){
final _that = this;
switch (_that) {
case _DeckCard():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeckCard value)?  $default,){
final _that = this;
switch (_that) {
case _DeckCard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Card card,  int quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeckCard() when $default != null:
return $default(_that.card,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Card card,  int quantity)  $default,) {final _that = this;
switch (_that) {
case _DeckCard():
return $default(_that.card,_that.quantity);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Card card,  int quantity)?  $default,) {final _that = this;
switch (_that) {
case _DeckCard() when $default != null:
return $default(_that.card,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeckCard implements DeckCard {
  const _DeckCard({required this.card, required this.quantity});
  factory _DeckCard.fromJson(Map<String, dynamic> json) => _$DeckCardFromJson(json);

@override final  Card card;
@override final  int quantity;

/// Create a copy of DeckCard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeckCardCopyWith<_DeckCard> get copyWith => __$DeckCardCopyWithImpl<_DeckCard>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeckCardToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeckCard&&(identical(other.card, card) || other.card == card)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,card,quantity);

@override
String toString() {
  return 'DeckCard(card: $card, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$DeckCardCopyWith<$Res> implements $DeckCardCopyWith<$Res> {
  factory _$DeckCardCopyWith(_DeckCard value, $Res Function(_DeckCard) _then) = __$DeckCardCopyWithImpl;
@override @useResult
$Res call({
 Card card, int quantity
});


@override $CardCopyWith<$Res> get card;

}
/// @nodoc
class __$DeckCardCopyWithImpl<$Res>
    implements _$DeckCardCopyWith<$Res> {
  __$DeckCardCopyWithImpl(this._self, this._then);

  final _DeckCard _self;
  final $Res Function(_DeckCard) _then;

/// Create a copy of DeckCard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? card = null,Object? quantity = null,}) {
  return _then(_DeckCard(
card: null == card ? _self.card : card // ignore: cast_nullable_to_non_nullable
as Card,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of DeckCard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardCopyWith<$Res> get card {
  
  return $CardCopyWith<$Res>(_self.card, (value) {
    return _then(_self.copyWith(card: value));
  });
}
}

// dart format on
