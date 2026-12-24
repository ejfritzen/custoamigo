<!-- Main Footer -->
<footer class="main-footer">
    <div class="brand-stripe"></div>
    <!-- To the right -->
    <div class="pull-right hidden-xs">
        <div class="pull-right hidden-xs">&nbsp;<strong>TimeZone:&nbsp;</strong>{!! Config('app.timezone') !!}&nbsp;</div>

        <div class="pull-right hidden-xs" id="date-time"></div>
        <div class="pull-right hidden-xs">&nbsp;<strong>Date/Time:&nbsp;</strong>{!! \App\Helpers\DateTimeHelper::dateTimeWithTimezone() !!}&nbsp;</div>

        @if(config('admin.show_environment'))
            <strong>Env:</strong>&nbsp; {!! config('app.env') !!}&nbsp;
        @endif

        @if(config('admin.show_version'))
                <strong>Version:</strong>&nbsp; {!! config('base.version') !!}&nbsp;
        @endif

    </div>

    <!-- Default to the left -->
    <strong>{{ config('app.name') }}</strong>
</footer>
