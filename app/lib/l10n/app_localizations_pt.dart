// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'CustoAmigo';

  @override
  String get tagline => 'Adoção responsável, cuidado que cabe no bolso';

  @override
  String get welcomeBack => 'Bem-vindo de volta';

  @override
  String get signIn => 'Entrar';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Senha';

  @override
  String get confirmPassword => 'Confirmar senha';

  @override
  String get newPassword => 'Nova senha';

  @override
  String get currentPassword => 'Senha atual';

  @override
  String get invalidCredentials => 'E-mail ou senha inválidos';

  @override
  String get accountSuspended => 'Esta conta está suspensa';

  @override
  String get connectionError => 'Não foi possível conectar ao servidor';

  @override
  String get genericError => 'Algo deu errado';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get guestText => 'Entre ou crie uma conta para participar.';

  @override
  String get browseAsGuest => 'Ver os animais sem entrar';

  @override
  String get seeAll => 'Ver todos';

  @override
  String get aboutTitle => 'Sobre';

  @override
  String get aboutText => 'Adoção responsável e supervisionada de animais.';

  @override
  String get aboutAuthor => 'Criador';

  @override
  String get aboutBio =>
      'Analista de sistemas e programador, de Porto Alegre. Programa desde 2000, com profundo conhecimento em sistemas de automação de lojas.';

  @override
  String get aboutEducation =>
      'Tecnólogo em Análise e Desenvolvimento de Sistemas (Anhanguera, 2022)';

  @override
  String get aboutAssistant => 'IA que ajudou a construir o app';

  @override
  String get aboutLicenses => 'Licenças de código aberto';

  @override
  String get supportTitle => 'Apoie o Custo Amigo';

  @override
  String get supportText =>
      'O Custo Amigo é gratuito. Sua doação vai para quem desenvolve e mantém o app (servidor e melhorias), não para as ONGs nem para os animais.';

  @override
  String get supportCopyCode => 'Copiar código PIX';

  @override
  String get supportUnavailable => 'As doações ainda não estão disponíveis';

  @override
  String offlineData(String time) {
    return 'Sem conexão. Dados de $time';
  }

  @override
  String get requiredField => 'Campo obrigatório';

  @override
  String get invalidEmail => 'E-mail inválido';

  @override
  String get passwordRules => 'Mínimo 8 caracteres, com letras e números';

  @override
  String get passwordMismatch => 'As senhas não conferem';

  @override
  String get emailTaken => 'Este e-mail já está cadastrado';

  @override
  String get noAccountYet => 'Primeira vez aqui?';

  @override
  String get createAccount => 'Criar conta';

  @override
  String get alreadyHaveAccount => 'Já tenho uma conta';

  @override
  String get forgotPassword => 'Esqueci a senha';

  @override
  String get forgotPasswordHint =>
      'Informe seu e-mail e enviaremos um código para você criar uma nova senha.';

  @override
  String get sendCode => 'Enviar código';

  @override
  String get codeSent => 'Se o e-mail existir, enviamos um código para ele.';

  @override
  String get haveCode => 'Já tenho o código';

  @override
  String get resetCode => 'Código do e-mail';

  @override
  String get resetPassword => 'Definir nova senha';

  @override
  String get passwordChanged => 'Senha alterada. Entre com a nova.';

  @override
  String get invalidCode => 'Código inválido ou expirado';

  @override
  String get iAm => 'Eu sou...';

  @override
  String get typeAdopter => 'Adotante';

  @override
  String get typeAdopterDesc => 'Quero adotar com responsabilidade';

  @override
  String get typeOrganization => 'ONG / abrigo';

  @override
  String get typeOrganizationDesc => 'Resgatamos e encaminhamos animais';

  @override
  String get typeClinic => 'Clínica veterinária';

  @override
  String get typeClinicDesc => 'Oferecemos atendimento e preço justo';

  @override
  String get name => 'Nome';

  @override
  String get phone => 'Telefone / WhatsApp';

  @override
  String get city => 'Cidade';

  @override
  String get state => 'UF';

  @override
  String get acceptTerms =>
      'Aceito os termos de uso e a política de privacidade';

  @override
  String get mustAcceptTerms => 'É preciso aceitar os termos para continuar';

  @override
  String hello(String name) {
    return 'Olá, $name';
  }

  @override
  String get tabHome => 'Início';

  @override
  String get tabProfile => 'Perfil';

  @override
  String get menu => 'Menu';

  @override
  String get entities => 'Entidades';

  @override
  String get signOut => 'Sair';

  @override
  String get language => 'Idioma';

  @override
  String get editProfile => 'Editar perfil';

  @override
  String get changePassword => 'Alterar senha';

  @override
  String get save => 'Salvar';

  @override
  String get saved => 'Salvo';

  @override
  String get howItWorks => 'Como funciona a adoção supervisionada';

  @override
  String get step1 => 'Preencha seu perfil de adotante';

  @override
  String get step2 => 'Peça o animal de que você gostou';

  @override
  String get step3 => 'A ONG analisa, conversa com você e pode visitar seu lar';

  @override
  String get step4 => 'Assine o termo de adoção responsável';

  @override
  String get step5 => 'A ONG confirma a entrega';

  @override
  String get step6 => 'Acompanhamento após 7, 30 e 90 dias';

  @override
  String get step7 =>
      'Se não der certo, devolva o animal à ONG. Nunca abandone.';

  @override
  String get comingSoon => 'Os animais para adoção chegam em breve.';

  @override
  String get cacauTitle => 'Conheça a Cacau, nossa mascote';

  @override
  String get cacauStory =>
      'A Cacau foi resgatada e hoje quer ajudar as amigas que ainda esperam por um lar. Toda adoção feita aqui é supervisionada, para que ninguém seja deixado para trás de novo.';

  @override
  String get yourProfile => 'Seu perfil';

  @override
  String get myArea => 'Minha área';

  @override
  String get navAnimals => 'Animais';

  @override
  String get navOrganizations => 'ONGs e abrigos';

  @override
  String get navClinics => 'Clínicas veterinárias';

  @override
  String get navMyOrganization => 'Minha ONG';

  @override
  String get navMyAnimals => 'Meus animais';

  @override
  String get navMyClinic => 'Minha clínica';

  @override
  String get animalsTitle => 'Animais para adoção';

  @override
  String get organizationsTitle => 'ONGs e abrigos';

  @override
  String get clinicsTitle => 'Clínicas veterinárias';

  @override
  String get search => 'Buscar';

  @override
  String get searchAnimals => 'Busque por nome, raça ou cor';

  @override
  String get searchOrganizations => 'Buscar ONGs';

  @override
  String get searchClinics => 'Buscar clínicas ou serviços';

  @override
  String get filterAll => 'Todos';

  @override
  String get speciesDog => 'Cachorros';

  @override
  String get speciesCat => 'Gatos';

  @override
  String get speciesOther => 'Outros';

  @override
  String get speciesDogOne => 'Cachorro';

  @override
  String get speciesCatOne => 'Gato';

  @override
  String get speciesOtherOne => 'Outro';

  @override
  String get sexFemale => 'Fêmea';

  @override
  String get sexMale => 'Macho';

  @override
  String get sexUnknown => 'Não informado';

  @override
  String get sizeSmall => 'Pequeno';

  @override
  String get sizeMedium => 'Médio';

  @override
  String get sizeLarge => 'Grande';

  @override
  String ageMonths(int n) {
    return '$n meses';
  }

  @override
  String ageYears(int n) {
    return '$n anos';
  }

  @override
  String get ageUnknown => 'Idade não informada';

  @override
  String get species => 'Espécie';

  @override
  String get sex => 'Sexo';

  @override
  String get size => 'Porte';

  @override
  String get ageInMonths => 'Idade (meses)';

  @override
  String get breed => 'Raça';

  @override
  String get color => 'Cor';

  @override
  String get description => 'Descrição';

  @override
  String get temperament => 'Temperamento';

  @override
  String get vaccinated => 'Vacinado';

  @override
  String get neutered => 'Castrado';

  @override
  String get dewormed => 'Vermifugado';

  @override
  String get goodWithKids => 'Crianças';

  @override
  String get goodWithDogs => 'Cachorros';

  @override
  String get goodWithCats => 'Gatos';

  @override
  String get specialNeeds => 'Necessidades especiais';

  @override
  String get healthTitle => 'Saúde';

  @override
  String get getsAlongWith => 'Convive bem com';

  @override
  String get rescuedBy => 'Cuidado por';

  @override
  String get noAnimals => 'Nenhum animal encontrado';

  @override
  String get noOrganizations => 'Nenhuma ONG encontrada';

  @override
  String get noClinics => 'Nenhuma clínica encontrada';

  @override
  String get adoptCta => 'Quero adotar';

  @override
  String get adoptSoonTitle => 'A adoção supervisionada está chegando';

  @override
  String get adoptSoonBody =>
      'Em breve você poderá enviar seu pedido de adoção por aqui, e a ONG vai guiar você em cada etapa.';

  @override
  String get ok => 'OK';

  @override
  String get statusPending => 'Aguardando aprovação';

  @override
  String get statusApproved => 'Aprovado';

  @override
  String get statusRejected => 'Recusado';

  @override
  String get statusAvailable => 'Disponível';

  @override
  String get statusInProcess => 'Em processo de adoção';

  @override
  String get statusAdopted => 'Adotado';

  @override
  String get statusArchived => 'Arquivado';

  @override
  String get verified => 'ONG verificada';

  @override
  String get pixKey => 'Chave PIX';

  @override
  String get copyPix => 'Copiar chave PIX';

  @override
  String get copied => 'Copiado';

  @override
  String get website => 'Site';

  @override
  String get instagram => 'Instagram';

  @override
  String get address => 'Endereço';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get document => 'CNPJ';

  @override
  String get crmv => 'CRMV';

  @override
  String get logo => 'Logo';

  @override
  String get chooseLogo => 'Escolher logo';

  @override
  String get openingHours => 'Horário de atendimento';

  @override
  String get services => 'Serviços';

  @override
  String get emergency24h => 'Emergência 24h';

  @override
  String get socialPrice => 'Preço social';

  @override
  String get call => 'Ligar';

  @override
  String get openWhatsapp => 'WhatsApp';

  @override
  String get couldNotOpen => 'Não foi possível abrir o link';

  @override
  String get orgPendingInfo =>
      'Sua ONG está aguardando aprovação. Você já pode preparar seus animais; eles aparecem ao público depois da aprovação.';

  @override
  String get orgRejectedInfo =>
      'Sua ONG não foi aprovada. Corrija os dados e salve de novo.';

  @override
  String get orgApprovedInfo => 'Sua ONG está aprovada e visível para todos.';

  @override
  String get clinicPendingInfo =>
      'Sua clínica está aguardando aprovação. Ela aparece ao público depois da aprovação.';

  @override
  String get clinicRejectedInfo =>
      'Sua clínica não foi aprovada. Corrija os dados e salve de novo.';

  @override
  String get clinicApprovedInfo =>
      'Sua clínica está aprovada e visível para todos.';

  @override
  String get reason => 'Motivo';

  @override
  String get completeOrgProfile =>
      'Complete primeiro o perfil da sua ONG. Depois você poderá cadastrar animais.';

  @override
  String get newAnimal => 'Novo animal';

  @override
  String get editAnimal => 'Editar animal';

  @override
  String get photos => 'Fotos';

  @override
  String get addPhotos => 'Adicionar fotos';

  @override
  String get photosHint => 'Até 8 fotos. A primeira é a capa.';

  @override
  String get makeCover => 'Tornar capa';

  @override
  String get removePhoto => 'Remover';

  @override
  String get cover => 'Capa';

  @override
  String get archive => 'Arquivar';

  @override
  String get archiveTitle => 'Arquivar este animal?';

  @override
  String archiveMessage(String name) {
    return '$name deixará de aparecer ao público.';
  }

  @override
  String get archived => 'Arquivado';

  @override
  String get noMyAnimals => 'Você ainda não cadastrou animais';

  @override
  String get profileSaved => 'Perfil salvo';

  @override
  String get saving => 'Salvando...';

  @override
  String get tooManyPhotos => 'Máximo de 8 fotos';

  @override
  String get yes => 'Sim';

  @override
  String get no => 'Não';

  @override
  String get notInformed => 'Não informado';

  @override
  String get cancel => 'Cancelar';

  @override
  String get serverAddress => 'Endereço do servidor';

  @override
  String get serverAddressHint =>
      'Endereço da API do CustoAmigo, por exemplo http://192.168.1.3:8180';

  @override
  String get serverAddressNote =>
      'Use o endereço da API (a porta da API, e não a da página web do app).';

  @override
  String get testConnection => 'Testar conexão';

  @override
  String get connectionOk => 'Conectado ao servidor do CustoAmigo';

  @override
  String get connectionUnreachable =>
      'Não foi possível alcançar este endereço. Confira o IP, a porta e o Wi-Fi.';

  @override
  String get connectionNotApi =>
      'Este endereço responde, mas não é a API do CustoAmigo. Confira a porta.';

  @override
  String get invalidServerUrl =>
      'Informe um endereço como http://192.168.1.3:8180';

  @override
  String get saveServer => 'Salvar endereço';

  @override
  String get saveAnyway => 'Salvar mesmo assim';

  @override
  String get restoreDefault => 'Restaurar padrão';

  @override
  String defaultServerIs(String url) {
    return 'Padrão: $url';
  }

  @override
  String get serverChanged => 'Servidor alterado. Entre novamente.';

  @override
  String get testing => 'Testando...';
}
