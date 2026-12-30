const angka = n => Math.round(n).toLocaleString('en-US');
const jumlah = (d, k) => d.reduce((t, r) => t + r[k], 0);
const el = id => document.getElementById(id);

function tampilkan() {
  const pilih = el('filter').value;
  const d = DATA.filter(r => !pilih || r.kategori === pilih);
  const penjualan = jumlah(d, 'penjualan'), profit = jumlah(d, 'profit');

  el('k-jual').textContent = angka(penjualan);
  el('k-profit').textContent = angka(profit);
  el('k-margin').textContent = (profit / penjualan * 100).toLocaleString('en-US', { maximumFractionDigits: 1 }) + '%';
  el('k-baris').textContent = angka(jumlah(d, 'baris'));

  const grup = ['0%', '1-20%', '>20%'].map(k => [k, jumlah(d.filter(r => r.diskon === k), 'profit')]);
  const maks = Math.max(...grup.map(g => Math.abs(g[1])));
  el('grafik').innerHTML = grup.map(([k, v]) =>
    `<div class="baris ${v < 0 ? 'rugi' : ''}"><span>${k}</span>
     <div><div class="batang" style="width:${Math.abs(v) / maks * 100}%"></div></div>
     <span>${angka(v)}</span></div>`).join('');

  const besar = grup[2][1];
  el('temuan').textContent = `Discounts above 20% produced a net ${besar < 0 ? 'loss' : 'profit'} of ${angka(Math.abs(besar))}.`;

  el('tabel').innerHTML = [...new Set(d.map(r => r.sub))]
    .map(s => { const x = d.filter(r => r.sub === s); return [s, jumlah(x, 'penjualan'), jumlah(x, 'profit')]; })
    .sort((a, b) => a[2] - b[2])
    .map(([s, j, p]) => `<tr><td>${s}</td><td>${angka(j)}</td><td class="${p < 0 ? 'rugi' : ''}">${angka(p)}</td></tr>`).join('');
}

el('filter').addEventListener('change', tampilkan);
tampilkan();
