// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a es locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'es';

  static String m0(username, mail) =>
      "El usuario ${username} ha solicitado permisos de administrador.\n\nUsuario: ${username}\nCorreo: ${mail}";

  static String m1(username, token) =>
      "El usuario ${username} ha solicitado recuperar su contraseña.\n\nCódigo de recuperación: ${token}\n\nEste código caduca en 10 minutos.";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "Application_exit": MessageLookupByLibrary.simpleMessage(
      "Salida de la aplicación",
    ),
    "Cannot_Load_Companies_because_it_does_not_have_sectors":
        MessageLookupByLibrary.simpleMessage(
          "No se pueden cargar las empresas porque no hay sectores",
        ),
    "DB_connection": MessageLookupByLibrary.simpleMessage("Conexión a BD"),
    "Import_data_in_CSV_format": MessageLookupByLibrary.simpleMessage(
      "Importar datos en formato CSV",
    ),
    "The_connection_is_not_selected": MessageLookupByLibrary.simpleMessage(
      "La conexión no está seleccionada",
    ),
    "The_recipient_is_not_a_valid_mail": MessageLookupByLibrary.simpleMessage(
      "El destinatario no es un correo electrónico válido",
    ),
    "The_sector_does_not_exist": MessageLookupByLibrary.simpleMessage(
      "El sector no existe",
    ),
    "There_is_no_connection_to_the_server":
        MessageLookupByLibrary.simpleMessage("No hay conexión con el servidor"),
    "They_were_imported": MessageLookupByLibrary.simpleMessage("Se importaron"),
    "They_will_be_saved_in_a_temporary_file":
        MessageLookupByLibrary.simpleMessage(
          "Se guardarán en un archivo temporal",
        ),
    "Without_company": MessageLookupByLibrary.simpleMessage("Sin empresa"),
    "You_can_only_delete_the_lines_that_were_returned_Do_you_want_to_delete":
        MessageLookupByLibrary.simpleMessage(
          "Solo puedes eliminar las líneas que fueron devueltas. ¿Desea eliminar?",
        ),
    "You_cannot_do_this_while_connected": MessageLookupByLibrary.simpleMessage(
      "No puedes realizar esta acción mientras estás conectado",
    ),
    "You_cannot_leave_the_field_empty_you_want_to_continue":
        MessageLookupByLibrary.simpleMessage(
          "No puede dejar el campo vacío. ¿Desea continuar?",
        ),
    "You_must_have_a_selected_connection": MessageLookupByLibrary.simpleMessage(
      "Debe de tener una conexión seleccionada",
    ),
    "You_must_select_a_connection": MessageLookupByLibrary.simpleMessage(
      "Debes seleccionar una conexion",
    ),
    "You_must_select_a_correct_list": MessageLookupByLibrary.simpleMessage(
      "Debes seleccionar una lista correcta",
    ),
    "a_recipient": MessageLookupByLibrary.simpleMessage("Un destinatario"),
    "account_activated": MessageLookupByLibrary.simpleMessage(
      "Su cuenta ha sido activada",
    ),
    "account_current_status": MessageLookupByLibrary.simpleMessage(
      "Estado actual de la cuenta",
    ),
    "account_deactivated": MessageLookupByLibrary.simpleMessage(
      "Su cuenta ha sido desactivada",
    ),
    "account_delete_error": MessageLookupByLibrary.simpleMessage(
      "No se pudo eliminar la cuenta.",
    ),
    "account_not_configured_on_the_server":
        MessageLookupByLibrary.simpleMessage(
          "Cuenta no configurada en el servidor",
        ),
    "acept": MessageLookupByLibrary.simpleMessage("Aceptar"),
    "actions": MessageLookupByLibrary.simpleMessage("Acciones"),
    "active": MessageLookupByLibrary.simpleMessage("Activos"),
    "active_user": MessageLookupByLibrary.simpleMessage("usuario activo"),
    "address": MessageLookupByLibrary.simpleMessage("Dirección"),
    "admin_request_approved": MessageLookupByLibrary.simpleMessage(
      "Se ha aprobado su solicitud para obtener permisos de administrador",
    ),
    "admin_request_message": m0,
    "admin_request_response": MessageLookupByLibrary.simpleMessage(
      "Respuesta a su solicitud de administrador",
    ),
    "admin_request_subject": MessageLookupByLibrary.simpleMessage(
      "Solicitud de administrador",
    ),
    "administration": MessageLookupByLibrary.simpleMessage("Administración"),
    "administrator": MessageLookupByLibrary.simpleMessage("administrador"),
    "affair": MessageLookupByLibrary.simpleMessage("Asunto"),
    "all_changes_will_be_lost_do_you_want_to_continue":
        MessageLookupByLibrary.simpleMessage(
          "Todos los cambios se perderán. ¿Desea continuar?",
        ),
    "all_female": MessageLookupByLibrary.simpleMessage("Todas"),
    "all_male": MessageLookupByLibrary.simpleMessage("Todos"),
    "all_sectors": MessageLookupByLibrary.simpleMessage("Todos los sectores"),
    "all_the_sector_will_be_showcased": MessageLookupByLibrary.simpleMessage(
      "En el sector, se mostrarán todas las",
    ),
    "appTitle": MessageLookupByLibrary.simpleMessage("Mi aplicación"),
    "april": MessageLookupByLibrary.simpleMessage("Abril"),
    "attach": MessageLookupByLibrary.simpleMessage("Adjuntar"),
    "august": MessageLookupByLibrary.simpleMessage("Agosto"),
    "back": MessageLookupByLibrary.simpleMessage("Volver"),
    "back_to_login": MessageLookupByLibrary.simpleMessage(
      "Volver al inicio de sesión",
    ),
    "because_it_does_not_have": MessageLookupByLibrary.simpleMessage(
      "Porque no tiene",
    ),
    "can_not_find_the_connection": MessageLookupByLibrary.simpleMessage(
      "no encuentra la conexión",
    ),
    "can_not_go_blank_fields": MessageLookupByLibrary.simpleMessage(
      "No pueden quedar campos en blanco",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Cancelar"),
    "cannot_disconnect": MessageLookupByLibrary.simpleMessage(
      "No se puede desconectar",
    ),
    "cannot_go_empty": MessageLookupByLibrary.simpleMessage(
      "no puede quedar vacío",
    ),
    "cannot_load": MessageLookupByLibrary.simpleMessage("No se puede cargar"),
    "careful": MessageLookupByLibrary.simpleMessage("Cuidado"),
    "category_error": MessageLookupByLibrary.simpleMessage(
      "Error de categoría",
    ),
    "change_password": MessageLookupByLibrary.simpleMessage(
      "cambiar contraseña",
    ),
    "city": MessageLookupByLibrary.simpleMessage("Ciudad"),
    "clear": MessageLookupByLibrary.simpleMessage("Limpiar"),
    "close": MessageLookupByLibrary.simpleMessage("Cerrar"),
    "companies": MessageLookupByLibrary.simpleMessage("Empresas"),
    "companies_in_database": MessageLookupByLibrary.simpleMessage(
      "Empresas en su base de datos",
    ),
    "companies_of": MessageLookupByLibrary.simpleMessage("Empresas de"),
    "company": MessageLookupByLibrary.simpleMessage("Empresa"),
    "company_contacts": MessageLookupByLibrary.simpleMessage(
      "Contactos de la empresa",
    ),
    "complete_both_passwords": MessageLookupByLibrary.simpleMessage(
      "Completa ambas contraseñas",
    ),
    "confirm": MessageLookupByLibrary.simpleMessage("Confirmar"),
    "confirm_delete_sector": MessageLookupByLibrary.simpleMessage(
      "¿Seguro que quieres eliminar este sector?",
    ),
    "confirm_exit_application": MessageLookupByLibrary.simpleMessage(
      "¿Desea salir de la aplicación?",
    ),
    "connect": MessageLookupByLibrary.simpleMessage("Conectar"),
    "connection": MessageLookupByLibrary.simpleMessage("Conexión"),
    "connection_cannot_be_established": MessageLookupByLibrary.simpleMessage(
      "No se puede establecer la conexión",
    ),
    "connection_has_been_successfully_created":
        MessageLookupByLibrary.simpleMessage(
          "La conexión se ha creado correctamente",
        ),
    "connection_has_been_successfully_deleted":
        MessageLookupByLibrary.simpleMessage(
          "La conexión se ha eliminado correctamente",
        ),
    "connection_has_been_successfully_edited":
        MessageLookupByLibrary.simpleMessage(
          "La conexión se ha editado correctamente",
        ),
    "connection_test": MessageLookupByLibrary.simpleMessage(
      "Prueba de conexión",
    ),
    "connections": MessageLookupByLibrary.simpleMessage("Conexiones"),
    "contact": MessageLookupByLibrary.simpleMessage("Contacto"),
    "correctly": MessageLookupByLibrary.simpleMessage("correctamente"),
    "could_not_be_deleted": MessageLookupByLibrary.simpleMessage(
      "No se pudo eliminar",
    ),
    "could_not_be_edited": MessageLookupByLibrary.simpleMessage(
      "No se pudo editar",
    ),
    "could_not_connect_with_the_server": MessageLookupByLibrary.simpleMessage(
      "No se pudo conectar con el servidor",
    ),
    "could_not_create_database": MessageLookupByLibrary.simpleMessage(
      "No se pudo crear la base de datos",
    ),
    "could_not_delete_database": MessageLookupByLibrary.simpleMessage(
      "No se pudo eliminar la base de datos",
    ),
    "create": MessageLookupByLibrary.simpleMessage("Crear"),
    "create_all": MessageLookupByLibrary.simpleMessage("Crear todas"),
    "create_first_sector": MessageLookupByLibrary.simpleMessage(
      "Crea el primer sector para comenzar",
    ),
    "create_one": MessageLookupByLibrary.simpleMessage("Crear una"),
    "create_sector": MessageLookupByLibrary.simpleMessage("Crear sector"),
    "created": MessageLookupByLibrary.simpleMessage("Creado"),
    "creation_of_the_sector": MessageLookupByLibrary.simpleMessage(
      "Creación del sector",
    ),
    "csv": MessageLookupByLibrary.simpleMessage("CSV"),
    "data": MessageLookupByLibrary.simpleMessage("Datos"),
    "data_base": MessageLookupByLibrary.simpleMessage("Base de datos"),
    "data_not_found": MessageLookupByLibrary.simpleMessage(
      "Datos no encontrados",
    ),
    "database_connection": MessageLookupByLibrary.simpleMessage(
      "Conexión a base de datos",
    ),
    "database_tables_could_not_be_created":
        MessageLookupByLibrary.simpleMessage(
          "No se pudieron crear las tablas de la base de datos",
        ),
    "date": MessageLookupByLibrary.simpleMessage("Fecha"),
    "de": MessageLookupByLibrary.simpleMessage("De"),
    "december": MessageLookupByLibrary.simpleMessage("Diciembre"),
    "delete": MessageLookupByLibrary.simpleMessage("Eliminar"),
    "delete_account": MessageLookupByLibrary.simpleMessage("Eliminar cuenta"),
    "delete_account_confirm": MessageLookupByLibrary.simpleMessage(
      "¿Está seguro que desea eliminar su cuenta?",
    ),
    "digits": MessageLookupByLibrary.simpleMessage("Digítos"),
    "discharge_date": MessageLookupByLibrary.simpleMessage("Fecha de alta"),
    "disconnect": MessageLookupByLibrary.simpleMessage("Desconectar"),
    "do_you_really_want_to_delete": MessageLookupByLibrary.simpleMessage(
      "¿Realmente desea eliminar",
    ),
    "do_you_want_to_save_the_account": MessageLookupByLibrary.simpleMessage(
      "¿Desea guardar la cuenta?",
    ),
    "does_not_belong_to_our_database": MessageLookupByLibrary.simpleMessage(
      "No pertenece a nuestra base de datos",
    ),
    "does_not_belong_to_the_company": MessageLookupByLibrary.simpleMessage(
      "No pertenece a la empresa",
    ),
    "does_not_belong_to_the_sector": MessageLookupByLibrary.simpleMessage(
      "No pertenece al sector",
    ),
    "download": MessageLookupByLibrary.simpleMessage("Descargar"),
    "edit": MessageLookupByLibrary.simpleMessage("Editar"),
    "edit_shipment": MessageLookupByLibrary.simpleMessage("Editar envío"),
    "edit_user": MessageLookupByLibrary.simpleMessage("editar usuario"),
    "edition_of_the_sector": MessageLookupByLibrary.simpleMessage(
      "Edición del sector",
    ),
    "el_shipment_has": MessageLookupByLibrary.simpleMessage("El envío tiene"),
    "employees": MessageLookupByLibrary.simpleMessage("Empleados"),
    "error": MessageLookupByLibrary.simpleMessage("Error"),
    "error_creating_file": MessageLookupByLibrary.simpleMessage(
      "Error al crear el archivo",
    ),
    "error_importing": MessageLookupByLibrary.simpleMessage(
      "Error al importar",
    ),
    "error_loading_route": MessageLookupByLibrary.simpleMessage(
      "error carga ruta",
    ),
    "error_modifying_the_database_name": MessageLookupByLibrary.simpleMessage(
      "Error al modificar el nombre de la base de datos",
    ),
    "error_updating_user": MessageLookupByLibrary.simpleMessage(
      "error al actualizar el usuario",
    ),
    "examine": MessageLookupByLibrary.simpleMessage("Examinar"),
    "export_success": MessageLookupByLibrary.simpleMessage(
      "Datos exportados correctamente",
    ),
    "factory_already_exists": MessageLookupByLibrary.simpleMessage(
      "La empresa ya existe en la base de datos",
    ),
    "factory_created_successfully": MessageLookupByLibrary.simpleMessage(
      "La empresa se ha creado correctamente",
    ),
    "factory_not_found": MessageLookupByLibrary.simpleMessage(
      "Empresa no encontrada",
    ),
    "factory_save_error": MessageLookupByLibrary.simpleMessage(
      "No se pudo guardar la empresa",
    ),
    "factory_updated_successfully": MessageLookupByLibrary.simpleMessage(
      "La empresa se ha actualizado correctamente",
    ),
    "february": MessageLookupByLibrary.simpleMessage("Febrero"),
    "file": MessageLookupByLibrary.simpleMessage("Archivo"),
    "file_already_exists": MessageLookupByLibrary.simpleMessage(
      "El archivo ya existe",
    ),
    "file_format_error": MessageLookupByLibrary.simpleMessage(
      "Error en el formato del archivo",
    ),
    "file_not_found": MessageLookupByLibrary.simpleMessage(
      "No se encontró el archivo",
    ),
    "filter": MessageLookupByLibrary.simpleMessage("Filtrar"),
    "filter_by": MessageLookupByLibrary.simpleMessage("Filtrar por"),
    "font_type": MessageLookupByLibrary.simpleMessage("Tipo de fuente"),
    "forgot_password": MessageLookupByLibrary.simpleMessage(
      "Has olvidado la contraseña",
    ),
    "go_out": MessageLookupByLibrary.simpleMessage("Salir"),
    "has": MessageLookupByLibrary.simpleMessage("Tiene"),
    "has_been_deleted_successfully": MessageLookupByLibrary.simpleMessage(
      "Se ha eliminado correctamente",
    ),
    "has_been_removed": MessageLookupByLibrary.simpleMessage("Se ha eliminado"),
    "has_been_sent": MessageLookupByLibrary.simpleMessage("Se ha enviado"),
    "has_closed_the_connection": MessageLookupByLibrary.simpleMessage(
      "Ha cerrado la conexión",
    ),
    "has_no_line_to_modify": MessageLookupByLibrary.simpleMessage(
      "No tienes ninguna línea para modificar",
    ),
    "has_no_server_connected": MessageLookupByLibrary.simpleMessage(
      "No tienes ningún servidor conectado",
    ),
    "have_been_removed": MessageLookupByLibrary.simpleMessage(
      "Se han eliminado",
    ),
    "have_been_sent": MessageLookupByLibrary.simpleMessage("Se han enviado"),
    "he": MessageLookupByLibrary.simpleMessage("el"),
    "he_responded": MessageLookupByLibrary.simpleMessage("Respondió"),
    "host": MessageLookupByLibrary.simpleMessage("Host"),
    "if_you_have_no_registered_addresss_do_you_wish_to_continue":
        MessageLookupByLibrary.simpleMessage(
          "No tiene correos registrados ¿desea continuar?",
        ),
    "import": MessageLookupByLibrary.simpleMessage("Importar"),
    "import_data": MessageLookupByLibrary.simpleMessage("Importar datos"),
    "in_progress": MessageLookupByLibrary.simpleMessage("En curso"),
    "in_that_department": MessageLookupByLibrary.simpleMessage(
      "en ese departamento",
    ),
    "in_the_database_what_do_you_want_to_do":
        MessageLookupByLibrary.simpleMessage(
          "En la base de datos. ¿Qué desea hacer?",
        ),
    "in_the_department": MessageLookupByLibrary.simpleMessage(
      "en  el departamento",
    ),
    "inactive": MessageLookupByLibrary.simpleMessage("Inactivos"),
    "invalid_connection": MessageLookupByLibrary.simpleMessage(
      "Conexión no válida",
    ),
    "invalid_data": MessageLookupByLibrary.simpleMessage("Datos no válidos"),
    "invalid_file": MessageLookupByLibrary.simpleMessage("Archivo no válido"),
    "invalid_recovery_code": MessageLookupByLibrary.simpleMessage(
      "El código de recuperación no es válido",
    ),
    "is_connected_to": MessageLookupByLibrary.simpleMessage(
      "Está conectado a ",
    ),
    "is_empty_do_you_want_to_continue": MessageLookupByLibrary.simpleMessage(
      "está vacío. ¿Desea continuar?",
    ),
    "is_required": MessageLookupByLibrary.simpleMessage("Es obligatorio"),
    "it_cannot_eliminate_the_sector_with_companies":
        MessageLookupByLibrary.simpleMessage(
          "no puede eliminar el sector con empresas",
        ),
    "it_does_not_have_companies_in_this_sector":
        MessageLookupByLibrary.simpleMessage(
          "no tiene empresas en este sector",
        ),
    "it_empty": MessageLookupByLibrary.simpleMessage("esta vacio"),
    "it_has_been": MessageLookupByLibrary.simpleMessage("Ha sido"),
    "it_must_be_numerical": MessageLookupByLibrary.simpleMessage(
      "Debe de ser numérico",
    ),
    "it_was_imported": MessageLookupByLibrary.simpleMessage("Se importó"),
    "january": MessageLookupByLibrary.simpleMessage("Enero"),
    "july": MessageLookupByLibrary.simpleMessage("Julio"),
    "june": MessageLookupByLibrary.simpleMessage("Junio"),
    "line": MessageLookupByLibrary.simpleMessage("Línea"),
    "line_correctly": MessageLookupByLibrary.simpleMessage(
      "Línea correctamente",
    ),
    "lines": MessageLookupByLibrary.simpleMessage("Líneas"),
    "lines_correctly": MessageLookupByLibrary.simpleMessage(
      "Líneas correctamente",
    ),
    "list_of": MessageLookupByLibrary.simpleMessage("Lista de"),
    "list_of_address": MessageLookupByLibrary.simpleMessage("Lista de emails"),
    "list_of_companies": MessageLookupByLibrary.simpleMessage(
      "Lista de empresas",
    ),
    "list_of_sends": MessageLookupByLibrary.simpleMessage("Lista de Envíos"),
    "lists": MessageLookupByLibrary.simpleMessage("Listas"),
    "load_data": MessageLookupByLibrary.simpleMessage("Cargar datos"),
    "login": MessageLookupByLibrary.simpleMessage("Iniciar sesión"),
    "logout": MessageLookupByLibrary.simpleMessage("Cerrar sesión"),
    "logout_confirm": MessageLookupByLibrary.simpleMessage(
      "¿Está seguro que desea cerrar sesión?",
    ),
    "mail": MessageLookupByLibrary.simpleMessage("Email"),
    "mail_already_exists": MessageLookupByLibrary.simpleMessage(
      "Esta cuenta de correo ya existe.",
    ),
    "mail_created_successfully": MessageLookupByLibrary.simpleMessage(
      "La cuenta de correo se ha creado correctamente.",
    ),
    "mail_not_found": MessageLookupByLibrary.simpleMessage(
      "No se ha encontrado la cuenta de correo.",
    ),
    "mail_required": MessageLookupByLibrary.simpleMessage(
      "El email es obligatorio",
    ),
    "mail_saved_successfully": MessageLookupByLibrary.simpleMessage(
      "La cuenta de correo se ha guardado correctamente.",
    ),
    "mail_updated_successfully": MessageLookupByLibrary.simpleMessage(
      "La cuenta de correo se ha actualizado correctamente.",
    ),
    "mails": MessageLookupByLibrary.simpleMessage("Emails"),
    "march": MessageLookupByLibrary.simpleMessage("Marzo"),
    "may": MessageLookupByLibrary.simpleMessage("Mayo"),
    "message": MessageLookupByLibrary.simpleMessage("Mensaje"),
    "modification_of_the_sector": MessageLookupByLibrary.simpleMessage(
      "Modificación del sector",
    ),
    "modified_female": MessageLookupByLibrary.simpleMessage("Modificada"),
    "multiple_recipients": MessageLookupByLibrary.simpleMessage(
      "Varios destinatarios",
    ),
    "must_be": MessageLookupByLibrary.simpleMessage("Debe ser"),
    "must_have": MessageLookupByLibrary.simpleMessage("Debe de tener"),
    "my_account": MessageLookupByLibrary.simpleMessage("Mi cuenta"),
    "name": MessageLookupByLibrary.simpleMessage("Nombre"),
    "name_required": MessageLookupByLibrary.simpleMessage(
      "El nombre es requerido",
    ),
    "name_sector": MessageLookupByLibrary.simpleMessage("Nombre del sector"),
    "new_Female": MessageLookupByLibrary.simpleMessage("Nueva"),
    "new_mail": MessageLookupByLibrary.simpleMessage("Nuevo email"),
    "new_male": MessageLookupByLibrary.simpleMessage("Nuevo"),
    "new_shipment": MessageLookupByLibrary.simpleMessage("Nuevo envío"),
    "new_smtp_configuration": MessageLookupByLibrary.simpleMessage(
      "Nueva configuración SMTP",
    ),
    "new_user": MessageLookupByLibrary.simpleMessage("Nuevo usuario"),
    "no": MessageLookupByLibrary.simpleMessage("No"),
    "no_admin_with_mail": MessageLookupByLibrary.simpleMessage(
      "No hay administradores activos con correo disponible",
    ),
    "no_connection_found": MessageLookupByLibrary.simpleMessage(
      "No se encontró la conexión",
    ),
    "no_data_available": MessageLookupByLibrary.simpleMessage(
      "No hay datos disponibles. ¿Qué desea hacer?",
    ),
    "no_data_to_export": MessageLookupByLibrary.simpleMessage(
      "No hay datos para exportar",
    ),
    "no_file_exists": MessageLookupByLibrary.simpleMessage(
      "No existe el archivo de",
    ),
    "no_has": MessageLookupByLibrary.simpleMessage("No tiene"),
    "no_mail_account_selected": MessageLookupByLibrary.simpleMessage(
      "No hay ninguna cuenta de correo seleccionada.",
    ),
    "no_new_data_to_import": MessageLookupByLibrary.simpleMessage(
      "No tiene datos a importar",
    ),
    "no_routes": MessageLookupByLibrary.simpleMessage(
      "No hay rutas disponibles",
    ),
    "no_sectors": MessageLookupByLibrary.simpleMessage("No hay sectores"),
    "not_a_valid_mail": MessageLookupByLibrary.simpleMessage(
      "No es un correo electrónico válido",
    ),
    "not_a_valid_webpage": MessageLookupByLibrary.simpleMessage(
      "No es una página web válida",
    ),
    "not_authorized": MessageLookupByLibrary.simpleMessage("no autorizado"),
    "not_connected_to_any_database": MessageLookupByLibrary.simpleMessage(
      "No estás conectado a ninguna base de datos",
    ),
    "not_valid": MessageLookupByLibrary.simpleMessage("No válido"),
    "november": MessageLookupByLibrary.simpleMessage("Noviembre"),
    "number": MessageLookupByLibrary.simpleMessage("Número"),
    "observations": MessageLookupByLibrary.simpleMessage("Observaciones"),
    "october": MessageLookupByLibrary.simpleMessage("Octubre"),
    "ofThe": MessageLookupByLibrary.simpleMessage("Del"),
    "other": MessageLookupByLibrary.simpleMessage("Otro"),
    "other_fields_will_be_autofilled_do_you_want_to_continue":
        MessageLookupByLibrary.simpleMessage(
          "Los demás campos se autocompletarán por defecto. ¿Desea continuar?",
        ),
    "para": MessageLookupByLibrary.simpleMessage("Para"),
    "password": MessageLookupByLibrary.simpleMessage("Contraseña"),
    "password_recovery_request_message": m1,
    "password_recovery_request_sent": MessageLookupByLibrary.simpleMessage(
      "Solicitud de recuperación de contraseña enviada correctamente",
    ),
    "password_required": MessageLookupByLibrary.simpleMessage(
      "La contraseña es obligatoria",
    ),
    "password_reset_success": MessageLookupByLibrary.simpleMessage(
      "Contraseña restablecida correctamente",
    ),
    "passwords_do_not_match": MessageLookupByLibrary.simpleMessage(
      "Las contraseñas no coinciden",
    ),
    "pending": MessageLookupByLibrary.simpleMessage("Pendiente"),
    "phone": MessageLookupByLibrary.simpleMessage("Teléfono"),
    "phone_1": MessageLookupByLibrary.simpleMessage("Teléfono 1"),
    "phone_2": MessageLookupByLibrary.simpleMessage("Teléfono 2"),
    "port": MessageLookupByLibrary.simpleMessage("Puerto"),
    "postal_code": MessageLookupByLibrary.simpleMessage("Código postal"),
    "prepared": MessageLookupByLibrary.simpleMessage("Preparado"),
    "properly_disconnected": MessageLookupByLibrary.simpleMessage(
      "Desconectado correctamente",
    ),
    "province": MessageLookupByLibrary.simpleMessage("Provincia"),
    "reboot": MessageLookupByLibrary.simpleMessage("Reiniciar"),
    "recipient_required": MessageLookupByLibrary.simpleMessage(
      "Destinatario requerido",
    ),
    "recovery_code": MessageLookupByLibrary.simpleMessage(
      "Código de recuperación",
    ),
    "request": MessageLookupByLibrary.simpleMessage("Solicitar"),
    "requestAdminConfirm": MessageLookupByLibrary.simpleMessage(
      "Para obtener permisos de administrador es necesario solicitar autorización. ¿Desea enviar la solicitud?",
    ),
    "requestAdminSent": MessageLookupByLibrary.simpleMessage(
      "Solicitud de permisos enviada correctamente.",
    ),
    "reset": MessageLookupByLibrary.simpleMessage("Restablecer"),
    "reset_password": MessageLookupByLibrary.simpleMessage(
      "Restablecer contraseña",
    ),
    "returned": MessageLookupByLibrary.simpleMessage("Devuelto"),
    "role": MessageLookupByLibrary.simpleMessage("Rol"),
    "route": MessageLookupByLibrary.simpleMessage("Ruta"),
    "route_file_cannot_be_read": MessageLookupByLibrary.simpleMessage(
      "No se puede leer el archivo de rutas",
    ),
    "route_selector": MessageLookupByLibrary.simpleMessage("Selector de rutas"),
    "routes": MessageLookupByLibrary.simpleMessage("Rutas"),
    "routes_imported_successfully": MessageLookupByLibrary.simpleMessage(
      "Rutas importadas correctamente",
    ),
    "save": MessageLookupByLibrary.simpleMessage("Guardar"),
    "save_sector": MessageLookupByLibrary.simpleMessage("Guardar sector"),
    "saved": MessageLookupByLibrary.simpleMessage("Guardado"),
    "saved_female": MessageLookupByLibrary.simpleMessage("Guardada"),
    "search": MessageLookupByLibrary.simpleMessage("Buscar..."),
    "sector": MessageLookupByLibrary.simpleMessage("Sector"),
    "sector_already_exists": MessageLookupByLibrary.simpleMessage(
      "ya existe el sector",
    ),
    "sector_created_successfully": MessageLookupByLibrary.simpleMessage(
      "sector creado correctamente",
    ),
    "sector_delete_correctly": MessageLookupByLibrary.simpleMessage(
      "Sector eliminado correctamente",
    ),
    "sector_delete_error": MessageLookupByLibrary.simpleMessage(
      "error al eliminar el sector",
    ),
    "sector_edited_correctly": MessageLookupByLibrary.simpleMessage(
      "sector editado correctamente",
    ),
    "sector_management": MessageLookupByLibrary.simpleMessage(
      "Gestión de sectores",
    ),
    "sector_not_found": MessageLookupByLibrary.simpleMessage(
      "Sector no encontrado",
    ),
    "sector_of": MessageLookupByLibrary.simpleMessage("Sector de"),
    "sector_required": MessageLookupByLibrary.simpleMessage(
      "El sector es requerido",
    ),
    "sectors": MessageLookupByLibrary.simpleMessage("Sectores"),
    "secure_connection": MessageLookupByLibrary.simpleMessage(
      "Conexión segura (SSL/TLS)",
    ),
    "select": MessageLookupByLibrary.simpleMessage("Seleccionar"),
    "select_all": MessageLookupByLibrary.simpleMessage("Seleccionar todos"),
    "select_at_least_one_recipient": MessageLookupByLibrary.simpleMessage(
      "Debes seleccionar al menos un destinatario",
    ),
    "select_file": MessageLookupByLibrary.simpleMessage("Seleccionar archivo"),
    "select_file_first": MessageLookupByLibrary.simpleMessage(
      "Selecciona un archivo primero",
    ),
    "select_how_continue": MessageLookupByLibrary.simpleMessage(
      "Selecciona cómo continuar",
    ),
    "select_route": MessageLookupByLibrary.simpleMessage("Seleccionar ruta"),
    "select_shipment": MessageLookupByLibrary.simpleMessage(
      "Seleccionar envío",
    ),
    "send": MessageLookupByLibrary.simpleMessage("Enviar"),
    "send_a": MessageLookupByLibrary.simpleMessage("Enviar a"),
    "send_duplicate": MessageLookupByLibrary.simpleMessage(
      "Ya existe un envío",
    ),
    "send_error": MessageLookupByLibrary.simpleMessage("Error inesperado"),
    "send_invalid_data": MessageLookupByLibrary.simpleMessage(
      "Datos inválidos",
    ),
    "sender": MessageLookupByLibrary.simpleMessage("Remitente"),
    "sending_mails": MessageLookupByLibrary.simpleMessage("Envío de emails"),
    "sends": MessageLookupByLibrary.simpleMessage("Envíos"),
    "sent": MessageLookupByLibrary.simpleMessage("Enviado"),
    "september": MessageLookupByLibrary.simpleMessage("Septiembre"),
    "server": MessageLookupByLibrary.simpleMessage("Servidor"),
    "shipment": MessageLookupByLibrary.simpleMessage("Envío"),
    "shipments": MessageLookupByLibrary.simpleMessage("Envíos"),
    "show_password": MessageLookupByLibrary.simpleMessage("Mostrar contraseña"),
    "smtp_host": MessageLookupByLibrary.simpleMessage("Host SMTP"),
    "source": MessageLookupByLibrary.simpleMessage("Fuente"),
    "sql": MessageLookupByLibrary.simpleMessage("SQL"),
    "sqlConnectionAlreadyExists": MessageLookupByLibrary.simpleMessage(
      "La conexión ya existe",
    ),
    "sql_error": MessageLookupByLibrary.simpleMessage("Error SQL"),
    "state": MessageLookupByLibrary.simpleMessage("Estado"),
    "street": MessageLookupByLibrary.simpleMessage("Calle"),
    "that_company_does_not_belong_to_our_database":
        MessageLookupByLibrary.simpleMessage(
          "Esa empresa no pertenece a nuestra base de datos",
        ),
    "that_sector_already_exists": MessageLookupByLibrary.simpleMessage(
      "Ese sector ya existe",
    ),
    "the": MessageLookupByLibrary.simpleMessage("la"),
    "theFemale": MessageLookupByLibrary.simpleMessage("La"),
    "theMale": MessageLookupByLibrary.simpleMessage("El"),
    "the_company": MessageLookupByLibrary.simpleMessage("La empresa"),
    "the_connection_already_exists": MessageLookupByLibrary.simpleMessage(
      "La conexión ya existe",
    ),
    "the_connection_has_changed_do_you_want_to_save_it":
        MessageLookupByLibrary.simpleMessage(
          "La conexión ha cambiado. ¿Desea guardarla?",
        ),
    "the_connection_test_was_sent_successfully":
        MessageLookupByLibrary.simpleMessage(
          "La prueba de conexión se envió correctamente",
        ),
    "the_employee": MessageLookupByLibrary.simpleMessage("El empleado"),
    "the_employee_has_been_correctly_removed":
        MessageLookupByLibrary.simpleMessage(
          "El empleado se ha eliminado correctamente",
        ),
    "the_field": MessageLookupByLibrary.simpleMessage("El campo"),
    "the_field_cannot_be_blank": MessageLookupByLibrary.simpleMessage(
      "El campo no puede estar en blanco",
    ),
    "the_file_of": MessageLookupByLibrary.simpleMessage("El fichero de"),
    "the_file_path_could_not_be_resolved": MessageLookupByLibrary.simpleMessage(
      "No se pudo resolver la ruta del archivo",
    ),
    "the_format_of_the": MessageLookupByLibrary.simpleMessage("El formato de"),
    "the_line": MessageLookupByLibrary.simpleMessage("La línea"),
    "the_port_is_not_correct": MessageLookupByLibrary.simpleMessage(
      "El puerto no es correcto",
    ),
    "the_sector_has_been_created_successfully":
        MessageLookupByLibrary.simpleMessage(
          "El sector se ha creado correctamente",
        ),
    "the_sector_has_been_successfully_removed":
        MessageLookupByLibrary.simpleMessage(
          "El sector se ha eliminado correctamente",
        ),
    "the_shipment_contains": MessageLookupByLibrary.simpleMessage(
      "El envío contiene",
    ),
    "the_shipment_could_not_be_completed": MessageLookupByLibrary.simpleMessage(
      "No se pudo realizar el envío",
    ),
    "the_user_or_password_are_incorrect": MessageLookupByLibrary.simpleMessage(
      "El usuario o la contraseña son incorrectos",
    ),
    "there_is_no": MessageLookupByLibrary.simpleMessage("No hay"),
    "there_is_no_companies_to_import": MessageLookupByLibrary.simpleMessage(
      "No hay empresas para importar",
    ),
    "there_is_no_database_with_that_name": MessageLookupByLibrary.simpleMessage(
      "No existe una base de datos con ese nombre",
    ),
    "there_is_no_mails_para_send": MessageLookupByLibrary.simpleMessage(
      "No hay correos electrónicos para enviar",
    ),
    "there_is_no_shipping_selected": MessageLookupByLibrary.simpleMessage(
      "No hay ningún envío seleccionado",
    ),
    "these_companies_were_made": MessageLookupByLibrary.simpleMessage(
      "A esta empresa se le realizaron",
    ),
    "this_company_was_made": MessageLookupByLibrary.simpleMessage(
      "A esta empresa se le realizó",
    ),
    "this_day_they_were_made": MessageLookupByLibrary.simpleMessage(
      "Este día se realizaron",
    ),
    "this_day_was_made": MessageLookupByLibrary.simpleMessage(
      "Este día se realizó",
    ),
    "this_field_cannot_be_repeated": MessageLookupByLibrary.simpleMessage(
      "Este campo no puede ser repetido",
    ),
    "this_is_a_connection_test_from_the_application":
        MessageLookupByLibrary.simpleMessage(
          "Esta es una prueba de conexión desde la aplicación",
        ),
    "to_import": MessageLookupByLibrary.simpleMessage("Para importar"),
    "undo": MessageLookupByLibrary.simpleMessage("Deshacer"),
    "unknown_host": MessageLookupByLibrary.simpleMessage("Host desconocido"),
    "unsaved_changes": MessageLookupByLibrary.simpleMessage(
      "Tienes cambios sin guardar. ¿Quieres salir sin guardar?",
    ),
    "update": MessageLookupByLibrary.simpleMessage("Actualizar"),
    "usename_required": MessageLookupByLibrary.simpleMessage(
      "el nombre de usuario es obligatorio",
    ),
    "user": MessageLookupByLibrary.simpleMessage("Usuario"),
    "user_access": MessageLookupByLibrary.simpleMessage("Acceso de usuarios"),
    "user_already_exists": MessageLookupByLibrary.simpleMessage(
      "el usuario ya existe",
    ),
    "user_created_successfully": MessageLookupByLibrary.simpleMessage(
      "usuario creado correctamente",
    ),
    "user_deleted_successfully": MessageLookupByLibrary.simpleMessage(
      "El usuario se eliminó correctamente",
    ),
    "user_management": MessageLookupByLibrary.simpleMessage(
      "Administración de usuarios",
    ),
    "user_not_active": MessageLookupByLibrary.simpleMessage(
      "El usuario no está activo en este momento",
    ),
    "user_not_found": MessageLookupByLibrary.simpleMessage(
      "el usuario no existe",
    ),
    "user_or_mail_invalid": MessageLookupByLibrary.simpleMessage(
      "El usuario o el correo electrónico no son correctos",
    ),
    "user_recovery": MessageLookupByLibrary.simpleMessage(
      "Recuperación de usuario",
    ),
    "user_updated_successfully": MessageLookupByLibrary.simpleMessage(
      "usuario actualizado correctamente",
    ),
    "users": MessageLookupByLibrary.simpleMessage("Usuarios"),
    "utilities": MessageLookupByLibrary.simpleMessage("Utilidades"),
    "ver": MessageLookupByLibrary.simpleMessage("Ver"),
    "verify": MessageLookupByLibrary.simpleMessage("Verificar"),
    "verify_code": MessageLookupByLibrary.simpleMessage("Verificar código"),
    "verify_password": MessageLookupByLibrary.simpleMessage(
      "Verificar contraseña",
    ),
    "view_demo": MessageLookupByLibrary.simpleMessage("Ver demo"),
    "want_to_complete_it": MessageLookupByLibrary.simpleMessage(
      "¿Desea completarlo?",
    ),
    "was_modified": MessageLookupByLibrary.simpleMessage("Fue modificada"),
    "we_do_not_have_any_shipping_on_that_date":
        MessageLookupByLibrary.simpleMessage(
          "No tenemos ningún envío en esa fecha",
        ),
    "web_page": MessageLookupByLibrary.simpleMessage("Página web"),
    "welcome": MessageLookupByLibrary.simpleMessage("Bienvenido"),
    "were_modified": MessageLookupByLibrary.simpleMessage("Fueron modificados"),
    "what_type_of_database_do_you_want_to_use":
        MessageLookupByLibrary.simpleMessage(
          "¿Qué tipo de base de datos desea utilizar?",
        ),
    "yes": MessageLookupByLibrary.simpleMessage("Sí"),
    "you_can_not_make_the_shipping_because_you_do_not_have_companies_in_your_database":
        MessageLookupByLibrary.simpleMessage(
          "No puedes realizar el envío porque no tienes empresas en tu base de datos",
        ),
    "you_do_not_have_a_complete_route_file":
        MessageLookupByLibrary.simpleMessage(
          "No tienes un archivo de rutas completo",
        ),
    "you_do_not_have_mails_in_your_database":
        MessageLookupByLibrary.simpleMessage(
          "No tienes correos electrónicos en tu base de datos",
        ),
    "your_mail_is_invalid": MessageLookupByLibrary.simpleMessage(
      "Tu correo electrónico no es válido",
    ),
  };
}
