// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'card.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Card {

 String get id; String get name; String? get manaCost; String get typeLine; String? get oracleText; List<String> get types; List<String> get colors; String? get setCode; String? get rarity; String? get imageUrl;
/// Create a copy of Card
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CardCopyWith<Card> get copyWith => _$CardCopyWithImpl<Card>(this as Card, _$identity);

  /// Serializes this Card to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Card&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.manaCost, manaCost) || other.manaCost == manaCost)&&(identical(other.typeLine, typeLine) || other.typeLine == typeLine)&&(identical(other.oracleText, oracleText) || other.oracleText == oracleText)&&const DeepCollectionEquality().equals(other.types, types)&&const DeepCollectionEquality().equals(other.colors, colors)&&(identical(other.setCode, setCode) || other.setCode == setCode)&&(identical(other.rarity, rarity) || other.rarity == rarity)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,manaCost,typeLine,oracleText,const DeepCollectionEquality().hash(types),const DeepCollectionEquality().hash(colors),setCode,rarity,imageUrl);

@override
String toString() {
  return 'Card(id: $id, name: $name, manaCost: $manaCost, typeLine: $typeLine, oracleText: $oracleText, types: $types, colors: $colors, setCode: $setCode, rarity: $rarity, imageUrl: $imageUrl)';
}


}

/// @nodoc
abstract mixin class $CardCopyWith<$Res>  {
  factory $CardCopyWith(Card value, $Res Function(Card) _then) = _$CardCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? manaCost, String typeLine, String? oracleText, List<String> types, List<String> colors, String? setCode, String? rarity, String? imageUrl
});




}
/// @nodoc
class _$CardCopyWithImpl<$Res>
    implements $CardCopyWith<$Res> {
  _$CardCopyWithImpl(this._self, this._then);

  final Card _self;
  final $Res Function(Card) _then;

/// Create a copy of Card
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? manaCost = freezed,Object? typeLine = null,Object? oracleText = freezed,Object? types = null,Object? colors = null,Object? setCode = freezed,Object? rarity = freezed,Object? imageUrl = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,manaCost: freezed == manaCost ? _self.manaCost : manaCost // ignore: cast_nullable_to_non_nullable
as String?,typeLine: null == typeLine ? _self.typeLine : typeLine // ignore: cast_nullable_to_non_nullable
as String,oracleText: freezed == oracleText ? _self.oracleText : oracleText // ignore: cast_nullable_to_non_nullable
as String?,types: null == types ? _self.types : types // ignore: cast_nullable_to_non_nullable
as List<String>,colors: null == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
as List<String>,setCode: freezed == setCode ? _self.setCode : setCode // ignore: cast_nullable_to_non_nullable
as String?,rarity: freezed == rarity ? _self.rarity : rarity // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Card].
extension CardPatterns on Card {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Card value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Card() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Card value)  $default,){
final _that = this;
switch (_that) {
case _Card():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Card value)?  $default,){
final _that = this;
switch (_that) {
case _Card() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? manaCost,  String typeLine,  String? oracleText,  List<String> types,  List<String> colors,  String? setCode,  String? rarity,  String? imageUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Card() when $default != null:
return $default(_that.id,_that.name,_that.manaCost,_that.typeLine,_that.oracleText,_that.types,_that.colors,_that.setCode,_that.rarity,_that.imageUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? manaCost,  String typeLine,  String? oracleText,  List<String> types,  List<String> colors,  String? setCode,  String? rarity,  String? imageUrl)  $default,) {final _that = this;
switch (_that) {
case _Card():
return $default(_that.id,_that.name,_that.manaCost,_that.typeLine,_that.oracleText,_that.types,_that.colors,_that.setCode,_that.rarity,_that.imageUrl);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? manaCost,  String typeLine,  String? oracleText,  List<String> types,  List<String> colors,  String? setCode,  String? rarity,  String? imageUrl)?  $default,) {final _that = this;
switch (_that) {
case _Card() when $default != null:
return $default(_that.id,_that.name,_that.manaCost,_that.typeLine,_that.oracleText,_that.types,_that.colors,_that.setCode,_that.rarity,_that.imageUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Card implements Card {
  const _Card({required this.id, required this.name, this.manaCost, required this.typeLine, this.oracleText, required final  List<String> types, required final  List<String> colors, this.setCode, this.rarity, this.imageUrl}): _types = types,_colors = colors;
  factory _Card.fromJson(Map<String, dynamic> json) => _$CardFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? manaCost;
@override final  String typeLine;
@override final  String? oracleText;
 final  List<String> _types;
@override List<String> get types {
  if (_types is EqualUnmodifiableListView) return _types;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_types);
}

 final  List<String> _colors;
@override List<String> get colors {
  if (_colors is EqualUnmodifiableListView) return _colors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_colors);
}

@override final  String? setCode;
@override final  String? rarity;
@override final  String? imageUrl;

/// Create a copy of Card
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CardCopyWith<_Card> get copyWith => __$CardCopyWithImpl<_Card>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CardToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Card&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.manaCost, manaCost) || other.manaCost == manaCost)&&(identical(other.typeLine, typeLine) || other.typeLine == typeLine)&&(identical(other.oracleText, oracleText) || other.oracleText == oracleText)&&const DeepCollectionEquality().equals(other._types, _types)&&const DeepCollectionEquality().equals(other._colors, _colors)&&(identical(other.setCode, setCode) || other.setCode == setCode)&&(identical(other.rarity, rarity) || other.rarity == rarity)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,manaCost,typeLine,oracleText,const DeepCollectionEquality().hash(_types),const DeepCollectionEquality().hash(_colors),setCode,rarity,imageUrl);

@override
String toString() {
  return 'Card(id: $id, name: $name, manaCost: $manaCost, typeLine: $typeLine, oracleText: $oracleText, types: $types, colors: $colors, setCode: $setCode, rarity: $rarity, imageUrl: $imageUrl)';
}


}

/// @nodoc
abstract mixin class _$CardCopyWith<$Res> implements $CardCopyWith<$Res> {
  factory _$CardCopyWith(_Card value, $Res Function(_Card) _then) = __$CardCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? manaCost, String typeLine, String? oracleText, List<String> types, List<String> colors, String? setCode, String? rarity, String? imageUrl
});




}
/// @nodoc
class __$CardCopyWithImpl<$Res>
    implements _$CardCopyWith<$Res> {
  __$CardCopyWithImpl(this._self, this._then);

  final _Card _self;
  final $Res Function(_Card) _then;

/// Create a copy of Card
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? manaCost = freezed,Object? typeLine = null,Object? oracleText = freezed,Object? types = null,Object? colors = null,Object? setCode = freezed,Object? rarity = freezed,Object? imageUrl = freezed,}) {
  return _then(_Card(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,manaCost: freezed == manaCost ? _self.manaCost : manaCost // ignore: cast_nullable_to_non_nullable
as String?,typeLine: null == typeLine ? _self.typeLine : typeLine // ignore: cast_nullable_to_non_nullable
as String,oracleText: freezed == oracleText ? _self.oracleText : oracleText // ignore: cast_nullable_to_non_nullable
as String?,types: null == types ? _self._types : types // ignore: cast_nullable_to_non_nullable
as List<String>,colors: null == colors ? _self._colors : colors // ignore: cast_nullable_to_non_nullable
as List<String>,setCode: freezed == setCode ? _self.setCode : setCode // ignore: cast_nullable_to_non_nullable
as String?,rarity: freezed == rarity ? _self.rarity : rarity // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
