import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:resonate/features/auth/data/current_user.dart';
import 'package:resonate/features/profile/viewmodel/delete_account_notifier.dart';
import 'package:resonate/l10n/app_localizations.dart';
import 'package:resonate/shared/widgets/snackbar.dart';
import 'package:resonate/utils/enums/log_type.dart';
import 'package:resonate/utils/ui_sizes.dart';

class DeleteAccountPage extends ConsumerWidget {
  const DeleteAccountPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final username = ref.watch(currentUserProvider)?.userName ?? '';
    final deleting = ref.watch(deleteAccountProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.deleteAccount)),
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: EdgeInsets.symmetric(
            vertical: UiSizes.height_20,
            horizontal: UiSizes.width_20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(vertical: UiSizes.height_5),
                child: Text(
                  l10n.deleteMyAccount,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: UiSizes.size_16,
                    color: Theme.of(context).colorScheme.error,
                  ),
                ),
              ),
              Text(l10n.deleteAccountPermanent),
              SizedBox(height: UiSizes.height_40),
              RichText(
                textScaler: MediaQuery.textScalerOf(context),
                text: TextSpan(
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                    fontSize: UiSizes.size_16,
                  ),
                  children: [
                    TextSpan(text: l10n.toConfirmType),
                    TextSpan(
                      text: ' "$username" ',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(text: l10n.inTheBoxBelow),
                  ],
                ),
              ),
              SizedBox(height: UiSizes.height_10),
              TextField(
                onChanged: (value) => ref
                    .read(deleteAccountProvider.notifier)
                    .setButtonActive(value == username),
                keyboardType: TextInputType.text,
                autocorrect: false,
                cursorColor: Theme.of(context).colorScheme.error,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: Theme.of(context).colorScheme.error,
                      width: UiSizes.width_2,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: Theme.of(context).colorScheme.outline,
                    ),
                  ),
                ),
              ),
              SizedBox(height: UiSizes.height_40),
              ElevatedButtonTheme(
                data: const ElevatedButtonThemeData(),
                child: SizedBox(
                  width: double.maxFinite,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: Theme.of(context).colorScheme.error,
                      foregroundColor: Theme.of(context).colorScheme.onError,
                      disabledForegroundColor: Theme.of(
                        context,
                      ).colorScheme.error.withAlpha(100),
                      disabledBackgroundColor: Theme.of(
                        context,
                      ).colorScheme.error.withAlpha(50),
                      minimumSize: Size(double.infinity, UiSizes.height_50),
                      padding: EdgeInsets.symmetric(
                        vertical: UiSizes.height_12,
                        horizontal: UiSizes.width_16,
                      ),
                      shape: const StadiumBorder(),
                    ),
                    onPressed: deleting.canDelete
                        ? () async {
                            final ok = await ref
                                .read(deleteAccountProvider.notifier)
                                .deleteAccount();
                            // On success the session turns unauthenticated and the
                            // router takes the user out on its own.
                            if (!ok) {
                              customSnackbar(
                                l10n.error,
                                l10n.deleteAccountFailed,
                                LogType.error,
                              );
                            }
                          }
                        : null,
                    child: deleting.isDeleting
                        ? SizedBox(
                            height: UiSizes.size_20,
                            width: UiSizes.size_20,
                            child: CircularProgressIndicator(
                              strokeWidth: UiSizes.width_2,
                              color: Theme.of(context).colorScheme.onError,
                            ),
                          )
                        : Text(
                            l10n.iUnderstandDeleteMyAccount,
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: UiSizes.size_16),
                          ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
