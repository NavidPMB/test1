<?php
get_header();
?>
<main class="site-main">
  <section class="hero">
    <h1><?php bloginfo('name'); ?></h1>
    <p><?php bloginfo('description'); ?></p>
    <p>
      Willkommen bei <strong>leonTheme</strong>. Dieses lokale WordPress-Setup wurde per Docker und wp-cli installiert.
    </p>
    <p>
      <a href="<?php echo esc_url(admin_url()); ?>">Zum Admin-Bereich</a>
    </p>
  </section>
</main>
<?php
get_footer();
