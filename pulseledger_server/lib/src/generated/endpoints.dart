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
import 'package:pulseledger_server/src/generated/billing_cycle.dart'
    as _ihp6bi29;
import 'package:pulseledger_server/src/generated/currency_code.dart'
    as _i0nk8yst;
import 'package:pulseledger_server/src/generated/transaction_category.dart'
    as _iup9la45;
import 'package:pulseledger_server/src/generated/transaction_type.dart'
    as _iic3rkva;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../greetings/greeting_endpoint.dart' as _il624ik7;
import '../pulseledger/budget_endpoint.dart' as _iuarjsvd;
import '../pulseledger/dashboard_endpoint.dart' as _iuq5oei8;
import '../pulseledger/goal_endpoint.dart' as _ivu1yc8v;
import '../pulseledger/subscription_endpoint.dart' as _imt15brs;
import '../pulseledger/transaction_endpoint.dart' as _isptlz87;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
      'budget': _iuarjsvd.BudgetEndpoint()
        ..initialize(
          server,
          'budget',
          null,
        ),
      'dashboard': _iuq5oei8.DashboardEndpoint()
        ..initialize(
          server,
          'dashboard',
          null,
        ),
      'goal': _ivu1yc8v.GoalEndpoint()
        ..initialize(
          server,
          'goal',
          null,
        ),
      'subscription': _imt15brs.SubscriptionEndpoint()
        ..initialize(
          server,
          'subscription',
          null,
        ),
      'transaction': _isptlz87.TransactionEndpoint()
        ..initialize(
          server,
          'transaction',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
    connectors['budget'] = _is.EndpointConnector(
      name: 'budget',
      endpoint: endpoints['budget']!,
      methodConnectors: {
        'listBudgetStatuses': _is.MethodConnector(
          name: 'listBudgetStatuses',
          params: {
            'monthKey': _is.ParameterDescription(
              name: 'monthKey',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['budget'] as _iuarjsvd.BudgetEndpoint)
                  .listBudgetStatuses(
                    session,
                    monthKey: params['monthKey'],
                  ),
        ),
        'upsertBudget': _is.MethodConnector(
          name: 'upsertBudget',
          params: {
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_iup9la45.TransactionCategory>(),
              nullable: false,
            ),
            'monthKey': _is.ParameterDescription(
              name: 'monthKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'limitCents': _is.ParameterDescription(
              name: 'limitCents',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'alertThresholdPercent': _is.ParameterDescription(
              name: 'alertThresholdPercent',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['budget'] as _iuarjsvd.BudgetEndpoint)
                  .upsertBudget(
                    session,
                    category: params['category'],
                    monthKey: params['monthKey'],
                    limitCents: params['limitCents'],
                    alertThresholdPercent: params['alertThresholdPercent'],
                  ),
        ),
        'deleteBudget': _is.MethodConnector(
          name: 'deleteBudget',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['budget'] as _iuarjsvd.BudgetEndpoint)
                  .deleteBudget(
                    session,
                    params['id'],
                  ),
        ),
      },
    );
    connectors['dashboard'] = _is.EndpointConnector(
      name: 'dashboard',
      endpoint: endpoints['dashboard']!,
      methodConnectors: {
        'getSummary': _is.MethodConnector(
          name: 'getSummary',
          params: {
            'monthKey': _is.ParameterDescription(
              name: 'monthKey',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'forceRefresh': _is.ParameterDescription(
              name: 'forceRefresh',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dashboard'] as _iuq5oei8.DashboardEndpoint)
                  .getSummary(
                    session,
                    monthKey: params['monthKey'],
                    forceRefresh: params['forceRefresh'],
                  ),
        ),
        'getPreferences': _is.MethodConnector(
          name: 'getPreferences',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dashboard'] as _iuq5oei8.DashboardEndpoint)
                  .getPreferences(session),
        ),
        'updatePreferences': _is.MethodConnector(
          name: 'updatePreferences',
          params: {
            'displayName': _is.ParameterDescription(
              name: 'displayName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'currency': _is.ParameterDescription(
              name: 'currency',
              type: _is.getType<_i0nk8yst.CurrencyCode>(),
              nullable: false,
            ),
            'monthlyIncomeTargetCents': _is.ParameterDescription(
              name: 'monthlyIncomeTargetCents',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'darkModeEnabled': _is.ParameterDescription(
              name: 'darkModeEnabled',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dashboard'] as _iuq5oei8.DashboardEndpoint)
                  .updatePreferences(
                    session,
                    displayName: params['displayName'],
                    currency: params['currency'],
                    monthlyIncomeTargetCents:
                        params['monthlyIncomeTargetCents'],
                    darkModeEnabled: params['darkModeEnabled'],
                  ),
        ),
        'seedSampleData': _is.MethodConnector(
          name: 'seedSampleData',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dashboard'] as _iuq5oei8.DashboardEndpoint)
                  .seedSampleData(session),
        ),
        'clearAllUserData': _is.MethodConnector(
          name: 'clearAllUserData',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dashboard'] as _iuq5oei8.DashboardEndpoint)
                  .clearAllUserData(session),
        ),
        'watchUpdates': _is.MethodStreamConnector(
          name: 'watchUpdates',
          params: {},
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['dashboard'] as _iuq5oei8.DashboardEndpoint)
                  .watchUpdates(session),
        ),
      },
    );
    connectors['goal'] = _is.EndpointConnector(
      name: 'goal',
      endpoint: endpoints['goal']!,
      methodConnectors: {
        'listGoals': _is.MethodConnector(
          name: 'listGoals',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['goal'] as _ivu1yc8v.GoalEndpoint)
                  .listGoals(session),
        ),
        'createGoal': _is.MethodConnector(
          name: 'createGoal',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'targetCents': _is.ParameterDescription(
              name: 'targetCents',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'initialSavedCents': _is.ParameterDescription(
              name: 'initialSavedCents',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'deadline': _is.ParameterDescription(
              name: 'deadline',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'colorHex': _is.ParameterDescription(
              name: 'colorHex',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'iconKey': _is.ParameterDescription(
              name: 'iconKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['goal'] as _ivu1yc8v.GoalEndpoint).createGoal(
                    session,
                    name: params['name'],
                    targetCents: params['targetCents'],
                    initialSavedCents: params['initialSavedCents'],
                    deadline: params['deadline'],
                    colorHex: params['colorHex'],
                    iconKey: params['iconKey'],
                  ),
        ),
        'contributeToGoal': _is.MethodConnector(
          name: 'contributeToGoal',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'amountCents': _is.ParameterDescription(
              name: 'amountCents',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'note': _is.ParameterDescription(
              name: 'note',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['goal'] as _ivu1yc8v.GoalEndpoint)
                  .contributeToGoal(
                    session,
                    id: params['id'],
                    amountCents: params['amountCents'],
                    note: params['note'],
                  ),
        ),
        'deleteGoal': _is.MethodConnector(
          name: 'deleteGoal',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['goal'] as _ivu1yc8v.GoalEndpoint).deleteGoal(
                    session,
                    params['id'],
                  ),
        ),
      },
    );
    connectors['subscription'] = _is.EndpointConnector(
      name: 'subscription',
      endpoint: endpoints['subscription']!,
      methodConnectors: {
        'listSubscriptions': _is.MethodConnector(
          name: 'listSubscriptions',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['subscription'] as _imt15brs.SubscriptionEndpoint)
                      .listSubscriptions(session),
        ),
        'createSubscription': _is.MethodConnector(
          name: 'createSubscription',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'amountCents': _is.ParameterDescription(
              name: 'amountCents',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'billingCycle': _is.ParameterDescription(
              name: 'billingCycle',
              type: _is.getType<_ihp6bi29.BillingCycle>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_iup9la45.TransactionCategory>(),
              nullable: false,
            ),
            'nextRenewalDate': _is.ParameterDescription(
              name: 'nextRenewalDate',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['subscription'] as _imt15brs.SubscriptionEndpoint)
                      .createSubscription(
                        session,
                        name: params['name'],
                        amountCents: params['amountCents'],
                        billingCycle: params['billingCycle'],
                        category: params['category'],
                        nextRenewalDate: params['nextRenewalDate'],
                        notes: params['notes'],
                      ),
        ),
        'toggleSubscription': _is.MethodConnector(
          name: 'toggleSubscription',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'isActive': _is.ParameterDescription(
              name: 'isActive',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['subscription'] as _imt15brs.SubscriptionEndpoint)
                      .toggleSubscription(
                        session,
                        id: params['id'],
                        isActive: params['isActive'],
                      ),
        ),
        'paySubscriptionRenewal': _is.MethodConnector(
          name: 'paySubscriptionRenewal',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['subscription'] as _imt15brs.SubscriptionEndpoint)
                      .paySubscriptionRenewal(
                        session,
                        params['id'],
                      ),
        ),
        'deleteSubscription': _is.MethodConnector(
          name: 'deleteSubscription',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['subscription'] as _imt15brs.SubscriptionEndpoint)
                      .deleteSubscription(
                        session,
                        params['id'],
                      ),
        ),
      },
    );
    connectors['transaction'] = _is.EndpointConnector(
      name: 'transaction',
      endpoint: endpoints['transaction']!,
      methodConnectors: {
        'listTransactions': _is.MethodConnector(
          name: 'listTransactions',
          params: {
            'monthKey': _is.ParameterDescription(
              name: 'monthKey',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'type': _is.ParameterDescription(
              name: 'type',
              type: _is.getType<_iic3rkva.TransactionType?>(),
              nullable: true,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_iup9la45.TransactionCategory?>(),
              nullable: true,
            ),
            'search': _is.ParameterDescription(
              name: 'search',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['transaction'] as _isptlz87.TransactionEndpoint)
                      .listTransactions(
                        session,
                        monthKey: params['monthKey'],
                        type: params['type'],
                        category: params['category'],
                        search: params['search'],
                      ),
        ),
        'createTransaction': _is.MethodConnector(
          name: 'createTransaction',
          params: {
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'amountCents': _is.ParameterDescription(
              name: 'amountCents',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'type': _is.ParameterDescription(
              name: 'type',
              type: _is.getType<_iic3rkva.TransactionType>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_iup9la45.TransactionCategory>(),
              nullable: false,
            ),
            'occurredAt': _is.ParameterDescription(
              name: 'occurredAt',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'accountName': _is.ParameterDescription(
              name: 'accountName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'note': _is.ParameterDescription(
              name: 'note',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'isRecurring': _is.ParameterDescription(
              name: 'isRecurring',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['transaction'] as _isptlz87.TransactionEndpoint)
                      .createTransaction(
                        session,
                        title: params['title'],
                        amountCents: params['amountCents'],
                        type: params['type'],
                        category: params['category'],
                        occurredAt: params['occurredAt'],
                        accountName: params['accountName'],
                        note: params['note'],
                        isRecurring: params['isRecurring'],
                      ),
        ),
        'updateTransaction': _is.MethodConnector(
          name: 'updateTransaction',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'amountCents': _is.ParameterDescription(
              name: 'amountCents',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'type': _is.ParameterDescription(
              name: 'type',
              type: _is.getType<_iic3rkva.TransactionType>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_iup9la45.TransactionCategory>(),
              nullable: false,
            ),
            'occurredAt': _is.ParameterDescription(
              name: 'occurredAt',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'accountName': _is.ParameterDescription(
              name: 'accountName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'note': _is.ParameterDescription(
              name: 'note',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'isRecurring': _is.ParameterDescription(
              name: 'isRecurring',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['transaction'] as _isptlz87.TransactionEndpoint)
                      .updateTransaction(
                        session,
                        id: params['id'],
                        title: params['title'],
                        amountCents: params['amountCents'],
                        type: params['type'],
                        category: params['category'],
                        occurredAt: params['occurredAt'],
                        accountName: params['accountName'],
                        note: params['note'],
                        isRecurring: params['isRecurring'],
                      ),
        ),
        'deleteTransaction': _is.MethodConnector(
          name: 'deleteTransaction',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['transaction'] as _isptlz87.TransactionEndpoint)
                      .deleteTransaction(
                        session,
                        params['id'],
                      ),
        ),
        'exportCsv': _is.MethodConnector(
          name: 'exportCsv',
          params: {
            'monthKey': _is.ParameterDescription(
              name: 'monthKey',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'type': _is.ParameterDescription(
              name: 'type',
              type: _is.getType<_iic3rkva.TransactionType?>(),
              nullable: true,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_iup9la45.TransactionCategory?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['transaction'] as _isptlz87.TransactionEndpoint)
                      .exportCsv(
                        session,
                        monthKey: params['monthKey'],
                        type: params['type'],
                        category: params['category'],
                      ),
        ),
      },
    );
  }
}
