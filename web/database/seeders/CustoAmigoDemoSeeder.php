<?php

namespace Database\Seeders;

use App\Models\Animal;
use App\Models\AppUser;
use App\Models\Clinic;
use App\Models\Organization;
use App\Support\ImageStorage;
use Illuminate\Database\Seeder;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Str;

/**
 * Dados ficticios para experimentar o app (so com IMPORT_DEMO_DATA=true). Pode correr varias vezes.
 * Contas do app: adotante@, ong@ e clinica@example.com, todas com a senha teste1234.
 */
class CustoAmigoDemoSeeder extends Seeder
{
    public function run()
    {
        $this->user('adotante@example.com', 'Ana Adotante', 'adopter');

        // [nome, cidade, lat, lng, estado de moderacao, conta do app]
        $organizations = [];
        foreach ([
            ['Patas da Serra', 'Gramado', -29.3788, -50.8739, 'approved', 'ong@example.com'],
            ['Lar do Focinho', 'Porto Alegre', -30.0346, -51.2177, 'approved', null],
            ['Amigos de Canela', 'Canela', -29.3658, -50.8122, 'pending', null],
        ] as [$name, $city, $lat, $lng, $status, $email]) {
            $organization = Organization::firstOrCreate(['name' => $name], [
                'user_id' => $email ? $this->user($email, 'Olivia ONG', 'organization')->id : null,
                'description' => 'ONG ficticia para demonstracao. Resgate, cuidado e adocao responsavel.',
                'city' => $city, 'state' => 'RS', 'lat' => $lat, 'lng' => $lng,
                'email' => 'contato@example.com', 'whatsapp' => '54 90000-0000',
                'status' => $status, 'verified_at' => $status === 'approved' ? now() : null,
            ]);
            if (!$organization->logo_path) {
                $organization->update(['logo_path' => $this->image($name, '#7b4b94', 'organizations')['path']]);
            }
            $organizations[] = $organization;
        }

        // [nome, ONG, especie, sexo, porte, idade em meses, raca, cor, estado, cor da imagem]
        foreach ([
            ['Cacau', 0, 'dog', 'female', 'medium', 36, 'SRD', 'Chocolate', 'available', '#6f4e37'],
            ['Thor', 0, 'dog', 'male', 'large', 24, 'Labrador (mix)', 'Caramelo', 'available', '#c8843c'],
            ['Mel', 0, 'dog', 'female', 'small', 5, 'SRD', 'Branca', 'available', '#d9a441'],
            ['Frida', 1, 'cat', 'female', 'small', 18, 'SRD', 'Tricolor', 'available', '#5b8c5a'],
            ['Simba', 1, 'cat', 'male', 'small', 8, 'SRD', 'Laranja', 'available', '#e07a3f'],
            ['Bolinha', 1, 'dog', 'male', 'medium', 60, 'SRD', 'Preto', 'in_process', '#4a5568'],
            ['Nina', 1, 'other', 'female', 'small', 12, 'Coelho', 'Caramelo', 'available', '#6b8fb5'],
            ['Pingo', 0, 'dog', 'male', 'small', 3, 'SRD', 'Rajado', 'pending', '#8a6d5a'],
        ] as [$name, $index, $species, $sex, $size, $age, $breed, $color, $status, $paint]) {
            $animal = Animal::firstOrCreate(['name' => $name, 'organization_id' => $organizations[$index]->id], [
                'species' => $species, 'sex' => $sex, 'size' => $size, 'age_months' => $age,
                'breed' => $breed, 'color' => $color, 'status' => $status,
                'description' => "{$name} procura uma familia. Cadastro ficticio para demonstracao.",
                'temperament' => 'Docil e brincalhao.',
                'vaccinated' => true, 'neutered' => $age >= 8, 'dewormed' => true,
                'good_with_kids' => true, 'good_with_dogs' => $species === 'dog', 'good_with_cats' => $species === 'cat',
            ]);
            if (!$animal->photos()->exists()) {
                $file = __DIR__ . '/demo/' . Str::lower($name) . '.jpg';
                $photo = is_file($file)
                    ? $this->photo($file, "animals/{$animal->id}")
                    : $this->image($name, $paint, "animals/{$animal->id}");
                $animal->photos()->create($photo + ['position' => 0]);
            }
        }

        // [nome, cidade, lat, lng, 24h, preco social, estado, conta do app]
        foreach ([
            ['Clinica Bicho Bom', 'Gramado', -29.3742, -50.8764, false, true, 'approved', 'clinica@example.com'],
            ['Hospital Veterinario Serra', 'Canela', -29.3620, -50.8100, true, false, 'approved', null],
            ['VetPopular Centro', 'Porto Alegre', -30.0280, -51.2280, false, true, 'approved', null],
            ['Clinica Quatro Patas', 'Caxias do Sul', -29.1678, -51.1794, false, false, 'pending', null],
        ] as [$name, $city, $lat, $lng, $emergency, $social, $status, $email]) {
            $clinic = Clinic::firstOrCreate(['name' => $name], [
                'user_id' => $email ? $this->user($email, 'Carlos Clinica', 'clinic')->id : null,
                'description' => 'Clinica ficticia para demonstracao.',
                'city' => $city, 'state' => 'RS', 'lat' => $lat, 'lng' => $lng,
                'phone' => '54 3000-0000', 'address' => 'Rua de Exemplo, 100',
                'opening_hours' => 'Seg a sex, 8h as 18h', 'services' => 'Consultas, vacinas, castracao',
                'emergency_24h' => $emergency, 'social_price' => $social, 'status' => $status,
            ]);
            if (!$clinic->logo_path) {
                $clinic->update(['logo_path' => $this->image($name, '#2b7a78', 'clinics')['path']]);
            }
        }
    }

    private function user(string $email, string $name, string $type): AppUser
    {
        return AppUser::firstOrCreate(['email' => $email], [
            'name' => $name, 'password' => 'teste1234', 'type' => $type,
            'city' => 'Gramado', 'state' => 'RS', 'accepted_terms_at' => now(),
        ]);
    }

    /** Imagem gerada na hora (fundo liso com o nome), para nao depender de fotos de terceiros. */
    private function image(string $name, string $color, string $directory): array
    {
        $image = imagecreatetruecolor(800, 800);
        [$r, $g, $b] = sscanf($color, '#%02x%02x%02x');
        imagefill($image, 0, 0, imagecolorallocate($image, $r, $g, $b));

        // a fonte interna do GD e pequena: escreve num quadro menor e amplia
        $label = imagecreatetruecolor(200, 20);
        imagefill($label, 0, 0, imagecolorallocate($label, $r, $g, $b));
        imagestring($label, 5, (200 - strlen($name) * 9) / 2, 2, $name, imagecolorallocate($label, 255, 255, 255));
        imagecopyresized($image, $label, 0, 360, 0, 0, 800, 80, 200, 20);

        $file = tempnam(sys_get_temp_dir(), 'demo');
        imagejpeg($image, $file, 90);
        $stored = $this->photo($file, $directory);
        unlink($file);

        return $stored;
    }

    private function photo(string $file, string $directory): array
    {
        return ImageStorage::store(new UploadedFile($file, 'demo.jpg', 'image/jpeg', null, true), $directory);
    }
}
