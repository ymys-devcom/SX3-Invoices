const shipments = MiraklShipments.data?.data || [];

const colWidths = {
  sku: 12,
  qty: 5,
  price: 10,
  total: 10
};

function getRandomPrice() {
  return parseFloat((Math.random() * 1000).toFixed(2));
}

function formatMoney(value, width) {
  const moneyStr = `$${value.toFixed(2)}`;
  return moneyStr.padStart(width);
}

let items = [];

shipments.forEach(shipment => {
  (shipment.shipment_lines || []).forEach(line => {
    const offer_sku = line.offer_sku || 'UNKNOWN';
    const qty = line.quantity || 1;
    const price = getRandomPrice();
    const total = price * qty;

    items.push({ offer_sku, qty, price, total });
  });
});

items.sort((a, b) => {
  const numA = parseInt(a.offer_sku.replace(/[^\d]/g, ''), 10);
  const numB = parseInt(b.offer_sku.replace(/[^\d]/g, ''), 10);
  return numB - numA;
});

let summaryLines = [];

summaryLines.push(
  `${'Offer SKU'.padEnd(colWidths.sku)}|` +
  `${'QTY'.padStart(colWidths.qty)}|` +
  `${'Price'.padStart(colWidths.price)}|` +
  `${'Total'.padStart(colWidths.total)}`
);

items.forEach(item => {
  const sku = item.offer_sku.padEnd(colWidths.sku);
  const qty = String(item.qty).padStart(colWidths.qty);
  const priceStr = formatMoney(item.price, colWidths.price);
  const totalStr = formatMoney(item.total, colWidths.total);

  summaryLines.push(`${sku}|${qty}|${priceStr}|${totalStr}`);
});

const finalSummary = summaryLines.join('\n');
SummaryOutput.setValue(finalSummary);