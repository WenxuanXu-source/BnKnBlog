(() => {
  const translations = {
    en: {
      skip: 'Skip to content',
      primary: 'Primary',
      navEssays: 'Essays',
      navArchive: 'Archive',
      search: 'Search',
      searchEssays: 'Search essays',
      theme: 'Toggle colour theme',
      close: 'Close search',
      searchEyebrow: 'SITE SEARCH',
      searchTitle: 'Search the blog',
      searchPlaceholder: 'Search titles, tags, or full text…',
      searchHelp: 'Searches English and Traditional Chinese across every essay.',
      footerTagline: 'Essays, reading notes, and research in progress.',
      footer: 'Footer',
      mainSite: 'Main website',
      heroEyebrow: 'ESSAYS · NOTES · RESEARCH',
      heroTitle: "Wenxuan Xu's Blog",
      heroDescription: 'Essays, reading notes, and research in progress. Each piece is published in the language in which it was written.',
      essays: 'essays',
      filterLanguage: 'Filter by language',
      allLanguages: 'All languages',
      filteredBy: 'Filtered by',
      clearFilters: 'Clear all',
      noMatches: 'NO MATCHES',
      noResultsTitle: 'No essays found',
      noResultsText: 'Try another search term or clear the active filters.',
      collections: 'Collections',
      tags: 'Tags',
      byMonth: 'BY MONTH',
      archive: 'Archive',
      rssTitle: 'Follow by RSS',
      rssDescription: 'Full-text essays, wherever you read.',
      subscribe: 'Subscribe →',
      essay: 'Essay',
      published: 'Published',
      updated: 'Updated',
      postNavigation: 'Essay navigation',
      newerEssay: '← Newer essay',
      olderEssay: 'Older essay →',
      citation: 'Citation',
      chicago: 'Chicago',
      copyCitation: 'Copy citation',
      copied: 'Copied',
      allEssays: '← All essays',
      onThisPage: 'On this page',
      toc: 'Table of contents',
      findInEssay: 'Find in essay',
      searchEssay: 'Search this essay…',
      reading: 'Reading',
      decreaseText: 'Decrease text size',
      increaseText: 'Increase text size',
      reset: 'Reset',
      blog: 'Blog',
      breadcrumb: 'Breadcrumb',
      searchEmptyTitle: 'Nothing found',
      searchEmptyText: 'Try a broader term or another spelling.',
      searchResults: 'results',
      searchResult: 'result',
      articleMatches: 'matches in this essay',
      articleNoMatches: 'No matching passages.',
      sharePoster: 'Share poster',
      posterDialogEyebrow: 'ESSAY POSTER',
      posterDialogTitle: 'Share this essay',
      posterDialogText: 'Download a portrait poster or share it directly. The QR code opens this essay.',
      posterPreviewAlt: 'Poster preview for',
      closePoster: 'Close poster',
      downloadPoster: 'Download PNG',
      shareImage: 'Share image',
      posterPreparing: 'Preparing your poster…',
      posterReady: 'Your poster is ready to save or share.',
      posterError: 'The poster could not be created. Please try again.',
      posterDownloaded: 'Poster downloaded.',
      posterShared: 'Poster shared.',
      languageEnglish: 'English',
      languageChinese: '繁體中文'
    },
    zh: {
      skip: '跳至正文',
      primary: '主選單',
      navEssays: '文章',
      navArchive: '歸檔',
      search: '搜尋',
      searchEssays: '搜尋文章',
      theme: '切換色彩主題',
      close: '關閉搜尋',
      searchEyebrow: '全站搜尋',
      searchTitle: '搜尋博客',
      searchPlaceholder: '搜尋標題、標籤或全文……',
      searchHelp: '可同時搜尋英文與繁體中文全文。',
      footerTagline: '隨筆、閱讀筆記與持續中的研究。',
      footer: '頁尾',
      mainSite: '主網站',
      heroEyebrow: '隨筆 · 筆記 · 研究',
      heroTitle: '徐文軒的博客',
      heroDescription: '中國人文學科領域的隨筆、閱讀筆記與持續中的研究。每篇文章均以原作語言發表。',
      essays: '篇文章',
      filterLanguage: '按語言篩選',
      allLanguages: '全部語言',
      filteredBy: '目前篩選',
      clearFilters: '清除全部',
      noMatches: '沒有相符結果',
      noResultsTitle: '找不到文章',
      noResultsText: '請嘗試其他關鍵詞，或清除目前的篩選條件。',
      collections: '合集',
      tags: '標籤',
      byMonth: '按年月',
      archive: '歸檔',
      rssTitle: '透過 RSS 訂閱',
      rssDescription: '在你習慣的閱讀器中閱讀全文。',
      subscribe: '訂閱 →',
      essay: '文章',
      published: '發表於',
      updated: '更新於',
      postNavigation: '文章導覽',
      newerEssay: '← 較新的文章',
      olderEssay: '較舊的文章 →',
      citation: '引用方式',
      chicago: '芝加哥格式',
      copyCitation: '複製引用',
      copied: '已複製',
      allEssays: '← 全部文章',
      onThisPage: '本文目錄',
      toc: '文章目錄',
      findInEssay: '本文搜尋',
      searchEssay: '搜尋本文……',
      reading: '閱讀設定',
      decreaseText: '縮小字級',
      increaseText: '放大字級',
      reset: '重設',
      blog: '博客',
      breadcrumb: '麵包屑',
      searchEmptyTitle: '沒有找到結果',
      searchEmptyText: '請嘗試更廣泛的關鍵詞或另一種拼寫。',
      searchResults: '項結果',
      searchResult: '項結果',
      articleMatches: '處相符段落',
      articleNoMatches: '沒有相符的段落。',
      sharePoster: '分享海報',
      posterDialogEyebrow: '文章海報',
      posterDialogTitle: '分享這篇文章',
      posterDialogText: '下載直式海報，或直接分享給朋友。掃描二維碼即可打開本文。',
      posterPreviewAlt: '文章海報預覽：',
      closePoster: '關閉海報',
      downloadPoster: '下載 PNG',
      shareImage: '分享圖片',
      posterPreparing: '正在製作海報……',
      posterReady: '海報已產生，可下載或分享下方圖片。',
      posterError: '海報製作失敗，請再試一次。',
      posterDownloaded: '海報已下載。',
      posterShared: '海報已分享。',
      languageEnglish: 'English',
      languageChinese: '繁體中文'
    }
  };

  const root = document.body.dataset.root || '';
  const page = document.body.dataset.page || 'index';
  const params = new URLSearchParams(window.location.search);
  const storedLanguage = (() => {
    try { return localStorage.getItem('wxb-lang'); } catch (error) { return null; }
  })();
  let language = params.get('lang') === 'zh' || (!params.has('lang') && storedLanguage === 'zh') ? 'zh' : 'en';
  const state = { languageFilter: 'all', collection: '', tag: '', month: '', query: '' };
  const searchIndex = Array.isArray(window.BLOG_SEARCH_INDEX) ? window.BLOG_SEARCH_INDEX : [];
  const monthNames = {
    en: ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'],
    zh: ['1月', '2月', '3月', '4月', '5月', '6月', '7月', '8月', '9月', '10月', '11月', '12月']
  };

  const t = (key) => translations[language][key] || translations.en[key] || key;
  const normalize = (value) => String(value || '').normalize('NFKC').toLocaleLowerCase();
  const formatDate = (iso, short = false) => {
    const [year, month, day] = iso.split('-').map(Number);
    if (language === 'zh') return `${year}年${month}月${day}日`;
    const date = new Date(Date.UTC(year, month - 1, day, 12));
    return new Intl.DateTimeFormat('en-GB', {
      day: 'numeric',
      month: short ? 'short' : 'long',
      year: 'numeric',
      timeZone: 'UTC'
    }).format(date);
  };
  const formatReading = (minutes) => {
    if (minutes >= 60) {
      const hours = Math.floor(minutes / 60);
      const remainder = minutes % 60;
      return language === 'zh'
        ? `${hours} 小時${remainder ? ` ${remainder} 分鐘` : ''}閱讀`
        : `${hours} hr${remainder ? ` ${remainder} min` : ''} read`;
    }
    return language === 'zh' ? `${minutes} 分鐘閱讀` : `${minutes} min read`;
  };

  function setLanguage(nextLanguage) {
    language = nextLanguage === 'zh' ? 'zh' : 'en';
    document.documentElement.lang = language === 'zh' ? 'zh-Hant' : 'en';
    try { localStorage.setItem('wxb-lang', language); } catch (error) {}
    document.querySelectorAll('[data-i18n]').forEach((element) => {
      element.textContent = t(element.dataset.i18n);
    });
    document.querySelectorAll('[data-i18n-placeholder]').forEach((element) => {
      element.placeholder = t(element.dataset.i18nPlaceholder);
    });
    document.querySelectorAll('[data-i18n-aria]').forEach((element) => {
      element.setAttribute('aria-label', t(element.dataset.i18nAria));
    });
    document.querySelectorAll('[data-title-en][data-title-zh]').forEach((element) => {
      element.textContent = language === 'zh' ? element.dataset.titleZh : element.dataset.titleEn;
    });
    document.querySelectorAll('[data-excerpt-en][data-excerpt-zh]').forEach((element) => {
      element.textContent = language === 'zh' ? element.dataset.excerptZh : element.dataset.excerptEn;
    });
    document.querySelectorAll('[data-description-en][data-description-zh]').forEach((element) => {
      element.textContent = language === 'zh' ? element.dataset.descriptionZh : element.dataset.descriptionEn;
    });
    document.querySelectorAll('.tag-chip[data-label-en]').forEach((element) => {
      const count = element.querySelector('span');
      element.textContent = `${language === 'zh' ? element.dataset.labelZh : element.dataset.labelEn}${count ? '' : ''}`;
      if (count) element.append(count);
    });
    document.querySelectorAll('[data-date]').forEach((element) => {
      element.textContent = formatDate(element.dataset.date, element.classList.contains('post-date'));
    });
    document.querySelectorAll('.post-card[data-minutes] .reading-time').forEach((element) => {
      element.textContent = formatReading(Number(element.closest('.post-card').dataset.minutes));
    });
    document.querySelectorAll('.article-reading[data-minutes]').forEach((element) => {
      element.textContent = formatReading(Number(element.dataset.minutes));
    });
    if (page === 'index') {
      document.title = language === 'zh' ? '徐文軒的博客' : "Wenxuan Xu's Blog";
      applyFilters();
    }
    renderGlobalSearch(document.querySelector('#global-search-input')?.value || '');
    renderArticleSearch(document.querySelector('#article-search-input')?.value || '');
    if (document.querySelector('#poster-dialog')?.open) generatePoster();
  }

  function initTheme() {
    const toggle = document.querySelector('[data-theme-toggle]');
    if (!toggle) return;
    toggle.addEventListener('click', () => {
      const next = document.documentElement.dataset.theme === 'dark' ? 'light' : 'dark';
      document.documentElement.dataset.theme = next;
      try { localStorage.setItem('wxb-theme', next); } catch (error) {}
    });
  }

  function initLanguage() {
    document.querySelector('[data-lang-toggle]')?.addEventListener('click', () => {
      setLanguage(language === 'en' ? 'zh' : 'en');
    });
  }

  function getFilterLabel(type, value) {
    if (type === 'language') return value === 'zh-Hant' ? t('languageChinese') : t('languageEnglish');
    if (type === 'collection') {
      const element = document.querySelector(`[data-filter="collection"][data-value="${CSS.escape(value)}"] strong`);
      return element?.textContent || value;
    }
    if (type === 'tag') {
      const element = document.querySelector(`[data-filter="tag"][data-value="${CSS.escape(value)}"]`);
      return element?.dataset[language === 'zh' ? 'labelZh' : 'labelEn'] || value;
    }
    if (type === 'month') {
      const [year, month] = value.split('-').map(Number);
      return language === 'zh' ? `${year}年${month}月` : `${monthNames.en[month - 1]} ${year}`;
    }
    return value;
  }

  function updateHash() {
    const parts = [];
    if (state.collection) parts.push(`collection=${encodeURIComponent(state.collection)}`);
    if (state.tag) parts.push(`tag=${encodeURIComponent(state.tag)}`);
    if (state.month) parts.push(`month=${encodeURIComponent(state.month)}`);
    if (state.query) parts.push(`q=${encodeURIComponent(state.query)}`);
    try { history.replaceState(null, '', `${window.location.pathname}${window.location.search}${parts.length ? `#${parts.join('&')}` : '#essays'}`); } catch (error) {}
  }

  function syncFilterControls() {
    document.querySelectorAll('[data-language-filter]').forEach((button) => {
      const active = button.dataset.languageFilter === state.languageFilter;
      button.classList.toggle('is-active', active);
      button.setAttribute('aria-pressed', String(active));
    });
    document.querySelectorAll('[data-filter]').forEach((button) => {
      const type = button.dataset.filter;
      const active = type === 'collection' ? state.collection === button.dataset.value
        : type === 'tag' ? state.tag === button.dataset.value
        : state.month === button.dataset.value;
      button.classList.toggle('is-active', active);
      button.setAttribute('aria-pressed', String(active));
    });
  }

  function renderActiveFilters() {
    const wrapper = document.querySelector('.active-filters');
    const list = document.querySelector('.active-filter-list');
    if (!wrapper || !list) return;
    const filters = [];
    if (state.collection) filters.push({ type: 'collection', value: state.collection });
    if (state.tag) filters.push({ type: 'tag', value: state.tag });
    if (state.month) filters.push({ type: 'month', value: state.month });
    if (state.query) filters.push({ type: 'query', value: state.query });
    list.replaceChildren();
    filters.forEach((filter) => {
      const pill = document.createElement('span');
      pill.className = 'active-filter-pill';
      const label = document.createElement('span');
      label.textContent = filter.type === 'query' ? `“${filter.value}”` : getFilterLabel(filter.type, filter.value);
      const remove = document.createElement('button');
      remove.type = 'button';
      remove.textContent = '×';
      remove.setAttribute('aria-label', t('clearFilters'));
      remove.addEventListener('click', () => {
        state[filter.type] = filter.type === 'languageFilter' ? 'all' : '';
        if (filter.type === 'query') document.querySelector('#inline-search').value = '';
        syncFilterControls();
        applyFilters();
        updateHash();
      });
      pill.append(label, remove);
      list.append(pill);
    });
    wrapper.hidden = filters.length === 0;
  }

  function matchingSlugs(query) {
    const needle = normalize(query.trim());
    if (!needle) return null;
    return new Set(searchIndex.filter((item) => normalize(`${item.title} ${item.titleEn} ${item.excerpt} ${item.excerptEn} ${item.tags} ${item.text}`).includes(needle)).map((item) => item.slug));
  }

  function applyFilters() {
    if (page !== 'index') return;
    const queryMatches = matchingSlugs(state.query);
    let visibleTotal = 0;
    document.querySelectorAll('[data-post]').forEach((card) => {
      const visible = (state.languageFilter === 'all' || card.dataset.language === state.languageFilter)
        && (!state.collection || card.dataset.collection === state.collection)
        && (!state.tag || card.dataset.tags.split(' ').includes(state.tag))
        && (!state.month || card.dataset.month === state.month)
        && (!queryMatches || queryMatches.has(card.dataset.postSlug));
      card.hidden = !visible;
      if (visible) visibleTotal += 1;
    });
    document.querySelectorAll('[data-year-block]').forEach((group) => {
      const count = [...group.querySelectorAll('[data-post]')].filter((card) => !card.hidden).length;
      group.hidden = count === 0;
      const counter = group.querySelector('[data-year-count]');
      if (counter) counter.textContent = `${count} ${t('essays')}`;
    });
    document.querySelector('.empty-state').hidden = visibleTotal !== 0;
    renderActiveFilters();
  }

  function initFilters() {
    if (page !== 'index') return;
    const inlineSearch = document.querySelector('#inline-search');
    const syncFromLocation = () => {
      const hash = new URLSearchParams(window.location.hash.replace(/^#/, ''));
      state.collection = hash.get('collection') || '';
      state.tag = hash.get('tag') || '';
      state.month = hash.get('month') || '';
      state.query = params.get('q') || hash.get('q') || '';
      if (inlineSearch) inlineSearch.value = state.query;
      syncFilterControls();
      applyFilters();
    };
    syncFromLocation();
    window.addEventListener('hashchange', syncFromLocation);

    document.querySelectorAll('[data-language-filter]').forEach((button) => {
      button.addEventListener('click', () => {
        state.languageFilter = button.dataset.languageFilter;
        syncFilterControls();
        applyFilters();
      });
    });
    document.querySelectorAll('[data-filter]').forEach((button) => {
      button.addEventListener('click', () => {
        const type = button.dataset.filter;
        const value = button.dataset.value;
        state[type] = state[type] === value ? '' : value;
        syncFilterControls();
        applyFilters();
        updateHash();
        document.querySelector('#post-stream')?.scrollIntoView({ behavior: 'smooth', block: 'start' });
      });
    });
    document.querySelectorAll('[data-clear-filters]').forEach((button) => {
      button.addEventListener('click', () => {
        state.languageFilter = 'all';
        state.collection = '';
        state.tag = '';
        state.month = '';
        state.query = '';
        if (inlineSearch) inlineSearch.value = '';
        syncFilterControls();
        applyFilters();
        updateHash();
      });
    });
    inlineSearch?.addEventListener('input', () => {
      state.query = inlineSearch.value;
      applyFilters();
      updateHash();
    });
  }

  function snippet(text, query, length = 150) {
    const clean = String(text || '').replace(/\s+/g, ' ').trim();
    const index = normalize(clean).indexOf(normalize(query));
    if (index < 0) return clean.slice(0, length) + (clean.length > length ? '…' : '');
    const start = Math.max(0, index - 55);
    const end = Math.min(clean.length, index + query.length + 90);
    return `${start ? '…' : ''}${clean.slice(start, end)}${end < clean.length ? '…' : ''}`;
  }

  function renderGlobalSearch(query) {
    const container = document.querySelector('#global-search-results');
    if (!container) return;
    container.replaceChildren();
    const needle = normalize(query.trim());
    const matches = needle
      ? searchIndex.filter((item) => normalize(`${item.title} ${item.titleEn} ${item.excerpt} ${item.excerptEn} ${item.tags} ${item.text}`).includes(needle))
      : searchIndex;
    if (!matches.length) {
      const empty = document.createElement('div');
      empty.className = 'search-empty';
      const strong = document.createElement('strong');
      strong.textContent = t('searchEmptyTitle');
      const text = document.createElement('span');
      text.textContent = t('searchEmptyText');
      empty.append(strong, text);
      container.append(empty);
      return;
    }
    matches.slice(0, 20).forEach((item) => {
      const link = document.createElement('a');
      link.className = 'search-result';
      link.href = `${root}${item.path}`;
      const main = document.createElement('div');
      const title = document.createElement('strong');
      title.textContent = language === 'zh' ? item.title : item.titleEn;
      const excerpt = document.createElement('p');
      excerpt.textContent = needle
        ? snippet(`${item.excerptEn} ${item.text}`, query)
        : (language === 'zh' ? item.excerpt : item.excerptEn);
      const time = document.createElement('time');
      time.dateTime = item.date;
      time.textContent = formatDate(item.date, true);
      main.append(title, excerpt);
      link.append(main, time);
      container.append(link);
    });
  }

  function initSearch() {
    const dialog = document.querySelector('#search-dialog');
    const input = document.querySelector('#global-search-input');
    if (!dialog || !input) return;
    const open = () => {
      if (!dialog.open) dialog.showModal();
      input.value = document.querySelector('#inline-search')?.value || '';
      renderGlobalSearch(input.value);
      requestAnimationFrame(() => input.focus());
    };
    document.querySelectorAll('[data-open-search]').forEach((button) => button.addEventListener('click', open));
    document.querySelector('[data-close-search]')?.addEventListener('click', () => dialog.close());
    dialog.addEventListener('click', (event) => {
      if (event.target === dialog) dialog.close();
    });
    input.addEventListener('input', () => renderGlobalSearch(input.value));
    input.addEventListener('keydown', (event) => {
      const results = [...dialog.querySelectorAll('.search-result')];
      if (!results.length) return;
      const current = results.indexOf(document.activeElement);
      if (event.key === 'ArrowDown') {
        event.preventDefault();
        results[(current + 1 + results.length) % results.length].focus();
      } else if (event.key === 'ArrowUp') {
        event.preventDefault();
        results[(current - 1 + results.length) % results.length].focus();
      }
    });
    document.addEventListener('keydown', (event) => {
      const target = event.target;
      const typing = target instanceof HTMLElement && (target.matches('input, textarea, select') || target.isContentEditable);
      if ((event.metaKey || event.ctrlKey) && event.key.toLowerCase() === 'k') {
        event.preventDefault();
        open();
      } else if (event.key === '/' && !typing && !dialog.open) {
        event.preventDefault();
        open();
      }
    });
  }

  function slugify(value) {
    return normalize(value).replace(/[^\p{Letter}\p{Number}]+/gu, '-').replace(/^-+|-+$/g, '') || 'section';
  }

  function initToc() {
    if (page !== 'article') return;
    const toc = document.querySelector('#article-toc');
    const headings = [...document.querySelectorAll('.article-body h2, .article-body h3')];
    if (!toc || !headings.length) return;
    const used = new Set();
    headings.forEach((heading) => {
      if (!heading.id) {
        let id = slugify(heading.textContent);
        let suffix = 2;
        while (used.has(id)) id = `${slugify(heading.textContent)}-${suffix++}`;
        heading.id = id;
      }
      used.add(heading.id);
      const link = document.createElement('a');
      link.href = `#${heading.id}`;
      link.textContent = heading.textContent;
      link.dataset.level = heading.tagName === 'H3' ? '3' : '2';
      toc.append(link);
    });
    if ('IntersectionObserver' in window) {
      const observer = new IntersectionObserver((entries) => {
        const visible = entries.filter((entry) => entry.isIntersecting).sort((a, b) => a.boundingClientRect.top - b.boundingClientRect.top);
        if (!visible.length) return;
        toc.querySelectorAll('a').forEach((link) => link.classList.remove('is-active'));
        toc.querySelector(`a[href="#${CSS.escape(visible[0].target.id)}"]`)?.classList.add('is-active');
      }, { rootMargin: '-100px 0px -65% 0px', threshold: 0 });
      headings.forEach((heading) => observer.observe(heading));
    }
  }

  function renderArticleSearch(query) {
    const container = document.querySelector('#article-search-results');
    if (!container || page !== 'article') return;
    container.replaceChildren();
    const needle = normalize(query.trim());
    if (!needle) return;
    const blocks = [...document.querySelectorAll('.article-body h2, .article-body h3, .article-body h4, .article-body p, .article-body li')]
      .filter((element) => !element.querySelector('p'));
    const matches = blocks.filter((element) => normalize(element.textContent).includes(needle)).slice(0, 12);
    const status = document.createElement('p');
    status.className = 'article-search-status';
    status.textContent = matches.length ? `${matches.length} ${t('articleMatches')}` : t('articleNoMatches');
    container.append(status);
    matches.forEach((element) => {
      const button = document.createElement('button');
      button.type = 'button';
      button.className = 'article-search-result';
      button.textContent = snippet(element.textContent, query, 120);
      button.addEventListener('click', () => {
        element.scrollIntoView({ behavior: 'smooth', block: 'center' });
        element.classList.add('search-flash');
        window.setTimeout(() => element.classList.remove('search-flash'), 1800);
      });
      container.append(button);
    });
  }

  const posterState = { blob: null, previewUrl: '', request: 0 };

  function getPosterData() {
    const article = document.querySelector('.article-page');
    const data = article?.dataset || {};
    return {
      slug: data.posterSlug || 'essay',
      title: language === 'zh' ? data.posterTitle : data.posterTitleEn,
      excerpt: language === 'zh' ? data.posterExcerpt : data.posterExcerptEn,
      date: data.posterDate || '',
      minutes: Number(data.posterMinutes || 0),
      cover: data.posterCover || '',
      url: data.posterUrl || window.location.href
    };
  }

  function loadPosterImage(src) {
    return new Promise((resolve, reject) => {
      const image = new Image();
      image.onload = () => resolve(image);
      image.onerror = () => reject(new Error('Cover image could not be loaded'));
      image.src = src;
    });
  }

  function wrapPosterText(context, text, maxWidth) {
    const tokens = language === 'zh' ? Array.from(String(text || '').replace(/\s+/g, '')) : String(text || '').trim().split(/\s+/).filter(Boolean);
    const lines = [];
    let line = '';
    tokens.forEach((token) => {
      const separator = language === 'zh' || !line ? '' : ' ';
      const candidate = `${line}${separator}${token}`;
      if (line && context.measureText(candidate).width > maxWidth) {
        lines.push(line);
        line = token;
      } else {
        line = candidate;
      }
    });
    if (line) lines.push(line);
    return lines;
  }

  function getPosterLines(context, text, maxWidth, maxLines) {
    const lines = wrapPosterText(context, text, maxWidth);
    const visible = lines.slice(0, maxLines);
    if (lines.length > maxLines) {
      let last = `${visible[maxLines - 1]}…`;
      while (last.length > 1 && context.measureText(last).width > maxWidth) last = `${last.slice(0, -2)}…`;
      visible[maxLines - 1] = last;
    }
    return visible;
  }

  function drawPosterText(context, text, x, y, maxWidth, maxLines, lineHeight) {
    const visible = getPosterLines(context, text, maxWidth, maxLines);
    visible.forEach((line, index) => context.fillText(line, x, y + index * lineHeight));
    return visible.length;
  }

  function drawPosterQr(context, url, x, y, size) {
    if (typeof window.qrcode !== 'function') throw new Error('QR generator is unavailable');
    const qr = window.qrcode(0, 'M');
    qr.addData(url);
    qr.make();
    const quietZone = 4;
    const modules = qr.getModuleCount();
    const cell = size / (modules + quietZone * 2);
    context.fillStyle = '#ffffff';
    context.fillRect(x - 16, y - 16, size + 32, size + 32);
    context.fillStyle = '#11110f';
    for (let row = 0; row < modules; row += 1) {
      for (let column = 0; column < modules; column += 1) {
        if (!qr.isDark(row, column)) continue;
        const left = x + (column + quietZone) * cell;
        const top = y + (row + quietZone) * cell;
        context.fillRect(left, top, Math.ceil(cell), Math.ceil(cell));
      }
    }
  }

  async function renderPoster(data) {
    const cover = await loadPosterImage(data.cover);
    await (document.fonts?.ready || Promise.resolve());
    const canvas = document.createElement('canvas');
    canvas.width = 1080;
    canvas.height = 1440;
    const context = canvas.getContext('2d');
    if (!context) throw new Error('Canvas is unavailable');

    const serif = '"Iowan Old Style", "Palatino Linotype", Palatino, Georgia, "Times New Roman", serif';
    const serifCjk = '"Iowan Old Style", "Songti TC", "Noto Serif TC", PMingLiU, "Source Han Serif TC", Georgia, serif';
    const titleFont = `500 52px ${language === 'zh' ? serifCjk : serif}`;
    const excerptFont = `24px ${language === 'zh' ? serifCjk : serif}`;
    const titleY = 724;
    const titleLineHeight = 62;
    const excerptLineHeight = 38;
    context.font = titleFont;
    const titleLineCount = getPosterLines(context, data.title, 952, 3).length;
    const excerptY = titleY + titleLineCount * titleLineHeight + 22;
    context.font = excerptFont;
    const excerptLineCount = getPosterLines(context, data.excerpt, 952, 3).length;
    const footerY = excerptY + (excerptLineCount - 1) * excerptLineHeight + 44;
    const qrY = footerY + 42;
    canvas.height = qrY + 200;

    context.fillStyle = '#f4f1eb';
    context.fillRect(0, 0, canvas.width, canvas.height);
    const coverHeight = 600;
    const scale = Math.max(canvas.width / cover.width, coverHeight / cover.height);
    const sourceWidth = canvas.width / scale;
    const sourceHeight = coverHeight / scale;
    context.drawImage(
      cover,
      (cover.width - sourceWidth) / 2,
      (cover.height - sourceHeight) / 2,
      sourceWidth,
      sourceHeight,
      0,
      0,
      canvas.width,
      coverHeight
    );
    context.fillStyle = '#806e4d';
    context.fillRect(0, coverHeight, canvas.width, 4);

    context.fillStyle = '#806e4d';
    context.fillRect(64, 646, 9, 9);
    context.fillStyle = '#68635c';
    context.font = `600 20px ${serif}`;
    context.fillText("WENXUAN XU'S BLOG", 88, 656);
    context.textAlign = 'right';
    context.font = `20px ${language === 'zh' ? serifCjk : serif}`;
    context.fillText(language === 'zh' ? '文章 · 繁體中文' : 'ESSAY · TRADITIONAL CHINESE', 1016, 656);
    context.textAlign = 'left';

    context.fillStyle = '#11110f';
    context.font = titleFont;
    drawPosterText(context, data.title, 64, titleY, 952, 3, titleLineHeight);

    context.fillStyle = '#68635c';
    context.font = excerptFont;
    drawPosterText(context, data.excerpt, 64, excerptY, 952, 3, excerptLineHeight);

    context.strokeStyle = 'rgba(40, 38, 34, 0.18)';
    context.lineWidth = 1;
    context.beginPath();
    context.moveTo(64, footerY + 0.5);
    context.lineTo(1016, footerY + 0.5);
    context.stroke();

    drawPosterQr(context, data.url, 64, qrY, 160);
    context.fillStyle = '#806e4d';
    context.font = `600 21px ${language === 'zh' ? serifCjk : serif}`;
    context.fillText(language === 'zh' ? '掃碼閱讀全文' : 'SCAN TO READ THE ESSAY', 264, qrY + 20);
    context.fillStyle = '#11110f';
    context.font = `30px ${serif}`;
    context.fillText('blog.wenxuanxu.uk', 264, qrY + 68);
    context.fillStyle = '#68635c';
    context.font = `21px ${language === 'zh' ? serifCjk : serif}`;
    context.fillText(formatDate(data.date), 264, qrY + 112);
    context.fillText(formatReading(data.minutes), 264, qrY + 148);

    return new Promise((resolve, reject) => {
      canvas.toBlob((blob) => blob ? resolve({ blob, width: canvas.width, height: canvas.height }) : reject(new Error('Poster encoding failed')), 'image/png');
    });
  }

  async function generatePoster() {
    const dialog = document.querySelector('#poster-dialog');
    if (!dialog) return;
    const request = ++posterState.request;
    const preview = document.querySelector('#poster-preview');
    const placeholder = document.querySelector('#poster-preview-placeholder');
    const status = document.querySelector('#poster-status');
    const download = document.querySelector('[data-download-poster]');
    const nativeShare = document.querySelector('[data-native-share]');
    posterState.blob = null;
    download.disabled = true;
    nativeShare.hidden = true;
    preview.hidden = true;
    placeholder.hidden = false;
    placeholder.textContent = t('posterPreparing');
    status.textContent = '';

    try {
      const data = getPosterData();
      const poster = await renderPoster(data);
      const blob = poster.blob;
      if (request !== posterState.request) return;
      posterState.blob = blob;
      if (posterState.previewUrl) URL.revokeObjectURL(posterState.previewUrl);
      posterState.previewUrl = URL.createObjectURL(blob);
      preview.src = posterState.previewUrl;
      preview.alt = `${t('posterPreviewAlt')} ${data.title}`;
      preview.hidden = false;
      placeholder.hidden = true;
      download.disabled = false;
      status.textContent = t('posterReady');
      document.querySelector('.poster-spec').textContent = `${poster.width} × ${poster.height} · PNG · QR`;
      if (navigator.share && navigator.canShare) {
        const file = new File([blob], `${data.slug}-${language}-poster.png`, { type: 'image/png' });
        nativeShare.hidden = !navigator.canShare({ files: [file] });
      }
    } catch (error) {
      if (request !== posterState.request) return;
      placeholder.textContent = t('posterError');
      status.textContent = t('posterError');
    }
  }

  function downloadPoster() {
    if (!posterState.blob) return;
    const data = getPosterData();
    const link = document.createElement('a');
    link.href = posterState.previewUrl;
    link.download = `${data.slug}-${language}-poster.png`;
    document.body.append(link);
    link.click();
    link.remove();
    document.querySelector('#poster-status').textContent = t('posterDownloaded');
  }

  async function sharePoster() {
    if (!posterState.blob) return;
    const data = getPosterData();
    const file = new File([posterState.blob], `${data.slug}-${language}-poster.png`, { type: 'image/png' });
    try {
      await navigator.share({ files: [file], title: data.title, text: data.title });
      document.querySelector('#poster-status').textContent = t('posterShared');
    } catch (error) {
      if (error.name !== 'AbortError') document.querySelector('#poster-status').textContent = t('posterError');
    }
  }

  function initPosterShare() {
    if (page !== 'article') return;
    const dialog = document.querySelector('#poster-dialog');
    if (!dialog) return;
    document.querySelector('[data-share-poster]')?.addEventListener('click', () => {
      if (!dialog.open) dialog.showModal();
      generatePoster();
    });
    document.querySelector('[data-close-poster]')?.addEventListener('click', () => dialog.close());
    dialog.addEventListener('click', (event) => {
      if (event.target === dialog) dialog.close();
    });
    document.querySelector('[data-download-poster]')?.addEventListener('click', downloadPoster);
    document.querySelector('[data-native-share]')?.addEventListener('click', sharePoster);
    window.addEventListener('pagehide', () => {
      if (posterState.previewUrl) URL.revokeObjectURL(posterState.previewUrl);
    }, { once: true });
  }

  function initArticleTools() {
    if (page !== 'article') return;
    const input = document.querySelector('#article-search-input');
    input?.addEventListener('input', () => renderArticleSearch(input.value));

    const articleBody = document.querySelector('.article-body');
    const sizes = [16, 17, 18, 19, 20, 21, 22];
    let readerSize = 18;
    try {
      const stored = Number(localStorage.getItem('wxb-reader-size'));
      if (sizes.includes(stored)) readerSize = stored;
    } catch (error) {}
    const applyReaderSize = () => articleBody?.style.setProperty('--reader-size', `${readerSize}px`);
    applyReaderSize();
    document.querySelectorAll('[data-reader]').forEach((button) => {
      button.addEventListener('click', () => {
        if (button.dataset.reader === 'reset') readerSize = 18;
        else readerSize = Math.max(sizes[0], Math.min(sizes[sizes.length - 1], readerSize + (button.dataset.reader === 'larger' ? 1 : -1)));
        applyReaderSize();
        try { localStorage.setItem('wxb-reader-size', String(readerSize)); } catch (error) {}
      });
    });

    document.querySelector('[data-copy-citation]')?.addEventListener('click', async (event) => {
      const text = document.querySelector('#citation-text')?.textContent || '';
      let copied = false;
      try {
        if (navigator.clipboard && window.isSecureContext) {
          await navigator.clipboard.writeText(text);
          copied = true;
        }
      } catch (error) {}
      if (!copied) {
        const textarea = document.createElement('textarea');
        textarea.value = text;
        textarea.style.position = 'fixed';
        textarea.style.opacity = '0';
        document.body.append(textarea);
        textarea.select();
        try { copied = document.execCommand('copy'); } catch (error) {}
        textarea.remove();
      }
      const button = event.currentTarget;
      button.dataset.originalLabel = button.dataset.originalLabel || button.textContent;
      button.textContent = copied ? t('copied') : button.dataset.originalLabel;
      window.setTimeout(() => { button.textContent = t('copyCitation'); }, 1800);
    });

    const progress = document.querySelector('.reading-progress span');
    const updateProgress = () => {
      if (!progress) return;
      const scrollable = document.documentElement.scrollHeight - window.innerHeight;
      const value = scrollable > 0 ? Math.min(100, Math.max(0, (window.scrollY / scrollable) * 100)) : 0;
      progress.style.width = `${value}%`;
    };
    window.addEventListener('scroll', updateProgress, { passive: true });
    window.addEventListener('resize', updateProgress);
    updateProgress();
  }

  setLanguage(language);
  initTheme();
  initLanguage();
  initFilters();
  initSearch();
  initToc();
  initPosterShare();
  initArticleTools();
})();
