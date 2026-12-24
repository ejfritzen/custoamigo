<?php

namespace App\Http\Requests;

use App\Models\Customer;
use Illuminate\Foundation\Http\FormRequest;

class CustomerRequest extends FormRequest
{
    public function authorize()
    {
        return true; // permissao verificada no middleware api.permission
    }

    public function rules()
    {
        return Customer::rules($this->route('customer')?->id, $this->isMethod('put') || $this->isMethod('patch'));
    }
}
