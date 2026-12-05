<?php
use Illuminate\Support\Facades\Artisan;
Artisan::command('about-store', function () {
    $this->info('Stationery Hub BD is ready for local development.');
});