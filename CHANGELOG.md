# Custo Amigo

## Por publicar

App 1.1.0+2.

- Modo offline: a sessão mantém-se sem servidor; perfil, listas, detalhes e fotos já vistos ficam no telemóvel.
- Ecrã "Sobre", com versão, créditos e licenças.
- Ecrã "Apoie o Custo Amigo" com PIX (QR Code e copia e cola). Configurar em **Tools > Config**:
  `support.pix_key`, `support.pix_name` e, opcional, `support.pix_city`.

## 1.0.0 - 2026-12-24

Base: Admin Base 1.0.0. App: 1.0.0+1.

- Painel: ONGs, animais, clínicas e utilizadores do app, com moderação.
- API `/api/v1/...` para o app, com autenticação própria (tabela `app_users`).
- App Flutter em `app/`.
- Dados de exemplo com `IMPORT_DEMO_DATA=true`.

Instalação nova; as contas e os dados do projeto anterior não são migrados.
