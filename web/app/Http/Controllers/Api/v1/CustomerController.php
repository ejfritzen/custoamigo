<?php

namespace App\Http\Controllers\Api\v1;

use App\Http\Controllers\Controller;
use App\Http\Requests\CustomerRequest;
use App\Http\Resources\CustomerResource;
use App\Models\Customer;
use Illuminate\Http\Request;
use OpenApi\Attributes as OA;

class CustomerController extends Controller
{
    #[OA\Get(
        path: '/v1/customers',
        summary: 'Lista clientes (paginado)',
        security: [['bearerAuth' => []]],
        tags: ['Customers'],
        parameters: [
            new OA\Parameter(name: 'search', in: 'query', required: false, description: 'Nome, email ou NIF', schema: new OA\Schema(type: 'string')),
            new OA\Parameter(name: 'status', in: 'query', required: false, schema: new OA\Schema(type: 'string', enum: ['active', 'inactive', 'blocked'])),
            new OA\Parameter(name: 'per_page', in: 'query', required: false, schema: new OA\Schema(type: 'integer', default: 15, maximum: 100)),
            new OA\Parameter(name: 'page', in: 'query', required: false, schema: new OA\Schema(type: 'integer', default: 1)),
        ],
        responses: [
            new OA\Response(response: 200, description: 'OK', content: new OA\JsonContent(properties: [
                new OA\Property(property: 'data', type: 'array', items: new OA\Items(ref: '#/components/schemas/Customer')),
            ])),
            new OA\Response(response: 401, description: 'Sem token'),
            new OA\Response(response: 403, description: 'Sem permissao'),
        ]
    )]
    public function index(Request $request)
    {
        $search = $request->string('search')->trim()->toString();
        $status = $request->string('status')->toString();

        $customers = Customer::query()
            ->when($search !== '', fn ($query) => $query->where(function ($query) use ($search) {
                $query->where('name', 'ilike', "%{$search}%")
                    ->orWhere('email', 'ilike', "%{$search}%")
                    ->orWhere('tax_id', 'ilike', "%{$search}%");
            }))
            ->when($status !== '', fn ($query) => $query->where('status', $status))
            ->orderBy('name')
            ->paginate(max(1, min($request->integer('per_page', 15), 100)));

        return CustomerResource::collection($customers);
    }

    #[OA\Post(
        path: '/v1/customers',
        summary: 'Cria um cliente',
        security: [['bearerAuth' => []]],
        tags: ['Customers'],
        requestBody: new OA\RequestBody(required: true, content: new OA\JsonContent(ref: '#/components/schemas/CustomerInput')),
        responses: [
            new OA\Response(response: 201, description: 'Criado', content: new OA\JsonContent(properties: [new OA\Property(property: 'data', ref: '#/components/schemas/Customer')])),
            new OA\Response(response: 401, description: 'Sem token'),
            new OA\Response(response: 403, description: 'Sem permissao'),
            new OA\Response(response: 422, description: 'Dados invalidos'),
        ]
    )]
    public function store(CustomerRequest $request)
    {
        $customer = Customer::create($request->validated());

        return (new CustomerResource($customer->refresh()))->response()->setStatusCode(201);
    }

    #[OA\Get(
        path: '/v1/customers/{id}',
        summary: 'Mostra um cliente',
        security: [['bearerAuth' => []]],
        tags: ['Customers'],
        parameters: [new OA\Parameter(name: 'id', in: 'path', required: true, schema: new OA\Schema(type: 'integer'))],
        responses: [
            new OA\Response(response: 200, description: 'OK', content: new OA\JsonContent(properties: [new OA\Property(property: 'data', ref: '#/components/schemas/Customer')])),
            new OA\Response(response: 404, description: 'Nao encontrado'),
        ]
    )]
    public function show(Customer $customer)
    {
        return new CustomerResource($customer);
    }

    #[OA\Put(
        path: '/v1/customers/{id}',
        summary: 'Altera um cliente',
        security: [['bearerAuth' => []]],
        tags: ['Customers'],
        parameters: [new OA\Parameter(name: 'id', in: 'path', required: true, schema: new OA\Schema(type: 'integer'))],
        requestBody: new OA\RequestBody(required: true, content: new OA\JsonContent(ref: '#/components/schemas/CustomerInput')),
        responses: [
            new OA\Response(response: 200, description: 'OK', content: new OA\JsonContent(properties: [new OA\Property(property: 'data', ref: '#/components/schemas/Customer')])),
            new OA\Response(response: 404, description: 'Nao encontrado'),
            new OA\Response(response: 422, description: 'Dados invalidos'),
        ]
    )]
    public function update(CustomerRequest $request, Customer $customer)
    {
        $customer->update($request->validated());

        return new CustomerResource($customer);
    }

    #[OA\Delete(
        path: '/v1/customers/{id}',
        summary: 'Apaga um cliente',
        security: [['bearerAuth' => []]],
        tags: ['Customers'],
        parameters: [new OA\Parameter(name: 'id', in: 'path', required: true, schema: new OA\Schema(type: 'integer'))],
        responses: [
            new OA\Response(response: 204, description: 'Apagado'),
            new OA\Response(response: 404, description: 'Nao encontrado'),
        ]
    )]
    public function destroy(Customer $customer)
    {
        $customer->delete();

        return response()->noContent();
    }
}
