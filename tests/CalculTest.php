<?php

namespace App\Tests;

use PHPUnit\Framework\TestCase;

class CalculTest extends TestCase
{
    public function testAddition(): void
    {
        $resultat = 5 + 3;

        $this->assertEquals(8, $resultat);
    }
}
