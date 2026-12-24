@component('mail::message')
# Boas Vindas, {{ $user->name }}.

## Company: {{ $company['name'] }} -  {{ $company['description'] }}

Utilize seu e-mail: {{ $user->email }} para acessar o sistema!

Seja muito bem vindo a nossa plataforma 🙂

@component('mail::button', ['url' => config('app.url'), 'color' => 'blue'])
Acessar o Site
@endcomponent

Obrigado,

{{ config('app.name') }}
@endcomponent
