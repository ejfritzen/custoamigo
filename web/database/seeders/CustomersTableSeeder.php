<?php

namespace Database\Seeders;

use App\Models\Customer;
use Illuminate\Database\Seeder;

/**
 * Clientes ficticios (so com IMPORT_DEMO_DATA=true).
 */
class CustomersTableSeeder extends Seeder
{
    public function run()
    {
        $names = ['Ana Costa', 'Bruno Lima', 'Carla Souza', 'Diogo Alves', 'Elisa Rocha', 'Fábio Nunes',
            'Gabriela Dias', 'Hugo Martins', 'Inês Ferreira', 'João Pereira', 'Lara Mendes', 'Marco Teixeira'];
        $statuses = ['active', 'active', 'active', 'inactive', 'blocked'];

        foreach ($names as $i => $name) {
            Customer::withTrashed()->firstOrCreate(
                ['email' => sprintf('cliente%02d@example.com', $i + 1)],
                [
                    'name' => $name,
                    'tax_id' => (string) (200000001 + $i),
                    'phone' => sprintf('+351 910 000 %03d', $i + 1),
                    'status' => $statuses[$i % count($statuses)],
                ]
            );
        }
    }
}
