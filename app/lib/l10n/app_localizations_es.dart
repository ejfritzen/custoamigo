// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'CustoAmigo';

  @override
  String get tagline => 'Adopción responsable, cuidado que cabe en tu bolsillo';

  @override
  String get welcomeBack => 'Bienvenido de nuevo';

  @override
  String get signIn => 'Entrar';

  @override
  String get email => 'Correo electrónico';

  @override
  String get password => 'Contraseña';

  @override
  String get confirmPassword => 'Confirmar contraseña';

  @override
  String get newPassword => 'Nueva contraseña';

  @override
  String get currentPassword => 'Contraseña actual';

  @override
  String get invalidCredentials => 'Correo o contraseña inválidos';

  @override
  String get accountSuspended => 'Esta cuenta está suspendida';

  @override
  String get connectionError => 'No se pudo conectar al servidor';

  @override
  String get genericError => 'Algo salió mal';

  @override
  String get retry => 'Reintentar';

  @override
  String get guestText => 'Entra o crea una cuenta para participar.';

  @override
  String get browseAsGuest => 'Ver los animales sin entrar';

  @override
  String get seeAll => 'Ver todos';

  @override
  String get aboutTitle => 'Acerca de';

  @override
  String get aboutText => 'Adopción responsable y supervisada de animales.';

  @override
  String get aboutAuthor => 'Autor';

  @override
  String get aboutBio =>
      'Analista y programador de Porto Alegre, Brasil. Programa desde 2000, con amplia experiencia en sistemas de automatización de tiendas.';

  @override
  String get aboutEducation =>
      'Tecnólogo en Análisis y Desarrollo de Sistemas (Anhanguera, 2022)';

  @override
  String get aboutAssistant => 'IA que ayudó a construir la app';

  @override
  String get aboutLicenses => 'Licencias de código abierto';

  @override
  String get supportTitle => 'Apoya Custo Amigo';

  @override
  String get supportText =>
      'Custo Amigo es gratuito. Tu donación es para quien desarrolla y mantiene la app (servidor y mejoras), no para las ONG ni los animales.';

  @override
  String get supportCopyCode => 'Copiar código PIX';

  @override
  String get supportUnavailable => 'Las donaciones aún no están disponibles';

  @override
  String offlineData(String time) {
    return 'Sin conexión. Datos del $time';
  }

  @override
  String get requiredField => 'Campo obligatorio';

  @override
  String get invalidEmail => 'Correo inválido';

  @override
  String get passwordRules => 'Mínimo 8 caracteres, con letras y números';

  @override
  String get passwordMismatch => 'Las contraseñas no coinciden';

  @override
  String get emailTaken => 'Este correo ya está registrado';

  @override
  String get noAccountYet => '¿Primera vez?';

  @override
  String get createAccount => 'Crear cuenta';

  @override
  String get alreadyHaveAccount => 'Ya tengo una cuenta';

  @override
  String get forgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get forgotPasswordHint =>
      'Ingresa tu correo y te enviaremos un código para crear una nueva contraseña.';

  @override
  String get sendCode => 'Enviar código';

  @override
  String get codeSent => 'Si el correo existe, enviamos un código.';

  @override
  String get haveCode => 'Ya tengo el código';

  @override
  String get resetCode => 'Código del correo';

  @override
  String get resetPassword => 'Definir nueva contraseña';

  @override
  String get passwordChanged =>
      'Contraseña cambiada. Inicia sesión con la nueva.';

  @override
  String get invalidCode => 'Código inválido o vencido';

  @override
  String get iAm => 'Soy...';

  @override
  String get typeAdopter => 'Adoptante';

  @override
  String get typeAdopterDesc => 'Quiero adoptar con responsabilidad';

  @override
  String get typeOrganization => 'ONG / refugio';

  @override
  String get typeOrganizationDesc => 'Rescatamos y damos en adopción';

  @override
  String get typeClinic => 'Clínica veterinaria';

  @override
  String get typeClinicDesc => 'Ofrecemos atención y precios justos';

  @override
  String get name => 'Nombre';

  @override
  String get phone => 'Teléfono / WhatsApp';

  @override
  String get city => 'Ciudad';

  @override
  String get state => 'Estado';

  @override
  String get acceptTerms =>
      'Acepto los términos de uso y la política de privacidad';

  @override
  String get mustAcceptTerms => 'Debes aceptar los términos para continuar';

  @override
  String hello(String name) {
    return 'Hola, $name';
  }

  @override
  String get tabHome => 'Inicio';

  @override
  String get tabProfile => 'Perfil';

  @override
  String get menu => 'Menú';

  @override
  String get entities => 'Entidades';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get language => 'Idioma';

  @override
  String get editProfile => 'Editar perfil';

  @override
  String get changePassword => 'Cambiar contraseña';

  @override
  String get save => 'Guardar';

  @override
  String get saved => 'Guardado';

  @override
  String get howItWorks => 'Cómo funciona la adopción supervisada';

  @override
  String get step1 => 'Completa tu perfil de adoptante';

  @override
  String get step2 => 'Solicita el animal que te gustó';

  @override
  String get step3 =>
      'La ONG analiza, conversa contigo y puede visitar tu hogar';

  @override
  String get step4 => 'Firma el término de adopción responsable';

  @override
  String get step5 => 'La ONG confirma la entrega';

  @override
  String get step6 => 'Seguimiento a los 7, 30 y 90 días';

  @override
  String get step7 =>
      'Si no funciona, devuelve el animal a la ONG. Nunca abandones.';

  @override
  String get comingSoon => 'Los animales en adopción llegarán pronto.';

  @override
  String get cacauTitle => 'Conoce a Cacau, nuestra mascota';

  @override
  String get cacauStory =>
      'Cacau fue rescatada y hoy quiere ayudar a sus amigas que todavía esperan un hogar. Cada adopción hecha aquí es supervisada, para que nadie vuelva a quedar atrás.';

  @override
  String get yourProfile => 'Tu perfil';

  @override
  String get myArea => 'Mi área';

  @override
  String get navAnimals => 'Animales';

  @override
  String get navOrganizations => 'ONGs y refugios';

  @override
  String get navClinics => 'Clínicas veterinarias';

  @override
  String get navMyOrganization => 'Mi ONG';

  @override
  String get navMyAnimals => 'Mis animales';

  @override
  String get navMyClinic => 'Mi clínica';

  @override
  String get animalsTitle => 'Animales en adopción';

  @override
  String get organizationsTitle => 'ONGs y refugios';

  @override
  String get clinicsTitle => 'Clínicas veterinarias';

  @override
  String get search => 'Buscar';

  @override
  String get searchAnimals => 'Busca por nombre, raza o color';

  @override
  String get searchOrganizations => 'Buscar ONGs';

  @override
  String get searchClinics => 'Buscar clínicas o servicios';

  @override
  String get filterAll => 'Todos';

  @override
  String get speciesDog => 'Perros';

  @override
  String get speciesCat => 'Gatos';

  @override
  String get speciesOther => 'Otros';

  @override
  String get speciesDogOne => 'Perro';

  @override
  String get speciesCatOne => 'Gato';

  @override
  String get speciesOtherOne => 'Otro';

  @override
  String get sexFemale => 'Hembra';

  @override
  String get sexMale => 'Macho';

  @override
  String get sexUnknown => 'No informado';

  @override
  String get sizeSmall => 'Pequeño';

  @override
  String get sizeMedium => 'Mediano';

  @override
  String get sizeLarge => 'Grande';

  @override
  String ageMonths(int n) {
    return '$n meses';
  }

  @override
  String ageYears(int n) {
    return '$n años';
  }

  @override
  String get ageUnknown => 'Edad no informada';

  @override
  String get species => 'Especie';

  @override
  String get sex => 'Sexo';

  @override
  String get size => 'Tamaño';

  @override
  String get ageInMonths => 'Edad (meses)';

  @override
  String get breed => 'Raza';

  @override
  String get color => 'Color';

  @override
  String get description => 'Descripción';

  @override
  String get temperament => 'Temperamento';

  @override
  String get vaccinated => 'Vacunado';

  @override
  String get neutered => 'Castrado';

  @override
  String get dewormed => 'Desparasitado';

  @override
  String get goodWithKids => 'Niños';

  @override
  String get goodWithDogs => 'Perros';

  @override
  String get goodWithCats => 'Gatos';

  @override
  String get specialNeeds => 'Necesidades especiales';

  @override
  String get healthTitle => 'Salud';

  @override
  String get getsAlongWith => 'Se lleva bien con';

  @override
  String get rescuedBy => 'Cuidado por';

  @override
  String get noAnimals => 'No se encontraron animales';

  @override
  String get noOrganizations => 'No se encontraron ONGs';

  @override
  String get noClinics => 'No se encontraron clínicas';

  @override
  String get adoptCta => 'Quiero adoptar';

  @override
  String get adoptSoonTitle => 'La adopción supervisada está llegando';

  @override
  String get adoptSoonBody =>
      'Pronto podrás enviar tu solicitud de adopción aquí y la ONG te guiará en cada paso.';

  @override
  String get ok => 'OK';

  @override
  String get statusPending => 'Pendiente de aprobación';

  @override
  String get statusApproved => 'Aprobado';

  @override
  String get statusRejected => 'Rechazado';

  @override
  String get statusAvailable => 'Disponible';

  @override
  String get statusInProcess => 'En proceso de adopción';

  @override
  String get statusAdopted => 'Adoptado';

  @override
  String get statusArchived => 'Archivado';

  @override
  String get verified => 'ONG verificada';

  @override
  String get pixKey => 'Clave PIX';

  @override
  String get copyPix => 'Copiar clave PIX';

  @override
  String get copied => 'Copiado';

  @override
  String get website => 'Sitio web';

  @override
  String get instagram => 'Instagram';

  @override
  String get address => 'Dirección';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get document => 'CNPJ';

  @override
  String get crmv => 'CRMV';

  @override
  String get logo => 'Logo';

  @override
  String get chooseLogo => 'Elegir logo';

  @override
  String get openingHours => 'Horario';

  @override
  String get services => 'Servicios';

  @override
  String get emergency24h => 'Urgencias 24h';

  @override
  String get socialPrice => 'Precio social';

  @override
  String get call => 'Llamar';

  @override
  String get openWhatsapp => 'WhatsApp';

  @override
  String get couldNotOpen => 'No se pudo abrir el enlace';

  @override
  String get orgPendingInfo =>
      'Tu ONG espera aprobación. Ya puedes preparar tus animales; aparecerán al público tras la aprobación.';

  @override
  String get orgRejectedInfo =>
      'Tu ONG no fue aprobada. Corrige los datos y guarda de nuevo.';

  @override
  String get orgApprovedInfo => 'Tu ONG está aprobada y visible para todos.';

  @override
  String get clinicPendingInfo =>
      'Tu clínica espera aprobación. Aparecerá al público tras la aprobación.';

  @override
  String get clinicRejectedInfo =>
      'Tu clínica no fue aprobada. Corrige los datos y guarda de nuevo.';

  @override
  String get clinicApprovedInfo =>
      'Tu clínica está aprobada y visible para todos.';

  @override
  String get reason => 'Motivo';

  @override
  String get completeOrgProfile =>
      'Completa primero el perfil de tu ONG. Luego podrás registrar animales.';

  @override
  String get newAnimal => 'Nuevo animal';

  @override
  String get editAnimal => 'Editar animal';

  @override
  String get photos => 'Fotos';

  @override
  String get addPhotos => 'Agregar fotos';

  @override
  String get photosHint => 'Hasta 8 fotos. La primera es la portada.';

  @override
  String get makeCover => 'Hacer portada';

  @override
  String get removePhoto => 'Quitar';

  @override
  String get cover => 'Portada';

  @override
  String get archive => 'Archivar';

  @override
  String get archiveTitle => '¿Archivar este animal?';

  @override
  String archiveMessage(String name) {
    return '$name dejará de aparecer al público.';
  }

  @override
  String get archived => 'Archivado';

  @override
  String get noMyAnimals => 'Aún no registraste animales';

  @override
  String get profileSaved => 'Perfil guardado';

  @override
  String get saving => 'Guardando...';

  @override
  String get tooManyPhotos => 'Máximo de 8 fotos';

  @override
  String get yes => 'Sí';

  @override
  String get no => 'No';

  @override
  String get notInformed => 'No informado';

  @override
  String get cancel => 'Cancelar';

  @override
  String get serverAddress => 'Dirección del servidor';

  @override
  String get serverAddressHint =>
      'Dirección de la API de CustoAmigo, por ejemplo http://192.168.1.3:8180';

  @override
  String get serverAddressNote =>
      'Usa la dirección de la API (el puerto de la API, no el de la página web de la app).';

  @override
  String get testConnection => 'Probar conexión';

  @override
  String get connectionOk => 'Conectado al servidor de CustoAmigo';

  @override
  String get connectionUnreachable =>
      'No se pudo conectar a esta dirección. Revisa la IP, el puerto y el Wi-Fi.';

  @override
  String get connectionNotApi =>
      'Esta dirección responde, pero no es la API de CustoAmigo. Revisa el puerto.';

  @override
  String get invalidServerUrl =>
      'Ingresa una dirección como http://192.168.1.3:8180';

  @override
  String get saveServer => 'Guardar dirección';

  @override
  String get saveAnyway => 'Guardar de todos modos';

  @override
  String get restoreDefault => 'Restaurar predeterminado';

  @override
  String defaultServerIs(String url) {
    return 'Predeterminado: $url';
  }

  @override
  String get serverChanged => 'Servidor cambiado. Inicia sesión de nuevo.';

  @override
  String get testing => 'Probando...';
}
