<?php

use PhpCsFixerCustomFixers\Fixer\MultilinePromotedPropertiesFixer;

$finder = PhpCsFixer\Finder::create()
    ->exclude('scratchpad')
    ->in(__DIR__ . '/src')
    ->in(__DIR__ . '/tests')
    ->in(__DIR__ . '/tools')
;

$config = new PhpCsFixer\Config();
return $config
    ->setRiskyAllowed(true)
    // Allow running on PHP versions newer than PHP CS Fixer officially supports (e.g. PHP 8.6)
    ->setUnsupportedPhpVersionAllowed(true)
    ->registerCustomFixers(new PhpCsFixerCustomFixers\Fixers())
    ->setRules([
        '@PSR1' => true,
        '@PSR2' => true,
        '@Symfony' => true,
        '@Symfony:risky' => true,
        'array_syntax' => ['syntax' => 'short'],
        'no_useless_else' => true,
        'no_useless_return' => true,
        'ordered_imports' => true,
        'phpdoc_order' => true,
        'strict_comparison' => true,
        'phpdoc_align' => false,
        'phpdoc_to_comment' => false,
        'native_function_invocation' => false,
        MultilinePromotedPropertiesFixer::name() => true,
        'trailing_comma_in_multiline' => ['elements' => ['arrays', 'arguments', 'parameters']],
    ])
    ->setFinder($finder)
;
