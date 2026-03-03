// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Creator Platform';

  @override
  String get common_cancel => 'Cancelar';

  @override
  String get common_save => 'Guardar';

  @override
  String get common_delete => 'Eliminar';

  @override
  String get common_edit => 'Editar';

  @override
  String get common_confirm => 'Confirmar';

  @override
  String get common_loading => 'Cargando...';

  @override
  String get common_error => 'Error';

  @override
  String get common_success => 'Éxito';

  @override
  String get common_retry => 'Reintentar';

  @override
  String get common_back => 'Volver';

  @override
  String get common_next => 'Siguiente';

  @override
  String get common_done => 'Hecho';

  @override
  String get common_search => 'Buscar';

  @override
  String get auth_login => 'Iniciar sesión';

  @override
  String get auth_register => 'Registrarse';

  @override
  String get auth_logout => 'Cerrar sesión';

  @override
  String get auth_email => 'Correo electrónico';

  @override
  String get auth_password => 'Contraseña';

  @override
  String get auth_confirmPassword => 'Confirmar contraseña';

  @override
  String get auth_forgotPassword => '¿Olvidó su contraseña?';

  @override
  String get auth_dontHaveAccount => '¿No tiene una cuenta?';

  @override
  String get auth_alreadyHaveAccount => '¿Ya tiene una cuenta?';

  @override
  String get auth_signIn => 'Iniciar sesión';

  @override
  String get auth_signUp => 'Registrarse';

  @override
  String get auth_firstName => 'Nombre';

  @override
  String get auth_lastName => 'Apellido';

  @override
  String get auth_username => 'Nombre de usuario';

  @override
  String get auth_birthDate => 'Fecha de nacimiento';

  @override
  String get auth_phoneNumber => 'Número de teléfono';

  @override
  String get auth_address => 'Dirección';

  @override
  String get auth_city => 'Ciudad';

  @override
  String get auth_country => 'País';

  @override
  String get auth_postalCode => 'Código postal';

  @override
  String get auth_gender => 'Género';

  @override
  String get auth_gender_male => 'Masculino';

  @override
  String get auth_gender_female => 'Femenino';

  @override
  String get auth_gender_other => 'Otro';

  @override
  String get creator_profile => 'Perfil del creador';

  @override
  String get creator_followers => 'Seguidores';

  @override
  String get creator_following => 'Siguiendo';

  @override
  String get creator_posts => 'Publicaciones';

  @override
  String get creator_subscribe => 'Suscribirse';

  @override
  String get creator_subscribed => 'Suscrito';

  @override
  String creator_price_per_month(String price) {
    return '$price €/mes';
  }

  @override
  String get creator_bio => 'Biografía';

  @override
  String get creator_content => 'Contenido';

  @override
  String get creator_private_profile => 'Perfil privado';

  @override
  String get creator_subscribe_to_view => 'Suscríbete para ver el contenido';

  @override
  String get content_image => 'Imagen';

  @override
  String get content_video => 'Vídeo';

  @override
  String get content_free => 'Gratis';

  @override
  String get content_subscription => 'Suscripción requerida';

  @override
  String get content_payPerView => 'Pago por visión';

  @override
  String get content_buy => 'Comprar';

  @override
  String content_price(String price) {
    return '$price €';
  }

  @override
  String get content_download => 'Descargar';

  @override
  String get content_download_authorized => 'Descarga autorizada';

  @override
  String get content_request_download => 'Solicitar autorización';

  @override
  String get agency_dashboard => 'Panel de agencia';

  @override
  String get agency_creators => 'Creadores';

  @override
  String get agency_revenue => 'Ingresos';

  @override
  String get agency_analytics => 'Análisis';

  @override
  String get agency_revenue_share => 'Reparto de ingresos';

  @override
  String agency_default_share(String percentage) {
    return 'Porcentaje predeterminado: $percentage%';
  }

  @override
  String get subscription_active => 'Activa';

  @override
  String get subscription_cancelled => 'Cancelada';

  @override
  String get subscription_expired => 'Expirada';

  @override
  String get subscription_pending => 'Pendiente';

  @override
  String get subscription_manage => 'Gestionar suscripción';

  @override
  String get subscription_cancel => 'Cancelar suscripción';

  @override
  String get referral_code => 'Código de referencia';

  @override
  String referral_your_code(String code) {
    return 'Tu código: $code';
  }

  @override
  String get referral_share => 'Compartir mi código';

  @override
  String get referral_earnings => 'Ganancias de referidos';

  @override
  String get referral_commission_subscription => '10% en suscripciones';

  @override
  String get referral_commission_purchase => '5% en compras';

  @override
  String get settings_title => 'Configuración';

  @override
  String get settings_profile => 'Perfil';

  @override
  String get settings_language => 'Idioma';

  @override
  String get settings_theme => 'Tema';

  @override
  String get settings_notifications => 'Notificaciones';

  @override
  String get settings_privacy => 'Privacidad';

  @override
  String get settings_security => 'Seguridad';

  @override
  String get settings_payment => 'Pago';

  @override
  String get settings_about => 'Acerca de';

  @override
  String get error_network => 'Error de conexión de red';

  @override
  String get error_server => 'Error del servidor';

  @override
  String get error_unauthorized => 'No autorizado';

  @override
  String get error_notFound => 'Recurso no encontrado';

  @override
  String get error_unknown => 'Error desconocido';

  @override
  String get error_validation => 'Error de validación';

  @override
  String get error_email_invalid => 'Correo electrónico no válido';

  @override
  String get error_password_short =>
      'La contraseña debe tener al menos 8 caracteres';

  @override
  String get error_passwords_dont_match => 'Las contraseñas no coinciden';

  @override
  String get validation_required => 'Este campo es obligatorio';

  @override
  String get validation_email => 'Correo electrónico no válido';

  @override
  String validation_min_length(int length) {
    return 'Mínimo $length caracteres';
  }
}
