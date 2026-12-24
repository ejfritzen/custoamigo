<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no">
    <title>{{ config('admin.title') }} | {{ trans('admin.reset_password') }}</title>

    <link rel="icon" href="{{ config('admin.fav-icon') }}" type="image/svg+xml">

    <!-- Custom and Bootstrap CSS -->
    <link rel="stylesheet" href="{{ asset('css/app.css') }}"> <!-- Your custom styles -->
    <link rel="stylesheet" href="{{ admin_asset('vendor/laravel-admin/AdminLTE/bootstrap/css/bootstrap.min.css') }}">
    <link rel="stylesheet" href="{{ admin_asset('vendor/laravel-admin/font-awesome/css/font-awesome.min.css') }}">
    <link rel="stylesheet" href="{{ admin_asset('vendor/laravel-admin/AdminLTE/dist/css/AdminLTE.min.css') }}">
    <link rel="stylesheet" href="{{ admin_asset('vendor/laravel-admin/AdminLTE/plugins/iCheck/square/blue.css') }}">
    <link rel="stylesheet" href="{{ asset('css/brand.css') }}?v={{ filemtime(public_path('css/brand.css')) }}">
</head>
<body class="hold-transition login-page" @if(config('admin.login_background_image'))style="background: url({{ config('admin.login_background_image') }}) no-repeat;background-size: cover;"@endif>
<div class="login-box">
    <div class="login-logo text-center">
        <a href="{{ admin_url('/') }}"><strong>{{ config('app.name') }}</strong></a>
        <span class="brand-product">{{ config('admin.name') }}</span>
    </div>

    <div class="login-box-body">
        <p class="login-box-msg">{{ trans('admin.reset_password') }}</p>

        @if (session('status'))
            <div class="text-center" style="color: green">
                {{ session('status') }}
            </div>
        @endif
        @if ($errors->any())
            <div class="text-center" style="color: red">
                <ul>
                    @foreach ($errors->all() as $error)
                        <li>{{ $error }}</li>
                    @endforeach
                </ul>
            </div>
        @endif

        <form method="POST" action="{{ route('password.update') }}">
            @csrf

            <!-- Hidden token field -->
            <input type="hidden" name="token" value="{{ $token }}">

            <!-- Hidden email field -->
            <input type="hidden" name="email" value="{{ $email }}">

            <!-- Password field -->
            <div class="form-group has-feedback @error('password') has-error @enderror">
                <input id="password" type="password" class="form-control" placeholder="{{ trans('admin.password') }}" name="password" required autocomplete="new-password">
                <span class="glyphicon glyphicon-lock form-control-feedback"></span>
                @error('password')
                <span class="help-block"><strong>{{ $message }}</strong></span>
                @enderror
            </div>

            <!-- Password confirmation field -->
            <div class="form-group has-feedback">
                <input id="password-confirm" type="password" class="form-control" placeholder="{{ trans('admin.password_confirmation') }}" name="password_confirmation" required autocomplete="new-password">
                <span class="glyphicon glyphicon-lock form-control-feedback"></span>
            </div>

            <!-- Submit button -->
            <div class="row">
                <div class="col-xs-12 text-center" style="margin-top: 15px;">
                    <button type="submit" class="btn btn-primary btn-block btn-flat">
                        {{ trans('admin.reset_password') }}
                    </button>
                </div>
            </div>
        </form>

        <!-- Back to login link -->
        <div class="col-xs-12 text-center" style="margin-top: 15px;">
            <a href="{{ admin_url('auth/login') }}" class="text-center">{{ trans('admin.back_to_login') }}</a>
        </div>
    </div>
</div>

<script src="{{ admin_asset('vendor/laravel-admin/AdminLTE/plugins/jQuery/jQuery-2.1.4.min.js') }}"></script>
<script src="{{ admin_asset('vendor/laravel-admin/AdminLTE/bootstrap/js/bootstrap.min.js') }}"></script>
<script src="{{ admin_asset('vendor/laravel-admin/AdminLTE/plugins/iCheck/icheck.min.js') }}"></script>
<script>
    $(function () {
        $('input').iCheck({
            checkboxClass: 'icheckbox_square-blue',
            radioClass: 'iradio_square-blue',
            increaseArea: '20%'
        });
    });
</script>
</body>
</html>
