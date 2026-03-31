<?php
defined('MOODLE_INTERNAL') || die();

/**
 * Returns a greeting message.
 *
 * @param string $name
 * @return string
 */
function local_myplugin_greet(string $name): string {
    if (empty(trim($name))) {
        throw new \InvalidArgumentException('Name cannot be empty.');
    }
    return "Hello, {$name}! Welcome to Moodle.";
}

/**
 * Returns the plugin version.
 *
 * @return string
 */
function local_myplugin_get_version(): string {
    return '1.0.0';
}
