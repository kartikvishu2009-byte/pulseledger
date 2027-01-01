/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Categories for transactions, budgets, and subscriptions.
enum TransactionCategory implements _isc.SerializableModel {
  salary,
  freelance,
  investments,
  housing,
  food,
  transport,
  utilities,
  entertainment,
  health,
  shopping,
  subscriptions,
  savings,
  other;

  static TransactionCategory fromJson(String name) {
    switch (name) {
      case 'salary':
        return TransactionCategory.salary;
      case 'freelance':
        return TransactionCategory.freelance;
      case 'investments':
        return TransactionCategory.investments;
      case 'housing':
        return TransactionCategory.housing;
      case 'food':
        return TransactionCategory.food;
      case 'transport':
        return TransactionCategory.transport;
      case 'utilities':
        return TransactionCategory.utilities;
      case 'entertainment':
        return TransactionCategory.entertainment;
      case 'health':
        return TransactionCategory.health;
      case 'shopping':
        return TransactionCategory.shopping;
      case 'subscriptions':
        return TransactionCategory.subscriptions;
      case 'savings':
        return TransactionCategory.savings;
      case 'other':
        return TransactionCategory.other;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "TransactionCategory"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
