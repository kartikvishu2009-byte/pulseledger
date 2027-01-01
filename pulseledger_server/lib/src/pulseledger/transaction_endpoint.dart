import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'pulse_helpers.dart';

/// Protected CRUD, filtering, and CSV export endpoints for user transactions.
class TransactionEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Lists the authenticated user's transactions with optional filters.
  Future<List<LedgerTransaction>> listTransactions(
    Session session, {
    String? monthKey,
    TransactionType? type,
    TransactionCategory? category,
    String? search,
  }) async {
    final ownerId = PulseHelpers.requireOwnerId(session);

    DateTime? start;
    DateTime? end;
    if (monthKey != null && monthKey.trim().isNotEmpty) {
      final normalized = PulseHelpers.normalizeMonthKey(monthKey);
      start = PulseHelpers.monthStartUtc(normalized);
      end = PulseHelpers.monthEndUtc(normalized);
    }

    final rows = await LedgerTransaction.db.find(
      session,
      where: (t) {
        Expression expr = t.ownerId.equals(ownerId);
        if (start != null && end != null) {
          expr = expr & (t.occurredAt >= start) & (t.occurredAt < end);
        }
        if (type != null) {
          expr = expr & t.type.equals(type);
        }
        if (category != null) {
          expr = expr & t.category.equals(category);
        }
        return expr;
      },
      orderBy: (t) => t.occurredAt.desc(),
      limit: 500,
    );

    final query = search?.trim().toLowerCase() ?? '';
    if (query.isEmpty) return rows;

    return rows.where((tx) {
      final titleMatch = tx.title.toLowerCase().contains(query);
      final noteMatch = (tx.note ?? '').toLowerCase().contains(query);
      final accountMatch = tx.accountName.toLowerCase().contains(query);
      final categoryMatch = tx.category.name.toLowerCase().contains(query);
      return titleMatch || noteMatch || accountMatch || categoryMatch;
    }).toList();
  }

  /// Creates a new income or expense transaction for the authenticated user.
  Future<LedgerTransaction> createTransaction(
    Session session, {
    required String title,
    required int amountCents,
    required TransactionType type,
    required TransactionCategory category,
    required DateTime occurredAt,
    String accountName = 'Main Account',
    String? note,
    bool isRecurring = false,
  }) async {
    final ownerId = PulseHelpers.requireOwnerId(session);
    final validTitle = PulseHelpers.validateNonEmptyText(title, 'Title');
    final validAmount = PulseHelpers.validatePositiveAmount(
      amountCents,
      'Amount',
    );
    final validAccount = PulseHelpers.validateNonEmptyText(
      accountName,
      'Account name',
      maxLength: 60,
    );
    final cleanNote = note?.trim();

    final created = await LedgerTransaction.db.insertRow(
      session,
      LedgerTransaction(
        ownerId: ownerId,
        title: validTitle,
        amountCents: validAmount,
        type: type,
        category: category,
        note: (cleanNote == null || cleanNote.isEmpty) ? null : cleanNote,
        accountName: validAccount,
        occurredAt: occurredAt.toUtc(),
        isRecurring: isRecurring,
        createdAt: DateTime.now().toUtc(),
      ),
    );

    await PulseHelpers.emitLiveUpdate(
      session,
      ownerId,
      eventType: 'transaction_created',
      entityId: created.id,
      message: 'Added ${type.name}: $validTitle',
    );

    return created;
  }

  /// Updates an existing transaction owned by the authenticated user.
  Future<LedgerTransaction> updateTransaction(
    Session session, {
    required int id,
    required String title,
    required int amountCents,
    required TransactionType type,
    required TransactionCategory category,
    required DateTime occurredAt,
    String accountName = 'Main Account',
    String? note,
    bool isRecurring = false,
  }) async {
    final ownerId = PulseHelpers.requireOwnerId(session);
    final existing = await LedgerTransaction.db.findFirstRow(
      session,
      where: (t) => t.id.equals(id) & t.ownerId.equals(ownerId),
    );
    if (existing == null) {
      throw PulseException(
        message: 'Transaction not found.',
        code: 'NOT_FOUND',
      );
    }

    final validTitle = PulseHelpers.validateNonEmptyText(title, 'Title');
    final validAmount = PulseHelpers.validatePositiveAmount(
      amountCents,
      'Amount',
    );
    final validAccount = PulseHelpers.validateNonEmptyText(
      accountName,
      'Account name',
      maxLength: 60,
    );
    final cleanNote = note?.trim();

    final updated = await LedgerTransaction.db.updateRow(
      session,
      existing.copyWith(
        title: validTitle,
        amountCents: validAmount,
        type: type,
        category: category,
        accountName: validAccount,
        note: (cleanNote == null || cleanNote.isEmpty) ? null : cleanNote,
        occurredAt: occurredAt.toUtc(),
        isRecurring: isRecurring,
      ),
    );

    await PulseHelpers.emitLiveUpdate(
      session,
      ownerId,
      eventType: 'transaction_updated',
      entityId: updated.id,
      message: 'Updated transaction: $validTitle',
    );

    return updated;
  }

  /// Deletes a transaction owned by the authenticated user.
  Future<bool> deleteTransaction(Session session, int id) async {
    final ownerId = PulseHelpers.requireOwnerId(session);
    final existing = await LedgerTransaction.db.findFirstRow(
      session,
      where: (t) => t.id.equals(id) & t.ownerId.equals(ownerId),
    );
    if (existing == null) {
      throw PulseException(
        message: 'Transaction not found.',
        code: 'NOT_FOUND',
      );
    }

    await LedgerTransaction.db.deleteRow(session, existing);

    await PulseHelpers.emitLiveUpdate(
      session,
      ownerId,
      eventType: 'transaction_deleted',
      entityId: id,
      message: 'Deleted transaction: ${existing.title}',
    );

    return true;
  }

  /// Exports filtered transactions as an RFC 4180 CSV document.
  Future<String> exportCsv(
    Session session, {
    String? monthKey,
    TransactionType? type,
    TransactionCategory? category,
  }) async {
    final items = await listTransactions(
      session,
      monthKey: monthKey,
      type: type,
      category: category,
    );

    final buffer = StringBuffer();
    buffer.writeln('Date,Title,Type,Category,Amount,Account,Recurring,Note');
    for (final tx in items) {
      final date = tx.occurredAt.toUtc().toIso8601String().split('T').first;
      final amount = (tx.amountCents / 100.0).toStringAsFixed(2);
      buffer.writeln(
        [
          PulseHelpers.csvCell(date),
          PulseHelpers.csvCell(tx.title),
          PulseHelpers.csvCell(tx.type.name),
          PulseHelpers.csvCell(tx.category.name),
          PulseHelpers.csvCell(amount),
          PulseHelpers.csvCell(tx.accountName),
          PulseHelpers.csvCell(tx.isRecurring ? 'Yes' : 'No'),
          PulseHelpers.csvCell(tx.note),
        ].join(','),
      );
    }
    return buffer.toString();
  }
}
