/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:pulseledger_server/src/generated/budget_status.dart'
    as _iu87bc3q;
import 'package:pulseledger_server/src/generated/ledger_transaction.dart'
    as _i25mnhi6;
import 'package:pulseledger_server/src/generated/savings_goal.dart'
    as _i087bnzj;
import 'package:pulseledger_server/src/generated/subscription.dart'
    as _i5ex8qm1;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'billing_cycle.dart' as _iwa3e1ih;
import 'budget_status.dart' as _id81rf4r;
import 'category_breakdown.dart' as _i15vewrf;
import 'category_budget.dart' as _iurfrxpm;
import 'currency_code.dart' as _ifmcd1db;
import 'dashboard_summary.dart' as _ijes90i9;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'ledger_transaction.dart' as _igoplq8h;
import 'live_update_event.dart' as _i9ejlxab;
import 'monthly_cashflow_point.dart' as _ir4y3dfe;
import 'pulse_exception.dart' as _ivqiobx3;
import 'savings_goal.dart' as _ikuswmag;
import 'subscription.dart' as _id87rjmt;
import 'transaction_category.dart' as _ih05epmw;
import 'transaction_type.dart' as _ilz5x00w;
import 'user_preference.dart' as _ikii959j;
export 'billing_cycle.dart';
export 'budget_status.dart';
export 'category_breakdown.dart';
export 'category_budget.dart';
export 'currency_code.dart';
export 'dashboard_summary.dart';
export 'greetings/greeting.dart';
export 'ledger_transaction.dart';
export 'live_update_event.dart';
export 'monthly_cashflow_point.dart';
export 'pulse_exception.dart';
export 'savings_goal.dart';
export 'subscription.dart';
export 'transaction_category.dart';
export 'transaction_type.dart';
export 'user_preference.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_iwa3e1ih.BillingCycle>,
          _is.getType<_id81rf4r.BudgetStatus>,
          _is.getType<_i15vewrf.CategoryBreakdown>,
          _is.getType<_iurfrxpm.CategoryBudget>,
          _is.getType<_ifmcd1db.CurrencyCode>,
          _is.getType<_ijes90i9.DashboardSummary>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_igoplq8h.LedgerTransaction>,
          _is.getType<_i9ejlxab.LiveUpdateEvent>,
          _is.getType<_ir4y3dfe.MonthlyCashflowPoint>,
          _is.getType<_ivqiobx3.PulseException>,
          _is.getType<_ikuswmag.SavingsGoal>,
          _is.getType<_id87rjmt.Subscription>,
          _is.getType<_ih05epmw.TransactionCategory>,
          _is.getType<_ilz5x00w.TransactionType>,
          _is.getType<_ikii959j.UserPreference>,
          _is.getType<_iwa3e1ih.BillingCycle?>,
          _is.getType<_id81rf4r.BudgetStatus?>,
          _is.getType<_i15vewrf.CategoryBreakdown?>,
          _is.getType<_iurfrxpm.CategoryBudget?>,
          _is.getType<_ifmcd1db.CurrencyCode?>,
          _is.getType<_ijes90i9.DashboardSummary?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_igoplq8h.LedgerTransaction?>,
          _is.getType<_i9ejlxab.LiveUpdateEvent?>,
          _is.getType<_ir4y3dfe.MonthlyCashflowPoint?>,
          _is.getType<_ivqiobx3.PulseException?>,
          _is.getType<_ikuswmag.SavingsGoal?>,
          _is.getType<_id87rjmt.Subscription?>,
          _is.getType<_ih05epmw.TransactionCategory?>,
          _is.getType<_ilz5x00w.TransactionType?>,
          _is.getType<_ikii959j.UserPreference?>,
          _is.getType<List<_id87rjmt.Subscription>>,
          _is.getType<List<_id81rf4r.BudgetStatus>>,
          _is.getType<List<_i15vewrf.CategoryBreakdown>>,
          _is.getType<List<_ir4y3dfe.MonthlyCashflowPoint>>,
          _is.getType<List<_iu87bc3q.BudgetStatus>>,
          _is.getType<List<_i087bnzj.SavingsGoal>>,
          _is.getType<List<_i5ex8qm1.Subscription>>,
          _is.getType<List<_i25mnhi6.LedgerTransaction>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'BillingCycle',
          'BudgetStatus',
          'CategoryBreakdown',
          'CategoryBudget',
          'CurrencyCode',
          'DashboardSummary',
          'Greeting',
          'LedgerTransaction',
          'LiveUpdateEvent',
          'MonthlyCashflowPoint',
          'PulseException',
          'SavingsGoal',
          'Subscription',
          'TransactionCategory',
          'TransactionType',
          'UserPreference',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'category_budget',
      dartName: 'CategoryBudget',
      schema: 'public',
      module: 'pulseledger',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'ownerId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:TransactionCategory',
        ),
        _isp.ColumnDefinition(
          name: 'monthKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'limitCents',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'alertThresholdPercent',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'budget_owner_cat_month_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'category',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'monthKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ledger_transaction',
      dartName: 'LedgerTransaction',
      schema: 'public',
      module: 'pulseledger',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'ownerId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'amountCents',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'type',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:TransactionType',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:TransactionCategory',
        ),
        _isp.ColumnDefinition(
          name: 'note',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'accountName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'occurredAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'isRecurring',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'linkedGoalId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'linkedSubscriptionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ledger_tx_owner_date_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'occurredAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'ledger_tx_owner_category_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'category',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'savings_goal',
      dartName: 'SavingsGoal',
      schema: 'public',
      module: 'pulseledger',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'ownerId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'targetCents',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'savedCents',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'deadline',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'colorHex',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'iconKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'savings_goal_owner_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'subscription',
      dartName: 'Subscription',
      schema: 'public',
      module: 'pulseledger',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'ownerId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'amountCents',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'billingCycle',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:BillingCycle',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:TransactionCategory',
        ),
        _isp.ColumnDefinition(
          name: 'nextRenewalDate',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'notes',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'subscription_owner_renewal_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'nextRenewalDate',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'user_preference',
      dartName: 'UserPreference',
      schema: 'public',
      module: 'pulseledger',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'ownerId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'displayName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'currency',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CurrencyCode',
        ),
        _isp.ColumnDefinition(
          name: 'monthlyIncomeTargetCents',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'darkModeEnabled',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'user_pref_owner_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _iwa3e1ih.BillingCycle) {
      return _iwa3e1ih.BillingCycle.fromJson(data) as T;
    }
    if (t == _id81rf4r.BudgetStatus) {
      return _id81rf4r.BudgetStatus.fromJson(data) as T;
    }
    if (t == _i15vewrf.CategoryBreakdown) {
      return _i15vewrf.CategoryBreakdown.fromJson(data) as T;
    }
    if (t == _iurfrxpm.CategoryBudget) {
      return _iurfrxpm.CategoryBudget.fromJson(data) as T;
    }
    if (t == _ifmcd1db.CurrencyCode) {
      return _ifmcd1db.CurrencyCode.fromJson(data) as T;
    }
    if (t == _ijes90i9.DashboardSummary) {
      return _ijes90i9.DashboardSummary.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _igoplq8h.LedgerTransaction) {
      return _igoplq8h.LedgerTransaction.fromJson(data) as T;
    }
    if (t == _i9ejlxab.LiveUpdateEvent) {
      return _i9ejlxab.LiveUpdateEvent.fromJson(data) as T;
    }
    if (t == _ir4y3dfe.MonthlyCashflowPoint) {
      return _ir4y3dfe.MonthlyCashflowPoint.fromJson(data) as T;
    }
    if (t == _ivqiobx3.PulseException) {
      return _ivqiobx3.PulseException.fromJson(data) as T;
    }
    if (t == _ikuswmag.SavingsGoal) {
      return _ikuswmag.SavingsGoal.fromJson(data) as T;
    }
    if (t == _id87rjmt.Subscription) {
      return _id87rjmt.Subscription.fromJson(data) as T;
    }
    if (t == _ih05epmw.TransactionCategory) {
      return _ih05epmw.TransactionCategory.fromJson(data) as T;
    }
    if (t == _ilz5x00w.TransactionType) {
      return _ilz5x00w.TransactionType.fromJson(data) as T;
    }
    if (t == _ikii959j.UserPreference) {
      return _ikii959j.UserPreference.fromJson(data) as T;
    }
    if (t == _is.getType<_iwa3e1ih.BillingCycle?>()) {
      return (data != null ? _iwa3e1ih.BillingCycle.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_id81rf4r.BudgetStatus?>()) {
      return (data != null ? _id81rf4r.BudgetStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i15vewrf.CategoryBreakdown?>()) {
      return (data != null ? _i15vewrf.CategoryBreakdown.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iurfrxpm.CategoryBudget?>()) {
      return (data != null ? _iurfrxpm.CategoryBudget.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ifmcd1db.CurrencyCode?>()) {
      return (data != null ? _ifmcd1db.CurrencyCode.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ijes90i9.DashboardSummary?>()) {
      return (data != null ? _ijes90i9.DashboardSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_igoplq8h.LedgerTransaction?>()) {
      return (data != null ? _igoplq8h.LedgerTransaction.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i9ejlxab.LiveUpdateEvent?>()) {
      return (data != null ? _i9ejlxab.LiveUpdateEvent.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ir4y3dfe.MonthlyCashflowPoint?>()) {
      return (data != null
              ? _ir4y3dfe.MonthlyCashflowPoint.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ivqiobx3.PulseException?>()) {
      return (data != null ? _ivqiobx3.PulseException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ikuswmag.SavingsGoal?>()) {
      return (data != null ? _ikuswmag.SavingsGoal.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_id87rjmt.Subscription?>()) {
      return (data != null ? _id87rjmt.Subscription.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ih05epmw.TransactionCategory?>()) {
      return (data != null
              ? _ih05epmw.TransactionCategory.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ilz5x00w.TransactionType?>()) {
      return (data != null ? _ilz5x00w.TransactionType.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ikii959j.UserPreference?>()) {
      return (data != null ? _ikii959j.UserPreference.fromJson(data) : null)
          as T;
    }
    if (t == List<_id87rjmt.Subscription>) {
      return (data as List)
              .map((e) => deserialize<_id87rjmt.Subscription>(e))
              .toList()
          as T;
    }
    if (t == List<_id81rf4r.BudgetStatus>) {
      return (data as List)
              .map((e) => deserialize<_id81rf4r.BudgetStatus>(e))
              .toList()
          as T;
    }
    if (t == List<_i15vewrf.CategoryBreakdown>) {
      return (data as List)
              .map((e) => deserialize<_i15vewrf.CategoryBreakdown>(e))
              .toList()
          as T;
    }
    if (t == List<_ir4y3dfe.MonthlyCashflowPoint>) {
      return (data as List)
              .map((e) => deserialize<_ir4y3dfe.MonthlyCashflowPoint>(e))
              .toList()
          as T;
    }
    if (t == List<_iu87bc3q.BudgetStatus>) {
      return (data as List)
              .map((e) => deserialize<_iu87bc3q.BudgetStatus>(e))
              .toList()
          as T;
    }
    if (t == List<_i087bnzj.SavingsGoal>) {
      return (data as List)
              .map((e) => deserialize<_i087bnzj.SavingsGoal>(e))
              .toList()
          as T;
    }
    if (t == List<_i5ex8qm1.Subscription>) {
      return (data as List)
              .map((e) => deserialize<_i5ex8qm1.Subscription>(e))
              .toList()
          as T;
    }
    if (t == List<_i25mnhi6.LedgerTransaction>) {
      return (data as List)
              .map((e) => deserialize<_i25mnhi6.LedgerTransaction>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _iwa3e1ih.BillingCycle => 'BillingCycle',
      _id81rf4r.BudgetStatus => 'BudgetStatus',
      _i15vewrf.CategoryBreakdown => 'CategoryBreakdown',
      _iurfrxpm.CategoryBudget => 'CategoryBudget',
      _ifmcd1db.CurrencyCode => 'CurrencyCode',
      _ijes90i9.DashboardSummary => 'DashboardSummary',
      _izw8z7ou.Greeting => 'Greeting',
      _igoplq8h.LedgerTransaction => 'LedgerTransaction',
      _i9ejlxab.LiveUpdateEvent => 'LiveUpdateEvent',
      _ir4y3dfe.MonthlyCashflowPoint => 'MonthlyCashflowPoint',
      _ivqiobx3.PulseException => 'PulseException',
      _ikuswmag.SavingsGoal => 'SavingsGoal',
      _id87rjmt.Subscription => 'Subscription',
      _ih05epmw.TransactionCategory => 'TransactionCategory',
      _ilz5x00w.TransactionType => 'TransactionType',
      _ikii959j.UserPreference => 'UserPreference',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('pulseledger.', '');
    }

    switch (data) {
      case _iwa3e1ih.BillingCycle():
        return 'BillingCycle';
      case _id81rf4r.BudgetStatus():
        return 'BudgetStatus';
      case _i15vewrf.CategoryBreakdown():
        return 'CategoryBreakdown';
      case _iurfrxpm.CategoryBudget():
        return 'CategoryBudget';
      case _ifmcd1db.CurrencyCode():
        return 'CurrencyCode';
      case _ijes90i9.DashboardSummary():
        return 'DashboardSummary';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _igoplq8h.LedgerTransaction():
        return 'LedgerTransaction';
      case _i9ejlxab.LiveUpdateEvent():
        return 'LiveUpdateEvent';
      case _ir4y3dfe.MonthlyCashflowPoint():
        return 'MonthlyCashflowPoint';
      case _ivqiobx3.PulseException():
        return 'PulseException';
      case _ikuswmag.SavingsGoal():
        return 'SavingsGoal';
      case _id87rjmt.Subscription():
        return 'Subscription';
      case _ih05epmw.TransactionCategory():
        return 'TransactionCategory';
      case _ilz5x00w.TransactionType():
        return 'TransactionType';
      case _ikii959j.UserPreference():
        return 'UserPreference';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'BillingCycle') {
      return deserialize<_iwa3e1ih.BillingCycle>(data['data']);
    }
    if (dataClassName == 'BudgetStatus') {
      return deserialize<_id81rf4r.BudgetStatus>(data['data']);
    }
    if (dataClassName == 'CategoryBreakdown') {
      return deserialize<_i15vewrf.CategoryBreakdown>(data['data']);
    }
    if (dataClassName == 'CategoryBudget') {
      return deserialize<_iurfrxpm.CategoryBudget>(data['data']);
    }
    if (dataClassName == 'CurrencyCode') {
      return deserialize<_ifmcd1db.CurrencyCode>(data['data']);
    }
    if (dataClassName == 'DashboardSummary') {
      return deserialize<_ijes90i9.DashboardSummary>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'LedgerTransaction') {
      return deserialize<_igoplq8h.LedgerTransaction>(data['data']);
    }
    if (dataClassName == 'LiveUpdateEvent') {
      return deserialize<_i9ejlxab.LiveUpdateEvent>(data['data']);
    }
    if (dataClassName == 'MonthlyCashflowPoint') {
      return deserialize<_ir4y3dfe.MonthlyCashflowPoint>(data['data']);
    }
    if (dataClassName == 'PulseException') {
      return deserialize<_ivqiobx3.PulseException>(data['data']);
    }
    if (dataClassName == 'SavingsGoal') {
      return deserialize<_ikuswmag.SavingsGoal>(data['data']);
    }
    if (dataClassName == 'Subscription') {
      return deserialize<_id87rjmt.Subscription>(data['data']);
    }
    if (dataClassName == 'TransactionCategory') {
      return deserialize<_ih05epmw.TransactionCategory>(data['data']);
    }
    if (dataClassName == 'TransactionType') {
      return deserialize<_ilz5x00w.TransactionType>(data['data']);
    }
    if (dataClassName == 'UserPreference') {
      return deserialize<_ikii959j.UserPreference>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('pulseledger', this);
    _iacs.Protocol().registerHostProtocol('pulseledger', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _iurfrxpm.CategoryBudget:
        return _iurfrxpm.CategoryBudget.t;
      case _igoplq8h.LedgerTransaction:
        return _igoplq8h.LedgerTransaction.t;
      case _ikuswmag.SavingsGoal:
        return _ikuswmag.SavingsGoal.t;
      case _id87rjmt.Subscription:
        return _id87rjmt.Subscription.t;
      case _ikii959j.UserPreference:
        return _ikii959j.UserPreference.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'pulseledger';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
