<?php
namespace local_myplugin\tests;

class lib_test extends \PHPUnit\Framework\TestCase {

    protected function setUp(): void {
        parent::setUp();
        if (!defined('MOODLE_INTERNAL')) {
            define('MOODLE_INTERNAL', true);
        }
        require_once __DIR__ . '/../lib.php';
    }

    public function test_greet_returns_correct_message(): void {
        $result = local_myplugin_greet('Maria');
        $this->assertSame('Hello, Maria! Welcome to Moodle.', $result);
    }

    public function test_greet_throws_on_empty_name(): void {
        $this->expectException(\InvalidArgumentException::class);
        local_myplugin_greet('');
    }

    public function test_get_version_returns_string(): void {
        $version = local_myplugin_get_version();
        $this->assertIsString($version);
        $this->assertNotEmpty($version);
    }
}
