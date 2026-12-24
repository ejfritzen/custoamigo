<tr>
<td class="header">
<a href="{{ $url }}" style="display: inline-block;">
<img src="{{ rtrim(config('app.url'), '/') }}/images/brand/tlantic-smart-sales-branco.png" class="logo" alt="Tlantic" width="140" style="width: 140px; height: auto; max-height: none; border: 0;">
@if (trim($slot) !== '')
<div class="header-product">{{ $slot }}</div>
@endif
</a>
</td>
</tr>
