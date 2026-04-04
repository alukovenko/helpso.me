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

  <div style="margin-bottom: 1.2em;">
    <label><strong>Target Total Weight:</strong>
      <input type="number" id="tw-num" value="1400" min="300" max="2500" step="10" style="width: 80px; padding: 2px 4px; font-size: 1em; text-align: right;" oninput="syncFromNum('tw','tw-num',1);calculate()"> g</label><br>
    <input type="range" id="tw" value="1400" min="300" max="2500" step="10" style="width: 100%;" oninput="syncFromSlider('tw','tw-num',1);calculate()">
  </div>

  <div style="margin-bottom: 1.2em;">
    <label><strong>Levain:</strong>
      <input type="number" id="levain-num" value="200" min="10" max="500" step="5" style="width: 80px; padding: 2px 4px; font-size: 1em; text-align: right;" oninput="syncFromNum('levain','levain-num',1);calculate()"> g</label>
    <small style="color:#666;"> (100% hydration starter)</small><br>
    <input type="range" id="levain" value="200" min="10" max="500" step="5" style="width: 100%;" oninput="syncFromSlider('levain','levain-num',1);calculate()">
  </div>

  <div style="margin-bottom: 1.2em;">
    <label><strong>Flour Protein:</strong>
      <input type="number" id="protein-num" value="11.7" min="8.5" max="15" step="0.1" style="width: 70px; padding: 2px 4px; font-size: 1em; text-align: right;" oninput="syncFromNum('protein','protein-num',10);calculate()"> %</label><br>
    <input type="range" id="protein" value="117" min="85" max="150" step="1" style="width: 100%;" oninput="syncFromSlider('protein','protein-num',0.1);calculate()">
  </div>

  <div style="margin-bottom: 1.2em;">
    <label><strong>Salt:</strong>
      <input type="number" id="salt-num" value="2.2" min="0" max="4" step="0.1" style="width: 60px; padding: 2px 4px; font-size: 1em; text-align: right;" oninput="syncFromNum('salt-pct','salt-num',10);calculate()"> %</label><br>
    <input type="range" id="salt-pct" value="22" min="0" max="40" step="1" style="width: 100%;" oninput="syncFromSlider('salt-pct','salt-num',0.1);calculate()">
  </div>

  <div style="margin-bottom: 1.2em;">
    <label><strong>Sugar:</strong>
      <input type="number" id="sugar-num" value="1.4" min="0" max="5" step="0.1" style="width: 60px; padding: 2px 4px; font-size: 1em; text-align: right;" oninput="syncFromNum('sugar-pct','sugar-num',10);calculate()"> %</label><br>
    <input type="range" id="sugar-pct" value="14" min="0" max="50" step="1" style="width: 100%;" oninput="syncFromSlider('sugar-pct','sugar-num',0.1);calculate()">
  </div>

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
      <tr><td style="padding: 6px;">Salt</td><td id="out-salt" style="text-align: right; padding: 6px;"></td></tr>
      <tr><td style="padding: 6px;">Sugar</td><td id="out-sugar" style="text-align: right; padding: 6px;"></td></tr>
    </tbody>
    <tfoot>
      <tr style="border-top: 2px solid #333;">
        <td style="padding: 6px;"><strong>Hydration</strong></td>
        <td id="out-hydration" style="text-align: right; padding: 6px;"></td>
      </tr>
      <tr>
        <td style="padding: 6px;"><strong>Total Flour</strong></td>
        <td id="out-totalflour" style="text-align: right; padding: 6px;"></td>
      </tr>
      <tr style="border-top: 2px solid #333;">
        <td style="padding: 6px;" colspan="2"><strong>Baking</strong> <small style="color:#666;">(dutch oven, preheat to 230°C)</small></td>
      </tr>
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
    </tfoot>
  </table>
</div>

<script>
function syncFromSlider(sliderId, numId, factor) {
  document.getElementById(numId).value = (parseFloat(document.getElementById(sliderId).value) * factor).toFixed(factor < 1 ? 1 : 0);
}
function syncFromNum(sliderId, numId, factor) {
  document.getElementById(sliderId).value = parseFloat(document.getElementById(numId).value) * factor;
}
function calculate() {
  var tw = parseFloat(document.getElementById('tw').value);
  var L  = parseFloat(document.getElementById('levain').value);
  var P  = parseFloat(document.getElementById('protein').value) / 10;
  var saltPct = parseFloat(document.getElementById('salt-pct').value) / 1000;
  var sugarPct = parseFloat(document.getElementById('sugar-pct').value) / 1000;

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
  document.getElementById('out-hydration').textContent = (H * 100).toFixed(1) + ' %';
  document.getElementById('out-totalflour').textContent = Ftotal.toFixed(1) + ' g';

  // Baking time estimates (dutch oven, convection)
  var lidOn  = 30 * Math.pow(tw / 1400, 2/3);
  var lidOff = 25 * Math.pow(tw / 1400, 1/3);
  document.getElementById('out-lid-on').textContent    = Math.round(lidOn) + ' min';
  document.getElementById('out-lid-off').textContent   = Math.round(lidOff) + ' min';
  document.getElementById('out-bake-total').textContent = Math.round(lidOn + lidOff) + ' min';
}

calculate();
</script>
