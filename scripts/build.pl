use strict;
use warnings;
use utf8;
use JSON::PP;
use HTML::Entities qw(encode_entities decode_entities);
use File::Path qw(make_path);
use File::Basename qw(dirname);
use Encode qw(decode encode);
use POSIX qw(strftime);
use Time::Local qw(timegm);

binmode STDOUT, ':encoding(UTF-8)';
binmode STDERR, ':encoding(UTF-8)';

my $months = [qw(Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec)];

my $project_root = dirname(dirname(__FILE__));
chdir $project_root or die "Cannot enter $project_root: $!";

sub read_raw {
    my ($path) = @_;
    open my $fh, '<:raw', $path or die "Cannot read $path: $!";
    local $/;
    return <$fh>;
}

sub read_utf8 {
    my ($path) = @_;
    return decode('UTF-8', read_raw($path));
}

sub write_raw {
    my ($path, $content) = @_;
    make_path(dirname($path));
    open my $fh, '>:raw', $path or die "Cannot write $path: $!";
    print {$fh} $content;
    close $fh or die "Cannot close $path: $!";
}

sub write_utf8 {
    my ($path, $content) = @_;
    write_raw($path, encode('UTF-8', $content));
}

sub h {
    my ($value) = @_;
    return '' unless defined $value;
    my $text = $value;
    $text =~ s/&/&amp;/g;
    $text =~ s/</&lt;/g;
    $text =~ s/>/&gt;/g;
    $text =~ s/"/&quot;/g;
    $text =~ s/'/&#39;/g;
    return $text;
}

sub json_encode {
    my ($value) = @_;
    return JSON::PP->new->utf8->canonical->encode($value);
}

sub parse_date {
    my ($iso) = @_;
    my ($year, $month, $day) = split /-/, $iso;
    return ($year, $month, $day);
}

sub format_date {
    my ($iso, $chinese) = @_;
    my ($year, $month, $day) = parse_date($iso);
    $month = int($month);
    $day = int($day);
    return $chinese ? "${year}年${month}月${day}日" : "$day $months->[$month - 1] $year";
}

sub format_rfc822 {
    my ($iso) = @_;
    my ($year, $month, $day) = parse_date($iso);
    my $epoch = timegm(0, 0, 12, $day, $month - 1, $year);
    return strftime('%a, %d %b %Y %H:%M:%S +0000', gmtime($epoch));
}

sub format_reading {
    my ($minutes, $chinese) = @_;
    if ($minutes >= 60) {
        my $hours = int($minutes / 60);
        my $remainder = $minutes % 60;
        my $english = $remainder ? "$hours hr $remainder min read" : "$hours hr read";
        my $zh = $remainder ? "$hours 小時 $remainder 分鐘閱讀" : "$hours 小時閱讀";
        return $chinese ? $zh : $english;
    }
    return $chinese ? "$minutes 分鐘閱讀" : "$minutes min read";
}

sub language_label {
    my ($chinese) = @_;
    return $chinese ? '繁體中文' : 'Traditional Chinese';
}

sub collection_for {
    my ($slug, $collections) = @_;
    return undef unless $slug;
    for my $collection (@$collections) {
        return $collection if $collection->{slug} eq $slug;
    }
    return undef;
}

sub tag_slugs {
    my ($post) = @_;
    return join ' ', map { $_->{slug} } @{$post->{tags} || []};
}

sub tag_labels {
    my ($post, $chinese) = @_;
    return join ' ', map { $chinese ? $_->{labelZh} : $_->{label} } @{$post->{tags} || []};
}

sub strip_html {
    my ($html) = @_;
    $html =~ s/<script\b[^>]*>.*?<\/script>//gis;
    $html =~ s/<style\b[^>]*>.*?<\/style>//gis;
    $html =~ s/<[^>]+>/ /g;
    $html = decode_entities($html);
    $html =~ s/\s+/ /g;
    $html =~ s/^\s+|\s+$//g;
    return $html;
}

sub render_header {
    my ($root, $page) = @_;
    my $essays_active = $page eq 'index' ? ' aria-current="page"' : '';
    my $archive_active = $page eq 'archive' ? ' aria-current="page"' : '';
    return <<"HTML";
<a class="skip-link" href="#main" data-i18n="skip">Skip to content</a>
<header class="site-header">
  <div class="header-inner">
    <a class="brand" href="${root}index.html" aria-label="Wenxuan Xu's Blog home">
      <img class="brand-mark" src="${root}favicon/apple-touch-icon.png" width="44" height="44" alt="">
      <span class="brand-type">
        <span class="brand-name">Wenxuan Xu</span>
        <span class="brand-domain">blog.wenxuanxu.uk</span>
      </span>
    </a>
    <nav class="primary-nav" aria-label="Primary" data-i18n-aria="primary">
      <a href="${root}index.html#essays"$essays_active data-i18n="navEssays">Essays</a>
      <a href="${root}index.html#archive"$archive_active data-i18n="navArchive">Archive</a>
    </nav>
    <div class="header-actions">
      <button class="icon-button" type="button" data-open-search aria-label="Search" data-i18n-aria="search">
        <svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="6.5"></circle><path d="m16 16 4.5 4.5"></path></svg>
      </button>
      <button class="icon-button" type="button" data-theme-toggle aria-label="Toggle colour theme" data-i18n-aria="theme">
        <svg class="theme-icon" viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="12" r="4"></circle><path d="M12 2v2M12 20v2M2 12h2M20 12h2M4.9 4.9l1.4 1.4M17.7 17.7l1.4 1.4M19.1 4.9l-1.4 1.4M6.3 17.7l-1.4 1.4"></path></svg>
      </button>
      <button class="language-toggle" type="button" data-lang-toggle aria-label="Switch language">
        <span class="lang-en">EN</span><span class="lang-divider">/</span><span class="lang-zh">中文</span>
      </button>
    </div>
  </div>
</header>
HTML
}

sub render_search_dialog {
    return <<"HTML";
<dialog class="search-dialog" id="search-dialog" aria-labelledby="search-dialog-title">
  <div class="search-dialog-shell">
    <div class="search-dialog-heading">
      <div>
        <p class="eyebrow" data-i18n="searchEyebrow">SITE SEARCH</p>
        <h2 id="search-dialog-title" data-i18n="searchTitle">Search the blog</h2>
      </div>
      <button class="icon-button" type="button" data-close-search aria-label="Close search" data-i18n-aria="close">
        <svg viewBox="0 0 24 24" aria-hidden="true"><path d="m6 6 12 12M18 6 6 18"></path></svg>
      </button>
    </div>
    <label class="search-field search-field-large">
      <svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="6.5"></circle><path d="m16 16 4.5 4.5"></path></svg>
      <input id="global-search-input" type="search" autocomplete="off" placeholder="Search titles, tags, or full text…" data-i18n-placeholder="searchPlaceholder" aria-label="Search the blog" data-i18n-aria="search">
      <kbd>ESC</kbd>
    </label>
    <p class="search-help" data-i18n="searchHelp">Searches English and Traditional Chinese across every essay.</p>
    <div class="search-results" id="global-search-results" aria-live="polite"></div>
  </div>
</dialog>
HTML
}

sub render_footer {
    my ($root, $site) = @_;
    my $year = 2026;
    return <<"HTML";
<footer class="site-footer">
  <div class="footer-inner">
    <div class="footer-brand">
      <img src="${root}favicon/apple-touch-icon.png" width="36" height="36" alt="">
      <div>
        <p class="footer-name">Wenxuan Xu</p>
        <p class="footer-tagline" data-i18n="footerTagline">Essays, reading notes, and research in progress.</p>
      </div>
    </div>
    <nav class="footer-links" aria-label="Footer" data-i18n-aria="footer">
      <a href="${root}rss.xml" target="_blank" rel="noopener">RSS</a>
      <a href="$site->{mainSite}" target="_blank" rel="noopener" data-i18n="mainSite">Main website</a>
      <a href="$site->{github}" target="_blank" rel="noopener">GitHub</a>
    </nav>
    <p class="copyright">© $year Wenxuan Xu</p>
  </div>
</footer>
HTML
}

sub render_document {
    my (%args) = @_;
    my $root = $args{root} || '';
    my $page = $args{page} || 'index';
    my $title = $args{title} || "Wenxuan Xu's Blog";
    my $description = $args{description} || '';
    my $canonical = $args{canonical} || '';
    my $json_ld = $args{json_ld} || '';
    my $body_class = $args{body_class} || '';
    my $content = $args{content} || '';
    my $site = $args{site};
    my $head_extra = $args{head_extra} || '';
    my $scripts = $args{scripts} || '';
    return <<"HTML";
<!doctype html>
<html lang="en" data-theme="dark">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="color-scheme" content="dark light">
  <title>${title}</title>
  <meta name="description" content="${description}">
  <meta name="author" content="$site->{author}">
  <meta property="og:type" content="$args{og_type}">
  <meta property="og:title" content="${title}">
  <meta property="og:description" content="${description}">
  <meta property="og:url" content="${canonical}">
  <meta property="og:site_name" content="Wenxuan Xu's Blog">
  <meta name="twitter:card" content="summary_large_image">
  <link rel="canonical" href="${canonical}">
  <link rel="icon" href="${root}favicon/favicon.ico" sizes="any">
  <link rel="icon" type="image/png" sizes="32x32" href="${root}favicon/favicon-32x32.png">
  <link rel="apple-touch-icon" href="${root}favicon/apple-touch-icon.png">
  <link rel="manifest" href="${root}manifest.webmanifest">
  <link rel="alternate" type="application/rss+xml" title="Wenxuan Xu's Blog RSS" href="${root}rss.xml">
  <link rel="preload" href="${root}assets/styles.css" as="style">
  <link rel="stylesheet" href="${root}assets/styles.css">
  <script>try{var t=localStorage.getItem('wxb-theme');if(t==='light'||t==='dark')document.documentElement.dataset.theme=t}catch(e){}</script>
  $head_extra
  $json_ld
</head>
<body class="$body_class" data-root="$root" data-page="$page">
  $args{header}
  <main id="main">
    $content
  </main>
  $args{footer}
  $args{search_dialog}
  <div class="reading-progress" aria-hidden="true"><span></span></div>
  <script src="${root}assets/search-index.js"></script>
  <script src="${root}assets/app.js" defer></script>
  $scripts
</body>
</html>
HTML
}

sub render_index {
    my ($data, $site) = @_;
    my $posts = $data->{posts};
    my $collections = $data->{collections};
    my $root = '';

    my %year_posts;
    for my $post (@$posts) {
        my ($year) = parse_date($post->{date});
        push @{$year_posts{$year}}, $post;
    }

    my $stream = '';
    for my $year (sort { $b <=> $a } keys %year_posts) {
        my $items = $year_posts{$year};
        $stream .= '<section class="year-group" data-year-block="' . h($year) . '">';
        $stream .= '<div class="year-heading"><h2>' . h($year) . '</h2><span data-year-count>' . scalar(@$items) . ' essays</span></div>';
        for my $post (@$items) {
            my ($post_year, $month) = parse_date($post->{date});
            my $month_key = "$post_year-$month";
            my $collection = collection_for($post->{collection}, $collections);
            my $collection_label = $collection ? $collection->{title} : '';
            my $tags = tag_labels($post, 0);
            my $reading = format_reading($post->{readingMinutes}, 0);
            $stream .= <<"HTML";
<article class="post-card" data-post data-post-slug="$post->{slug}" data-language="$post->{language}" data-tags="@{[tag_slugs($post)]}" data-collection="$post->{collection}" data-month="$month_key" data-minutes="$post->{readingMinutes}">
  <a class="post-card-link" href="$post->{path}">
    <time class="post-date" datetime="$post->{date}" data-date="$post->{date}">@{[format_date($post->{date}, 0)]}</time>
    <div class="post-card-body">
      <div class="post-card-kicker">
        <span class="language-badge" title="Traditional Chinese">繁</span>@{[$collection_label ? "\n        $collection_label" : '']}
      </div>
      <h3 class="post-title" data-title-en="@{[h($post->{titleEn})]}" data-title-zh="@{[h($post->{title})]}">$post->{titleEn}</h3>
      <p class="post-excerpt" data-excerpt-en="@{[h($post->{excerptEn})]}" data-excerpt-zh="@{[h($post->{excerpt})]}">$post->{excerptEn}</p>
      <div class="post-card-footer">
        <span class="reading-time">$reading</span>
        <span class="post-tags">$tags</span>
      </div>
    </div>
    <span class="post-arrow" aria-hidden="true">↗</span>
  </a>
</article>
HTML
        }
        $stream .= '</section>';
    }

    my $collections_html = '';
    for my $collection (@$collections) {
        my $count = grep { $_->{collection} eq $collection->{slug} } @$posts;
        $collections_html .= <<"HTML";
<button class="collection-row" type="button" data-filter="collection" data-value="$collection->{slug}">
  <span><strong data-title-en="$collection->{title}" data-title-zh="$collection->{titleZh}">$collection->{title}</strong><small data-description-en="$collection->{description}" data-description-zh="$collection->{descriptionZh}">$collection->{description}</small></span>
  <span class="collection-count">$count</span>
</button>
HTML
    }

    my %tags;
    for my $post (@$posts) {
        for my $tag (@{$post->{tags}}) {
            $tags{$tag->{slug}} ||= $tag;
        }
    }
    my $tags_html = '';
    for my $slug (sort keys %tags) {
        my $tag = $tags{$slug};
        my $count = grep { my $found = 0; for my $item (@{$_->{tags}}) { $found = 1 if $item->{slug} eq $slug } $found } @$posts;
        $tags_html .= '<button class="tag-chip" type="button" data-filter="tag" data-value="' . h($slug) . '" data-label-en="' . h($tag->{label}) . '" data-label-zh="' . h($tag->{labelZh}) . '">#' . h($tag->{label}) . '<span>' . $count . '</span></button>';
    }

    my %archive;
    for my $post (@$posts) {
        my ($year, $month) = parse_date($post->{date});
        push @{$archive{$year}{$month}}, $post;
    }
    my $archive_html = '';
    for my $year (sort { $b <=> $a } keys %archive) {
        $archive_html .= '<div class="archive-year"><h3>' . h($year) . '</h3>';
        for my $month (sort { $b <=> $a } keys %{$archive{$year}}) {
            my $count = scalar @{$archive{$year}{$month}};
            $archive_html .= '<button type="button" data-filter="month" data-value="' . h("$year-$month") . '"><span>' . h($months->[$month - 1]) . '</span><span>' . $count . '</span></button>';
        }
        $archive_html .= '</div>';
    }

    my $content = <<"HTML";
<section class="hero">
  <div class="constellation" aria-hidden="true">
    <svg viewBox="0 0 1200 520" preserveAspectRatio="none">
      <path d="M80 410 260 300 430 350 620 180 810 250 1030 90M260 300 350 120 620 180 760 410 1030 90"></path>
      <g><circle cx="80" cy="410" r="2"></circle><circle cx="260" cy="300" r="3"></circle><circle cx="350" cy="120" r="2"></circle><circle cx="430" cy="350" r="2"></circle><circle cx="620" cy="180" r="3"></circle><circle cx="760" cy="410" r="2"></circle><circle cx="810" cy="250" r="2"></circle><circle cx="1030" cy="90" r="3"></circle></g>
    </svg>
  </div>
  <div class="hero-inner">
    <p class="eyebrow" data-i18n="heroEyebrow">ESSAYS · NOTES · RESEARCH</p>
    <h1 data-i18n="heroTitle">Wenxuan Xu's Blog</h1>
    <p class="hero-description" data-i18n="heroDescription">Essays, reading notes, and research in progress. Each piece is published in the language in which it was written.</p>
    <div class="hero-meta">
      <span><strong>@{[scalar @$posts]}</strong> <span data-i18n="essays">essays</span></span>
      <span>English + 繁體中文</span>
      <a href="rss.xml" target="_blank" rel="noopener"><span class="rss-dot"></span>RSS</a>
    </div>
  </div>
</section>
<section class="blog-shell" id="essays">
  <div class="blog-toolbar">
    <label class="search-field">
      <svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="6.5"></circle><path d="m16 16 4.5 4.5"></path></svg>
      <input id="inline-search" type="search" autocomplete="off" placeholder="Search essays, topics, or full text…" data-i18n-placeholder="searchPlaceholder" aria-label="Search essays" data-i18n-aria="searchEssays">
      <kbd>⌘ K</kbd>
    </label>
    <div class="language-filters" role="group" aria-label="Filter by language" data-i18n-aria="filterLanguage">
      <button class="filter-chip is-active" type="button" data-language-filter="all" aria-pressed="true" data-i18n="allLanguages">All languages</button>
      <button class="filter-chip" type="button" data-language-filter="en" aria-pressed="false">English</button>
      <button class="filter-chip" type="button" data-language-filter="zh-Hant" aria-pressed="false">繁體中文</button>
    </div>
  </div>
  <div class="active-filters" hidden>
    <span class="active-filter-label" data-i18n="filteredBy">Filtered by</span>
    <div class="active-filter-list"></div>
    <button type="button" class="clear-filters" data-i18n="clearFilters">Clear all</button>
  </div>
  <div class="blog-layout">
    <div class="post-stream" id="post-stream">
      $stream
      <div class="empty-state" hidden>
        <p class="eyebrow" data-i18n="noMatches">NO MATCHES</p>
        <h2 data-i18n="noResultsTitle">No essays found</h2>
        <p data-i18n="noResultsText">Try another search term or clear the active filters.</p>
        <button class="button button-primary" type="button" data-clear-filters data-i18n="clearFilters">Clear all</button>
      </div>
    </div>
    <aside class="blog-sidebar">
      <section class="sidebar-section" aria-labelledby="collections-title">
        <div class="sidebar-heading"><h2 id="collections-title" data-i18n="collections">Collections</h2><span>02</span></div>
        <div class="collection-list">$collections_html</div>
      </section>
      <section class="sidebar-section" aria-labelledby="tags-title">
        <div class="sidebar-heading"><h2 id="tags-title" data-i18n="tags">Tags</h2><span>@{[scalar keys %tags]}</span></div>
        <div class="tag-list">$tags_html</div>
      </section>
      <section class="sidebar-section archive-section" id="archive" aria-labelledby="archive-title">
        <div class="sidebar-heading"><h2 id="archive-title" data-i18n="archive">Archive</h2><span data-i18n="byMonth">BY MONTH</span></div>
        $archive_html
      </section>
      <section class="rss-card">
        <span class="rss-symbol" aria-hidden="true">◔</span>
        <div><h2 data-i18n="rssTitle">Follow by RSS</h2><p data-i18n="rssDescription">Full-text essays, wherever you read.</p></div>
        <a href="rss.xml" target="_blank" rel="noopener" data-i18n="subscribe">Subscribe →</a>
      </section>
    </aside>
  </div>
</section>
HTML

    my $description = $site->{description};
    my $json_ld = JSON::PP->new->utf8->canonical->pretty->encode({
        '@context' => 'https://schema.org',
        '@type' => 'Blog',
        name => $site->{title},
        url => $site->{url} . '/',
        description => $description,
        inLanguage => ['en', 'zh-Hant'],
        author => { '@type' => 'Person', name => $site->{author}, url => $site->{mainSite} }
    });
    $json_ld = '<script type="application/ld+json">' . $json_ld . '</script>';

    return render_document(
        root => $root,
        page => 'index',
        title => $site->{title},
        description => $description,
        canonical => $site->{url} . '/',
        og_type => 'website',
        json_ld => $json_ld,
        site => $site,
        header => render_header($root, 'index'),
        footer => render_footer($root, $site),
        search_dialog => render_search_dialog(),
        content => $content,
    );
}

sub render_article {
    my ($data, $site, $post, $post_index) = @_;
    my $root = '../../';
    my $posts = $data->{posts};
    my $body = read_utf8('content/posts/' . $post->{file});
    my $collection = collection_for($post->{collection}, $data->{collections});
    my $collection_html = '';
    if ($collection) {
        $collection_html = '<a class="collection-badge" href="' . $root . 'index.html#collection=' . h($collection->{slug}) . '">' . h($collection->{title}) . '</a>';
    }

    my $tags_html = '';
    for my $tag (@{$post->{tags}}) {
        $tags_html .= '<a class="tag-chip" href="' . $root . 'index.html#tag=' . h($tag->{slug}) . '" data-label-en="' . h($tag->{label}) . '" data-label-zh="' . h($tag->{labelZh}) . '">#' . h($tag->{label}) . '</a>';
    }

    my $newer = $post_index > 0 ? $posts->[$post_index - 1] : undef;
    my $older = $post_index < $#$posts ? $posts->[$post_index + 1] : undef;
    my $post_nav = '<nav class="post-navigation" aria-label="Essay navigation" data-i18n-aria="postNavigation">';
    if ($newer) {
        $post_nav .= '<a class="post-nav-link" href="' . $root . $newer->{path} . '"><span data-i18n="newerEssay">← Newer essay</span><strong data-title-en="' . h($newer->{titleEn}) . '" data-title-zh="' . h($newer->{title}) . '">' . h($newer->{titleEn}) . '</strong></a>';
    } else {
        $post_nav .= '<span></span>';
    }
    if ($older) {
        $post_nav .= '<a class="post-nav-link post-nav-next" href="' . $root . $older->{path} . '"><span data-i18n="olderEssay">Older essay →</span><strong data-title-en="' . h($older->{titleEn}) . '" data-title-zh="' . h($older->{title}) . '">' . h($older->{titleEn}) . '</strong></a>';
    }
    $post_nav .= '</nav>';

    my $citation = 'Xu, Wenxuan. "' . $post->{titleEn} . '." Wenxuan Xu\'s Blog, ' . format_date($post->{date}, 0) . '. ' . $site->{url} . '/' . $post->{path};
    my $cover = $root . $post->{cover};
    my $cover_width = $post->{coverWidth} || 1600;
    my $cover_height = $post->{coverHeight} || 1000;
    my $reading = format_reading($post->{readingMinutes}, 0);
    my $published = format_date($post->{date}, 0);
    my $updated = format_date($post->{updated}, 0);

    my $content = <<"HTML";
<article class="article-page"
  data-poster-slug="$post->{slug}"
  data-poster-title="@{[h($post->{title})]}"
  data-poster-title-en="@{[h($post->{titleEn})]}"
  data-poster-excerpt="@{[h($post->{excerpt})]}"
  data-poster-excerpt-en="@{[h($post->{excerptEn})]}"
  data-poster-date="$post->{date}"
  data-poster-minutes="$post->{readingMinutes}"
  data-poster-cover="$cover"
  data-poster-url="$site->{url}/$post->{path}">
  <header class="article-header">
    <div class="article-header-inner">
      <nav class="breadcrumbs" aria-label="Breadcrumb" data-i18n-aria="breadcrumb">
        <a href="${root}index.html" data-i18n="blog">Blog</a><span>/</span>@{[$collection_html ? "\n        $collection_html" : '']}
      </nav>
      <div class="article-kicker"><span class="language-badge" title="Traditional Chinese">繁</span><span data-i18n="essay">Essay</span></div>
      <h1 data-title-zh="@{[h($post->{title})]}">$post->{title}</h1>
      <p class="article-english-title" data-title-en="@{[h($post->{titleEn})]}">$post->{titleEn}</p>
      <div class="article-meta">
        <span><span data-i18n="published">Published</span> <time datetime="$post->{date}" data-date="$post->{date}">$published</time></span>
        <span><span data-i18n="updated">Updated</span> <time datetime="$post->{updated}" data-date="$post->{updated}">$updated</time></span>
        <span class="article-reading" data-minutes="$post->{readingMinutes}">$reading</span>
        <span>繁體中文</span>
      </div>
      <button class="button button-secondary poster-share-button" type="button" data-share-poster>
        <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 16V3m0 0L7 8m5-5 5 5M5 13v6a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2v-6"></path></svg>
        <span data-i18n="sharePoster">Share poster</span>
      </button>
    </div>
  </header>
  <figure class="article-cover">
    <img src="$cover" alt="@{[h($post->{coverAlt})]}" width="$cover_width" height="$cover_height" decoding="async">
  </figure>
  <div class="article-layout">
    <div class="article-main">
      <div class="article-body prose" lang="zh-Hant">
        $body
      </div>
      <div class="article-end">
        <p class="eyebrow" data-i18n="tags">Tags</p>
        <div class="tag-list">$tags_html</div>
      </div>
      <details class="citation-box">
        <summary><span data-i18n="citation">Citation</span><span data-i18n="chicago">Chicago</span></summary>
        <pre id="citation-text">@{[h($citation)]}</pre>
        <button class="button button-secondary" type="button" data-copy-citation data-i18n="copyCitation">Copy citation</button>
      </details>
      $post_nav
      <a class="back-to-blog" href="${root}index.html"><span data-i18n="allEssays">← All essays</span></a>
    </div>
    <aside class="article-sidebar">
      <section class="sidebar-section toc-section">
        <div class="sidebar-heading"><h2 data-i18n="onThisPage">On this page</h2></div>
        <nav id="article-toc" aria-label="Table of contents" data-i18n-aria="toc"></nav>
      </section>
      <section class="sidebar-section article-search-section">
        <div class="sidebar-heading"><h2 data-i18n="findInEssay">Find in essay</h2></div>
        <label class="search-field search-field-small">
          <svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="6.5"></circle><path d="m16 16 4.5 4.5"></path></svg>
          <input id="article-search-input" type="search" autocomplete="off" placeholder="Search this essay…" data-i18n-placeholder="searchEssay" aria-label="Search this essay" data-i18n-aria="searchEssay">
        </label>
        <div class="article-search-results" id="article-search-results" aria-live="polite"></div>
      </section>
      <section class="reader-controls" aria-labelledby="reader-title">
        <div class="sidebar-heading"><h2 id="reader-title" data-i18n="reading">Reading</h2><span>Aa</span></div>
        <div class="reader-buttons">
          <button type="button" data-reader="smaller" aria-label="Decrease text size" data-i18n-aria="decreaseText">A−</button>
          <button type="button" data-reader="reset" data-i18n="reset">Reset</button>
          <button type="button" data-reader="larger" aria-label="Increase text size" data-i18n-aria="increaseText">A+</button>
        </div>
      </section>
      <a class="sidebar-rss" href="${root}rss.xml" target="_blank" rel="noopener"><span class="rss-dot"></span><span data-i18n="rssTitle">Follow by RSS</span><span>↗</span></a>
    </aside>
  </div>
</article>
<dialog class="poster-dialog" id="poster-dialog" aria-labelledby="poster-dialog-title">
  <div class="poster-dialog-heading">
    <div>
      <p class="eyebrow" data-i18n="posterDialogEyebrow">ESSAY POSTER</p>
      <h2 id="poster-dialog-title" data-i18n="posterDialogTitle">Share this essay</h2>
    </div>
    <button class="icon-button" type="button" data-close-poster aria-label="Close poster" data-i18n-aria="closePoster">
      <svg viewBox="0 0 24 24" aria-hidden="true"><path d="m6 6 12 12M18 6 6 18"></path></svg>
    </button>
  </div>
  <div class="poster-dialog-layout">
    <div class="poster-preview-frame">
      <img id="poster-preview" alt="" hidden>
      <p class="poster-preview-placeholder" id="poster-preview-placeholder" data-i18n="posterPreparing">Preparing your poster…</p>
    </div>
    <div class="poster-dialog-controls">
      <p class="poster-dialog-description" data-i18n="posterDialogText">Download a portrait poster or share it directly. The QR code opens this essay.</p>
      <div class="poster-dialog-actions">
        <button class="button button-primary" type="button" data-download-poster disabled><span data-i18n="downloadPoster">Download PNG</span><span aria-hidden="true">↓</span></button>
        <button class="button button-secondary" type="button" data-native-share hidden><span data-i18n="shareImage">Share image</span><span aria-hidden="true">↗</span></button>
      </div>
      <p class="poster-status" id="poster-status" role="status" aria-live="polite"></p>
      <p class="poster-spec">1080 px · PNG · QR</p>
    </div>
  </div>
</dialog>
HTML

    my $canonical = $site->{url} . '/' . $post->{path};
    my $description = $post->{excerptEn};
    my $image = $site->{url} . '/' . $post->{cover};
    my $json_ld = JSON::PP->new->utf8->canonical->pretty->encode({
        '@context' => 'https://schema.org',
        '@type' => 'BlogPosting',
        headline => $post->{title},
        alternativeHeadline => $post->{titleEn},
        description => $description,
        datePublished => $post->{date},
        dateModified => $post->{updated},
        inLanguage => $post->{language},
        url => $canonical,
        image => $image,
        author => { '@type' => 'Person', name => $site->{author}, url => $site->{mainSite} },
        publisher => { '@type' => 'Person', name => $site->{author} },
        keywords => join(', ', map { $_->{label} } @{$post->{tags}}),
        mainEntityOfPage => $canonical,
        isPartOf => { '@type' => 'Blog', name => $site->{title}, url => $site->{url} . '/' }
    });
    $json_ld = '<script type="application/ld+json">' . $json_ld . '</script>';
    my $head_extra = '<meta property="og:image" content="' . h($image) . '"><meta property="article:published_time" content="' . $post->{date} . '"><meta property="article:modified_time" content="' . $post->{updated} . '">';

    return render_document(
        root => $root,
        page => 'article',
        title => $post->{titleEn} . " — Wenxuan Xu's Blog",
        description => $description,
        canonical => $canonical,
        og_type => 'article',
        json_ld => $json_ld,
        head_extra => $head_extra,
        body_class => 'article-page-body',
        site => $site,
        header => render_header($root, 'article'),
        footer => render_footer($root, $site),
        search_dialog => render_search_dialog(),
        content => $content,
        scripts => '<script src="' . $root . 'assets/vendor/qrcode.min.js" defer></script>',
    );
}

sub render_rss {
    my ($data, $site) = @_;
    my $posts = $data->{posts};
    my $items = '';
    for my $post (@$posts) {
        my $body = read_utf8('content/posts/' . $post->{file});
        $body =~ s{\.\./\.\./images/}{$site->{url}/images/}g;
        $body =~ s{href="/}{href="$site->{url}/}g;
        my $link = $site->{url} . '/' . $post->{path};
        my $categories = join '', map { '<category>' . h($_->{label}) . '</category>' } @{$post->{tags}};
        $items .= <<"XML";
    <item>
      <title>@{[h($post->{titleEn})]}</title>
      <link>$link</link>
      <guid isPermaLink="true">$link</guid>
      <pubDate>@{[format_rfc822($post->{date})]}</pubDate>
      <dc:creator>$site->{author}</dc:creator>
      <description>@{[h($post->{excerptEn})]}</description>
      $categories
      <content:encoded><![CDATA[$body]]></content:encoded>
    </item>
XML
    }
    return <<"XML";
<?xml version="1.0" encoding="UTF-8"?>
<rss version="2.0" xmlns:atom="http://www.w3.org/2005/Atom" xmlns:content="http://purl.org/rss/1.0/modules/content/" xmlns:dc="http://purl.org/dc/elements/1.1/">
  <channel>
    <title>$site->{title}</title>
    <link>$site->{url}/</link>
    <description>$site->{description}</description>
    <language>en</language>
    <managingEditor>$site->{email} ($site->{author})</managingEditor>
    <webMaster>$site->{email}</webMaster>
    <lastBuildDate>@{[format_rfc822($posts->[0]{updated})]}</lastBuildDate>
    <atom:link href="$site->{url}/rss.xml" rel="self" type="application/rss+xml" />
    $items
  </channel>
</rss>
XML
}

sub render_sitemap {
    my ($data, $site) = @_;
    my $urls = '    <url><loc>' . $site->{url} . '/</loc><changefreq>weekly</changefreq><priority>1.0</priority></url>';
    for my $post (@{$data->{posts}}) {
        $urls .= '    <url><loc>' . $site->{url} . '/' . $post->{path} . '</loc><lastmod>' . $post->{updated} . '</lastmod><changefreq>monthly</changefreq><priority>0.8</priority></url>';
    }
    return <<"XML";
<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
$urls
</urlset>
XML
}

my $data = JSON::PP->new->utf8->decode(read_raw('content/posts.json'));
my $site = $data->{site};

make_path('assets');
make_path('blog');

write_utf8('index.html', render_index($data, $site));

for my $index (0 .. $#{$data->{posts}}) {
    my $post = $data->{posts}[$index];
    my $path = $post->{path};
    make_path($path);
    write_utf8($path . 'index.html', render_article($data, $site, $post, $index));
}

my @search_index;
for my $post (@{$data->{posts}}) {
    my $body = read_utf8('content/posts/' . $post->{file});
    my $text = strip_html($body);
    push @search_index, {
        slug => $post->{slug},
        path => $post->{path},
        title => $post->{title},
        titleEn => $post->{titleEn},
        excerpt => $post->{excerpt},
        excerptEn => $post->{excerptEn},
        date => $post->{date},
        language => $post->{language},
        collection => $post->{collection},
        tags => join(' ', map { "$_->{label} $_->{labelZh} $_->{slug}" } @{$post->{tags}}),
        text => $text,
    };
}
write_raw('assets/search-index.js', 'window.BLOG_SEARCH_INDEX = ' . json_encode(\@search_index) . ";\n");
write_utf8('rss.xml', render_rss($data, $site));
write_utf8('sitemap.xml', render_sitemap($data, $site));
write_utf8('robots.txt', "User-agent: *\nAllow: /\nSitemap: $site->{url}/sitemap.xml\n");
write_utf8('manifest.webmanifest', json_encode({
    name => $site->{title},
    short_name => "Wenxuan Xu",
    description => $site->{description},
    start_url => './',
    display => 'standalone',
    background_color => '#0a0a0c',
    theme_color => '#0a0a0c',
    icons => [
        { src => 'favicon/favicon-32x32.png', sizes => '32x32', type => 'image/png' },
        { src => 'favicon/apple-touch-icon.png', sizes => '180x180', type => 'image/png' }
    ]
}));

print "Built index, " . scalar(@{$data->{posts}}) . " essays, RSS, sitemap, and search index.\n";
