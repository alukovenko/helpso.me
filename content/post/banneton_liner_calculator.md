+++
draft = false
date = "2026-12-25T00:00:00+00:00"
tags = [ "diy", "sewing", "sourdough", "baking", "calculator" ]
categories = [ "diy" ]
title = "Round Banneton Liner Pattern Calculator"
+++

Generate a ready-to-print 1:1 A4 sewing pattern for a round proofing basket (banneton) liner from just two measurements: outer diameter and depth. Pick a standard basket size or enter custom dimensions to preview the pattern and view or download the printable PDF.<!--more-->

<style>
  #banneton-calc-app {
    max-width: 680px;
    margin: 1em 0 2em 0;
    font-family: inherit;
    color: #444;
  }
  .bl-topbar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 8px;
    margin-bottom: 1.1em;
    padding-bottom: 0.6em;
    border-bottom: 1px solid #e0e0e0;
  }
  .bl-preset-wrap {
    display: flex;
    align-items: center;
    gap: 8px;
    flex-wrap: wrap;
  }
  .bl-select {
    padding: 5px 8px;
    font-size: 0.92em;
    border: 1px solid #bbb;
    border-radius: 3px;
    background: #fff;
    color: #222;
    max-width: 100%;
  }
  .bl-select:focus {
    outline: none;
    border-color: #29abe2;
  }
  .bl-btn {
    padding: 6px 14px;
    font-size: 0.9em;
    cursor: pointer;
    border: 1px solid #999;
    border-radius: 4px;
    background: #f0f0f0;
    color: #333;
    transition: background 0.15s, border-color 0.15s, opacity 0.15s;
  }
  .bl-btn:hover:not(:disabled) {
    background: #e4e4e4;
  }
  .bl-btn:disabled {
    opacity: 0.45;
    cursor: not-allowed;
  }
  .bl-btn-primary {
    background: #29abe2;
    border-color: #1f8ebe;
    color: #fff;
    font-weight: bold;
  }
  .bl-btn-primary:hover:not(:disabled) {
    background: #1f96c9;
  }
  .bl-btn-secondary {
    background: #eef8fc;
    border-color: #29abe2;
    color: #0277bd;
    font-weight: bold;
  }
  .bl-btn-secondary:hover:not(:disabled) {
    background: #dcf1fa;
  }
  .bl-form-table {
    border-collapse: collapse;
    margin: 0 0 0.8em 0;
    border: none;
    width: 100%;
    max-width: 560px;
  }
  .bl-form-table td {
    padding: 5px 8px 5px 0;
    border: none;
    vertical-align: middle;
  }
  .bl-form-table td.bl-input-cell {
    padding: 5px 4px;
    width: 100px;
    text-align: right;
    white-space: nowrap;
  }
  .bl-form-table td.bl-unit-cell {
    padding: 5px 4px;
    width: 48px;
    color: #666;
    white-space: nowrap;
  }
  .bl-input {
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
  .bl-input:focus {
    outline: none;
    border-color: #29abe2;
  }
  .bl-input.invalid {
    border-color: #d32f2f !important;
    background-color: #fff0f0 !important;
  }
  .bl-subnote {
    display: block;
    font-size: 0.82em;
    color: #777;
    font-weight: normal;
    line-height: 1.3;
  }
  .bl-advanced {
    margin: 0.4em 0 1em 0;
    padding: 6px 10px;
    border: 1px solid #e4e4e4;
    border-radius: 4px;
    background: #fcfcfc;
    max-width: 540px;
  }
  .bl-advanced summary {
    cursor: pointer;
    font-size: 0.88em;
    color: #555;
    font-weight: bold;
    user-select: none;
  }
  .bl-advanced[open] summary {
    margin-bottom: 8px;
    padding-bottom: 6px;
    border-bottom: 1px dashed #e0e0e0;
  }
  .bl-actions {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    gap: 10px;
    margin: 0.8em 0 1em 0;
  }
  .bl-page-badge {
    font-size: 0.84em;
    color: #555;
    background: #f3f6f8;
    border: 1px solid #d8e2e8;
    border-radius: 3px;
    padding: 4px 9px;
  }
  .bl-error-msg {
    display: none;
    margin: 0 0 1em 0;
    padding: 8px 12px;
    border-left: 4px solid #d32f2f;
    background: #fff0f0;
    color: #b71c1c;
    font-size: 0.9em;
  }
  .bl-diagram-box {
    margin: 1.2em 0;
    padding: 12px;
    border: 1px solid #ddd;
    border-radius: 4px;
    background: #fafafa;
    text-align: center;
  }
  .bl-diagram-header {
    display: flex;
    justify-content: space-between;
    align-items: baseline;
    flex-wrap: wrap;
    gap: 6px;
    margin-bottom: 6px;
    text-align: left;
  }
  .bl-diagram-title {
    font-size: 0.86em;
    font-weight: bold;
    color: #555;
  }
  .bl-tile-note {
    display: none;
    font-size: 0.8em;
    color: #0277bd;
    background: #e6f6fc;
    padding: 2px 8px;
    border-radius: 3px;
    border: 1px solid #b3e5fc;
  }
  #bl-svg {
    width: 100%;
    max-width: 640px;
    height: auto;
    max-height: 340px;
    display: block;
    margin: 0 auto;
  }
  .bl-legend {
    display: flex;
    flex-wrap: wrap;
    gap: 14px;
    justify-content: center;
    margin-top: 8px;
    font-size: 0.8em;
    color: #666;
  }
  .bl-legend-item {
    display: inline-flex;
    align-items: center;
    gap: 5px;
  }
  .bl-swatch {
    display: inline-block;
    width: 16px;
    height: 0;
    border-top: 2px solid #111;
  }
  .bl-results-table {
    border-collapse: collapse;
    width: 100%;
    margin: 1.2em 0;
  }
  .bl-results-table th {
    text-align: left;
    padding: 6px 8px;
    background: #eee;
    border: 1px solid #ccc;
  }
  .bl-results-table th.num,
  .bl-results-table td.num {
    text-align: right;
    white-space: nowrap;
  }
  .bl-results-table td {
    padding: 6px 8px;
    border: 1px solid #ccc;
  }
  .bl-steps {
    margin-top: 1.4em;
    padding-top: 0.4em;
  }
  .bl-steps h3 {
    margin: 0.8em 0 0.5em 0;
  }
  .bl-steps ol {
    margin: 0.5em 0 0 1.4em;
    padding: 0;
  }
  .bl-steps li {
    margin-bottom: 0.45em;
    line-height: 1.5;
  }
</style>

<div id="banneton-calc-app">
  <div class="bl-topbar">
    <div class="bl-preset-wrap">
      <label for="bl-preset"><strong>Basket size:</strong></label>
      <select id="bl-preset" class="bl-select" onchange="onPresetChange()">
        <option value="15.2,6.5">6" / 15 cm Mini (350-400 g dough)</option>
        <option value="18.0,7.0">7" / 18 cm Small (500 g dough)</option>
        <option value="20.3,7.5">8" / 20 cm Medium (600-750 g dough)</option>
        <option value="22.9,8.5">9" / 23 cm Standard (800-950 g dough)</option>
        <option value="25.4,8.6" selected>10" / 25 cm Large (1.0-1.2 kg dough)</option>
        <option value="28.0,9.0">11" / 28 cm Extra Large (1.3-1.5 kg dough)</option>
        <option value="30.5,9.5">12" / 30 cm Miche / XL (1.5-2.0 kg dough)</option>
        <option value="custom">Custom dimensions</option>
      </select>
    </div>
    <button type="button" id="bl-reset" class="bl-btn" onclick="resetDefaults()">Reset defaults</button>
  </div>

  <table class="bl-form-table">
    <tr>
      <td>
        <strong>Outer Diameter (D)</strong>
        <span class="bl-subnote">Top outside-to-outside diameter of the basket rim</span>
      </td>
      <td class="bl-input-cell">
        <input type="number" id="in-D" class="bl-input" value="25.4" min="10" max="50" step="0.1" oninput="onManualInput()">
      </td>
      <td class="bl-unit-cell">cm</td>
    </tr>
    <tr>
      <td>
        <strong>Outer Depth (H)</strong>
        <span class="bl-subnote">Total outside height from table to top of the rim</span>
      </td>
      <td class="bl-input-cell">
        <input type="number" id="in-H" class="bl-input" value="8.6" min="4" max="20" step="0.1" oninput="onManualInput()">
      </td>
      <td class="bl-unit-cell">cm</td>
    </tr>
  </table>

  <details class="bl-advanced">
    <summary>Advanced allowances (defaults: 1.0 cm seam, 2.0 cm elastic turn)</summary>
    <table class="bl-form-table" style="margin-bottom: 0;">
      <tr>
        <td>
          <strong>Seam Allowance (SA)</strong>
          <span class="bl-subnote">Added to bottom circle, inner arc, and side panel seams</span>
        </td>
        <td class="bl-input-cell">
          <input type="number" id="in-SA" class="bl-input" value="1.0" min="0" max="3" step="0.1" oninput="updateAll()">
        </td>
        <td class="bl-unit-cell">cm</td>
      </tr>
      <tr>
        <td>
          <strong>Elastic Turn (E)</strong>
          <span class="bl-subnote">Turn-under allowance along the outer edge for the elastic casing</span>
        </td>
        <td class="bl-input-cell">
          <input type="number" id="in-E" class="bl-input" value="2.0" min="0.5" max="5" step="0.1" oninput="updateAll()">
        </td>
        <td class="bl-unit-cell">cm</td>
      </tr>
    </table>
  </details>

  <div class="bl-actions">
    <button type="button" id="btn-view-pdf" class="bl-btn bl-btn-primary" onclick="viewPatternPdf()">View PDF (new tab)</button>
    <button type="button" id="btn-save-pdf" class="bl-btn bl-btn-secondary" onclick="savePatternPdf()">Save PDF</button>
    <span id="bl-page-badge" class="bl-page-badge">A4 1:1 - 2 pages</span>
  </div>

  <div id="bl-error" class="bl-error-msg"></div>

  <div class="bl-diagram-box">
    <div class="bl-diagram-header">
      <div class="bl-diagram-title">Pattern Pieces Preview (proportional)</div>
      <div id="bl-tile-note" class="bl-tile-note"></div>
    </div>
    <svg id="bl-svg" viewBox="0 0 640 310" xmlns="http://www.w3.org/2000/svg"></svg>
    <div class="bl-legend">
      <span class="bl-legend-item">
        <span class="bl-swatch" style="border-top: 2px solid #111;"></span>
        <span>Cut line (with allowances)</span>
      </span>
      <span class="bl-legend-item">
        <span class="bl-swatch" style="border-top: 2px dashed #2563eb;"></span>
        <span>Stitch line / elastic fold line</span>
      </span>
      <span class="bl-legend-item">
        <span class="bl-swatch" style="border-top: 2px solid #c62828;"></span>
        <span>Alignment notches</span>
      </span>
    </div>
  </div>

  <table class="bl-results-table">
    <thead>
      <tr>
        <th>Pattern Measurement</th>
        <th class="num">Net (Seamline)</th>
        <th class="num">Cut (With Allowances)</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td><strong>Center Bottom Circle (Cut 1)</strong> - diameter</td>
        <td id="out-d0" class="num"></td>
        <td id="out-d0-cut" class="num"></td>
      </tr>
      <tr>
        <td><strong>Side Panel (Cut 3)</strong> - inner arc radius (R1)</td>
        <td id="out-r1" class="num"></td>
        <td id="out-r1-cut" class="num"></td>
      </tr>
      <tr>
        <td><strong>Side Panel (Cut 3)</strong> - outer arc radius (R2)</td>
        <td id="out-r2" class="num"></td>
        <td id="out-r2-cut" class="num"></td>
      </tr>
      <tr>
        <td>Side panel straight seam length (W = R2 - R1)</td>
        <td id="out-w" class="num"></td>
        <td id="out-w-cut" class="num"></td>
      </tr>
      <tr>
        <td>Side panel sector angle (3 panels total)</td>
        <td id="out-theta" class="num"></td>
        <td id="out-theta3" class="num"></td>
      </tr>
      <tr>
        <td>Outer rim diameter at elastic fold</td>
        <td id="out-dfold" class="num"></td>
        <td class="num">-</td>
      </tr>
      <tr>
        <td><strong>Recommended flat elastic</strong> (6-10 mm wide)</td>
        <td id="out-elastic" class="num" style="font-weight:bold;"></td>
        <td class="num" style="color:#666;">test fit on rim</td>
      </tr>
      <tr>
        <td>Printable A4 (1:1) PDF layout</td>
        <td id="out-pages" class="num" colspan="2"></td>
      </tr>
    </tbody>
  </table>

  <div class="bl-steps">
    <h3>How to Print &amp; Sew Your Liner</h3>
    <ol>
      <li>Click <strong>View PDF</strong> or <strong>Save PDF</strong>, and print on <strong>A4 paper at 100% / Actual Size</strong> (turn off "Fit to page"). Verify the scale check square with a ruler before cutting. For larger baskets where a piece is tiled across multiple sheets, trim along the dashed borders and align the corner <strong>+</strong> crosshairs with tape.</li>
      <li>Pre-wash and iron breathable natural fabric (unbleached linen or cotton). Cut <strong>3 identical Side Panels</strong> and <strong>1 Center Bottom Circle</strong>, snipping small alignment notches at all black/blue notch marks.</li>
      <li>Sew the 3 side panels together right-sides-together along the straight side seams using your seam allowance (default <strong>1.0 cm</strong>), forming a ring. On one seam, leave a ~1.5 cm opening inside the outer elastic turn zone if you want to thread the elastic afterward.</li>
      <li>Clip the concave inner seam allowance of the 3-panel ring every 1.5-2 cm (stopping just short of the stitch line) so it curves smoothly. Pin the 3 panel seams to the <strong>120&deg; black notches</strong> and the 3 panel midpoints to the <strong>60&deg; blue notches</strong> on the bottom circle, then stitch all the way around.</li>
      <li>Fold the outer <strong>elastic turn</strong> (default <strong>2.0 cm</strong>) to the wrong side along the dashed blue fold line (either fold 0.5 cm + 1.5 cm, or serge/zigzag the raw edge and fold 2.0 cm) and stitch the casing. Thread the elastic through, adjust tension directly on your basket so it grips snugly below the rim, stitch the elastic ends together, and close the gap.</li>
    </ol>
  </div>
</div>

<script>
(function() {
  var PT_PER_MM = 72 / 25.4;
  var A4_W = 210.0;
  var A4_H = 297.0;
  var TILE_MARGIN = 10.0;
  var TILE_W = A4_W - 2 * TILE_MARGIN; // 190 mm
  var TILE_H = A4_H - 2 * TILE_MARGIN; // 277 mm
  var SINGLE_MARGIN = 5.0;             // 5 mm min margin for single-page fit (fits up to 10")

  // Standard rattan proofing basket defaults (mm)
  var WALL_T = 9.0;
  var RIM_EASE = 3.0;
  var OUT_DROP = 12.0;
  var N_PANELS = 3;

  var currentState = null;
  var lastBlobUrl = null;

  function el(id) {
    return document.getElementById(id);
  }

  function setValid(inputEl, ok) {
    if (ok) inputEl.classList.remove('invalid');
    else inputEl.classList.add('invalid');
  }

  // Approximate Helvetica character width ratio (in em) for clean PDF centering
  function pdfTextWidthPt(str, fontSizePt, isBold) {
    var total = 0;
    for (var i = 0; i < str.length; i++) {
      var ch = str.charAt(i);
      if ('ilI1|.,:;\'! '.indexOf(ch) >= 0) total += 0.28;
      else if ('fjrt()[]-'.indexOf(ch) >= 0) total += 0.34;
      else if ('mwMW@'.indexOf(ch) >= 0) total += 0.84;
      else if (ch >= 'A' && ch <= 'Z') total += 0.67;
      else if (ch >= '0' && ch <= '9') total += 0.56;
      else total += 0.54;
    }
    return total * fontSizePt * (isBold ? 1.05 : 1.0);
  }

  // Escape ASCII string for PDF literal (...)
  function pdfStr(str) {
    var out = '';
    for (var i = 0; i < str.length; i++) {
      var code = str.charCodeAt(i);
      var ch = str.charAt(i);
      if (ch === '\\' || ch === '(' || ch === ')') out += '\\' + ch;
      else if (code === 0x00B0) out += '\\260'; // degree
      else if (code === 0x00D7) out += '\\327'; // multiply x
      else if (code === 0x00D8) out += '\\330'; // diameter O-slash
      else if (code >= 32 && code <= 126) out += ch;
      else out += '-';
    }
    return '(' + out + ')';
  }

  function f(n) {
    return Number(n).toFixed(3);
  }

  // Compute exact 2-parameter banneton liner geometry (all internal values in mm)
  function computePattern(D_cm, H_cm, SA_cm, E_cm) {
    var D = D_cm * 10;
    var H = H_cm * 10;
    var SA = SA_cm * 10;
    var E = E_cm * 10;

    var r0 = 0.25 * D;
    var rIn = 0.5 * (D - 2 * WALL_T + RIM_EASE);
    var rOut = 0.5 * (D + RIM_EASE);
    var hIn = Math.max(H - WALL_T, 10.0);

    var sWall = Math.hypot(rIn - r0, hIn);
    var sRim = 0.5 * Math.PI * WALL_T;
    var sToRim = sWall + sRim;
    var W = sToRim + OUT_DROP;

    var k = (rOut - r0) / sToRim;
    if (!(k > 0.15 && k < 0.95)) return { error: 'Basket proportions are outside valid cone geometry. Check diameter and depth.' };

    var thetaDeg = (360.0 * k) / N_PANELS;
    var theta = (thetaDeg * Math.PI) / 180.0;
    var ht = theta / 2.0;
    var R1 = r0 / k;
    var R2 = R1 + W;
    var R1Cut = R1 - SA;
    var R2Cut = R2 + E;
    var r0Cut = r0 + SA;

    if (R1Cut <= SA + 8.0) {
      return { error: 'Seam allowance is too large for this basket diameter.' };
    }

    // Parallel SA offset side-seam corner points (in local panel coordinates: apex at 0,0; symmetry axis along +x)
    var tIn = Math.sqrt(R1Cut * R1Cut - SA * SA);
    var tOut = Math.sqrt(R2Cut * R2Cut - SA * SA);
    var cosH = Math.cos(ht);
    var sinH = Math.sin(ht);

    var cInU = { x: tIn * cosH - SA * sinH, y: tIn * sinH + SA * cosH };
    var cOutU = { x: tOut * cosH - SA * sinH, y: tOut * sinH + SA * cosH };
    var cInL = { x: cInU.x, y: -cInU.y };
    var cOutL = { x: cOutU.x, y: -cOutU.y };

    var aInU = Math.atan2(cInU.y, cInU.x);
    var aOutU = Math.atan2(cOutU.y, cOutU.x);

    var sInU = { x: R1 * cosH, y: R1 * sinH };
    var sOutU = { x: R2 * cosH, y: R2 * sinH };
    var sInL = { x: sInU.x, y: -sInU.y };
    var sOutL = { x: sOutU.x, y: -sOutU.y };

    var wCut = Math.hypot(cOutU.x - cInU.x, cOutU.y - cInU.y);
    var dFold = 2 * k * R2;
    var elasticLen = 0.78 * Math.PI * D;

    // Sample cut polygon for exact bounding box & rotation search
    var poly = [];
    for (var i = 0; i <= 120; i++) {
      var a = -aOutU + (2 * aOutU * i) / 120;
      poly.push({ x: R2Cut * Math.cos(a), y: R2Cut * Math.sin(a) });
    }
    for (var j = 0; j <= 60; j++) {
      var b = aInU - (2 * aInU * j) / 60;
      poly.push({ x: R1Cut * Math.cos(b), y: R1Cut * Math.sin(b) });
    }

    var sideLayout = computeSideLayout(poly);
    var circleLayout = computeCircleLayout(r0Cut);

    return {
      D: D, H: H, SA: SA, E: E,
      D_cm: D_cm, H_cm: H_cm, SA_cm: SA_cm, E_cm: E_cm,
      r0: r0, r0Cut: r0Cut,
      R1: R1, R2: R2, R1Cut: R1Cut, R2Cut: R2Cut,
      W: W, wCut: wCut,
      k: k, thetaDeg: thetaDeg, theta: theta, ht: ht,
      cInU: cInU, cOutU: cOutU, cInL: cInL, cOutL: cOutL,
      aInU: aInU, aOutU: aOutU,
      sInU: sInU, sOutU: sOutU, sInL: sInL, sOutL: sOutL,
      dFold: dFold, elasticLen: elasticLen,
      poly: poly,
      sideLayout: sideLayout,
      circleLayout: circleLayout,
      totalPages: sideLayout.pages + circleLayout.pages
    };
  }

  function bboxForRotation(poly, deg) {
    var rad = (deg * Math.PI) / 180;
    var c = Math.cos(rad);
    var s = Math.sin(rad);
    var minX = Infinity, maxX = -Infinity, minY = Infinity, maxY = -Infinity;
    for (var i = 0; i < poly.length; i++) {
      var rx = poly[i].x * c - poly[i].y * s;
      var ry = poly[i].x * s + poly[i].y * c;
      if (rx < minX) minX = rx;
      if (rx > maxX) maxX = rx;
      if (ry < minY) minY = ry;
      if (ry > maxY) maxY = ry;
    }
    return { deg: deg, minX: minX, maxX: maxX, minY: minY, maxY: maxY, w: maxX - minX, h: maxY - minY };
  }

  function computeSideLayout(poly) {
    // 1. Check if any rotation in [0..90] fits on a single A4 page with >= SINGLE_MARGIN
    var bestSingle = null;
    for (var d = 0; d <= 90; d += 0.5) {
      var bb = bboxForRotation(poly, d);
      var m = Math.min((A4_W - bb.w) / 2, (A4_H - bb.h) / 2);
      if (m >= SINGLE_MARGIN) {
        if (!bestSingle || m > bestSingle.margin) {
          bestSingle = {
            tiled: false,
            rotDeg: d,
            cols: 1,
            rows: 1,
            pages: 1,
            margin: m,
            bb: bb,
            tx: (A4_W - bb.w) / 2 - bb.minX,
            ty: (A4_H - bb.h) / 2 - bb.minY
          };
        }
      }
    }
    if (bestSingle) return bestSingle;

    // 2. Multi-page A4 tiling: pick rotation minimizing total tile count (cols * rows), then waste area
    var bestTile = null;
    for (var d2 = 0; d2 <= 90; d2 += 1) {
      var bb2 = bboxForRotation(poly, d2);
      var cols = Math.max(1, Math.ceil((bb2.w + 4) / TILE_W));
      var rows = Math.max(1, Math.ceil((bb2.h + 4) / TILE_H));
      var pages = cols * rows;
      var totalW = cols * TILE_W;
      var totalH = rows * TILE_H;
      var slack = Math.min(totalW - bb2.w, totalH - bb2.h);
      var better = !bestTile ||
        pages < bestTile.pages ||
        (pages === bestTile.pages && slack > bestTile.slack);
      if (better) {
        bestTile = {
          tiled: true,
          rotDeg: d2,
          cols: cols,
          rows: rows,
          pages: pages,
          slack: slack,
          bb: bb2,
          tx: (totalW - bb2.w) / 2 - bb2.minX,
          ty: (totalH - bb2.h) / 2 - bb2.minY
        };
      }
    }
    return bestTile;
  }

  function computeCircleLayout(r0Cut) {
    var diam = 2 * r0Cut;
    // Leave room for notch labels (8 mm around) + footer notes/scale square if fits easily
    if (diam <= A4_W - 18 && diam <= A4_H - 18) {
      return { tiled: false, cols: 1, rows: 1, pages: 1, diam: diam };
    }
    var cols = Math.max(1, Math.ceil((diam + 16) / TILE_W));
    var rows = Math.max(1, Math.ceil((diam + 16) / TILE_H));
    return { tiled: true, cols: cols, rows: rows, pages: cols * rows, diam: diam };
  }

  // ---------- Live Inline SVG Preview ----------
  function renderPreviewSvg(st) {
    var svg = el('bl-svg');
    if (!st || st.error) {
      svg.setAttribute('viewBox', '0 0 640 120');
      svg.innerHTML = '<text x="320" y="65" text-anchor="middle" fill="#b71c1c" font-size="14">' +
        (st && st.error ? st.error : 'Enter valid diameter and depth to preview the pattern.') + '</text>';
      return;
    }

    // Place Side Panel on the left and Center Circle on the right, both to the exact same scale!
    var bbS = bboxForRotation(st.poly, 0);
    var gap = Math.max(55, st.r0Cut * 0.75);
    var circleDiam = 2 * st.r0Cut;
    var worldW = bbS.w + gap + circleDiam;
    var worldH = Math.max(bbS.h, circleDiam);

    var padL = 24, padR = 24, padT = 36, padB = 34;
    var svgW = 640;
    var maxDrawW = svgW - padL - padR;
    var maxDrawH = 245;
    var scale = Math.min(maxDrawW / worldW, maxDrawH / worldH);
    var drawW = worldW * scale;
    var drawH = worldH * scale;
    var svgH = Math.round(drawH + padT + padB);
    var ox = (svgW - drawW) / 2;
    var oy = padT + drawH / 2;

    svg.setAttribute('viewBox', '0 0 ' + svgW + ' ' + svgH);

    // Coordinate mapping for side panel (centered vertically at oy)
    var sxOff = ox - bbS.minX * scale;
    var syOff = oy;
    function spx(p) { return (sxOff + p.x * scale).toFixed(2); }
    function spy(p) { return (syOff + p.y * scale).toFixed(2); }

    var r1cS = (st.R1Cut * scale).toFixed(2);
    var r2cS = (st.R2Cut * scale).toFixed(2);
    var r1S = (st.R1 * scale).toFixed(2);
    var r2S = (st.R2 * scale).toFixed(2);

    var cutPath = 'M ' + spx(st.cOutL) + ' ' + spy(st.cOutL) +
      ' A ' + r2cS + ' ' + r2cS + ' 0 0 1 ' + spx(st.cOutU) + ' ' + spy(st.cOutU) +
      ' L ' + spx(st.cInU) + ' ' + spy(st.cInU) +
      ' A ' + r1cS + ' ' + r1cS + ' 0 0 0 ' + spx(st.cInL) + ' ' + spy(st.cInL) + ' Z';

    var seamPath = 'M ' + spx(st.sOutL) + ' ' + spy(st.sOutL) +
      ' A ' + r2S + ' ' + r2S + ' 0 0 1 ' + spx(st.sOutU) + ' ' + spy(st.sOutU) +
      ' L ' + spx(st.sInU) + ' ' + spy(st.sInU) +
      ' A ' + r1S + ' ' + r1S + ' 0 0 0 ' + spx(st.sInL) + ' ' + spy(st.sInL) + ' Z';

    // Center circle center
    var ccx = ox + (bbS.w + gap + st.r0Cut) * scale;
    var ccy = oy;
    var r0cS = st.r0Cut * scale;
    var r0S = st.r0 * scale;

    var parts = [];
    // Titles above each piece
    var sideMidX = ox + (bbS.w * scale) / 2;
    parts.push('<text x="' + sideMidX.toFixed(1) + '" y="20" text-anchor="middle" font-size="12.5" font-weight="bold" fill="#333">Side Panel (Cut 3)</text>');
    parts.push('<text x="' + ccx.toFixed(1) + '" y="20" text-anchor="middle" font-size="12.5" font-weight="bold" fill="#333">Center Bottom (Cut 1)</text>');

    // Side panel paths
    parts.push('<path d="' + cutPath + '" fill="#eef8fc" stroke="#111" stroke-width="1.6"/>');
    parts.push('<path d="' + seamPath + '" fill="none" stroke="#2563eb" stroke-width="1.2" stroke-dasharray="5,3"/>');

    // Side panel center notches (inner & outer)
    parts.push('<line x1="' + spx({ x: st.R1Cut, y: 0 }) + '" y1="' + spy({ x: st.R1Cut, y: 0 }) +
      '" x2="' + spx({ x: st.R1Cut + 6, y: 0 }) + '" y2="' + spy({ x: st.R1Cut + 6, y: 0 }) +
      '" stroke="#c62828" stroke-width="1.6"/>');
    parts.push('<line x1="' + spx({ x: st.R2Cut, y: 0 }) + '" y1="' + spy({ x: st.R2Cut, y: 0 }) +
      '" x2="' + spx({ x: st.R2Cut - 6, y: 0 }) + '" y2="' + spy({ x: st.R2Cut - 6, y: 0 }) +
      '" stroke="#c62828" stroke-width="1.6"/>');

    // Side panel inner dimension text
    var lblSideX = sxOff + ((st.R1 + st.R2) / 2) * scale;
    parts.push('<text x="' + lblSideX.toFixed(1) + '" y="' + (oy - 4).toFixed(1) + '" text-anchor="middle" font-size="10.5" fill="#222">W = ' + (st.W / 10).toFixed(1) + ' cm</text>');
    parts.push('<text x="' + lblSideX.toFixed(1) + '" y="' + (oy + 11).toFixed(1) + '" text-anchor="middle" font-size="10" fill="#555">\u03B8 = ' + st.thetaDeg.toFixed(1) + '\u00B0</text>');

    // Center circle paths
    parts.push('<circle cx="' + ccx.toFixed(2) + '" cy="' + ccy.toFixed(2) + '" r="' + r0cS.toFixed(2) + '" fill="#eef8fc" stroke="#111" stroke-width="1.6"/>');
    parts.push('<circle cx="' + ccx.toFixed(2) + '" cy="' + ccy.toFixed(2) + '" r="' + r0S.toFixed(2) + '" fill="none" stroke="#2563eb" stroke-width="1.2" stroke-dasharray="5,3"/>');

    // 120 deg seam notches (red) and 60 deg midpoint notches (blue)
    for (var n = 0; n < 3; n++) {
      var aMain = ((n * 120 - 90) * Math.PI) / 180;
      parts.push('<line x1="' + (ccx + r0cS * Math.cos(aMain)).toFixed(2) + '" y1="' + (ccy + r0cS * Math.sin(aMain)).toFixed(2) +
        '" x2="' + (ccx + (r0cS - 7) * Math.cos(aMain)).toFixed(2) + '" y2="' + (ccy + (r0cS - 7) * Math.sin(aMain)).toFixed(2) +
        '" stroke="#c62828" stroke-width="1.8"/>');
      var aMid = ((n * 120 - 30) * Math.PI) / 180;
      parts.push('<line x1="' + (ccx + r0cS * Math.cos(aMid)).toFixed(2) + '" y1="' + (ccy + r0cS * Math.sin(aMid)).toFixed(2) +
        '" x2="' + (ccx + (r0cS - 5) * Math.cos(aMid)).toFixed(2) + '" y2="' + (ccy + (r0cS - 5) * Math.sin(aMid)).toFixed(2) +
        '" stroke="#2563eb" stroke-width="1.3"/>');
    }

    // Center circle labels
    parts.push('<text x="' + ccx.toFixed(1) + '" y="' + (ccy - 3).toFixed(1) + '" text-anchor="middle" font-size="10.5" fill="#222">\u00D8 ' + (2 * st.r0 / 10).toFixed(1) + ' cm</text>');
    parts.push('<text x="' + ccx.toFixed(1) + '" y="' + (ccy + 11).toFixed(1) + '" text-anchor="middle" font-size="9.5" fill="#555">cut ' + (2 * st.r0Cut / 10).toFixed(1) + ' cm</text>');

    // Bottom caption with radii
    parts.push('<text x="' + sideMidX.toFixed(1) + '" y="' + (svgH - 10) + '" text-anchor="middle" font-size="10" fill="#666">R1 = ' +
      (st.R1 / 10).toFixed(1) + ' cm, R2 = ' + (st.R2 / 10).toFixed(1) + ' cm</text>');
    parts.push('<text x="' + ccx.toFixed(1) + '" y="' + (svgH - 10) + '" text-anchor="middle" font-size="10" fill="#666">3 notches @ 120\u00B0</text>');

    svg.innerHTML = parts.join('');
  }

  // ---------- Pure-JS 1:1 Vector A4 PDF Generator (Zero Dependencies) ----------
  function buildPatternPdfBytes(st) {
    var pages = []; // array of content stream strings

    // Helper: page coordinate conversion (mm with y-down -> PDF pt with y-up)
    function px(x) { return (x * PT_PER_MM).toFixed(3); }
    function py(y) { return ((A4_H - y) * PT_PER_MM).toFixed(3); }

    // Emit cubic Bezier segments approximating a circular arc in mm (y-down)
    function arcOps(cx, cy, r, a1, a2, doMove) {
      var cmds = [];
      var total = a2 - a1;
      var segs = Math.max(1, Math.ceil(Math.abs(total) / (Math.PI / 4)));
      var dt = total / segs;
      var k = (4 / 3) * Math.tan(dt / 4);
      for (var i = 0; i < segs; i++) {
        var t1 = a1 + i * dt;
        var t2 = t1 + dt;
        var c1 = Math.cos(t1), s1 = Math.sin(t1);
        var c2 = Math.cos(t2), s2 = Math.sin(t2);
        var p0x = cx + r * c1, p0y = cy + r * s1;
        var p3x = cx + r * c2, p3y = cy + r * s2;
        var p1x = p0x - k * r * s1, p1y = p0y + k * r * c1;
        var p2x = p3x + k * r * s2, p2y = p3y - k * r * c2;
        if (i === 0 && doMove) {
          cmds.push(px(p0x) + ' ' + py(p0y) + ' m');
        }
        cmds.push(px(p1x) + ' ' + py(p1y) + ' ' + px(p2x) + ' ' + py(p2y) + ' ' + px(p3x) + ' ' + py(p3y) + ' c');
      }
      return cmds.join('\n');
    }

    function lineOp(x1, y1, x2, y2) {
      return px(x1) + ' ' + py(y1) + ' m ' + px(x2) + ' ' + py(y2) + ' l S';
    }

    function rectOp(x, y, w, h, paint) {
      // y is top edge in mm; PDF re takes bottom-left (x, A4_H - (y + h))
      return px(x) + ' ' + py(y + h) + ' ' + (w * PT_PER_MM).toFixed(3) + ' ' + (h * PT_PER_MM).toFixed(3) + ' re ' + paint;
    }

    // Draw centered text at (xMm, yMm) rotated by rotDegCW (clockwise in screen y-down coords, same sign as SVG rotate!)
    function textOp(str, xMm, yMm, sizePt, opts) {
      opts = opts || {};
      var font = opts.bold ? '/F2' : '/F1';
      var color = opts.color || '0.07 0.07 0.07';
      var align = opts.align || 'center'; // 'left' | 'center' | 'right'
      var rotCW = opts.rotCW || 0;
      // In PDF y-up space, SVG clockwise rotation +rotCW corresponds to PDF angle -rotCW
      var rad = (-rotCW * Math.PI) / 180;
      var ca = Math.cos(rad);
      var sa = Math.sin(rad);
      var wPt = pdfTextWidthPt(str, sizePt, !!opts.bold);
      var dxPt = align === 'center' ? -wPt / 2 : (align === 'right' ? -wPt : 0);
      var dyPt = -sizePt * 0.32;
      var tx = xMm * PT_PER_MM + dxPt * ca - dyPt * sa;
      var ty = (A4_H - yMm) * PT_PER_MM + dxPt * sa + dyPt * ca;
      return 'BT ' + color + ' rg ' + font + ' ' + sizePt.toFixed(2) + ' Tf ' +
        ca.toFixed(5) + ' ' + sa.toFixed(5) + ' ' + (-sa).toFixed(5) + ' ' + ca.toFixed(5) + ' ' +
        tx.toFixed(3) + ' ' + ty.toFixed(3) + ' Tm ' + pdfStr(str) + ' Tj ET';
    }

    function scaleBoxOps(xMm, yMm, sizeMm) {
      var s = [];
      s.push('q 0.1 0.1 0.1 RG 1.1 w ' + rectOp(xMm, yMm, sizeMm, sizeMm, 'S'));
      s.push('0.6 0.6 0.6 RG 0.5 w [3 3] 0 d');
      s.push(lineOp(xMm, yMm + sizeMm / 2, xMm + sizeMm, yMm + sizeMm / 2));
      s.push(lineOp(xMm + sizeMm / 2, yMm, xMm + sizeMm / 2, yMm + sizeMm));
      s.push('Q');
      var fs = sizeMm >= 45 ? 9.5 : 7.5;
      s.push(textOp('SCALE CHECK', xMm + sizeMm / 2, yMm + sizeMm * 0.40, fs, { bold: true }));
      s.push(textOp(sizeMm + ' \u00D7 ' + sizeMm + ' mm', xMm + sizeMm / 2, yMm + sizeMm * 0.58, fs));
      s.push(textOp('Print at 100%', xMm + sizeMm / 2, yMm + sizeMm * 0.85, fs * 0.78, { color: '0.35 0.35 0.35' }));
      return s.join('\n');
    }

    function tileFrameOps(row, col, rows, cols, label) {
      var s = [];
      // Dashed trim box around the 190 x 277 mm tile window
      s.push('q 0.55 0.55 0.55 RG 0.6 w [4 3] 0 d ' + rectOp(TILE_MARGIN, TILE_MARGIN, TILE_W, TILE_H, 'S') + ' Q');
      // Corner registration crosshairs (+)
      var corners = [
        [TILE_MARGIN, TILE_MARGIN],
        [A4_W - TILE_MARGIN, TILE_MARGIN],
        [TILE_MARGIN, A4_H - TILE_MARGIN],
        [A4_W - TILE_MARGIN, A4_H - TILE_MARGIN]
      ];
      s.push('q 0.1 0.1 0.1 RG 0.9 w');
      for (var i = 0; i < corners.length; i++) {
        var cx = corners[i][0], cy = corners[i][1];
        s.push(lineOp(cx - 3.5, cy, cx + 3.5, cy));
        s.push(lineOp(cx, cy - 3.5, cx, cy + 3.5));
      }
      s.push('Q');
      s.push(textOp(label + ' - Tile R' + (row + 1) + ' C' + (col + 1) + ' of ' + rows + '\u00D7' + cols + ' (trim dashed line & match +)',
        A4_W / 2, 5.5, 8, { color: '0.35 0.35 0.35' }));
      return s.join('\n');
    }

    // Build drawing commands for the Side Panel given rigid transform (rotDeg, tx, ty) in page mm
    function drawSidePanelOps(rotDeg, tx, ty) {
      var rad = (rotDeg * Math.PI) / 180;
      var cr = Math.cos(rad), sr = Math.sin(rad);
      function xf(pt) {
        return { x: pt.x * cr - pt.y * sr + tx, y: pt.x * sr + pt.y * cr + ty };
      }
      var apex = { x: tx, y: ty };
      var s = [];

      // Cut path (filled very light gray, solid black stroke)
      var pOutU = xf(st.cOutU), pInU = xf(st.cInU), pInL = xf(st.cInL);
      s.push('q 0.975 0.98 0.985 rg 0.07 0.07 0.07 RG 1.7 w 1 J 1 j');
      s.push(arcOps(apex.x, apex.y, st.R2Cut, -st.aOutU + rad, st.aOutU + rad, true));
      s.push(px(pInU.x) + ' ' + py(pInU.y) + ' l');
      s.push(arcOps(apex.x, apex.y, st.R1Cut, st.aInU + rad, -st.aInU + rad, false));
      s.push('h B Q');

      // Seamline / elastic fold line (dashed blue)
      var psInU = xf(st.sInU);
      s.push('q 0.14 0.39 0.92 RG 1.25 w [8.5 5.5] 0 d');
      s.push(arcOps(apex.x, apex.y, st.R2, -st.ht + rad, st.ht + rad, true));
      s.push(px(psInU.x) + ' ' + py(psInU.y) + ' l');
      s.push(arcOps(apex.x, apex.y, st.R1, st.ht + rad, -st.ht + rad, false));
      s.push('h S Q');

      // Elastic fold-line extension ticks across side SA
      if (st.SA > 0.1) {
        var tFold = Math.sqrt(st.R2 * st.R2 - st.SA * st.SA);
        var cosH = Math.cos(st.ht), sinH = Math.sin(st.ht);
        var fuOut = xf({ x: tFold * cosH - st.SA * sinH, y: tFold * sinH + st.SA * cosH });
        var fuIn = xf(st.sOutU);
        var flOut = xf({ x: tFold * cosH - st.SA * sinH, y: -(tFold * sinH + st.SA * cosH) });
        var flIn = xf(st.sOutL);
        s.push('q 0.14 0.39 0.92 RG 1.0 w [4 3] 0 d');
        s.push(lineOp(fuOut.x, fuOut.y, fuIn.x, fuIn.y));
        s.push(lineOp(flOut.x, flOut.y, flIn.x, flIn.y));
        s.push('Q');
      }

      // Center alignment notches on inner & outer cut arcs
      var nIn1 = xf({ x: st.R1Cut, y: 0 }), nIn2 = xf({ x: st.R1Cut + 4.5, y: 0 });
      var nOut1 = xf({ x: st.R2Cut, y: 0 }), nOut2 = xf({ x: st.R2Cut - 4.5, y: 0 });
      s.push('q 0.07 0.07 0.07 RG 1.7 w');
      s.push(lineOp(nIn1.x, nIn1.y, nIn2.x, nIn2.y));
      s.push(lineOp(nOut1.x, nOut1.y, nOut2.x, nOut2.y));
      s.push('Q');

      // Grainline arrow along centerline (outer half, clear of center text)
      var gStart = st.R1 + st.W * 0.65;
      var gEnd = st.R1 + st.W * 0.92;
      if (gEnd - gStart >= 18) {
        var g1 = xf({ x: gStart, y: 0 }), g2 = xf({ x: gEnd, y: 0 });
        var g1a = xf({ x: gStart + 3.2, y: 1.4 }), g1b = xf({ x: gStart + 3.2, y: -1.4 });
        var g2a = xf({ x: gEnd - 3.2, y: 1.4 }), g2b = xf({ x: gEnd - 3.2, y: -1.4 });
        s.push('q 0.3 0.3 0.3 RG 0.9 w');
        s.push(lineOp(g1.x, g1.y, g2.x, g2.y));
        s.push(lineOp(g1.x, g1.y, g1a.x, g1a.y));
        s.push(lineOp(g1.x, g1.y, g1b.x, g1b.y));
        s.push(lineOp(g2.x, g2.y, g2a.x, g2a.y));
        s.push(lineOp(g2.x, g2.y, g2b.x, g2b.y));
        s.push('Q');
        var gLbl = xf({ x: (gStart + gEnd) / 2, y: 5.0 });
        s.push(textOp('GRAINLINE', gLbl.x, gLbl.y, 7.5, { rotCW: rotDeg, color: '0.35 0.35 0.35' }));
      }

      // Main text block (centered around r = R1 + 0.36 * W, parallel to arcs)
      var textRot = rotDeg - 90;
      var rMid = st.R1 + st.W * 0.36;
      var lines = [
        { txt: 'BANNETON LINER - SIDE PANEL', off: -11, sz: 12.5, bold: true, col: '0.07 0.07 0.07' },
        { txt: 'CUT 3 (identical)  |  Basket: ' + st.D_cm.toFixed(1) + ' \u00D7 ' + st.H_cm.toFixed(1) + ' cm', off: -5, sz: 9.5, bold: true, col: '0.15 0.15 0.15' },
        { txt: 'Seamline: R1=' + (st.R1 / 10).toFixed(1) + ' cm, R2=' + (st.R2 / 10).toFixed(1) + ' cm, angle=' + st.thetaDeg.toFixed(1) + '\u00B0, W=' + (st.W / 10).toFixed(1) + ' cm', off: 1, sz: 7.8, col: '0.25 0.25 0.25' },
        { txt: 'Dashed blue = stitch / elastic fold  |  Solid black = cut (+' + st.SA_cm.toFixed(1) + ' cm SA, +' + st.E_cm.toFixed(1) + ' cm turn)', off: 6, sz: 7.5, col: '0.14 0.39 0.92' }
      ];
      for (var li = 0; li < lines.length; li++) {
        var ln = lines[li];
        var pt = xf({ x: rMid + ln.off, y: 0 });
        s.push(textOp(ln.txt, pt.x, pt.y, ln.sz, { bold: ln.bold, color: ln.col, rotCW: textRot }));
      }

      // Edge labels
      var lblOut = xf({ x: st.R2 + st.E * 0.45, y: 0 });
      s.push(textOp('+' + st.E_cm.toFixed(1) + ' cm ELASTIC TURN', lblOut.x, lblOut.y, 7.5, { color: '0.14 0.39 0.92', rotCW: textRot }));
      if (st.SA >= 6) {
        var angInLbl = Math.min(0.28, st.ht * 0.45);
        var rInLbl = st.R1 - st.SA * 0.5;
        var lblIn = xf({ x: rInLbl * Math.cos(angInLbl), y: rInLbl * Math.sin(angInLbl) });
        s.push(textOp('+' + st.SA_cm.toFixed(1) + ' cm SA (bottom)', lblIn.x, lblIn.y, 7.0, { color: '0.14 0.39 0.92', rotCW: textRot + (angInLbl * 180) / Math.PI }));
      }

      return s.join('\n');
    }

    // ---- 1. Side Panel Page(s) ----
    var sl = st.sideLayout;
    if (!sl.tiled) {
      var ops = [];
      ops.push(drawSidePanelOps(sl.rotDeg, sl.tx, sl.ty));

      // Pick clearest corner for 30 x 30 mm scale box
      var rad = (sl.rotDeg * Math.PI) / 180;
      var cr = Math.cos(rad), sr = Math.sin(rad);
      var xfPoly = st.poly.map(function(p) {
        return { x: p.x * cr - p.y * sr + sl.tx, y: p.x * sr + p.y * cr + sl.ty };
      });
      var candidates = [
        { x: 10, y: 257 },
        { x: 170, y: 257 },
        { x: 10, y: 18 },
        { x: 170, y: 18 }
      ];
      var bestCorner = candidates[0], bestClear = -1;
      for (var ci = 0; ci < candidates.length; ci++) {
        var bx = candidates[ci].x, by = candidates[ci].y;
        var minDist = Infinity;
        for (var pi = 0; pi < xfPoly.length; pi++) {
          var dx = Math.max(bx - xfPoly[pi].x, 0, xfPoly[pi].x - (bx + 30));
          var dy = Math.max(by - xfPoly[pi].y, 0, xfPoly[pi].y - (by + 30));
          var dist = Math.hypot(dx, dy);
          if (dist < minDist) minDist = dist;
        }
        if (minDist > bestClear) {
          bestClear = minDist;
          bestCorner = candidates[ci];
        }
      }
      ops.push(scaleBoxOps(bestCorner.x, bestCorner.y, 30));
      ops.push(textOp('Page 1 of ' + st.totalPages + ' - A4 (210 \u00D7 297 mm) - 1:1 Scale (Print at 100%)', 10, 10, 8.5, { align: 'left', color: '0.35 0.35 0.35' }));
      pages.push(ops.join('\n'));
    } else {
      for (var r = 0; r < sl.rows; r++) {
        for (var c = 0; c < sl.cols; c++) {
          var tOps = [];
          tOps.push('q ' + rectOp(TILE_MARGIN, TILE_MARGIN, TILE_W, TILE_H, 'W n'));
          tOps.push(drawSidePanelOps(sl.rotDeg, sl.tx - c * TILE_W + TILE_MARGIN, sl.ty - r * TILE_H + TILE_MARGIN));
          tOps.push('Q');
          tOps.push(tileFrameOps(r, c, sl.rows, sl.cols, 'Side Panel (Cut 3)'));
          pages.push(tOps.join('\n'));
        }
      }
    }

    // ---- 2. Center Bottom Circle Page(s) ----
    function drawCircleOps(ccx, ccy) {
      var s = [];
      // Cut circle
      s.push('q 0.975 0.98 0.985 rg 0.07 0.07 0.07 RG 1.7 w');
      s.push(arcOps(ccx, ccy, st.r0Cut, 0, 2 * Math.PI, true) + ' h B Q');
      // Seamline circle
      s.push('q 0.14 0.39 0.92 RG 1.25 w [8.5 5.5] 0 d');
      s.push(arcOps(ccx, ccy, st.r0, 0, 2 * Math.PI, true) + ' h S Q');
      // Center cross
      s.push('q 0.55 0.55 0.55 RG 0.8 w');
      s.push(lineOp(ccx - 3.5, ccy, ccx + 3.5, ccy));
      s.push(lineOp(ccx, ccy - 3.5, ccx, ccy + 3.5));
      s.push('Q');
      // 120 deg seam notches & 60 deg midpoint notches
      for (var n = 0; n < 3; n++) {
        var aM = ((n * 120 - 90) * Math.PI) / 180;
        s.push('q 0.07 0.07 0.07 RG 1.8 w ' +
          lineOp(ccx + st.r0Cut * Math.cos(aM), ccy + st.r0Cut * Math.sin(aM),
            ccx + (st.r0Cut - 6) * Math.cos(aM), ccy + (st.r0Cut - 6) * Math.sin(aM)) + ' Q');
        s.push(textOp('Seam ' + (n + 1), ccx + (st.r0Cut + 5.5) * Math.cos(aM), ccy + (st.r0Cut + 5.5) * Math.sin(aM), 8, { color: '0.15 0.15 0.15' }));

        var aMid = ((n * 120 - 30) * Math.PI) / 180;
        s.push('q 0.14 0.39 0.92 RG 1.2 w ' +
          lineOp(ccx + st.r0Cut * Math.cos(aMid), ccy + st.r0Cut * Math.sin(aMid),
            ccx + (st.r0Cut - 4.5) * Math.cos(aMid), ccy + (st.r0Cut - 4.5) * Math.sin(aMid)) + ' Q');
      }

      // Labels (adapt font slightly for very small baskets like 6")
      var compact = st.r0 < 48;
      var sTitle = compact ? 9.5 : 12.5;
      var sSub = compact ? 8.2 : 10.5;
      var sInfo = compact ? 6.8 : 8.2;
      var sp = compact ? 5.0 : 6.5;

      s.push(textOp('BANNETON LINER', ccx, ccy - sp * 3.6, sTitle, { bold: true }));
      s.push(textOp('CENTER BOTTOM - CUT 1', ccx, ccy - sp * 2.5, sSub, { bold: true }));
      s.push(textOp('Seamline: \u00D8 ' + (2 * st.r0 / 10).toFixed(1) + ' cm (r=' + (st.r0 / 10).toFixed(2) + ' cm)', ccx, ccy - sp * 1.3, sInfo, { color: '0.14 0.39 0.92' }));
      s.push(textOp('Cut (+' + st.SA_cm.toFixed(1) + ' cm SA): \u00D8 ' + (2 * st.r0Cut / 10).toFixed(1) + ' cm', ccx, ccy + sp * 1.4, sInfo));
      s.push(textOp('Black = 3 seams (120\u00B0) | Blue = midpoints', ccx, ccy + sp * 2.5, sInfo * 0.9, { color: '0.35 0.35 0.35' }));
      return s.join('\n');
    }

    var cl = st.circleLayout;
    if (!cl.tiled) {
      var cOps = [];
      var pageNum = pages.length + 1;
      var ccx = A4_W / 2;
      var ccy = Math.min(115, 24 + st.r0Cut);
      if (ccy + st.r0Cut > 205) ccy = 105; // center vertically if large circle
      cOps.push(drawCircleOps(ccx, ccy));
      cOps.push(textOp('Page ' + pageNum + ' of ' + st.totalPages + ' - A4 (210 \u00D7 297 mm) - 1:1 Scale (Print at 100%)', 14, 13, 8.5, { align: 'left', color: '0.35 0.35 0.35' }));

      // Scale square + sewing summary at bottom of page (when circle leaves room below y=210)
      var footerY = Math.max(216, ccy + st.r0Cut + 14);
      if (footerY <= 238) {
        cOps.push(scaleBoxOps(16, footerY, 50));
        var sx = 76;
        cOps.push(textOp('Summary - Round Banneton (' + st.D_cm.toFixed(1) + ' \u00D7 ' + st.H_cm.toFixed(1) + ' cm)', sx, footerY + 4, 10, { align: 'left', bold: true }));
        var notes = [
          '- Cut 3x Side Panel + 1x Center Bottom from pre-washed linen/cotton.',
          '- Sew the 3 side panels together at ' + st.SA_cm.toFixed(1) + ' cm SA (leave 1.5 cm open in casing).',
          '- Clip concave inner SA, match 120\u00B0/60\u00B0 notches, sew to center bottom.',
          '- Fold outer ' + st.E_cm.toFixed(1) + ' cm elastic turn under along dashed R2 line and stitch casing.',
          '- Elastic: ~' + Math.round(st.elasticLen / 10) + ' cm of 6-10 mm flat elastic (test fit on basket).',
          '- Verify the 50 \u00D7 50 mm scale square with a ruler before cutting.'
        ];
        for (var ni = 0; ni < notes.length; ni++) {
          cOps.push(textOp(notes[ni], sx, footerY + 12 + ni * 6.2, 8.2, { align: 'left', color: '0.2 0.2 0.2' }));
        }
      } else {
        cOps.push(scaleBoxOps(12, 255, 30));
      }
      pages.push(cOps.join('\n'));
    } else {
      var totW = cl.cols * TILE_W;
      var totH = cl.rows * TILE_H;
      for (var cr2 = 0; cr2 < cl.rows; cr2++) {
        for (var cc2 = 0; cc2 < cl.cols; cc2++) {
          var ctOps = [];
          ctOps.push('q ' + rectOp(TILE_MARGIN, TILE_MARGIN, TILE_W, TILE_H, 'W n'));
          ctOps.push(drawCircleOps(totW / 2 - cc2 * TILE_W + TILE_MARGIN, totH / 2 - cr2 * TILE_H + TILE_MARGIN));
          ctOps.push('Q');
          ctOps.push(tileFrameOps(cr2, cc2, cl.rows, cl.cols, 'Center Bottom (Cut 1)'));
          if (cr2 === 0 && cc2 === 0) ctOps.push(scaleBoxOps(14, 14, 30));
          pages.push(ctOps.join('\n'));
        }
      }
    }

    // Assemble PDF 1.4 objects with exact byte offsets (100% pure 7-bit ASCII)
    var objs = [];
    // 1: Catalog, 2: Pages, 3: Font Helvetica, 4: Font Helvetica-Bold
    var pageObjIds = [];
    var nextId = 5;
    var pageObjs = [];
    for (var p = 0; p < pages.length; p++) {
      var contentId = nextId++;
      var pageId = nextId++;
      pageObjIds.push(pageId);
      var stream = pages[p];
      pageObjs.push({ id: contentId, body: '<< /Length ' + stream.length + ' >>\nstream\n' + stream + '\nendstream' });
      pageObjs.push({
        id: pageId,
        body: '<< /Type /Page /Parent 2 0 R /MediaBox [0 0 ' + (A4_W * PT_PER_MM).toFixed(2) + ' ' + (A4_H * PT_PER_MM).toFixed(2) + '] ' +
          '/Resources << /Font << /F1 3 0 R /F2 4 0 R >> >> /Contents ' + contentId + ' 0 R >>'
      });
    }

    objs.push({ id: 1, body: '<< /Type /Catalog /Pages 2 0 R >>' });
    objs.push({ id: 2, body: '<< /Type /Pages /Count ' + pageObjIds.length + ' /Kids [' + pageObjIds.map(function(id) { return id + ' 0 R'; }).join(' ') + '] >>' });
    objs.push({ id: 3, body: '<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica /Encoding /WinAnsiEncoding >>' });
    objs.push({ id: 4, body: '<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica-Bold /Encoding /WinAnsiEncoding >>' });
    for (var po = 0; po < pageObjs.length; po++) objs.push(pageObjs[po]);

    objs.sort(function(a, b) { return a.id - b.id; });

    var pdf = '%PDF-1.4\n';
    var offsets = [0];
    for (var oi = 0; oi < objs.length; oi++) {
      offsets.push(pdf.length);
      pdf += objs[oi].id + ' 0 obj\n' + objs[oi].body + '\nendobj\n';
    }
    var xrefPos = pdf.length;
    pdf += 'xref\n0 ' + (objs.length + 1) + '\n';
    pdf += '0000000000 65535 f \n';
    for (var xi = 1; xi < offsets.length; xi++) {
      var offStr = String(offsets[xi]);
      while (offStr.length < 10) offStr = '0' + offStr;
      pdf += offStr + ' 00000 n \n';
    }
    pdf += 'trailer\n<< /Size ' + (objs.length + 1) + ' /Root 1 0 R >>\nstartxref\n' + xrefPos + '\n%%EOF\n';

    var bytes = new Uint8Array(pdf.length);
    for (var bi = 0; bi < pdf.length; bi++) bytes[bi] = pdf.charCodeAt(bi) & 0xFF;
    return bytes;
  }

  function makePdfBlobUrl() {
    if (!currentState || currentState.error) return null;
    if (lastBlobUrl) {
      URL.revokeObjectURL(lastBlobUrl);
      lastBlobUrl = null;
    }
    var bytes = buildPatternPdfBytes(currentState);
    var blob = new Blob([bytes], { type: 'application/pdf' });
    lastBlobUrl = URL.createObjectURL(blob);
    return lastBlobUrl;
  }

  window.viewPatternPdf = function() {
    var url = makePdfBlobUrl();
    if (!url) return;
    window.open(url, '_blank', 'noopener');
  };

  window.savePatternPdf = function() {
    var url = makePdfBlobUrl();
    if (!url) return;
    var a = document.createElement('a');
    a.href = url;
    a.download = 'banneton-liner-' + currentState.D_cm.toFixed(1) + 'x' + currentState.H_cm.toFixed(1) + 'cm.pdf';
    document.body.appendChild(a);
    a.click();
    document.body.removeChild(a);
  };

  window.onPresetChange = function() {
    var val = el('bl-preset').value;
    if (val !== 'custom') {
      var parts = val.split(',');
      el('in-D').value = parts[0];
      el('in-H').value = parts[1];
      updateAll();
    }
  };

  window.onManualInput = function() {
    var D = parseFloat(el('in-D').value);
    var H = parseFloat(el('in-H').value);
    var sel = el('bl-preset');
    var matched = 'custom';
    for (var i = 0; i < sel.options.length; i++) {
      var v = sel.options[i].value;
      if (v === 'custom') continue;
      var p = v.split(',');
      if (!isNaN(D) && !isNaN(H) && Math.abs(parseFloat(p[0]) - D) < 0.05 && Math.abs(parseFloat(p[1]) - H) < 0.05) {
        matched = v;
        break;
      }
    }
    sel.value = matched;
    updateAll();
  };

  window.resetDefaults = function() {
    el('bl-preset').value = '25.4,8.6';
    el('in-D').value = '25.4';
    el('in-H').value = '8.6';
    el('in-SA').value = '1.0';
    el('in-E').value = '2.0';
    updateAll();
  };

  window.updateAll = function() {
    var inD = el('in-D');
    var inH = el('in-H');
    var inSA = el('in-SA');
    var inE = el('in-E');

    var D = parseFloat(inD.value);
    var H = parseFloat(inH.value);
    var SA = parseFloat(inSA.value);
    var E = parseFloat(inE.value);

    var dOk = !isNaN(D) && D >= 10 && D <= 50;
    var hOk = !isNaN(H) && H >= 4 && H <= 20;
    var saOk = !isNaN(SA) && SA >= 0 && SA <= 3;
    var eOk = !isNaN(E) && E >= 0.5 && E <= 5;

    setValid(inD, dOk);
    setValid(inH, hOk);
    setValid(inSA, saOk);
    setValid(inE, eOk);

    var errBox = el('bl-error');
    var viewBtn = el('btn-view-pdf');
    var saveBtn = el('btn-save-pdf');
    var badge = el('bl-page-badge');
    var tileNote = el('bl-tile-note');

    if (!dOk || !hOk || !saOk || !eOk) {
      currentState = null;
      errBox.style.display = 'block';
      errBox.textContent = 'Enter valid measurements: diameter 10-50 cm, depth 4-20 cm, seam allowance 0-3 cm, elastic turn 0.5-5 cm.';
      viewBtn.disabled = true;
      saveBtn.disabled = true;
      badge.textContent = 'Invalid inputs';
      tileNote.style.display = 'none';
      clearOutputs();
      renderPreviewSvg(null);
      return;
    }

    var st = computePattern(D, H, SA, E);
    if (st.error) {
      currentState = st;
      errBox.style.display = 'block';
      errBox.textContent = st.error;
      viewBtn.disabled = true;
      saveBtn.disabled = true;
      badge.textContent = 'Invalid geometry';
      tileNote.style.display = 'none';
      clearOutputs();
      renderPreviewSvg(st);
      return;
    }

    currentState = st;
    errBox.style.display = 'none';
    viewBtn.disabled = false;
    saveBtn.disabled = false;

    var sl = st.sideLayout;
    var cl = st.circleLayout;
    var pageDesc = st.totalPages + ' A4 ' + (st.totalPages === 1 ? 'page' : 'pages');
    if (sl.tiled || cl.tiled) {
      var partsDesc = [];
      if (sl.tiled) partsDesc.push('side panel tiled ' + sl.rows + '\u00D7' + sl.cols);
      else partsDesc.push('side panel 1 pg');
      if (cl.tiled) partsDesc.push('bottom tiled ' + cl.rows + '\u00D7' + cl.cols);
      else partsDesc.push('bottom 1 pg');
      badge.textContent = 'A4 1:1 - ' + pageDesc + ' (auto-tiled)';
      tileNote.style.display = 'inline-block';
      tileNote.textContent = 'Auto-tiled on A4: ' + partsDesc.join(', ');
      el('out-pages').textContent = pageDesc + ' (' + partsDesc.join(', ') + ')';
    } else {
      badge.textContent = 'A4 1:1 - ' + pageDesc + ' (no taping)';
      tileNote.style.display = 'none';
      el('out-pages').textContent = pageDesc + ' (1 side panel + 1 bottom circle, no taping)';
    }

    el('out-d0').textContent = (2 * st.r0 / 10).toFixed(1) + ' cm';
    el('out-d0-cut').textContent = (2 * st.r0Cut / 10).toFixed(1) + ' cm';
    el('out-r1').textContent = (st.R1 / 10).toFixed(1) + ' cm';
    el('out-r1-cut').textContent = (st.R1Cut / 10).toFixed(1) + ' cm';
    el('out-r2').textContent = (st.R2 / 10).toFixed(1) + ' cm';
    el('out-r2-cut').textContent = (st.R2Cut / 10).toFixed(1) + ' cm';
    el('out-w').textContent = (st.W / 10).toFixed(1) + ' cm';
    el('out-w-cut').textContent = (st.wCut / 10).toFixed(1) + ' cm';
    el('out-theta').textContent = st.thetaDeg.toFixed(1) + '\u00B0';
    el('out-theta3').textContent = (st.thetaDeg * N_PANELS).toFixed(1) + '\u00B0 total';
    el('out-dfold').textContent = (st.dFold / 10).toFixed(1) + ' cm';
    el('out-elastic').textContent = Math.round(st.elasticLen / 10) + ' cm';

    renderPreviewSvg(st);
  };

  function clearOutputs() {
    var ids = ['out-d0', 'out-d0-cut', 'out-r1', 'out-r1-cut', 'out-r2', 'out-r2-cut', 'out-w', 'out-w-cut', 'out-theta', 'out-theta3', 'out-dfold', 'out-elastic', 'out-pages'];
    for (var i = 0; i < ids.length; i++) el(ids[i]).textContent = '-';
  }

  // Expose generator hook for automated verification if needed
  window.__bannetonDebug = {
    computePattern: computePattern,
    buildPatternPdfBytes: buildPatternPdfBytes
  };

  updateAll();
})();
</script>
