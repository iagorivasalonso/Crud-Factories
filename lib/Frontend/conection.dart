import 'package:crud_factories/Alertdialogs/error.dart';
import 'package:crud_factories/Backend/core/controlsMessagesError/errors.dart'
    show EditResult, CreateResult, DeleteResult;
import 'package:crud_factories/Backend/Feature/Connection/Controller/ConnectionController.dart'
    show ConnectionController, ConnectResultModel, DisconnectResult;
import 'package:crud_factories/Backend/Global/controllers/Conection.dart'
    show connectionControler;
import 'package:crud_factories/Backend/Providers/App_provaider.dart';
import 'package:crud_factories/Backend/Providers/ConectionProvider.dart';
import 'package:crud_factories/Backend/Providers/EditStateProvider.dart'
    show EditStateProvider;
import 'package:crud_factories/Objects/ApiConfig.dart' show ApiConfig;
import 'package:crud_factories/Objects/Conection.dart';
import 'package:crud_factories/Widgets/headViewsAndroid.dart'
    show appBarAndroid;
import 'package:crud_factories/Widgets/layoutVariant.dart';
import 'package:crud_factories/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:crud_factories/Functions/isNotAndroid.dart';
import 'package:crud_factories/Widgets/dropDownButton.dart';
import 'package:crud_factories/Widgets/headView.dart';
import 'package:crud_factories/Widgets/materialButton.dart';
import 'package:crud_factories/Widgets/textFieldPassword.dart';
import 'package:crud_factories/Widgets/textfield.dart';
import '../Alertdialogs/confirm.dart';

class conection extends StatefulWidget {
  State<conection> createState() => _conectionState();
}

class _conectionState extends State<conection> {
  final ScrollController horizontalScroll = ScrollController();
  final ScrollController verticalScroll = ScrollController();

  late connectionControler controlerConex;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    controlerConex = connectionControler(
      namebd: TextEditingController(),
      hostbd: TextEditingController(),
      portbd: TextEditingController(),
      userbd: TextEditingController(),
      passbd: TextEditingController(),
    );
  }

  bool _loaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_loaded) return;

    final provider = context.read<ConnectionProvider>();
    final selected = provider.selected;

    if (selected != null) {
      _loaded = true;

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;

        _loadConection(selected, provider);
      });
    }
  }

  @override
  void dispose() {
    horizontalScroll.dispose();
    verticalScroll.dispose();

    controlerConex.namebd.dispose();
    controlerConex.portbd.dispose();
    controlerConex.hostbd.dispose();
    controlerConex.userbd.dispose();
    controlerConex.passbd.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ConnectionProvider>();

    final selected = provider.selected;

    final dropdownConnections = provider.connections;

    final selectedForDropdown = selected == null
        ? null
        : dropdownConnections.firstWhere(
            (c) => c.id == selected.id,
            orElse: () => selected,
          );

    String title = S.of(context).database_connection;

    return isNotMobile()
        ? Scaffold(
            body: LayoutBuilder(
              builder: (context,constraints) {

                const contentWidth = 880.0;
                const contentHeight = 485.0;

                final availableWidth = constraints.maxWidth > contentWidth
                    ? constraints.maxWidth
                    : contentWidth;

                final availableHeight = constraints.maxHeight > contentHeight
                    ? constraints.maxHeight
                    : contentHeight;

                return ScrollbarTheme(
                  data:  ScrollbarThemeData(
                     thumbColor: WidgetStatePropertyAll(
                          Colors.grey.shade500
                     ),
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
                                 height: contentHeight,
                                 child: Padding(
                                    padding: const EdgeInsets.only(left: 30.0, top: 30.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                         headView(title: title),
                                         _buildContent(
                                            dropdownConnections: dropdownConnections,
                                            selectedForDropdown: selectedForDropdown,
                                            selected: selected
                                         ),
                                      ],
                                    )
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
          )
        : Scaffold(
             appBar: appBarAndroid(context, name: title),
             body: ScrollbarTheme(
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
                                  dropdownConnections: dropdownConnections,
                                  selectedForDropdown: selectedForDropdown,
                                  selected: selected
                          ),
                     )
                 )
             ),
        );
  }

  Widget _buildContent({
      required List<Conection> dropdownConnections,
      Conection? selectedForDropdown,
      Conection? selected
      }) {

    final provider = context.read<ConnectionProvider>();
    final screenWidth = MediaQuery.of(context).size.width;

    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: isNotMobile() ? 0 : 15,
          vertical : isNotMobile() ? 0 : 10
      ),
      child: Container(
        constraints: BoxConstraints(
          minWidth: MediaQuery.of(context).size.width,
        ),
        child: Align(
          alignment: Alignment.topLeft,
          child: SizedBox(
            width: isNotMobile() ? 950 : double.infinity,
          //  height: 800,
            child: Column(
              children: [
                if(screenWidth > 178)
                layoutVariant(items: [
                  Padding(
                    padding: const EdgeInsets.only(left: 30.0, top: 30.0),
                    child: SizedBox(
                      width: isNotMobile() ? 700 : 400,
                      height:isNotMobile() ? 40 :  95,
                      child: GenericDropdown<Conection>(
                        items: dropdownConnections,
                        camp: S.of(context).select,
                        selectedItem: selectedForDropdown,
                        hint: S.of(context).new_Female,
                        itemLabel: (connection) => connection.database,
                        onChanged: (c) {
                          if (c == null) return;

                          provider.select(c);

                          _loadConection(c, provider);
                        },
                      ),
                    ),
                  ),

                  Align(
                    alignment: Alignment.topRight,
                    child: Padding(
                      padding:  EdgeInsets.only(
                          top: isNotMobile()? 30.0 : 5.0,
                          bottom: isNotMobile() ? 0 : 30.0
                      ),
                      child: materialButton(
                          nameAction: provider.editButtonLabel(context),
                          function: () {
                            final ok = provider.toggleEditMode();

                            if (!ok) {
                              String message =
                                  S.of(context).not_connected_to_any_database;
                              error(context, message);
                            }
                          }),
                    ),
                  ),
                ]),
                Padding(
                  padding: const EdgeInsets.only(top: 20.0),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: SizedBox(
                      width: isNotMobile() ? 350 : double.infinity,
                      child: defaultTextfield(
                        context: context,
                        nameCamp: S.of(context).data_base,
                        controllerCamp: controlerConex.namebd,
                        campEdit: selected == null ||
                            provider.viewMode == ConnectionViewMode.editing,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 20.0),
                  child: layoutVariant(items: [
                    Expanded(
                      child: defaultTextfield(
                        context: context,
                        nameCamp: S.of(context).host,
                        controllerCamp: controlerConex.hostbd,
                        campEdit: selected == null ||
                            provider.viewMode == ConnectionViewMode.editing,
                      ),
                    ),
                    const SizedBox(height: 20, width: 80,),
                    Expanded(
                      child: defaultTextfield(
                        context: context,
                        nameCamp: S.of(context).port,
                        controllerCamp: controlerConex.portbd,
                        campEdit: selected == null ||
                            provider.viewMode == ConnectionViewMode.editing,
                      ),
                    ),
                  ]),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 20.0),
                  child: layoutVariant(
                      items: [
                        Expanded(
                          child: defaultTextfield(
                            context: context,
                            nameCamp: S.of(context).user,
                            controllerCamp: controlerConex.userbd,
                            campEdit: selected == null ||
                                provider.viewMode == ConnectionViewMode.editing,
                          ),
                        ),
                        const SizedBox(width: 80,),
                        Expanded(
                          child: textfieldPassword(
                            nameCamp: S.of(context).password,
                            context: context,
                            controllerCamp: controlerConex.passbd,
                            campEdit: selected == null ||
                                provider.viewMode == ConnectionViewMode.editing,
                          ),
                        ),
                      ]
                  ),
                ),
                SizedBox(
                  width: double.infinity,
                  child: Row(
                    mainAxisAlignment: isNotMobile()
                        ? MainAxisAlignment.start
                        : MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                          left: isNotMobile() ? 620 : 0,
                          top: isNotMobile() ? 80 : 30,
                        ),
                        child: Row(
                          children: [
                            materialButton(
                              nameAction: provider.action1Label(context),
                              function: () => _handleAction1(context),
                            ),
                            if(screenWidth > 208)
                            Padding(
                              padding: const EdgeInsets.only(left: 18),
                              child: materialButton(
                                nameAction: provider.action2Label(context),
                                function: () => _handleAction2(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _loadConection(Conection? c, ConnectionProvider provider) {
    if (c == null) return;

    controlerConex.namebd.text = c.database;
    controlerConex.hostbd.text = c.host;
    controlerConex.portbd.text = c.port;
    controlerConex.userbd.text = c.user;
    controlerConex.passbd.text = c.password;

    final config = ApiConfig(
      host: controlerConex.hostbd.text,
      port: controlerConex.portbd.text,
      database: controlerConex.namebd.text,
      user: controlerConex.userbd.text,
      password: controlerConex.passbd.text,
    );

    provider.setConfig(config);
  }

  void _handleAction1(BuildContext context) async {
    final controller = context.read<ConnectionController>();
    final provider = context.read<ConnectionProvider>();

    if (provider.viewMode == ConnectionViewMode.editing) //edicion de conexion
    {
      final selected = provider.selected;
      if (selected == null) {
        return;
      }
      final update = Conection(
        id: selected.id,
        database: controlerConex.namebd.text,
        host: controlerConex.hostbd.text,
        port: controlerConex.portbd.text,
        user: controlerConex.userbd.text,
        password: controlerConex.passbd.text,
      );

      context.read<EditStateProvider>().clear();
      final result = await controller.update(selected, update);

      switch (result) {
        case EditResult.invalidData:
          await error(context, S.of(context).can_not_find_the_connection);
          break;

        case EditResult.success:
          await confirm(
              context, S.of(context).connection_has_been_successfully_edited);
          provider.toggleEditMode();
          break;

        case EditResult.alreadyExists:
          await error(context, S.of(context).the_connection_already_exists);
          break;

        case EditResult.notFound:
          await error(context, S.of(context).can_not_find_the_connection);
          break;

        case EditResult.error:
          await error(context, S.of(context).could_not_be_edited);
          break;
      }

      return;
    }

    if (provider.selected == null) {
      final newConnection = Conection(
        id: "-",
        database: controlerConex.namebd.text,
        host: controlerConex.hostbd.text,
        port: controlerConex.portbd.text,
        user: controlerConex.userbd.text,
        password: controlerConex.passbd.text,
      );

      context.read<EditStateProvider>().clear();
      final result = await controller.create(newConnection);

      switch (result) {
        case CreateResult.invalidData:
          await error(context, S.of(context).can_not_find_the_connection);
          break;

        case CreateResult.alreadyExists:
          await error(context, S.of(context).the_connection_already_exists);
          break;

        case CreateResult.success:
          await confirm(
              context, S.of(context).connection_has_been_successfully_created);
          break;
      }

      return;
    }

    if (!provider.isConnected) {
      DataSourceMode modeCurrent =
          context.read<AppProvider>().mode == DataSourceMode.csv
              ? DataSourceMode.sql
              : DataSourceMode.api;

      final file = context.read<AppProvider>().files;

      bool isApi = modeCurrent == DataSourceMode.api;
      print(isApi);
      final result = await controller.connectSQL(context, file?.server, isApi);

      if (result.success) {
        final selected = provider.selected;

        if (selected == null) return;

        final message = "${S.of(context).is_connected_to} ${selected.database}";

        await confirm(context, message);
      } else {
        await error(
          context,
          result.errorMessage ?? "Error desconocido",
        );
      }
    } else {
      var message = await controller.disconnect();

      switch (message) {
        case DisconnectResult.success:
          await context.read<AppProvider>().switchSource(
                context,
                DataSourceMode.csv,
              );

          await confirm(context, S.of(context).properly_disconnected);
          break;
        case DisconnectResult.noConnection:
          await error(
              context, S.of(context).You_must_have_a_selected_connection);
          break;
        case DisconnectResult.error:
          await error(context, S.of(context).cannot_disconnect);
          break;
      }
    }
  }

  void _handleAction2(BuildContext context) async {
    final controller = context.read<ConnectionController>();
    final provider = context.read<ConnectionProvider>();

    if (provider.viewMode == ConnectionViewMode.editing) {
      provider.toggleEditMode();
      context.read<EditStateProvider>().clear();

      _loadConection(provider.selected, provider);

      return;
    }

    final selected = provider.selected;

    if (selected != null) {
      context.read<EditStateProvider>().clear();
      final delete = await controller.delete(selected);

      switch (delete) {
        case DeleteResult.notFound:
          error(context, S.of(context).no_connection_found);
          break;
        case DeleteResult.error:
          error(context, S.of(context).could_not_be_deleted);
          break;

        case DeleteResult.hasDependencies:
          // TODO: Handle this case.
          throw UnimplementedError();
        case DeleteResult.success:
          controlerConex.namebd.clear();
          controlerConex.hostbd.clear();
          controlerConex.portbd.clear();
          controlerConex.userbd.clear();
          controlerConex.passbd.clear();

          await confirm(
              context, S.of(context).connection_has_been_successfully_deleted);
          break;
      }
    }
  }
}
