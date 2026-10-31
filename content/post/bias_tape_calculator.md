+++
draft = false
date = "2026-10-31T00:00:00+00:00"
tags = [ "diy", "sewing", "calculator", "crafts" ]
categories = [ "diy" ]
title = "Continuous Bias Tape Calculator / Калькулятор косой бейки"
+++

An interactive calculator and proportional cutting diagram for making continuous bias tape from a rectangular piece of fabric. Adjust the fabric dimensions or your required tape length—everything recalculates dynamically.<!--more-->

<style>
  #bias-calc-app {
    max-width: 680px;
    margin: 1em 0 2em 0;
    font-family: inherit;
    color: #444;
  }
  .bc-topbar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 1.2em;
    padding-bottom: 0.6em;
    border-bottom: 1px solid #e0e0e0;
  }
  .bc-lang-toggle {
    display: inline-flex;
    border: 1px solid #999;
    border-radius: 4px;
    overflow: hidden;
    font-size: 0.85em;
    font-weight: bold;
  }
  .bc-lang-btn {
    padding: 4px 12px;
    cursor: pointer;
    background: #f5f5f5;
    color: #555;
    border: none;
    outline: none;
    transition: background 0.15s, color 0.15s;
  }
  .bc-lang-btn + .bc-lang-btn {
    border-left: 1px solid #999;
  }
  .bc-lang-btn.active {
    background: #29abe2;
    color: #fff;
  }
  .bc-reset-btn {
    padding: 5px 14px;
    font-size: 0.85em;
    cursor: pointer;
    border: 1px solid #999;
    border-radius: 4px;
    background: #f0f0f0;
    color: #333;
  }
  .bc-reset-btn:hover {
    background: #e4e4e4;
  }
  .bc-form-table {
    border-collapse: collapse;
    margin: 0 0 1em 0;
    border: none;
    width: 100%;
    max-width: 580px;
  }
  .bc-form-table td {
    padding: 5px 8px 5px 0;
    border: none;
    vertical-align: middle;
  }
  .bc-form-table td.bc-input-cell {
    padding: 5px 4px;
    width: 100px;
    text-align: right;
    white-space: nowrap;
  }
  .bc-form-table td.bc-unit-cell {
    padding: 5px 4px;
    width: 90px;
    color: #666;
    white-space: nowrap;
  }
  .bc-input {
    width: 86px;
    padding: 4px 6px;
    font-size: 1em;
    text-align: right;
    border: 1px solid #ccc;
    border-radius: 3px;
    background: #fff;
    color: #222;
    transition: border-color 0.15s, background-color 0.15s;
  }
  .bc-input:focus {
    outline: none;
    border-color: #29abe2;
  }
  .bc-input.invalid {
    border-color: #d32f2f !important;
    background-color: #fff0f0 !important;
  }
  .bc-pin-btn {
    display: inline-block;
    margin-left: 6px;
    padding: 2px 6px;
    font-size: 0.75em;
    line-height: 1.2;
    cursor: pointer;
    border: 1px solid #ccc;
    border-radius: 3px;
    background: #f7f7f7;
    color: #777;
    vertical-align: middle;
    transition: all 0.15s;
  }
  .bc-pin-btn:hover {
    border-color: #999;
    color: #444;
  }
  .bc-pin-btn.pinned {
    border-color: #29abe2;
    background: #e6f6fc;
    color: #0277bd;
    font-weight: bold;
  }
  .bc-divider-row td {
    padding-top: 10px;
    border-top: 1px dashed #ddd;
  }
  .bc-subnote {
    display: block;
    font-size: 0.82em;
    color: #777;
    font-weight: normal;
    line-height: 1.3;
  }
  .bc-error-msg {
    display: none;
    margin: 0 0 1em 0;
    padding: 8px 12px;
    border-left: 4px solid #d32f2f;
    background: #fff0f0;
    color: #b71c1c;
    font-size: 0.9em;
  }
  .bc-diagram-box {
    margin: 1.2em 0;
    padding: 12px;
    border: 1px solid #ddd;
    border-radius: 4px;
    background: #fafafa;
    text-align: center;
  }
  .bc-diagram-header {
    display: flex;
    justify-content: space-between;
    align-items: baseline;
    flex-wrap: wrap;
    gap: 6px;
    margin-bottom: 6px;
    text-align: left;
  }
  .bc-diagram-title {
    font-size: 0.85em;
    font-weight: bold;
    color: #555;
  }
  .bc-swap-note {
    display: none;
    font-size: 0.8em;
    color: #0277bd;
    background: #e6f6fc;
    padding: 2px 8px;
    border-radius: 3px;
    border: 1px solid #b3e5fc;
  }
  #bc-svg {
    width: 100%;
    max-width: 640px;
    height: auto;
    max-height: 350px;
    display: block;
    margin: 0 auto;
  }
  .bc-legend {
    display: flex;
    flex-wrap: wrap;
    gap: 14px;
    justify-content: center;
    margin-top: 8px;
    font-size: 0.8em;
    color: #666;
  }
  .bc-legend-item {
    display: inline-flex;
    align-items: center;
    gap: 5px;
  }
  .bc-swatch {
    display: inline-block;
    width: 12px;
    height: 12px;
    border: 1px solid #888;
    border-radius: 2px;
  }
  .bc-results-table {
    border-collapse: collapse;
    width: 100%;
    margin: 1.2em 0;
  }
  .bc-results-table th {
    text-align: left;
    padding: 6px 8px;
    background: #eee;
    border: 1px solid #ccc;
  }
  .bc-results-table th.num,
  .bc-results-table td.num {
    text-align: right;
    white-space: nowrap;
  }
  .bc-results-table td {
    padding: 6px 8px;
    border: 1px solid #ccc;
  }
  .bc-steps {
    margin-top: 1.5em;
    padding-top: 0.5em;
  }
  .bc-steps h3 {
    margin: 0.8em 0 0.5em 0;
  }
  .bc-steps ol {
    margin: 0.5em 0 0 1.4em;
    padding: 0;
  }
  .bc-steps li {
    margin-bottom: 0.45em;
    line-height: 1.5;
  }
</style>

<div id="bias-calc-app">
  <div class="bc-topbar">
    <div class="bc-lang-toggle" role="group" aria-label="Language">
      <button type="button" id="btn-lang-en" class="bc-lang-btn active" onclick="setLang('en')">EN</button>
      <button type="button" id="btn-lang-ru" class="bc-lang-btn" onclick="setLang('ru')">РУ</button>
    </div>
    <button type="button" id="btn-reset" class="bc-reset-btn" onclick="resetDefaults()">Reset defaults</button>
  </div>

  <table class="bc-form-table">
    <tr>
      <td>
        <strong id="lbl-a">Rectangle Height (a)</strong>
        <span id="sub-a" class="bc-subnote">Vertical side of the fabric piece</span>
      </td>
      <td class="bc-input-cell">
        <input type="number" id="in-a" class="bc-input" value="26" min="5" max="500" step="0.5" oninput="onInput('a')">
      </td>
      <td class="bc-unit-cell">
        <span class="u-cm">cm</span>
        <button type="button" id="pin-a" class="bc-pin-btn pinned" onclick="setPinnedDim('a')" title=""></button>
      </td>
    </tr>
    <tr>
      <td>
        <strong id="lbl-b">Rectangle Width (b)</strong>
        <span id="sub-b" class="bc-subnote">Horizontal side of the fabric piece</span>
      </td>
      <td class="bc-input-cell">
        <input type="number" id="in-b" class="bc-input" value="40" min="5" max="500" step="0.5" oninput="onInput('b')">
      </td>
      <td class="bc-unit-cell">
        <span class="u-cm">cm</span>
        <button type="button" id="pin-b" class="bc-pin-btn" onclick="setPinnedDim('b')" title=""></button>
      </td>
    </tr>
    <tr>
      <td>
        <strong id="lbl-w">Bias Strip Width (w)</strong>
        <span id="sub-w" class="bc-subnote">Perpendicular cut width of each strip</span>
      </td>
      <td class="bc-input-cell">
        <input type="number" id="in-w" class="bc-input" value="3.5" min="1" max="25" step="0.1" oninput="onInput('w')">
      </td>
      <td class="bc-unit-cell"><span class="u-cm">cm</span></td>
    </tr>
    <tr>
      <td>
        <strong id="lbl-s">Seam Allowance (s)</strong>
        <span id="sub-s" class="bc-subnote">Per edge on both the vertical seam and the top/bottom tube seam</span>
      </td>
      <td class="bc-input-cell">
        <input type="number" id="in-s" class="bc-input" value="1.0" min="0" max="5" step="0.1" oninput="onInput('s')">
      </td>
      <td class="bc-unit-cell"><span class="u-cm">cm</span></td>
    </tr>
    <tr class="bc-divider-row">
      <td>
        <strong id="lbl-L">Total Bias Tape Length (L)</strong>
        <span id="sub-L" class="bc-subnote">Net usable length after both seams</span>
      </td>
      <td class="bc-input-cell">
        <input type="number" id="in-L" class="bc-input" value="2.38" min="0.1" max="200" step="0.1" oninput="onInput('L')">
      </td>
      <td class="bc-unit-cell"><span class="u-m">m</span></td>
    </tr>
  </table>

  <div id="bc-error" class="bc-error-msg"></div>

  <div class="bc-diagram-box">
    <div class="bc-diagram-header">
      <div id="bc-diag-title" class="bc-diagram-title">Cutting &amp; Tube Parallelogram Layout (proportional)</div>
      <div id="bc-swap-note" class="bc-swap-note"></div>
    </div>
    <svg id="bc-svg" viewBox="0 0 640 300" xmlns="http://www.w3.org/2000/svg"></svg>
    <div class="bc-legend">
      <span class="bc-legend-item">
        <span class="bc-swatch" style="background:#d9f0fb; border-color:#29abe2;"></span>
        <span id="leg-strips">Whole 45° bias strips</span>
      </span>
      <span class="bc-legend-item">
        <span class="bc-swatch" style="background:rgba(255, 183, 77, 0.45); border:1px dashed #e65100;"></span>
        <span id="leg-seam-tube">Top/bottom tube seam (s each)</span>
      </span>
      <span class="bc-legend-item">
        <span class="bc-swatch" style="background:rgba(141, 110, 99, 0.15); border:1px dashed #6d4c41;"></span>
        <span id="leg-seam-vert">Pressed vertical seam (2s)</span>
      </span>
      <span class="bc-legend-item">
        <span class="bc-swatch" style="background:#fff; border:1px dashed #888;"></span>
        <span id="leg-cut">Cut 45° corner (sewn to right edge)</span>
      </span>
      <span class="bc-legend-item">
        <span class="bc-swatch" style="background:#f8d7da; border-color:#c62828;"></span>
        <span id="leg-waste">Trimmed remainder (narrower than one strip)</span>
      </span>
    </div>
  </div>

  <table class="bc-results-table">
    <thead>
      <tr>
        <th id="th-metric">Measurement</th>
        <th id="th-val" class="num">Value</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td>
          <span id="res-c-lbl"></span>
        </td>
        <td id="out-c" class="num"></td>
      </tr>
      <tr>
        <td>
          <span id="res-ceff-lbl"></span>
        </td>
        <td id="out-ceff" class="num"></td>
      </tr>
      <tr>
        <td>
          <span id="res-step-lbl"></span>
        </td>
        <td id="out-step" class="num"></td>
      </tr>
      <tr>
        <td>
          <span id="res-beff-lbl"></span>
        </td>
        <td id="out-beff" class="num"></td>
      </tr>
      <tr>
        <td>
          <strong id="res-n-lbl"></strong>
        </td>
        <td id="out-n" class="num" style="font-weight:bold;"></td>
      </tr>
      <tr>
        <td>
          <span id="res-trim-lbl"></span>
        </td>
        <td id="out-trim" class="num"></td>
      </tr>
      <tr>
        <td>
          <strong id="res-total-lbl"></strong>
        </td>
        <td id="out-total" class="num" style="font-weight:bold;"></td>
      </tr>
      <tr>
        <td>
          <span id="res-gross-lbl"></span>
        </td>
        <td id="out-gross" class="num"></td>
      </tr>
    </tbody>
  </table>

  <div class="bc-steps">
    <h3 id="steps-title">How to Cut a Continuous Bias Tube</h3>
    <ol id="steps-list"></ol>
  </div>
</div>

<script>
(function() {
  var SIN45 = Math.sin(Math.PI / 4);
  var currentLang = 'en';
  // Pinned fabric dimension ('a' or 'b') held fixed when the user edits target tape length L.
  var pinnedDim = 'a';

  var I18N = {
    en: {
      pageTitle: 'Continuous Bias Tape Calculator',
      resetBtn: 'Reset defaults',
      intro: 'Calculate how much continuous 45° bias tape you will get from a rectangular piece of fabric, or enter your required tape length (L) to dynamically find the fabric dimensions needed.',
      lblA: 'Rectangle Height (a)',
      subA: 'Vertical side of the fabric piece (2s deducted for top/bottom tube seam)',
      lblB: 'Rectangle Width (b)',
      subB: 'Horizontal side of the fabric piece (2s deducted for vertical seam)',
      lblW: 'Bias Strip Width (w)',
      subWTpl: 'Raw cut width (folds to ≈ {sf} cm single-fold / {df} cm double-fold)',
      lblS: 'Seam Allowance (s)',
      subS: 'Per edge on both the vertical seam and the top/bottom tube seam',
      lblL: 'Total Bias Tape Length (L)',
      subLTpl: 'Net usable length after both seams (editing L adjusts {adj}, holding {pin} fixed)',
      pinActive: 'Fixed',
      pinInactive: 'Fix',
      pinTitle: 'Hold this side fixed when editing total tape length (L)',
      cm: 'cm',
      m: 'm',
      pcs: 'pcs',
      diagTitle: 'Cutting & Tube Parallelogram Layout (proportional)',
      swapNote: 'Oriented with shorter side ({H}) vertical so the 45° cut spans the full width',
      legStrips: 'Whole 45° bias strips',
      legSeamTube: 'Top/bottom tube seam (s each)',
      legSeamVert: 'Pressed vertical seam (2s)',
      legCut: 'Cut 45° corner (sewn to right edge)',
      legWaste: 'Trimmed remainder (narrower than one strip)',
      thMetric: 'Measurement',
      thVal: 'Value',
      resC: '45° cut length before tube seam (c = {H} / sin 45°)',
      resCeff: 'Usable strip length after tube seam (({H} − 2s) / sin 45°)',
      resStep: 'Ruler mark spacing along edge {W} (w / sin 45°)',
      resBeff: 'Usable width after vertical seam ({W} − 2s)',
      resN: 'Number of whole bias strips (N)',
      resTrim: 'Trimmed remainder along edge {W}',
      resTotal: 'Net bias tape length (N × ({H} − 2s) / sin 45°)',
      resGross: 'Gross length before tube seam (N × c)',
      stepsTitle: 'Continuous Bias Tube Method',
      steps: [
        'Cut a rectangle of height <strong>a</strong> and width <strong>b</strong>. Across the shorter side, mark a 45° line from the top-left corner (length <strong>c = a / sin 45°</strong>) and cut off the corner triangle.',
        'Move that triangle to the opposite edge of the same length and sew them right-sides together with seam allowance <strong>s</strong> (consuming <strong>2s</strong> of width). Press the seam open to form a parallelogram of base <strong>b − 2s</strong>.',
        'Draw parallel 45° lines spaced by <strong>w</strong> perpendicularly (which equals <strong>w / sin 45°</strong> along the top and bottom horizontal edges). Trim away any leftover strip narrower than <strong>w</strong> at the right end.',
        'Fold the parallelogram into a tube by bringing the <strong>top and bottom horizontal edges</strong> together, <strong>offset by one strip width (w / sin 45°)</strong> so the strip lines form one continuous spiral. Sew along the top/bottom edges with seam allowance <strong>s</strong> (consuming <strong>s</strong> at the top and <strong>s</strong> at the bottom), press open, and cut along the continuous line.'
      ],
      errInvalid: 'Please enter valid positive measurements.',
      errTooNarrow: 'Fabric width is too narrow to fit even one bias strip after seam allowances (minimum required: {minB} cm).',
      errHeightSmall: 'Rectangle dimensions must be at least 5 cm and greater than 2× seam allowance.',
      svgSeam2s: '2s seam',
      svgSeamS: 's',
      svgStep: 'step'
    },
    ru: {
      pageTitle: 'Калькулятор косой бейки из прямоугольника',
      resetBtn: 'Сбросить',
      intro: 'Рассчитайте длину непрерывной косой бейки (под углом 45°) из имеющегося прямоугольника ткани — или введите нужную длину бейки (L), чтобы автоматически подобрать размеры ткани.',
      lblA: 'a — высота прямоугольника',
      subA: 'Вертикальная сторона ткани (вычитается 2s на верхний и нижний припуски трубы)',
      lblB: 'b — ширина прямоугольника',
      subB: 'Горизонтальная сторона ткани (вычитается 2s на вертикальный шов)',
      lblW: 'Ширина полосы бейки (w)',
      subWTpl: 'Ширина в раскрое (≈ {sf} см в 2 сложения / {df} см в 4 сложения)',
      lblS: 'Припуск на шов (s)',
      subS: 'На каждый срез (и для вертикального шва, и для верхнего/нижнего шва трубы)',
      lblL: 'Длина готовой бейки (L)',
      subLTpl: 'Чистая длина с учётом швов (при изменении L пересчитывается {adj}, а {pin} фиксируется)',
      pinActive: 'Фикс.',
      pinInactive: 'Фикс.',
      pinTitle: 'Зафиксировать эту сторону при изменении длины бейки (L)',
      cm: 'см',
      m: 'м',
      pcs: 'шт',
      diagTitle: 'Схема раскроя и припусков параллелограмма (в пропорции)',
      swapNote: 'Меньшая сторона ({H}) расположена вертикально, чтобы разрез 45° прошёл от края до края',
      legStrips: 'Целые полосы под 45°',
      legSeamTube: 'Верхний и нижний припуски трубы (по s)',
      legSeamVert: 'Стачанный вертикальный шов (2s)',
      legCut: 'Отрезанный угол 45° (притачивается справа)',
      legWaste: 'Обрезь (остаток уже одной полосы)',
      thMetric: 'Параметр',
      thVal: 'Значение',
      resC: 'c — длина разреза 45° до сшивания трубы ({H} / sin 45°)',
      resCeff: 'Рабочая длина полосы после шва трубы (({H} − 2s) / sin 45°)',
      resStep: 'Шаг разметки вдоль стороны {W} (w / sin 45°)',
      resBeff: 'Рабочая ширина после вертикального шва ({W} − 2s)',
      resN: 'Количество целых косых полос (N)',
      resTrim: 'Остаток (обрезь) вдоль стороны {W}',
      resTotal: 'Чистая длина бейки (N × ({H} − 2s) / sin 45°)',
      resGross: 'Длина полос без вычета шва трубы (N × c)',
      stepsTitle: 'Как выкроить непрерывную косую бейку («трубой»)',
      steps: [
        'Выкроите прямоугольник со сторонами <strong>a</strong> и <strong>b</strong>. Вдоль меньшей стороны от верхнего левого угла проведите линию под 45° (длиной <strong>c = a / sin 45°</strong>) и отрежьте треугольник.',
        'Приложите отрезанный треугольник к противоположной стороне той же длины и стачайте срезы лицом к лицу с припуском <strong>s</strong> (уходит полоса шириной <strong>2s</strong>). Разутюжьте шов — получится параллелограмм с основанием <strong>b − 2s</strong>.',
        'Разметьте параллельные линии под 45° на расстоянии <strong>w</strong> друг от друга (шаг вдоль верхнего и нижнего края составит <strong>w / sin 45°</strong>). Если справа остался узкий клин меньше <strong>w</strong>, срежьте его.',
        'Сложите параллелограмм в трубу, совместив <strong>верхний и нижний горизонтальные срезы</strong> лицом к лицу <strong>со смещением на одну полосу (w / sin 45°)</strong>, чтобы линии разметки переходили друг в друга по спирали. Стачайте с припуском <strong>s</strong> (по <strong>s</strong> сверху и снизу), разутюжьте шов и разрежьте по непрерывной линии.'
      ],
      errInvalid: 'Пожалуйста, введите корректные положительные значения.',
      errTooNarrow: 'Ширина ткани слишком мала даже для одной полосы с учётом припусков (минимум: {minB} см).',
      errHeightSmall: 'Размеры прямоугольника должны быть не менее 5 см и больше двойного припуска (2s).',
      svgSeam2s: 'шов 2s',
      svgSeamS: 's',
      svgStep: 'шаг'
    }
  };

  function el(id) {
    return document.getElementById(id);
  }

  function setValid(inputEl, ok) {
    if (ok) {
      inputEl.classList.remove('invalid');
    } else {
      inputEl.classList.add('invalid');
    }
  }

  function updatePinUI() {
    var t = I18N[currentLang];
    var pinA = el('pin-a');
    var pinB = el('pin-b');
    pinA.classList.toggle('pinned', pinnedDim === 'a');
    pinB.classList.toggle('pinned', pinnedDim === 'b');
    pinA.textContent = (pinnedDim === 'a' ? '🔒 ' : '🔓 ') + (pinnedDim === 'a' ? t.pinActive : t.pinInactive);
    pinB.textContent = (pinnedDim === 'b' ? '🔒 ' : '🔓 ') + (pinnedDim === 'b' ? t.pinActive : t.pinInactive);
    pinA.title = t.pinTitle;
    pinB.title = t.pinTitle;

    var adjDim = (pinnedDim === 'a') ? 'b' : 'a';
    el('sub-L').textContent = t.subLTpl.replace('{adj}', adjDim).replace('{pin}', pinnedDim);
  }

  window.setPinnedDim = function(dim) {
    pinnedDim = (dim === 'b') ? 'b' : 'a';
    updatePinUI();
  };

  window.setLang = function(lang) {
    currentLang = (lang === 'ru') ? 'ru' : 'en';
    var t = I18N[currentLang];

    el('btn-lang-en').classList.toggle('active', currentLang === 'en');
    el('btn-lang-ru').classList.toggle('active', currentLang === 'ru');
    el('btn-reset').textContent = t.resetBtn;

    var introP = document.querySelector('#single article > p');
    if (introP) introP.textContent = t.intro;

    var h1 = document.querySelector('#single .article-header h1');
    if (h1) h1.textContent = t.pageTitle;

    if (window.history && window.history.replaceState) {
      var newHash = '#' + currentLang;
      if (window.location.hash !== newHash) {
        window.history.replaceState(null, '', window.location.pathname + window.location.search + newHash);
      }
    }

    el('lbl-a').textContent = t.lblA;
    el('sub-a').textContent = t.subA;
    el('lbl-b').textContent = t.lblB;
    el('sub-b').textContent = t.subB;
    el('lbl-w').textContent = t.lblW;
    el('lbl-s').textContent = t.lblS;
    el('sub-s').textContent = t.subS;
    el('lbl-L').textContent = t.lblL;

    var cmNodes = document.querySelectorAll('#bias-calc-app .u-cm');
    for (var i = 0; i < cmNodes.length; i++) cmNodes[i].textContent = t.cm;
    var mNodes = document.querySelectorAll('#bias-calc-app .u-m');
    for (var j = 0; j < mNodes.length; j++) mNodes[j].textContent = t.m;

    el('bc-diag-title').textContent = t.diagTitle;
    el('leg-strips').textContent = t.legStrips;
    el('leg-seam-tube').textContent = t.legSeamTube;
    el('leg-seam-vert').textContent = t.legSeamVert;
    el('leg-cut').textContent = t.legCut;
    el('leg-waste').textContent = t.legWaste;

    el('th-metric').textContent = t.thMetric;
    el('th-val').textContent = t.thVal;
    el('res-n-lbl').textContent = t.resN;
    el('res-gross-lbl').textContent = t.resGross;

    el('steps-title').textContent = t.stepsTitle;
    el('steps-list').innerHTML = t.steps.map(function(s) { return '<li>' + s + '</li>'; }).join('');

    updatePinUI();
    updateAll('lang');
  };

  window.resetDefaults = function() {
    el('in-a').value = '26';
    el('in-b').value = '40';
    el('in-w').value = '3.5';
    el('in-s').value = '1.0';
    pinnedDim = 'a';
    updatePinUI();
    updateAll('a');
  };

  window.onInput = function(source) {
    if (source === 'a' || source === 'b') {
      pinnedDim = source;
      updatePinUI();
    }
    updateAll(source);
  };

  function fmtDimTemplate(str, lblH, lblW) {
    return str.replace(/\{H\}/g, lblH).replace(/\{W\}/g, lblW);
  }

  function updateAll(source) {
    var t = I18N[currentLang];
    var inA = el('in-a');
    var inB = el('in-b');
    var inW = el('in-w');
    var inS = el('in-s');
    var inL = el('in-L');

    var a = parseFloat(inA.value);
    var b = parseFloat(inB.value);
    var w = parseFloat(inW.value);
    var s = parseFloat(inS.value);
    var L = parseFloat(inL.value);

    var wOk = !isNaN(w) && w >= 0.5 && w <= 30;
    var sOk = !isNaN(s) && s >= 0 && s <= 10;

    // Update folded width sub-hint under w
    var sfVal = wOk ? +(w / 2).toFixed(2) : '—';
    var dfVal = wOk ? +(w / 4).toFixed(2) : '—';
    el('sub-w').textContent = t.subWTpl.replace('{sf}', sfVal).replace('{df}', dfVal);

    var stepHoriz = wOk ? (w / SIN45) : NaN;
    var minSideForStrip = (wOk && sOk) ? (2 * s + stepHoriz) : NaN;
    var minSideForCut = sOk ? Math.max(5, 2 * s + 1) : 5;

    // If user edited L, back-calculate the unpinned fabric dimension
    if (source === 'L') {
      var lValidInput = !isNaN(L) && L > 0 && L <= 500;
      if (lValidInput && wOk && sOk) {
        var fixedVal = (pinnedDim === 'b') ? b : a;
        if (!isNaN(fixedVal) && fixedVal >= minSideForCut && fixedVal <= 1000) {
          // Case 1: Treat fixedVal as the shorter side H (45° cut crosses fixedVal)
          var cEffFixed = (fixedVal - 2 * s) / SIN45;
          var nNeeded = Math.max(1, Math.ceil((L * 100 - 1e-6) / cEffFixed));
          var solvedOther = Math.ceil((nNeeded * stepHoriz + 2 * s - 1e-9) * 10) / 10;

          // Case 2: If solvedOther < fixedVal, check if fixedVal can serve as the longer side W instead
          var nIfLonger = Math.floor((fixedVal - 2 * s + 1e-9) / stepHoriz);
          if (solvedOther < fixedVal && nIfLonger >= 1) {
            var hReq = (L * 100 * SIN45) / nIfLonger + 2 * s;
            if (hReq >= minSideForCut && hReq <= fixedVal) {
              solvedOther = Math.ceil((hReq - 1e-9) * 10) / 10;
            }
          }

          if (pinnedDim === 'b') {
            a = solvedOther;
            inA.value = a.toString();
          } else {
            b = solvedOther;
            inB.value = b.toString();
          }
        }
      }
    }

    // Re-read potentially updated a and b
    a = parseFloat(inA.value);
    b = parseFloat(inB.value);

    // For any rectangle a × b, the 45° corner cut must cross the shorter side H = min(a, b)
    // and the bias strips are stepped along the longer side W = max(a, b).
    var H = Math.min(a, b);
    var W = Math.max(a, b);
    var isSwapped = (a > b);
    var lblH = isSwapped ? 'b' : 'a';
    var lblW = isSwapped ? 'a' : 'b';

    // Dynamically update formula labels in results table so {H} and {W} always match the active axes
    el('res-c-lbl').textContent = fmtDimTemplate(t.resC, lblH, lblW);
    el('res-ceff-lbl').textContent = fmtDimTemplate(t.resCeff, lblH, lblW);
    el('res-step-lbl').textContent = fmtDimTemplate(t.resStep, lblH, lblW);
    el('res-beff-lbl').textContent = fmtDimTemplate(t.resBeff, lblH, lblW);
    el('res-trim-lbl').textContent = fmtDimTemplate(t.resTrim, lblH, lblW);
    el('res-total-lbl').textContent = fmtDimTemplate(t.resTotal, lblH, lblW);

    var swapNoteEl = el('bc-swap-note');
    if (isSwapped && !isNaN(a) && !isNaN(b)) {
      swapNoteEl.style.display = 'inline-block';
      swapNoteEl.textContent = fmtDimTemplate(t.swapNote, lblH, lblW);
    } else {
      swapNoteEl.style.display = 'none';
    }

    var aBaseOk = !isNaN(a) && a >= minSideForCut && a <= 1000;
    var bBaseOk = !isNaN(b) && b >= minSideForCut && b <= 1000;
    var wLongOk = !isNaN(W) && (!isNaN(minSideForStrip) ? W >= minSideForStrip - 1e-6 : true);

    var aOk = aBaseOk && (isSwapped ? wLongOk : true);
    var bOk = bBaseOk && (!isSwapped ? wLongOk : true);

    var c = (aBaseOk && bBaseOk) ? (H / SIN45) : NaN;
    var cEff = (aBaseOk && bBaseOk && sOk) ? ((H - 2 * s) / SIN45) : NaN;
    var wEff = (aBaseOk && bBaseOk && sOk) ? (W - 2 * s) : NaN;
    var N = (aOk && bOk && wOk && sOk) ? Math.floor((wEff + 1e-9) / stepHoriz) : 0;
    var trimHoriz = (N >= 1 && !isNaN(wEff)) ? Math.max(0, wEff - N * stepHoriz) : NaN;
    var netL = (aOk && bOk && sOk && N >= 1) ? ((N * cEff) / 100) : NaN;
    var grossL = (aOk && bOk && N >= 1) ? ((N * c) / 100) : NaN;

    if (source !== 'L') {
      if (!isNaN(netL)) {
        inL.value = netL.toFixed(2);
        L = netL;
      }
    }

    var lOk = !isNaN(L) && L > 0 && L <= 500 && N >= 1 && aOk && bOk;

    setValid(inA, aOk);
    setValid(inB, bOk);
    setValid(inW, wOk);
    setValid(inS, sOk);
    setValid(inL, lOk);

    var errBox = el('bc-error');
    if (!aOk || !bOk || !wOk || !sOk || !lOk) {
      errBox.style.display = 'block';
      if (!wLongOk && !isNaN(minSideForStrip)) {
        errBox.textContent = t.errTooNarrow.replace('{minB}', minSideForStrip.toFixed(1));
      } else if (!aBaseOk || !bBaseOk) {
        errBox.textContent = t.errHeightSmall;
      } else {
        errBox.textContent = t.errInvalid;
      }
    } else {
      errBox.style.display = 'none';
    }

    // Update results table values
    el('out-c').textContent = !isNaN(c) ? (c.toFixed(1) + ' ' + t.cm) : '—';
    el('out-ceff').textContent = !isNaN(cEff) ? (cEff.toFixed(1) + ' ' + t.cm) : '—';
    el('out-step').textContent = !isNaN(stepHoriz) ? (stepHoriz.toFixed(2) + ' ' + t.cm) : '—';
    el('out-beff').textContent = !isNaN(wEff) ? (wEff.toFixed(1) + ' ' + t.cm) : '—';
    el('out-n').textContent = (N >= 1) ? (N + ' ' + t.pcs) : '0 ' + t.pcs;
    el('out-trim').textContent = !isNaN(trimHoriz) ? (trimHoriz.toFixed(1) + ' ' + t.cm) : '—';
    el('out-total').textContent = !isNaN(netL) ? (netL.toFixed(2) + ' ' + t.m) : '—';
    el('out-gross').textContent = !isNaN(grossL) ? (grossL.toFixed(2) + ' ' + t.m) : '—';

    renderDiagram(H, W, isSwapped, w, s, N, stepHoriz, wEff, trimHoriz, c, aOk && bOk && wOk && sOk && N >= 1);
  }

  function renderDiagram(H, W, isSwapped, w, s, N, stepHoriz, wEff, trimHoriz, c, isValid) {
    var svg = el('bc-svg');
    var t = I18N[currentLang];

    if (!isValid) {
      svg.setAttribute('viewBox', '0 0 640 120');
      svg.innerHTML = '<text x="320" y="65" text-anchor="middle" fill="#b71c1c" font-size="14">' +
        t.errInvalid + '</text>';
      return;
    }

    var lblH = isSwapped ? 'b' : 'a';
    var lblW = isSwapped ? 'a' : 'b';
    var hText = lblH + ' = ' + (+H.toFixed(1));
    var wText = lblW + ' = ' + (+W.toFixed(1)) + ' (' + lblW + '\u22122s = ' + (+wEff.toFixed(1)) + ', ' + N + ' ' + t.pcs + ')';

    // World coordinates (in cm):
    // H = shorter side (vertical), W = longer side (horizontal), wEff = W - 2s.
    // Parallelogram top edge: x in [0, wEff], y = 0
    // Parallelogram bottom edge: x in [H, H + wEff], y = H
    var worldW = wEff + H;
    var worldH = H;

    var padLeft = Math.max(76, hText.length * 8 + 26);
    var padRight = 46;
    var padTop = 46;
    var padBottom = 38;

    var maxPlotW = 640 - padLeft - padRight;
    var maxPlotH = 250;

    var scale = Math.min(maxPlotW / worldW, maxPlotH / worldH);
    var plotW = worldW * scale;
    var plotH = worldH * scale;

    var svgW = Math.max(380, Math.round(plotW + padLeft + padRight));
    var svgH = Math.round(plotH + padTop + padBottom);
    svg.setAttribute('viewBox', '0 0 ' + svgW + ' ' + svgH);

    function X(cm) { return +(padLeft + cm * scale).toFixed(2); }
    function Y(cm) { return +(padTop + cm * scale).toFixed(2); }

    var paraPts = X(0) + ',' + Y(0) + ' ' +
                  X(wEff) + ',' + Y(0) + ' ' +
                  X(H + wEff) + ',' + Y(H) + ' ' +
                  X(H) + ',' + Y(H);

    var parts = [];

    // Definitions for clipPath & hatch patterns
    parts.push(
      '<defs>' +
        '<clipPath id="paraClip">' +
          '<polygon points="' + paraPts + '"/>' +
        '</clipPath>' +
        '<pattern id="wasteHatch" width="6" height="6" patternTransform="rotate(45 0 0)" patternUnits="userSpaceOnUse">' +
          '<line x1="0" y1="0" x2="0" y2="6" stroke="#c62828" stroke-width="1.2" stroke-opacity="0.45"/>' +
        '</pattern>' +
      '</defs>'
    );

    // 1. Original left cut-off 45° triangle: (0,0) -> (0,H) -> (H,H)
    var cutTriPts = X(0) + ',' + Y(0) + ' ' + X(0) + ',' + Y(H) + ' ' + X(H) + ',' + Y(H);
    parts.push(
      '<polygon points="' + cutTriPts + '" fill="#ffffff" stroke="#888" stroke-width="1.3" stroke-dasharray="4,3"/>'
    );

    // 2. Draw whole bias strips (k = 0 .. N-1) inside the parallelogram
    var maxDrawStrips = 80;
    var drawStrips = Math.min(N, maxDrawStrips);
    for (var k = 0; k < drawStrips; k++) {
      var xTop1 = k * stepHoriz;
      var xTop2 = (k + 1) * stepHoriz;
      var xBot1 = H + xTop1;
      var xBot2 = H + xTop2;
      var fill = (k % 2 === 0) ? '#d9f0fb' : '#bde4f7';
      var pts = X(xTop1) + ',' + Y(0) + ' ' +
                X(xTop2) + ',' + Y(0) + ' ' +
                X(xBot2) + ',' + Y(H) + ' ' +
                X(xBot1) + ',' + Y(H);
      parts.push(
        '<polygon points="' + pts + '" fill="' + fill + '" stroke="#29abe2" stroke-width="1"/>'
      );
    }
    if (N > maxDrawStrips) {
      var xStart = 0;
      var xEnd = N * stepHoriz;
      var bulkPts = X(xStart) + ',' + Y(0) + ' ' +
                    X(xEnd) + ',' + Y(0) + ' ' +
                    X(H + xEnd) + ',' + Y(H) + ' ' +
                    X(H + xStart) + ',' + Y(H);
      parts.push('<polygon points="' + bulkPts + '" fill="#d9f0fb" stroke="#29abe2" stroke-width="1"/>');
    }

    // 3. Trimmed waste strip at right end of parallelogram (if trimHoriz > 0.05 cm)
    var usedHoriz = N * stepHoriz;
    if (trimHoriz > 0.05) {
      var wPts = X(usedHoriz) + ',' + Y(0) + ' ' +
                 X(wEff) + ',' + Y(0) + ' ' +
                 X(H + wEff) + ',' + Y(H) + ' ' +
                 X(H + usedHoriz) + ',' + Y(H);
      parts.push('<polygon points="' + wPts + '" fill="#f8d7da" stroke="none"/>');
      parts.push('<polygon points="' + wPts + '" fill="url(#wasteHatch)" stroke="#c62828" stroke-width="1"/>');
    }

    // 4. Seam allowance bars (when s > 0), clipped to the parallelogram
    if (s > 0) {
      parts.push('<g clip-path="url(#paraClip)">');

      // 4a. Pressed vertical seam (width 2s: s on each side of vertical stitch line x = wEff, between y = s and y = H - s)
      var vBarH = Math.max(0, H - 2 * s);
      parts.push(
        '<rect x="' + X(wEff - s) + '" y="' + Y(s) + '" width="' + (2 * s * scale).toFixed(2) + '" height="' + (vBarH * scale).toFixed(2) + '" ' +
        'fill="#8d6e63" fill-opacity="0.14" stroke="#6d4c41" stroke-width="1" stroke-dasharray="2,2"/>' +
        '<line x1="' + X(wEff) + '" y1="' + Y(0) + '" x2="' + X(wEff) + '" y2="' + Y(H) + '" ' +
        'stroke="#5d4037" stroke-width="1.5"/>'
      );

      // 4b. Top tube seam allowance bar (height s along top horizontal edge y in [0, s])
      var topBarW = wEff + H + 2 * s;
      parts.push(
        '<rect x="' + X(0) + '" y="' + Y(0) + '" width="' + (topBarW * scale).toFixed(2) + '" height="' + (s * scale).toFixed(2) + '" ' +
        'fill="#ffb74d" fill-opacity="0.45"/>' +
        '<line x1="' + X(0) + '" y1="' + Y(s) + '" x2="' + X(topBarW) + '" y2="' + Y(s) + '" ' +
        'stroke="#e65100" stroke-width="1.2" stroke-dasharray="4,3"/>'
      );

      // 4c. Bottom tube seam allowance bar (height s along bottom horizontal edge y in [H - s, H])
      parts.push(
        '<rect x="' + X(0) + '" y="' + Y(H - s) + '" width="' + (topBarW * scale).toFixed(2) + '" height="' + (s * scale).toFixed(2) + '" ' +
        'fill="#ffb74d" fill-opacity="0.45"/>' +
        '<line x1="' + X(0) + '" y1="' + Y(H - s) + '" x2="' + X(topBarW) + '" y2="' + Y(H - s) + '" ' +
        'stroke="#e65100" stroke-width="1.2" stroke-dasharray="4,3"/>'
      );

      parts.push('</g>');

      // Labels for the seam allowance bars
      if (H * scale > 50) {
        parts.push(
          '<text x="' + (X(wEff - s) - 4) + '" y="' + Y(H * 0.52) + '" text-anchor="end" dominant-baseline="middle" ' +
          'fill="#4e342e" font-size="11" font-weight="bold" stroke="#d9f0fb" stroke-width="3" paint-order="stroke">' +
          t.svgSeam2s + '</text>'
        );
      }
      if (s * scale >= 4.5) {
        parts.push(
          '<text x="' + (X(wEff + s / 2) + 6) + '" y="' + Y(s / 2) + '" text-anchor="start" dominant-baseline="middle" fill="#e65100" font-size="11" font-weight="bold">' +
          t.svgSeamS + '</text>' +
          '<text x="' + (X(H + wEff) + 6) + '" y="' + Y(H - s / 2) + '" text-anchor="start" dominant-baseline="middle" fill="#e65100" font-size="11" font-weight="bold">' +
          t.svgSeamS + '</text>'
        );
      }
    }

    // 5. Parallelogram outer outline
    parts.push('<polygon points="' + paraPts + '" fill="none" stroke="#222" stroke-width="1.6"/>');

    // 6. Highlight the first 45° cut line c from (0,0) to (H,H), with rotated label along the line
    parts.push(
      '<line x1="' + X(0) + '" y1="' + Y(0) + '" x2="' + X(H) + '" y2="' + Y(H) + '" ' +
      'stroke="#222" stroke-width="2"/>'
    );
    var cMidX = X(H * 0.5);
    var cMidY = Y(H * 0.5);
    parts.push(
      '<text x="' + cMidX + '" y="' + (cMidY + 13) + '" text-anchor="middle" ' +
      'transform="rotate(45 ' + cMidX + ' ' + cMidY + ')" ' +
      'fill="#111" font-size="11.5" font-weight="bold" stroke="#ffffff" stroke-width="3" paint-order="stroke">' +
      'c = ' + c.toFixed(1) + '</text>'
    );

    // 7. Dimension line for vertical shorter side (H) on the left
    var dimAx = X(0) - 14;
    parts.push(
      '<line x1="' + dimAx + '" y1="' + Y(0) + '" x2="' + dimAx + '" y2="' + Y(H) + '" stroke="#555" stroke-width="1.2"/>' +
      '<line x1="' + (dimAx - 4) + '" y1="' + Y(0) + '" x2="' + (dimAx + 4) + '" y2="' + Y(0) + '" stroke="#555" stroke-width="1.2"/>' +
      '<line x1="' + (dimAx - 4) + '" y1="' + Y(H) + '" x2="' + (dimAx + 4) + '" y2="' + Y(H) + '" stroke="#555" stroke-width="1.2"/>' +
      '<text x="' + (dimAx - 6) + '" y="' + Y(H / 2) + '" text-anchor="end" dominant-baseline="middle" fill="#222" font-size="12" font-weight="bold">' + hText + '</text>'
    );

    // 8. Dimension line for horizontal top edge [0, wEff]
    var dimBy = Y(0) - 16;
    parts.push(
      '<line x1="' + X(0) + '" y1="' + dimBy + '" x2="' + X(wEff) + '" y2="' + dimBy + '" stroke="#2e7d32" stroke-width="1.2"/>' +
      '<line x1="' + X(0) + '" y1="' + (dimBy - 4) + '" x2="' + X(0) + '" y2="' + (dimBy + 4) + '" stroke="#2e7d32" stroke-width="1.2"/>' +
      '<line x1="' + X(wEff) + '" y1="' + (dimBy - 4) + '" x2="' + X(wEff) + '" y2="' + (dimBy + 4) + '" stroke="#2e7d32" stroke-width="1.2"/>' +
      '<text x="' + X(wEff / 2) + '" y="' + (dimBy - 6) + '" text-anchor="middle" fill="#2e7d32" font-size="12" font-weight="bold">' +
      wText + '</text>'
    );

    // 9. Bottom annotation showing step width (w / sin 45°) on the first strip
    if (stepHoriz * scale >= 28) {
      var stepY = Y(H) + 16;
      parts.push(
        '<line x1="' + X(H) + '" y1="' + stepY + '" x2="' + X(H + stepHoriz) + '" y2="' + stepY + '" stroke="#0277bd" stroke-width="1.2"/>' +
        '<line x1="' + X(H) + '" y1="' + (stepY - 3) + '" x2="' + X(H) + '" y2="' + (stepY + 3) + '" stroke="#0277bd" stroke-width="1.2"/>' +
        '<line x1="' + X(H + stepHoriz) + '" y1="' + (stepY - 3) + '" x2="' + X(H + stepHoriz) + '" y2="' + (stepY + 3) + '" stroke="#0277bd" stroke-width="1.2"/>' +
        '<text x="' + X(H + stepHoriz / 2) + '" y="' + (stepY + 14) + '" text-anchor="middle" fill="#0277bd" font-size="11">' +
        stepHoriz.toFixed(1) + ' ' + t.cm + ' (w=' + w + ')</text>'
      );
    } else {
      var stepYFallback = Y(H) + 20;
      parts.push(
        '<text x="' + X(H + (N * stepHoriz) / 2) + '" y="' + stepYFallback + '" text-anchor="middle" fill="#0277bd" font-size="11">' +
        'w = ' + w + ' ' + t.cm + ' (' + t.svgStep + ' ' + stepHoriz.toFixed(1) + ' ' + t.cm + ')</text>'
      );
    }

    svg.innerHTML = parts.join('');
  }

  function detectInitialLang() {
    var hash = (window.location.hash || '').replace(/^#/, '').toLowerCase();
    if (hash === 'ru' || hash === 'ру') return 'ru';
    if (hash === 'en') return 'en';
    if (window.URLSearchParams) {
      var p = (new URLSearchParams(window.location.search).get('lang') || '').toLowerCase();
      if (p === 'ru' || p === 'ру') return 'ru';
      if (p === 'en') return 'en';
    }
    return 'en';
  }

  window.addEventListener('hashchange', function() {
    var h = (window.location.hash || '').replace(/^#/, '').toLowerCase();
    if (h === 'ru' || h === 'ру') setLang('ru');
    else if (h === 'en') setLang('en');
  });

  // Initialize language from URL (#ru, #en, ?lang=ru, ?lang=en) or default to EN
  setLang(detectInitialLang());
})();
</script>
