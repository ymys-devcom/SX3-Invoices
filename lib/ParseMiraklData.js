//const rawData = MiraklShipments.data.data; 
const orders = MiraklOrders.data ? MiraklOrders.data.orders : [];

function findOrder(orderID) {
  if (orders.length > 0) {
    //console.log(orders.find(o => o.order_id == orderID));
    return orders.find(o => o.order_id == orderID);
  } else {
    return null
  }
}
/*
const parsedData = rawData.flatMap(shipment => {
  const order = findOrder(shipment.order_id);
  return shipment.shipment_lines.map(line => ({
    created_date: shipment.created_date,
    id: shipment.id,
    invoice_reference: shipment.invoice_reference,
    last_updated_date: shipment.last_updated_date,
    order_id: shipment.order_id,

    seller_id: order ? order.shop_id : null,
    seller: order ? order.shop_name : null,
    
    payment_details: shipment.payment_details,
    shipment_additional_information: shipment.shipment_additional_information,
    shipped_date: shipment.shipped_date,
    shipping_from: shipment.shipping_from,
    status: shipment.status,
    status_customer_debit: shipment.status_customer_debit,

    offer_sku: line.offer_sku,
    order_line_id: line.order_line_id,
    package_reference: line.package_reference,
    quantity: line.quantity,

    carrier_code: shipment.tracking?.carrier_code || "",
    carrier_name: shipment.tracking?.carrier_name || "",
    carrier_standard_code: shipment.tracking?.carrier_standard_code || "",
    last_known_location: shipment.tracking?.last_known_location || "",
    milestones: shipment.tracking?.milestones || [],
    tracking_number: shipment.tracking?.tracking_number || "",
    tracking_url: shipment.tracking?.tracking_url || "",
    validity_status: shipment.tracking?.validity_status || ""
  }));
});
*/

const lookup = new Set(sage_import_get.data?.OrigDocNumber?.filter(k => k != null));
//console.log(lookup.size);

const filteredOrders = orders.filter(o => switchShowSubmitted.value || lookup.size == 0 || !lookup.has(o.order_id));
  
const parsedData = filteredOrders.flatMap(order => {
  //const order = findOrder(shipment.order_id);
  return order.order_lines.map(line => ({
    created_date: order.created_date,
    id: order.id,
    //invoice_reference: order.invoice_reference,
    last_updated_date: order.last_updated_date,
    order_id: order.order_id,

    seller_id: order.shop_id,
    seller: order.shop_name,
    
    //payment_details: order.payment_details,
    payment_type: order.payment_type,
    //shipment_additional_information: order.shipment_additional_information,
    //shipped_date: order.shipped_date,
    //shipping_from: order.shipping_from,
    //shipping_type: order.shipping_type_label,
    
    status: order.order_state,
    customer_debited_date: order.customer_debited_date,
    //status_customer_debit: order.status_customer_debit,

    offer_sku: line.offer_sku,
    order_line_id: line.order_line_id,
    package_reference: line.package_reference,
    quantity: line.quantity,
    shipped_date: line.shipped_date,
    shipping_price: order.shipping_price,
    //shipping_from: line.shipping_from.address.country_iso_code,

    carrier_code: order.shipping_carrier_code || "",
    carrier_name: order.shipping_company || "",
    carrier_standard_code: order.shipping_type_label || "",
    //last_known_location: order.tracking?.last_known_location || "",
    //milestones: order.tracking?.milestones || [],
    tracking_number: order.shipping_tracking || "",
    tracking_url: order.shipping_tracking_url || "",
    //validity_status: order.tracking?.validity_status || ""
  }));
});
return parsedData;