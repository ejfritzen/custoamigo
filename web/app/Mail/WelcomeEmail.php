<?php

namespace App\Mail;

use App\Models\Administrator;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Mail\Mailable;
use Illuminate\Queue\SerializesModels;

class WelcomeEmail extends Mailable
{
    use Queueable, SerializesModels;

    /**
     * @var Administrator
     */
    private $administrator;

    /**
     * Create a new message instance.
     *
     * @param Administrator $administrator
     */
    public function __construct(Administrator $administrator)
    {

        $this->administrator = $administrator;
    }

    /**
     * Build the message.
     *
     * @return $this
     */
    public function build()
    {
        //return $this->view('view.name');
        //dd($this->administrator->name);
        $companyName = config('base.company.name');
        $companyDescripton =  config('base.company.description');
        $subject = "[$companyName] Boas Vindas!!!'";
        return $this->markdown('emails.created.welcome')
            ->subject($subject)
            ->with([
                'user' => $this->administrator,
                'company' => [
                        'name' => $companyName,
                        'description' => $companyDescripton,
                    ],
            ]);
    }
}
