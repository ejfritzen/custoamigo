<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up()
    {
        Schema::create('scheduled_tasks', function (Blueprint $table) {
            $table->id();
            $table->string('name');
            $table->string('command');
            $table->string('parameters')->nullable();
            $table->string('type', 10)->default('cron'); // cron | times | monthly | interval
            $table->string('cron', 100)->nullable();
            $table->string('times')->nullable();            // "08:00;12:00" ou config:tasks.x
            $table->string('month_day', 100)->nullable();   // 1-31 ou config:tasks.x
            $table->string('interval_minutes', 100)->nullable();
            $table->integer('offset_minutes')->default(0);
            $table->string('window_start', 5)->nullable();   // HH:MM
            $table->string('window_end', 5)->nullable();
            $table->string('condition_key', 100)->nullable();
            $table->string('condition_operator', 10)->default('equals'); // equals | filled
            $table->string('condition_value', 100)->nullable();
            $table->string('environment', 100)->nullable();
            $table->boolean('is_active')->default(true);
            $table->boolean('without_overlapping')->default(true);
            $table->timestamps();
            $table->softDeletes();
        });

        Schema::create('scheduled_task_runs', function (Blueprint $table) {
            $table->id();
            $table->foreignId('scheduled_task_id')->constrained()->cascadeOnDelete();
            $table->string('trigger', 10);
            $table->string('status', 10);
            $table->timestamp('started_at');
            $table->timestamp('finished_at')->nullable();
            $table->unsignedInteger('duration_ms')->nullable();
            $table->text('output')->nullable();
            $table->index(['scheduled_task_id', 'id']);
        });
    }

    public function down()
    {
        Schema::dropIfExists('scheduled_task_runs');
        Schema::dropIfExists('scheduled_tasks');
    }
};
