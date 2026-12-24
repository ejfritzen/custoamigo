<div {!! $attributes !!}>
    @if($title || $tools)
        <div class="box-header with-border">
            <h3 class="box-title" style="font-variant: small-caps slashed-zero; font-size: x-large;"><b>{{ $title }}</b></h3>
            <div class="box-tools pull-right">
                @foreach($tools as $tool)
                    {!! $tool !!}
                @endforeach
            </div><!-- /.box-tools -->
        </div><!-- /.box-header -->
    @endif
    @if($footer)
        <div class="box-footer">
            {!! $footer !!}
        </div><!-- /.box-footer-->
    @endif
</div>
<script>
    {!! $script !!}
</script>
