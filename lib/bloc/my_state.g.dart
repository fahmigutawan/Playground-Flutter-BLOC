// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_state.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MyStateCWProxy {
  MyState products(List<Product> products);

  MyState state(MyStateNow state);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `MyState(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MyState(...).copyWith(id: 12, name: "My name")
  /// ```
  MyState call({
    List<Product> products,
    MyStateNow state,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMyState.copyWith(...)` or call `instanceOfMyState.copyWith.fieldName(value)` for a single field.
class _$MyStateCWProxyImpl implements _$MyStateCWProxy {
  const _$MyStateCWProxyImpl(this._value);

  final MyState _value;

  @override
  MyState products(List<Product> products) => call(products: products);

  @override
  MyState state(MyStateNow state) => call(state: state);

  @override

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `MyState(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MyState(...).copyWith(id: 12, name: "My name")
  /// ```
  MyState call({
    Object? products = const $CopyWithPlaceholder(),
    Object? state = const $CopyWithPlaceholder(),
  }) {
    return MyState(
      products: products == const $CopyWithPlaceholder() || products == null
          ? _value.products
          // ignore: cast_nullable_to_non_nullable
          : products as List<Product>,
      state: state == const $CopyWithPlaceholder() || state == null
          ? _value.state
          // ignore: cast_nullable_to_non_nullable
          : state as MyStateNow,
    );
  }
}

extension $MyStateCopyWith on MyState {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMyState.copyWith(...)` or `instanceOfMyState.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MyStateCWProxy get copyWith => _$MyStateCWProxyImpl(this);
}
