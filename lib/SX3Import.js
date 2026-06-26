//const data = MiraklShipments.data?.data || [];
const data = MiraklOrders.data?.orders || [];

const site = orderSiteDropdown.value;
const currency = "USD"; 
const bp = BPDropdown.value;
const account = GeneralAccounts.value;
const accountShip = GeneralAccountsShipping.value;
const sourceDoc = InvoiceID.value;
//const chartCode = "ENG"; 
const company = "PYR"; 
const prices = PriceList2P.data ? formatDataAsArray(PriceList2P.data) : [];

const accDate = moment(InvoiceDate.value).format("YYYYMMDD");

const today = moment().format("YYYYMMDD");
const dueDate = moment().add(2, "days").format("YYYYMMDD");

let totalAmount = 0;
let totalQty = 0;
let totalShip = 0;

//When price table is added, change this to get the actual prices (This is random generated test Data)
const order = data.find(o => o.order_id == tableShipments.selectedRow?.order_id ?? "");

totalShip = order?.shipping_price ?? 0;

if (order) {
  (order.order_lines || []).forEach(line => {
    const qty = line.quantity || 1;
    const priceRecord = prices.find(p => p.ProductSKU == line.offer_sku /*&& 
      moment(p.DateFrom) >= moment(order.created_date) && 
      (p.DateTo == null || moment(p.DateTo) <= moment(order.created_date))*/); 
    const price = priceRecord ? priceRecord.Price : 0;
    totalQty += qty;
    totalAmount += price * qty;
  });
}

totalAmount = parseFloat(totalAmount).toFixed(2);

// T Line
const tLine = [
  "T",
  "INV",              // Invoice type
  bp,                 // BP
  "AP",               // Control
  sourceDoc,            // Souce Document
  company,          // Source doc (still sample)
  site,               // Site
  accDate,            // Accounting date
  currency,           // Currency
  //"1",                // Rate type
  //today,              // Pay-by date (current)
  //bp,                 // BP again
  //dueDate,            // Due date
  //"USA"               // Tax rule
].join(",");

//const formattedAmount = `$${totalAmount}`;
AmountTax.setValue(totalAmount);
productTotal.setValue(totalAmount);
//const prodAmount = productTotal.value; 
const shipAmount = shippingTotal.value; 

// L Line
const lLine = [
  "L",
  "1",                // Line #
  site,               // Site
  //chartCode,          // Chart code (still sample)         
  account,            // General account
  "", "",        // BP, Distribution, (empty)
  totalAmount,    // Amount - tax
  //totalQty.toString(),// Quantity
  // "",                 // VAT
  order?.order_id?.replace("M-", "")?.replace("-A", "") ?? ""    // Comment
].join(",");

const lLine2 = [
  "L",
  "2",                // Line #
  site,               // Site
  //chartCode,          // Chart code (still sample)         
  accountShip,            // General account
  "", "",        // BP, Distribution, (empty)
  shipAmount,    // Amount - tax
  //totalQty.toString(),// Quantity
  // "",                 // VAT
  order?.order_id?.replace("M-", "")?.replace("-A", "") ?? ""    // Comment
].join(",");

var output = `${tLine}~${lLine}~`;
if (shipAmount > 0) {
  output += `${lLine2}~`;
}

currentOrder.setValue(order?.order_id);
SageImport.setValue(output);