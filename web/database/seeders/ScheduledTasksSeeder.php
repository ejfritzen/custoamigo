<?php

namespace Database\Seeders;

use App\Models\ScheduledTask;
use Encore\Admin\Config\ConfigModel;
use Illuminate\Database\Seeder;

/**
 * Tarefas iniciais. Nao altera as que ja existem nem recria as apagadas no painel.
 */
class ScheduledTasksSeeder extends Seeder
{
    public function run()
    {
        $this->create([
            ['name' => 'Limpar tokens expirados', 'command' => 'passport:purge', 'cron' => '0 0 * * *'],
            ['name' => 'Limpar jobs falhados', 'command' => 'queue:prune-failed', 'parameters' => '--hours=168', 'cron' => '10 0 * * *'],
        ]);

        if (config('base.import_demo_data')) {
            $this->examples();
        }
    }

    /**
     * Um exemplo de cada forma de agendar. Usam um comando inofensivo; os valores "config:" estao em Tools > Config.
     */
    private function examples(): void
    {
        $settings = [
            'tasks.example.enabled' => ['0', 'Liga (1) ou desliga (0) a tarefa de exemplo'],
            'tasks.example.time' => ['07:35', 'Horario das tarefas de exemplo (HH:MM, varios separados por ;)'],
            'tasks.example.day' => ['1', 'Dia do mes da tarefa mensal de exemplo'],
        ];

        foreach ($settings as $name => [$value, $description]) {
            ConfigModel::firstOrCreate(['name' => $name], ['value' => $value, 'description' => $description]);
        }

        $this->create(array_map(fn ($task) => $task + ['command' => 'view:clear'], [
            ['name' => 'Exemplo: ligada por configuracao', 'type' => 'times', 'times' => '03:00',
                'condition_key' => 'tasks.example.enabled', 'condition_value' => '1'],
            ['name' => 'Exemplo: so em producao', 'type' => 'times', 'times' => '04:00', 'environment' => 'production'],
            ['name' => 'Exemplo: varios horarios', 'type' => 'times', 'times' => '08:00;12:00;18:00'],
            ['name' => 'Exemplo: horario da configuracao', 'type' => 'times', 'times' => 'config:tasks.example.time'],
            ['name' => 'Exemplo: 60 minutos depois', 'type' => 'times', 'times' => 'config:tasks.example.time', 'offset_minutes' => 60],
            ['name' => 'Exemplo: mensal', 'type' => 'monthly', 'month_day' => 'config:tasks.example.day', 'times' => '08:00'],
            ['name' => 'Exemplo: a cada 90 minutos', 'type' => 'interval', 'interval_minutes' => '90'],
            ['name' => 'Exemplo: so dentro de uma janela', 'type' => 'cron', 'cron' => '*/30 * * * *',
                'window_start' => '12:10', 'window_end' => '23:49'],
            ['name' => 'Exemplo: so com a configuracao preenchida', 'type' => 'times', 'times' => '05:00',
                'condition_key' => 'tasks.example.time', 'condition_operator' => 'filled'],
        ]));
    }

    private function create(array $tasks): void
    {
        foreach ($tasks as $task) {
            ScheduledTask::withTrashed()->firstOrCreate(['name' => $task['name']], $task);
        }
    }
}
