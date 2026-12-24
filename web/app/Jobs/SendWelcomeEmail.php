<?php

namespace App\Jobs;

use App\Mail\WelcomeEmail;
use App\Models\Administrator;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use Illuminate\Support\Facades\Mail;

class SendWelcomeEmail implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    /**
     * @var Administrator
     */
    private $administrator;

    /**
     * Create a new job instance.
     *
     * @param Administrator $administrator
     */
    public function __construct(Administrator $administrator)
    {
        //
        $this->administrator = $administrator;
    }

    /**
     * Execute the job.
     *
     * @return void
     */
    public function handle()
    {
        // Send email welcome user
        if (empty($this->administrator->email)) {
            return;
        }

        Mail::to($this->administrator->email)
            ->send(new WelcomeEmail($this->administrator));
    }

    public function failed(\Throwable $exception)
    {
        \Log::error("Job failed: " . $exception->getMessage());
        // Você pode reencaminhar para outra fila ou tomar alguma ação
    }
}
