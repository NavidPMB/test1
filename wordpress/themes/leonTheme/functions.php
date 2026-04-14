<?php
function leontheme_enqueue_assets(): void
{
    wp_enqueue_style('leontheme-style', get_stylesheet_uri(), [], '1.0.0');
}
add_action('wp_enqueue_scripts', 'leontheme_enqueue_assets');

function leontheme_setup(): void
{
    add_theme_support('title-tag');
    add_theme_support('post-thumbnails');
}
add_action('after_setup_theme', 'leontheme_setup');
