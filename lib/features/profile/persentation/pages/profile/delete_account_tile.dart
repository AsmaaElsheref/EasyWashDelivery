import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/utils/restart_app_widget.dart';
import '../../../data/profile_repo/profile_repo.dart';
import '../../manager/get_current_user_cubit/get_current_user_cubit.dart';

class DeleteAccountTile extends StatelessWidget {
  const DeleteAccountTile({super.key, this.inDrawer = false});
  final bool inDrawer;

  @override
  Widget build(BuildContext context) {
    final error = Theme.of(context).colorScheme.error;
    return ListTile(
      leading: Icon(Icons.delete_outline, color: error),
      title: Text(
        context.tr('حذف الحساب'),
        style: TextStyle(
          color: error,
          fontFamily: 'Tajawal',
          fontWeight: FontWeight.bold,
        ),
      ),
      onTap: () {
        final account = context.read<GetCurrentUserCubit>();
        if (inDrawer) Scaffold.of(context).closeDrawer();
        showDialog<void>(
          context: context,
          barrierDismissible: false,
          barrierColor: const Color(0x990C192B),
          builder:
              (_) =>
                  _DeleteAccountDialog(onConfirm: account.deleteCurrentAccount),
        );
      },
    );
  }
}

class _DeleteAccountDialog extends StatefulWidget {
  const _DeleteAccountDialog({required this.onConfirm});

  final Future<DeleteAccountResult> Function() onConfirm;

  @override
  State<_DeleteAccountDialog> createState() => _DeleteAccountDialogState();
}

class _DeleteAccountDialogState extends State<_DeleteAccountDialog> {
  bool _submitting = false;
  DeleteAccountResult? _result;

  Future<void> _submit() async {
    if (_submitting) return;
    setState(() {
      _submitting = true;
      _result = null;
    });
    final result = await widget.onConfirm().onError<Exception>(
      (_, _) => DeleteAccountResult.failed,
    );
    if (!mounted) return;
    if (result == DeleteAccountResult.deleted ||
        result == DeleteAccountResult.localCleanupFailed) {
      RestartWidget.restartApp(
        context,
        message: context.tr(
          result == DeleteAccountResult.deleted
              ? 'تم حذف حسابك بنجاح.'
              : 'تم حذف حسابك، لكن تعذر مسح الجلسة المحفوظة على الجهاز.',
        ),
      );
      return;
    }
    setState(() {
      _result = result;
      _submitting = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final message = switch (_result) {
      DeleteAccountResult.invalidSession =>
        'تعذر تحديد حسابك. سجّل الدخول مرة أخرى.',
      DeleteAccountResult.failed =>
        'تعذر تأكيد حذف الحساب. تحقق من اتصالك وحاول مرة أخرى.',
      _ =>
        'سيتم حذف حسابك كمندوب توصيل بشكل نهائي. لا يمكن التراجع عن هذا الإجراء.',
    };
    final accent = colors.error;
    final title = switch (_result) {
      DeleteAccountResult.invalidSession => 'تعذر تحديد الحساب',
      DeleteAccountResult.failed => 'تعذر تأكيد الحذف',
      _ => 'حذف الحساب؟',
    };
    return PopScope(
      canPop: !_submitting,
      child: AlertDialog(
        scrollable: true,
        constraints: const BoxConstraints(maxWidth: 384),
        insetPadding: const EdgeInsets.symmetric(horizontal: 22, vertical: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
        surfaceTintColor: Colors.transparent,
        iconPadding: const EdgeInsets.only(top: 30, bottom: 20),
        icon: Center(
          child: Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: accent.withValues(alpha: 0.10),
              border: Border.all(
                color: accent.withValues(alpha: 0.05),
                width: 7,
                strokeAlign: BorderSide.strokeAlignOutside,
              ),
            ),
            child: Icon(
              _result != null
                  ? Icons.error_outline_rounded
                  : Icons.delete_outline_rounded,
              size: 38,
              color: accent,
            ),
          ),
        ),
        titlePadding: const EdgeInsets.symmetric(horizontal: 22),
        title: Text(
          context.tr(title),
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Tajawal',
            fontWeight: FontWeight.bold,
            fontSize: 23,
            color: colors.onSurface,
          ),
        ),
        contentPadding: const EdgeInsets.fromLTRB(22, 10, 22, 22),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              context.tr(message),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Tajawal',
                fontSize: 16,
                height: 1.55,
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),
            _actions(context),
          ],
        ),
      ),
    );
  }

  Widget _actions(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final base = FilledButton.styleFrom(
      minimumSize: const Size(0, 50),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      textStyle: const TextStyle(
        fontFamily: 'Tajawal',
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
    );
    final cancel = OutlinedButton(
      style: base.copyWith(
        foregroundColor: WidgetStatePropertyAll(colors.onSurface),
        side: WidgetStatePropertyAll(BorderSide(color: colors.outlineVariant)),
      ),
      onPressed: _submitting ? null : () => Navigator.pop(context),
      child: Text(context.tr('إلغاء')),
    );
    if (_result == DeleteAccountResult.invalidSession) return cancel;
    final confirm = FilledButton(
      style: base.copyWith(
        backgroundColor: WidgetStatePropertyAll(colors.error),
        foregroundColor: WidgetStatePropertyAll(colors.onError),
      ),
      onPressed: _submitting ? null : _submit,
      child:
          _submitting
              ? SizedBox.square(
                dimension: 21,
                child: CircularProgressIndicator(
                  strokeWidth: 2.4,
                  color: colors.onError,
                  semanticsLabel: context.tr('جارٍ حذف الحساب'),
                ),
              )
              : Text(context.tr('تأكيد الحذف'), textAlign: TextAlign.center),
    );
    if (MediaQuery.sizeOf(context).width < 360 ||
        MediaQuery.textScalerOf(context).scale(16) > 18) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [confirm, const SizedBox(height: 10), cancel],
      );
    }
    return Row(
      children: [
        Expanded(child: cancel),
        const SizedBox(width: 12),
        Expanded(child: confirm),
      ],
    );
  }
}
