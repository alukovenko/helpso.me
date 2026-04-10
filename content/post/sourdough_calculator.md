+++
draft = false
date = "2026-04-04T12:00:00+00:00"
tags = [ "diy", "sourdough", "baking", "calculator", "food" ]
categories = [ "diy" ]
title = "Sourdough Bread Calculator"
+++

A simple calculator to estimate how much flour, water, salt, and sugar you need for your sourdough bread, based on your levain amount, flour protein content, and desired total dough weight. It also estimates baking time for a dutch oven in convection mode.<!--more-->

The hydration is dynamically adjusted based on flour protein using a logistic curve: lower-protein flour approaches 65% hydration while strong flour approaches 75%, with a smooth transition centered at 11.5% protein.

<div id="sourdough-calc" style="max-width: 520px; margin: 1.5em 0; font-family: inherit;">

  <table style="border-collapse: collapse; margin-bottom: 1.2em; border: none;">
    <tr>
      <td style="padding: 4px 8px 4px 0; border: none;"><strong>Target Total Weight</strong></td>
      <td style="padding: 4px; border: none;"><input type="number" id="tw-num" value="1400" min="300" max="2500" step="10" style="width: 80px; padding: 2px 4px; font-size: 1em; text-align: right;" oninput="calculate()"></td>
      <td style="padding: 4px; border: none;">g</td>
    </tr>
    <tr>
      <td style="padding: 4px 8px 4px 0; border: none;"><strong>Levain</strong> <small style="color:#666;">(100% hydration)</small></td>
      <td style="padding: 4px; border: none;"><input type="number" id="levain-num" value="200" min="10" max="500" step="5" style="width: 80px; padding: 2px 4px; font-size: 1em; text-align: right;" oninput="calculate()"></td>
      <td style="padding: 4px; border: none;">g</td>
    </tr>
    <tr>
      <td style="padding: 4px 8px 4px 0; border: none;"><strong>Flour Protein</strong></td>
      <td style="padding: 4px; border: none;"><input type="number" id="protein-num" value="11.7" min="8.5" max="15" step="0.1" style="width: 80px; padding: 2px 4px; font-size: 1em; text-align: right;" oninput="calculate()"></td>
      <td style="padding: 4px; border: none;">%</td>
    </tr>
    <tr>
      <td style="padding: 4px 8px 4px 0; border: none;"><strong>Salt</strong></td>
      <td style="padding: 4px; border: none;"><input type="number" id="salt-num" value="2.2" min="0" max="4" step="0.1" style="width: 80px; padding: 2px 4px; font-size: 1em; text-align: right;" oninput="calculate()"></td>
      <td style="padding: 4px; border: none;">%</td>
    </tr>
    <tr>
      <td style="padding: 4px 8px 4px 0; border: none;"><strong>Sugar</strong></td>
      <td style="padding: 4px; border: none;"><input type="number" id="sugar-num" value="1.4" min="0" max="5" step="0.1" style="width: 80px; padding: 2px 4px; font-size: 1em; text-align: right;" oninput="calculate()"></td>
      <td style="padding: 4px; border: none;">%</td>
    </tr>
  </table>

<button onclick="resetDefaults()" style="padding: 6px 16px; font-size: 0.9em; cursor: pointer; margin-bottom: 1.2em; border: 1px solid #999; border-radius: 4px; background: #f0f0f0; color: #333;">Reset defaults</button>

  <table id="results" style="border-collapse: collapse; width: 100%;">
    <thead>
      <tr style="border-bottom: 2px solid #333;">
        <th style="text-align: left; padding: 6px;">Ingredient</th>
        <th style="text-align: right; padding: 6px;">Amount</th>
      </tr>
    </thead>
    <tbody>
      <tr><td style="padding: 6px;">Added Flour</td><td id="out-flour" style="text-align: right; padding: 6px;"></td></tr>
      <tr><td style="padding: 6px;">Added Water</td><td id="out-water" style="text-align: right; padding: 6px;"></td></tr>
      <tr><td style="padding: 6px;">Levain</td><td id="out-levain" style="text-align: right; padding: 6px;"></td></tr>
      <tr><td style="padding: 6px;">Salt</td><td id="out-salt" style="text-align: right; padding: 6px;"></td></tr>
      <tr><td style="padding: 6px;">Sugar</td><td id="out-sugar" style="text-align: right; padding: 6px;"></td></tr>
    </tbody>
    <tfoot>
      <tr>
        <td style="padding: 6px;"><strong>Hydration</strong></td>
        <td id="out-hydration" style="text-align: right; padding: 6px;"></td>
      </tr>
      <tr>
        <td style="padding: 6px;"><strong>Total Weight</strong></td>
        <td id="out-totalweight" style="text-align: right; padding: 6px;"></td>
      </tr>
    </tfoot>
  </table>

  <table style="border-collapse: collapse; width: 100%; margin-top: 1em;">
    <thead>
      <tr style="border-bottom: 2px solid #333;">
        <th style="text-align: left; padding: 6px;">Baking <small style="color:#666; font-weight: normal;">(dutch oven, preheat to 230°C)</small></th>
        <th style="text-align: right; padding: 6px;"></th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td style="padding: 6px;"><strong>Lid on</strong> <small style="color:#666;">at 210°C</small></td>
        <td id="out-lid-on" style="text-align: right; padding: 6px;"></td>
      </tr>
      <tr>
        <td style="padding: 6px;"><strong>Lid off</strong> <small style="color:#666;">at 190°C</small></td>
        <td id="out-lid-off" style="text-align: right; padding: 6px;"></td>
      </tr>
      <tr>
        <td style="padding: 6px;"><strong>Total bake time</strong></td>
        <td id="out-bake-total" style="text-align: right; padding: 6px;"></td>
      </tr>
    </tbody>
  </table>
</div>

<script>
function resetDefaults() {
  document.getElementById('tw-num').value = 1400;
  document.getElementById('levain-num').value = 200;
  document.getElementById('protein-num').value = 11.7;
  document.getElementById('salt-num').value = 2.2;
  document.getElementById('sugar-num').value = 1.4;
  calculate();
}
function validate(el, ok) {
  el.style.borderColor = ok ? '' : '#d32f2f';
  el.style.backgroundColor = ok ? '' : '#fff0f0';
}
function calculate() {
  var twEl = document.getElementById('tw-num');
  var lEl  = document.getElementById('levain-num');
  var pEl  = document.getElementById('protein-num');
  var sEl  = document.getElementById('salt-num');
  var gEl  = document.getElementById('sugar-num');

  var tw = parseFloat(twEl.value) || 0;
  var L  = parseFloat(lEl.value) || 0;
  var P  = parseFloat(pEl.value) || 0;
  var saltPct = parseFloat(sEl.value) / 100 || 0;
  var sugarPct = parseFloat(gEl.value) / 100 || 0;

  // Validation
  validate(twEl, tw >= 100 && tw <= 5000);
  validate(lEl, L > 0 && L < tw && L <= tw * 0.5);
  validate(pEl, P >= 5 && P <= 20);
  validate(sEl, saltPct >= 0 && saltPct <= 0.05);
  validate(gEl, sugarPct >= 0 && sugarPct <= 0.10);

  // Levain breakdown (100% hydration)
  var FL = L / 2;
  var WL = L / 2;

  // Dynamic hydration: logistic curve from 65% to 75%, centered at 11.5% protein
  var H = 0.65 + 0.10 / (1 + Math.exp(-1.5 * (P - 11.5)));

  // Total flour
  var Ftotal = tw / (1 + H + saltPct + sugarPct);

  // Derived amounts
  var Fadd = Ftotal - FL;
  var Wadd = (Ftotal * H) - WL;
  var salt  = Ftotal * saltPct;
  var sugar = Ftotal * sugarPct;

  document.getElementById('out-flour').textContent  = Fadd.toFixed(1) + ' g';
  document.getElementById('out-water').textContent   = Wadd.toFixed(1) + ' g';
  document.getElementById('out-salt').textContent    = salt.toFixed(1) + ' g';
  document.getElementById('out-sugar').textContent   = sugar.toFixed(1) + ' g';
  document.getElementById('out-levain').textContent   = L.toFixed(0) + ' g';
  document.getElementById('out-hydration').textContent = (H * 100).toFixed(1) + ' %';
  document.getElementById('out-totalweight').textContent = tw.toFixed(0) + ' g';

  // Baking time estimates (dutch oven, convection)
  var lidOn  = 30 * Math.pow(tw / 1400, 2/3);
  var lidOff = 25 * Math.pow(tw / 1400, 1/3);
  document.getElementById('out-lid-on').textContent    = Math.round(lidOn) + ' min';
  document.getElementById('out-lid-off').textContent   = Math.round(lidOff) + ' min';
  document.getElementById('out-bake-total').textContent = Math.round(lidOn + lidOff) + ' min';
}

calculate();
</script>
