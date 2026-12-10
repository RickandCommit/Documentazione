document.addEventListener('DOMContentLoaded', () => {
  initNavUnderline();
  initScrollEffects();
  initCopyEmail();
});

// 1. Gestione linea animata nella navbar
function initNavUnderline() {
  const underline = document.getElementById('navUnderline');
  const navWrapper = document.getElementById('navWrapper');
  const links = document.querySelectorAll('.nav-item-link');

  if (!underline || !navWrapper || links.length === 0) return;

  function showUnderlineOn(element) {
    const rect = element.getBoundingClientRect();
    const parentRect = navWrapper.getBoundingClientRect();
    
    underline.style.transform = `translateX(${rect.left - parentRect.left}px)`;
    underline.style.width = `${rect.width}px`;
    underline.classList.add('active');
  }

  links.forEach(link => {
    link.addEventListener('mouseenter', () => showUnderlineOn(link));
    link.addEventListener('focus', () => showUnderlineOn(link));
    link.addEventListener('blur', () => underline.classList.remove('active'));
  });

  navWrapper.addEventListener('mouseleave', () => {
    underline.classList.remove('active');
  });
}

// 2. Gestione ombra header e barra di avanzamento allo scroll
function initScrollEffects() {
  const header = document.getElementById('siteHeader');
  const progress = document.getElementById('scrollProgress');

  if (!header && !progress) return;

  window.addEventListener('scroll', () => {
    const scrollY = window.scrollY;

    if (header) {
      header.classList.toggle('scrolled', scrollY > 20);
    }

    if (progress) {
      const totalHeight = document.documentElement.scrollHeight - window.innerHeight;
      if (totalHeight > 0) {
        const progressPercent = Math.min(100, Math.max(0, (scrollY / totalHeight) * 100));
        progress.style.width = `${progressPercent}%`;
      }
    }
  }, { passive: true });
}

// 3. Copia email negli appunti con feedback
function initCopyEmail() {
  const copyBtn = document.getElementById('copyEmailBtn');
  const emailText = document.getElementById('emailBtnText');

  if (!copyBtn || !emailText) return;

  const emailAddress = 'rickandcommit@gmail.com';
  let copyTimeout;

  copyBtn.addEventListener('click', async () => {
    let copied = false;

    try {
      if (navigator.clipboard && window.isSecureContext) {
        await navigator.clipboard.writeText(emailAddress);
        copied = true;
      }
    } catch (e) {
      copied = false;
    }

    if (!copied) {
      try {
        const textArea = document.createElement('textarea');
        textArea.value = emailAddress;
        textArea.style.position = 'fixed';
        textArea.style.left = '-9999px';
        document.body.appendChild(textArea);
        textArea.focus();
        textArea.select();
        copied = document.execCommand('copy');
        document.body.removeChild(textArea);
      } catch (e) {
        copied = false;
      }
    }

    clearTimeout(copyTimeout);
    copyBtn.classList.add('copied');
    emailText.textContent = copied ? 'Email copiata! ✓' : 'Copia fallita';

    copyTimeout = setTimeout(() => {
      copyBtn.classList.remove('copied');
      emailText.textContent = emailAddress;
    }, 2200);
  });
}
