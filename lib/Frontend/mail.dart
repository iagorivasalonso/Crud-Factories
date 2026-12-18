import 'package:crud_factories/Alertdialogs/confirm.dart' show confirm;
import 'package:crud_factories/Alertdialogs/error.dart' show error;
import 'package:crud_factories/Alertdialogs/selectCompany.dart'
    show newMailConfiguration;
import 'package:crud_factories/Backend/Providers/EditStateProvider.dart'
    show EditStateProvider;
import 'package:crud_factories/Backend/Providers/MailProvider.dart';
import 'package:crud_factories/Functions/isNotAndroid.dart' show isNotMobile;
import 'package:crud_factories/Objects/Mail.dart';
import 'package:crud_factories/Objects/MailMessage.dart' show MailMessage;
import 'package:crud_factories/Validators/mail.dart';
import 'package:crud_factories/Widgets/headView.dart' show headView;
import 'package:crud_factories/Widgets/headViewsAndroid.dart'
    show appBarAndroid;
import 'package:crud_factories/Widgets/textFieldPassword.dart'
    show textfieldPassword;
import 'package:crud_factories/Widgets/textfield.dart' show defaultTextfield;
import 'package:crud_factories/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:crud_factories/Backend/Global/controllers/Mail.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../Backend/Feature/Mail/Service/mailConfigurationService.dart';
import '../Backend/core/controlsMessagesError/errors.dart';
import '../Widgets/loadingOverlay.dart';
import '../Widgets/materialButton.dart';

class MailFormPage extends StatefulWidget {
  const MailFormPage({super.key});

  State<MailFormPage> createState() => _MailFormPageState();
}

class _MailFormPageState extends State<MailFormPage> {
  final ScrollController horizontalScroll = ScrollController();
  final ScrollController verticalScroll = ScrollController();

  late final MailController controllers;

  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    controllers = MailController(
      mail: TextEditingController(),
      password: TextEditingController(),
      passwordVerify: TextEditingController(),
    );

    final mail = context.read<MailProvider>().selected;

    if (mail != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) loadSelectedMail(mail);
      });
    }
  }

  @override
  void dispose() {
    controllers.mail.dispose();
    controllers.password.dispose();
    controllers.passwordVerify!.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {


    final mailSelected = context.watch<MailProvider>().selected;
    final isEditing = mailSelected != null;

    final title = isEditing ?
    S.of(context).edit
        : S.of(context).new_male;

    final action = isEditing
        ? S.of(context).update
        : S.of(context).create;


    final action2 = isEditing
        ? S.of(context).undo
        : S.of(context).clear;

    String name = S.of(context).mail;
    String title1 = "$title $name";

    return isNotMobile()
        ? Scaffold(
            body: Stack(
              children: [
                  LayoutBuilder(
                      builder: (context, constraints) {

                        const contentWidth = 750.0;
                        const contentHeight = 430.0;

                        final availableWidth = constraints.maxWidth > contentWidth
                            ? constraints.maxWidth
                            : contentWidth;

                        final availableHeight = constraints.maxHeight > contentHeight
                            ? constraints.maxHeight
                            : contentHeight;

                        return ScrollbarTheme(
                               data: ScrollbarThemeData(
                                 thumbColor: WidgetStatePropertyAll(
                                     Colors.grey.shade500
                                 )
                               ),
                               child: Scrollbar(
                                 controller: verticalScroll,
                                 thumbVisibility: true,
                                 thickness: 4,
                                 radius: const Radius.circular(4),
                                 child: Scrollbar(
                                   controller: horizontalScroll,
                                   thumbVisibility: true,
                                   thickness: 4,
                                   radius: const Radius.circular(4),
                                   notificationPredicate: (notification) =>
                                   notification.metrics.axis == Axis.horizontal,
                                   child: SingleChildScrollView(
                                     controller: verticalScroll,
                                     scrollDirection: Axis.vertical,
                                     child: SingleChildScrollView(
                                       controller: horizontalScroll,
                                       scrollDirection: Axis.horizontal,
                                       child: SizedBox(
                                         width: availableWidth,
                                         height: availableHeight,
                                         child: Align(
                                           alignment: Alignment.topCenter,
                                           child: SizedBox(
                                             width: contentWidth,
                                             child: Padding(
                                               padding: const EdgeInsets.only(left: 10.0, top: 30.0),
                                               child: Column(
                                                 children: [
                                                   headView(title: title1),
                                                   _buildContent(
                                                       mailSelected: mailSelected,
                                                       action: action,
                                                       action2: action2,
                                                   )
                                                 ],
                                               ),
                                             ),
                                           ),
                                         ),
                                       ),
                                     ),
                                   ),
                                 ),
                               ),
                           );
                      }
                  ),

                if (isLoading) LoadingOverlay()
              ],
            ),
          )
        : Scaffold(
            appBar: appBarAndroid(context, name: title1),
            body: Stack(
                children: [
                    ScrollbarTheme(
                        data: ScrollbarThemeData(
                            thumbColor: WidgetStatePropertyAll(
                               Colors.grey.shade500
                            )
                          ), 
                        child: Scrollbar(
                            controller: verticalScroll,
                            thumbVisibility: true,
                            thickness: 4,
                            radius: const Radius.circular(4),
                            child: SingleChildScrollView(
                                controller: verticalScroll,
                                scrollDirection: Axis.vertical,
                                child: _buildContent(
                                          mailSelected: mailSelected,
                                          action: action,
                                          action2: action2,
                                ),
                            )
                        )
                    ),
                    if (isLoading) LoadingOverlay(),
                ],
            ),
          );
  }

  Widget _buildContent({
      Mail? mailSelected,
      required String action,
      required String action2
    }) {


    return Align(
      alignment: Alignment.topLeft,
      child: Padding(
        padding:  EdgeInsets.symmetric(
          horizontal: isNotMobile() ? 0: 15,
          vertical : isNotMobile() ? 10: 55,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: isNotMobile() ? 600 :double.infinity,
              child: Column(
                children: [
                  defaultTextfield(
                      nameCamp: S.of(context).new_mail,
                      controllerCamp: controllers.mail,
                      campOld: mailSelected?.mail ?? '',
                      context: context
                  ),
                  textfieldPassword(
                    nameCamp: S.of(context).password,
                    controllerCamp: controllers.password,
                    context: context,
                  ),
                  textfieldPassword(
                    nameCamp: S.of(context).verify_password,
                    controllerCamp: controllers.passwordVerify!,
                    context: context,
                  ),
                ],
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: Row(
                mainAxisAlignment:  isNotMobile()
                           ? MainAxisAlignment.start
                           : MainAxisAlignment.center,
                children: [
                  Padding(
                    padding:  EdgeInsets.only(
                        left: isNotMobile() ? 500.0  : 0,
                        top: isNotMobile() ? 150.0 : 25,
                     ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        materialButton(
                          nameAction: action,
                          function: () => _onSaveMail(
                              context,
                              mailSelected,
                              controllers),
                        ),
                        Padding(
                            padding: const EdgeInsets.only(left: 20.0),
                            child: materialButton(
                              nameAction: action2,
                              function: () => _onResetMail(
                                  mailSelected,
                                  controllers
                              ),
                            )
                        )
                      ],
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  void loadSelectedMail(Mail mail) {
    context.read<EditStateProvider>().clear();

    controllers.mail.text = mail.mail;
    controllers.password.text = '';
    controllers.passwordVerify!.text = '';
  }

  void _onResetMail(Mail? mailSelected, MailController controllers) {
    if (mailSelected != null) {
      loadSelectedMail(mailSelected);
    } else {
      controllers.mail.clear();
      controllers.password.clear();
      controllers.passwordVerify?.clear();
    }
  }

  Future<void> _onSaveMail(BuildContext context, Mail? mailSelected,
      MailController controllers) async {
    final isEditing = mailSelected != null;

    final mailProvider = context.read<MailProvider>();

    final errorMsg = MailValidator.validate(
        context, controllers, mailSelected, mailProvider.mails);

    if (errorMsg != null) {
      error(context, errorMsg);
      return;
    }

    final config = MailConfigurationService.fromMail(controllers.mail.text);

    final mailConfiguration = config ?? await newMailConfiguration(context);

    if (mailConfiguration == null) return;

    final id = isEditing ? mailSelected!.id : "0";

    context.read<EditStateProvider>().clear();

    final mail = MailConfigurationService.createMail(
      id: id,
      controllers: controllers,
      configuration: mailConfiguration,
    );

    setState(() {
      isLoading = true;
    });

    try {
      mailProvider.select(mail);

      final result = await _testConnection(
        context,
        mailProvider,
        mail,
      );

      if (!result.success) {
        error(context, result.failed.first.error);
        return;
      }
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }

    if (isEditing) {
      final result = await mailProvider.update(mail);

      switch (result) {
        case EditResult.success:
          await confirm(context, S.of(context).mail_updated_successfully);
          break;

        case EditResult.alreadyExists:
          await error(context, S.of(context).mail_already_exists);
          break;

        case EditResult.notFound:
          await error(context, S.of(context).mail_not_found);
          break;
        case EditResult.invalidData:
          await error(context, S.of(context).invalid_data);
          break;
        case EditResult.error:
          // TODO: Handle this case.
          throw UnimplementedError();
      }
    } else {
      final result = await mailProvider.create(mail);

      switch (result) {
        case CreateResult.success:
          await confirm(context, S.of(context).mail_created_successfully);
          break;
        case CreateResult.alreadyExists:
          await error(context, S.of(context).mail_already_exists);
          break;
        case CreateResult.invalidData:
          await error(context, S.of(context).invalid_data);
          break;
      }
    }
  }

  Future<MailResult> _testConnection(
    BuildContext context,
    MailProvider mailProvider,
    Mail mail,
  ) async {
    final mailMessage = MailMessage(
      recipients: [mail.mail],
      subject: S.of(context).connection_test,
      message: S.of(context).this_is_a_connection_test_from_the_application,
    );

    return await mailProvider.send(
      mailMessage,
      account: mail,
      noAccountMessage: S.of(context).no_mail_account_selected,
    );
  }
}
