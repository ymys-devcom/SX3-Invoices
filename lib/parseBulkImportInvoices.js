isLoading.setValue(true);

let fileType = import_file.value.length > 0 ? import_file.value[0].type : null;
let rows = null;

if (fileType === "text/csv") {
  rows = import_file.parsedValue[0];
} else if (
  fileType === "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet" ||
  fileType === "application/vnd.ms-excel"
) {
  rows = import_file.parsedValue[0][Object.keys(import_file.parsedValue[0])];
} else if (fileType === "text/plain") {
  rows = import_file.parsedValue[0];
}

const missingData = rows == null || rows.some(row => {
  return !row.PO_NUMBER || !row.INVOICE_DATE || !row.CUSTOMER_NUMBER;
});

if (missingData) {
  utils.showNotification({
    title: "Error",
    description: "One or more rows in the spreadsheet have blank CUSTOMER_NUMBER, PO_NUMBER or INVOICE_DATE.",
    notificationType: "error",
    duration: 4.5
  });
  isLoading.setValue(false);
  return;
}

function toNumber(val) {
  const n = parseFloat(val);
  return isNaN(n) ? 0 : n;
}

// Group by PO_NUMBER
const groupedRows = Object.values(
  rows.reduce((acc, row) => {
    const po = row.PO_NUMBER;

    if (!acc[po]) {
      acc[po] = {
        PO_NUMBER: row.PO_NUMBER,
        INVOICE_DATE: row.INVOICE_DATE,
        CUSTOMER_NUMBER: row.CUSTOMER_NUMBER,
        INVOICE_NUMBER: row.INVOICE_NUMBER,
        rows: [],
        totalAmount: 0,
        totalShip: 0
      };
    }

    const extPrice = toNumber(row.EXTENDED_PRICE);
    const desc = String(row.DESCRIPTION || "").trim();

    acc[po].rows.push(row);

    if (desc.startsWith("*SHIPPING - ")) {
      acc[po].totalShip += extPrice;
    } else {
      acc[po].totalAmount += extPrice;
    }

    return acc;
  }, {})
);

var duplicates = [];
var ordersToPush = [];
var orders = [];
var prices = [];

const poNumbers = [...new Set(rows.map(r => r.PO_NUMBER))];
const importedOrders = new Set(sage_import_get.data?.OrigDocNumber.filter(k => k != null));

groupedRows.forEach(group => {
    // duplicate check
  if (importedOrders.size > 0 && importedOrders.has(group.PO_NUMBER)) {
    duplicates.push(group.PO_NUMBER);
  } else {
    ordersToPush.push(group);
  }
});

bulkImportOrders.setValue(ordersToPush);
bulkImportDuplicates.setValue(duplicates);
currentOrder.setValue(null);

function formatPayload(group) {
  let payload = "";  
  const site = orderSiteDropdown.value;
  const currency = "USD";
  const bp = BPDropdown.value;
  const account = GeneralAccounts.value;
  const accountShip = GeneralAccountsShipping.value;
  const sourceDoc = group.INVOICE_NUMBER;
  const company = "PYR";
  const accDate = moment(group.INVOICE_DATE).format("YYYYMMDD");

  var totalAmount = 0;
  const order = orders.find(o => o.order_id == group.PO_NUMBER);
  if (order) {
    (order.order_lines || []).forEach(line => {
      const qty = line.quantity || 1;
      const priceRecord = prices.find(p => p.ProductSKU == line.offer_sku /*&& 
        moment(p.DateFrom) >= moment(order.created_date) && 
        (p.DateTo == null || moment(p.DateTo) <= moment(order.created_date))*/); 
      const price = priceRecord ? priceRecord.Price : 0;
      //console.log(priceRecord);

      //totalQty += qty;
      totalAmount += price * qty;
    });
  }
  totalAmount = parseFloat(totalAmount).toFixed(2);
  
  //const totalAmount = group.totalAmount.toFixed(2);
  const totalShip = group.totalShip.toFixed(2);

  const tLine = [
    "T",
    "INV",
    bp,
    "AP",
    sourceDoc,
    company,
    site,
    accDate,
    currency
  ].join(",");

  const lLine = [
    "L",
    "1",
    site,
    account,
    "", "",
    totalAmount,
    (group.PO_NUMBER || "").replace("M-", "").replace("-A", "")
  ].join(",");

  const lLine2 = [
    "L",
    "2",
    site,
    accountShip,
    "", "",
    totalShip,
    (group.PO_NUMBER || "").replace("M-", "").replace("-A", "")
  ].join(",");

  payload += `${tLine}~${lLine}~`;

  if (Number(totalShip) > 0) {
    payload += `${lLine2}~`;
  }

  return payload;
}


MiraklOrdersBulk.trigger({
  additionalScope: {
    orderIDs: poNumbers.join(","),
    startDate: "",
    endDate: ""
  },
  onSuccess: function(data) {
    orders = data ? data.orders : [];
    const dates = orders.map(item => item.created_date).filter(Boolean).map(d => new Date(d));

    const minDate = new Date(Math.min(...dates)).toISOString();
    const maxDate = new Date(Math.max(...dates)).toISOString();

    PriceList2P.trigger({
      additionalScope: {
        startDate: minDate,
        endDate: maxDate
      },
      onSuccess: function(data) {
        prices = PriceList2P.data ? formatDataAsArray(PriceList2P.data) : [];
        let output = "";
        ordersToPush.forEach( order => {
          output += formatPayload(order);
        });
        
        //console.log(duplicates);
        bulkImportPayload.setValue(output);
        modalBulkPreview.show();
        isLoading.setValue(false);
      },
      onFailure: function(error) {
        isLoading.setValue(false);
        console.log(error);
      }
    });
  },
  onFailure: function(error) {
    isLoading.setValue(false);
    console.log(error);
  }
});
/*
let output = "";
groupedRows.forEach(group => {
  output += formatPayload(group);
});

bulkImportPayload.setValue(output);
modalBulkPreview.show();
*/