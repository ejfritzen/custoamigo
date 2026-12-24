<?php

namespace App\Observers;

use App\Jobs\SendWelcomeEmail;
use App\Models\Administrator;

class UserObserver
{
    /**
     * Handle the user "created" event.
     *
     * @param  Administrator  $user
     * @return void
     */
    public function created(Administrator $user)
    {
        // Dispatching Job SendWelcomeEmail
        if (config('base.mail_welcome')){
            SendWelcomeEmail::dispatch($user);
        }
    }

    /**
     * Handle the user "updated" event.
     *
     * @param Administrator $administrator
     * @return void
     */
    public function updated(Administrator $administrator)
    {
        // Dispatching Job SendWelcomeEmail
        //SendWelcomeEmail::dispatch($administrator);
    }

    /**
     * Handle the user "deleted" event.
     *
     * @param  Administrator  $administrator
     * @return void
     */
    public function deleted(Administrator $administrator)
    {
        //
    }

    /**
     * Handle the user "restored" event.
     *
     * @param Administrator $administrator
     * @return void
     */
    public function restored(Administrator $administrator)
    {
        //
    }

    /**
     * Handle the user "force deleted" event.
     *
     * @param Administrator $administrator
     * @return void
     */
    public function forceDeleted(Administrator $administrator)
    {
        //
    }
}
