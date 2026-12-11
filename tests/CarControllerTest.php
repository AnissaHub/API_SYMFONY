<?php

namespace App\Tests;

use Symfony\Bundle\FrameworkBundle\Test\WebTestCase;

class CarControllerTest extends WebTestCase
{
    public function testListCarsWithoutTokenReturnsSuccess(): void
    {
        $client = static::createClient();

        $client->jsonRequest('GET', '/api/cars');

        $this->assertResponseIsSuccessful();
    }
}
