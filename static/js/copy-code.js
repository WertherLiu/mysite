document.addEventListener('DOMContentLoaded', () => {
  const labels = document.documentElement.lang.toLowerCase().startsWith('zh')
    ? { copy: '复制代码', done: '已复制', failed: '复制失败' }
    : { copy: 'Copy code', done: 'Copied!', failed: 'Copy failed' };

  document.querySelectorAll('pre code').forEach((code) => {
    const button = document.createElement('button');
    button.type = 'button';
    button.className = 'copy-code-button';
    button.textContent = labels.copy;
    button.setAttribute('aria-live', 'polite');
    code.before(button);

    let reset;
    button.addEventListener('click', async () => {
      try {
        await navigator.clipboard.writeText(code.textContent.trim());
        button.textContent = labels.done;
      } catch {
        button.textContent = labels.failed;
      }
      clearTimeout(reset);
      reset = setTimeout(() => { button.textContent = labels.copy; }, 1500);
    });
  });
});
