// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'block_item_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BlockItemState {
  List<BlockModel> get blocks;
  GameStatus get gameStatus;

  /// Create a copy of BlockItemState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BlockItemStateCopyWith<BlockItemState> get copyWith =>
      _$BlockItemStateCopyWithImpl<BlockItemState>(
          this as BlockItemState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BlockItemState &&
            const DeepCollectionEquality().equals(other.blocks, blocks) &&
            (identical(other.gameStatus, gameStatus) ||
                other.gameStatus == gameStatus));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(blocks), gameStatus);

  @override
  String toString() {
    return 'BlockItemState(blocks: $blocks, gameStatus: $gameStatus)';
  }
}

/// @nodoc
abstract mixin class $BlockItemStateCopyWith<$Res> {
  factory $BlockItemStateCopyWith(
          BlockItemState value, $Res Function(BlockItemState) _then) =
      _$BlockItemStateCopyWithImpl;
  @useResult
  $Res call({List<BlockModel> blocks, GameStatus gameStatus});
}

/// @nodoc
class _$BlockItemStateCopyWithImpl<$Res>
    implements $BlockItemStateCopyWith<$Res> {
  _$BlockItemStateCopyWithImpl(this._self, this._then);

  final BlockItemState _self;
  final $Res Function(BlockItemState) _then;

  /// Create a copy of BlockItemState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? blocks = null,
    Object? gameStatus = null,
  }) {
    return _then(_self.copyWith(
      blocks: null == blocks
          ? _self.blocks
          : blocks // ignore: cast_nullable_to_non_nullable
              as List<BlockModel>,
      gameStatus: null == gameStatus
          ? _self.gameStatus
          : gameStatus // ignore: cast_nullable_to_non_nullable
              as GameStatus,
    ));
  }
}

/// Adds pattern-matching-related methods to [BlockItemState].
extension BlockItemStatePatterns on BlockItemState {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_BlockItemState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BlockItemState() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_BlockItemState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BlockItemState():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_BlockItemState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BlockItemState() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(List<BlockModel> blocks, GameStatus gameStatus)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BlockItemState() when $default != null:
        return $default(_that.blocks, _that.gameStatus);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(List<BlockModel> blocks, GameStatus gameStatus) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BlockItemState():
        return $default(_that.blocks, _that.gameStatus);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(List<BlockModel> blocks, GameStatus gameStatus)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BlockItemState() when $default != null:
        return $default(_that.blocks, _that.gameStatus);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _BlockItemState implements BlockItemState {
  const _BlockItemState(
      {required final List<BlockModel> blocks, required this.gameStatus})
      : _blocks = blocks;

  final List<BlockModel> _blocks;
  @override
  List<BlockModel> get blocks {
    if (_blocks is EqualUnmodifiableListView) return _blocks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_blocks);
  }

  @override
  final GameStatus gameStatus;

  /// Create a copy of BlockItemState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BlockItemStateCopyWith<_BlockItemState> get copyWith =>
      __$BlockItemStateCopyWithImpl<_BlockItemState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BlockItemState &&
            const DeepCollectionEquality().equals(other._blocks, _blocks) &&
            (identical(other.gameStatus, gameStatus) ||
                other.gameStatus == gameStatus));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_blocks), gameStatus);

  @override
  String toString() {
    return 'BlockItemState(blocks: $blocks, gameStatus: $gameStatus)';
  }
}

/// @nodoc
abstract mixin class _$BlockItemStateCopyWith<$Res>
    implements $BlockItemStateCopyWith<$Res> {
  factory _$BlockItemStateCopyWith(
          _BlockItemState value, $Res Function(_BlockItemState) _then) =
      __$BlockItemStateCopyWithImpl;
  @override
  @useResult
  $Res call({List<BlockModel> blocks, GameStatus gameStatus});
}

/// @nodoc
class __$BlockItemStateCopyWithImpl<$Res>
    implements _$BlockItemStateCopyWith<$Res> {
  __$BlockItemStateCopyWithImpl(this._self, this._then);

  final _BlockItemState _self;
  final $Res Function(_BlockItemState) _then;

  /// Create a copy of BlockItemState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? blocks = null,
    Object? gameStatus = null,
  }) {
    return _then(_BlockItemState(
      blocks: null == blocks
          ? _self._blocks
          : blocks // ignore: cast_nullable_to_non_nullable
              as List<BlockModel>,
      gameStatus: null == gameStatus
          ? _self.gameStatus
          : gameStatus // ignore: cast_nullable_to_non_nullable
              as GameStatus,
    ));
  }
}

// dart format on
