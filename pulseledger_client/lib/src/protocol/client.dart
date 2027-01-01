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
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:pulseledger_client/src/protocol/billing_cycle.dart'
    as _i4ha6nmr;
import 'package:pulseledger_client/src/protocol/budget_status.dart'
    as _iyrkmwkv;
import 'package:pulseledger_client/src/protocol/category_budget.dart'
    as _ivsz0q61;
import 'package:pulseledger_client/src/protocol/currency_code.dart'
    as _i1kbwa9d;
import 'package:pulseledger_client/src/protocol/dashboard_summary.dart'
    as _i71xrnbv;
import 'package:pulseledger_client/src/protocol/greetings/greeting.dart'
    as _ixxud8jw;
import 'package:pulseledger_client/src/protocol/ledger_transaction.dart'
    as _ifs7tbyy;
import 'package:pulseledger_client/src/protocol/live_update_event.dart'
    as _iwn302iz;
import 'package:pulseledger_client/src/protocol/savings_goal.dart' as _inj9636k;
import 'package:pulseledger_client/src/protocol/subscription.dart' as _ip2w3ptf;
import 'package:pulseledger_client/src/protocol/transaction_category.dart'
    as _itk13rtu;
import 'package:pulseledger_client/src/protocol/transaction_type.dart'
    as _idt0vzz7;
import 'package:pulseledger_client/src/protocol/user_preference.dart'
    as _igd3do05;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_ixxud8jw.Greeting> hello(String name) =>
      caller.callServerEndpoint<_ixxud8jw.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

/// Protected endpoints for monthly category budgets and live utilization alerts.
/// {@category Endpoint}
class EndpointBudget extends _isc.EndpointRef {
  EndpointBudget(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'budget';

  /// Returns all category budgets and computed spend status for [monthKey].
  _ida.Future<List<_iyrkmwkv.BudgetStatus>> listBudgetStatuses({
    String? monthKey,
  }) => caller.callServerEndpoint<List<_iyrkmwkv.BudgetStatus>>(
    'budget',
    'listBudgetStatuses',
    {'monthKey': monthKey},
  );

  /// Creates or updates a user's budget limit for a given category and month.
  _ida.Future<_ivsz0q61.CategoryBudget> upsertBudget({
    required _itk13rtu.TransactionCategory category,
    required String monthKey,
    required int limitCents,
    required int alertThresholdPercent,
  }) => caller.callServerEndpoint<_ivsz0q61.CategoryBudget>(
    'budget',
    'upsertBudget',
    {
      'category': category,
      'monthKey': monthKey,
      'limitCents': limitCents,
      'alertThresholdPercent': alertThresholdPercent,
    },
  );

  /// Deletes a budget owned by the authenticated user.
  _ida.Future<bool> deleteBudget(int id) => caller.callServerEndpoint<bool>(
    'budget',
    'deleteBudget',
    {'id': id},
  );
}

/// Protected dashboard analytics, Redis-backed caching, preferences, demo seeding,
/// and real-time update streaming for PulseLedger.
/// {@category Endpoint}
class EndpointDashboard extends _isc.EndpointRef {
  EndpointDashboard(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'dashboard';

  /// Computes (or retrieves from Redis/Serverpod cache) the monthly dashboard summary.
  _ida.Future<_i71xrnbv.DashboardSummary> getSummary({
    String? monthKey,
    required bool forceRefresh,
  }) => caller.callServerEndpoint<_i71xrnbv.DashboardSummary>(
    'dashboard',
    'getSummary',
    {
      'monthKey': monthKey,
      'forceRefresh': forceRefresh,
    },
  );

  /// Gets (or creates with defaults) the authenticated user's preferences.
  _ida.Future<_igd3do05.UserPreference> getPreferences() =>
      caller.callServerEndpoint<_igd3do05.UserPreference>(
        'dashboard',
        'getPreferences',
        {},
      );

  /// Updates the authenticated user's preferences.
  _ida.Future<_igd3do05.UserPreference> updatePreferences({
    required String displayName,
    required _i1kbwa9d.CurrencyCode currency,
    required int monthlyIncomeTargetCents,
    required bool darkModeEnabled,
  }) => caller.callServerEndpoint<_igd3do05.UserPreference>(
    'dashboard',
    'updatePreferences',
    {
      'displayName': displayName,
      'currency': currency,
      'monthlyIncomeTargetCents': monthlyIncomeTargetCents,
      'darkModeEnabled': darkModeEnabled,
    },
  );

  /// Seeds realistic demo finance data for the current user so charts & alerts light up.
  _ida.Future<int> seedSampleData() => caller.callServerEndpoint<int>(
    'dashboard',
    'seedSampleData',
    {},
  );

  /// Removes all financial records belonging to the authenticated user.
  _ida.Future<bool> clearAllUserData() => caller.callServerEndpoint<bool>(
    'dashboard',
    'clearAllUserData',
    {},
  );

  /// Real-time Serverpod stream emitting updates whenever this user's data changes.
  _ida.Stream<_iwn302iz.LiveUpdateEvent> watchUpdates() =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_iwn302iz.LiveUpdateEvent>,
        _iwn302iz.LiveUpdateEvent
      >(
        'dashboard',
        'watchUpdates',
        {},
        {},
      );
}

/// Protected endpoints for savings goals and atomic goal contributions.
/// {@category Endpoint}
class EndpointGoal extends _isc.EndpointRef {
  EndpointGoal(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'goal';

  /// Lists all savings goals owned by the authenticated user.
  _ida.Future<List<_inj9636k.SavingsGoal>> listGoals() =>
      caller.callServerEndpoint<List<_inj9636k.SavingsGoal>>(
        'goal',
        'listGoals',
        {},
      );

  /// Creates a new savings goal.
  _ida.Future<_inj9636k.SavingsGoal> createGoal({
    required String name,
    required int targetCents,
    required int initialSavedCents,
    DateTime? deadline,
    required String colorHex,
    required String iconKey,
  }) => caller.callServerEndpoint<_inj9636k.SavingsGoal>(
    'goal',
    'createGoal',
    {
      'name': name,
      'targetCents': targetCents,
      'initialSavedCents': initialSavedCents,
      'deadline': deadline,
      'colorHex': colorHex,
      'iconKey': iconKey,
    },
  );

  /// Atomically contributes funds to a goal and records a linked savings transaction.
  _ida.Future<_inj9636k.SavingsGoal> contributeToGoal({
    required int id,
    required int amountCents,
    String? note,
  }) => caller.callServerEndpoint<_inj9636k.SavingsGoal>(
    'goal',
    'contributeToGoal',
    {
      'id': id,
      'amountCents': amountCents,
      'note': note,
    },
  );

  /// Deletes a savings goal owned by the authenticated user.
  _ida.Future<bool> deleteGoal(int id) => caller.callServerEndpoint<bool>(
    'goal',
    'deleteGoal',
    {'id': id},
  );
}

/// Protected endpoints for managing recurring subscriptions and recording renewals.
/// {@category Endpoint}
class EndpointSubscription extends _isc.EndpointRef {
  EndpointSubscription(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'subscription';

  /// Lists all subscriptions owned by the authenticated user, ordered by renewal date.
  _ida.Future<List<_ip2w3ptf.Subscription>> listSubscriptions() =>
      caller.callServerEndpoint<List<_ip2w3ptf.Subscription>>(
        'subscription',
        'listSubscriptions',
        {},
      );

  /// Creates a new recurring subscription.
  _ida.Future<_ip2w3ptf.Subscription> createSubscription({
    required String name,
    required int amountCents,
    required _i4ha6nmr.BillingCycle billingCycle,
    required _itk13rtu.TransactionCategory category,
    required DateTime nextRenewalDate,
    String? notes,
  }) => caller.callServerEndpoint<_ip2w3ptf.Subscription>(
    'subscription',
    'createSubscription',
    {
      'name': name,
      'amountCents': amountCents,
      'billingCycle': billingCycle,
      'category': category,
      'nextRenewalDate': nextRenewalDate,
      'notes': notes,
    },
  );

  /// Toggles whether a subscription is active.
  _ida.Future<_ip2w3ptf.Subscription> toggleSubscription({
    required int id,
    required bool isActive,
  }) => caller.callServerEndpoint<_ip2w3ptf.Subscription>(
    'subscription',
    'toggleSubscription',
    {
      'id': id,
      'isActive': isActive,
    },
  );

  /// Atomically records a renewal expense transaction and advances nextRenewalDate.
  _ida.Future<_ip2w3ptf.Subscription> paySubscriptionRenewal(int id) =>
      caller.callServerEndpoint<_ip2w3ptf.Subscription>(
        'subscription',
        'paySubscriptionRenewal',
        {'id': id},
      );

  /// Deletes a subscription owned by the authenticated user.
  _ida.Future<bool> deleteSubscription(int id) =>
      caller.callServerEndpoint<bool>(
        'subscription',
        'deleteSubscription',
        {'id': id},
      );
}

/// Protected CRUD, filtering, and CSV export endpoints for user transactions.
/// {@category Endpoint}
class EndpointTransaction extends _isc.EndpointRef {
  EndpointTransaction(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'transaction';

  /// Lists the authenticated user's transactions with optional filters.
  _ida.Future<List<_ifs7tbyy.LedgerTransaction>> listTransactions({
    String? monthKey,
    _idt0vzz7.TransactionType? type,
    _itk13rtu.TransactionCategory? category,
    String? search,
  }) => caller.callServerEndpoint<List<_ifs7tbyy.LedgerTransaction>>(
    'transaction',
    'listTransactions',
    {
      'monthKey': monthKey,
      'type': type,
      'category': category,
      'search': search,
    },
  );

  /// Creates a new income or expense transaction for the authenticated user.
  _ida.Future<_ifs7tbyy.LedgerTransaction> createTransaction({
    required String title,
    required int amountCents,
    required _idt0vzz7.TransactionType type,
    required _itk13rtu.TransactionCategory category,
    required DateTime occurredAt,
    required String accountName,
    String? note,
    required bool isRecurring,
  }) => caller.callServerEndpoint<_ifs7tbyy.LedgerTransaction>(
    'transaction',
    'createTransaction',
    {
      'title': title,
      'amountCents': amountCents,
      'type': type,
      'category': category,
      'occurredAt': occurredAt,
      'accountName': accountName,
      'note': note,
      'isRecurring': isRecurring,
    },
  );

  /// Updates an existing transaction owned by the authenticated user.
  _ida.Future<_ifs7tbyy.LedgerTransaction> updateTransaction({
    required int id,
    required String title,
    required int amountCents,
    required _idt0vzz7.TransactionType type,
    required _itk13rtu.TransactionCategory category,
    required DateTime occurredAt,
    required String accountName,
    String? note,
    required bool isRecurring,
  }) => caller.callServerEndpoint<_ifs7tbyy.LedgerTransaction>(
    'transaction',
    'updateTransaction',
    {
      'id': id,
      'title': title,
      'amountCents': amountCents,
      'type': type,
      'category': category,
      'occurredAt': occurredAt,
      'accountName': accountName,
      'note': note,
      'isRecurring': isRecurring,
    },
  );

  /// Deletes a transaction owned by the authenticated user.
  _ida.Future<bool> deleteTransaction(int id) =>
      caller.callServerEndpoint<bool>(
        'transaction',
        'deleteTransaction',
        {'id': id},
      );

  /// Exports filtered transactions as an RFC 4180 CSV document.
  _ida.Future<String> exportCsv({
    String? monthKey,
    _idt0vzz7.TransactionType? type,
    _itk13rtu.TransactionCategory? category,
  }) => caller.callServerEndpoint<String>(
    'transaction',
    'exportCsv',
    {
      'monthKey': monthKey,
      'type': type,
      'category': category,
    },
  );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final EndpointBudget budget = EndpointBudget(this);

  late final EndpointDashboard dashboard = EndpointDashboard(this);

  late final EndpointGoal goal = EndpointGoal(this);

  late final EndpointSubscription subscription = EndpointSubscription(this);

  late final EndpointTransaction transaction = EndpointTransaction(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'greeting': greeting,
    'budget': budget,
    'dashboard': dashboard,
    'goal': goal,
    'subscription': subscription,
    'transaction': transaction,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
