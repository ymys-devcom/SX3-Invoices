<Container
  id="group2"
  _flexWrap={true}
  _gap="0px"
  _justify="center"
  _type="stack"
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  margin="0"
  padding="0"
  showBody={true}
  showBorder={false}
  style={{ map: { background: "rgba(255, 255, 255, 0)" } }}
>
  <View id="00030" viewKey="View 1">
    <Button
      id="button5"
      disabled="{{  
  !BPDropdown.value || 
  !orderSiteDropdown.value || 
  !GeneralAccounts.value || 
  GeneralAccounts.value.length !== 5 || 
  //!AmountTax.value || 
  !AccountingDate.value
  //!SourceDocument.value
}}
"
      hidden="true"
      iconBefore="bold/interface-download-button-2"
      style={{}}
      styleVariant="outline"
      text="Download"
    >
      <Event
        id="cfe54a50"
        event="click"
        method="run"
        params={{
          map: {
            src: 'utils.downloadFile(SageImport.value, moment().format("YYMMDDHHmm") +  "SAGE_InvoiceImport", null);\n',
          },
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Spacer id="spacer9" hidden="true" />
    <Button
      id="button6"
      disabled="{{  
  !BPDropdown.value || 
  !orderSiteDropdown.value || 
  !GeneralAccounts.value || 
  GeneralAccounts.value.length !== 5 || 
  //!AmountTax.value || 
  !AccountingDate.value
  //!SourceDocument.value
}}
"
      hidden="true"
      iconBefore="bold/interface-align-front-alternate"
      style={{}}
      styleVariant="outline"
      text="Copy"
    >
      <Event
        id="8e792560"
        event="click"
        method="copyToClipboard"
        params={{ map: { value: "{{SageImport.value}}" } }}
        pluginId=""
        type="util"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="button3"
      disabled={
        '{{ isLoading.value || !InvoiceID.value || !BPDropdown.value /*||\n  !SellerInvoiceAmount.value*/ || (formatDataAsArray(sage_import_get.data)?.some(o => o.OrigDocNumber == orderID.value && (o.DocNum ?? "") != "" ) ?? false) }}'
      }
      iconBefore="bold/interface-validation-check"
      text="Send to SAGE"
    >
      <Event
        id="90b338b0"
        enabled="false"
        event="click"
        method="show"
        params={{ ordered: [] }}
        pluginId="modalFrameVerifyAmount"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="e30f6a20"
        enabled="false"
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: '(async () => {\n  if (!PriceList2P.data?.ProductSKU?.length) {\n    await PriceList2P.trigger({ disableRequestCache: true });\n  }\n\n  const skus = (PriceList2P.data.ProductSKU ?? []).map(v => String(v).trim().toUpperCase());\n  const prices = PriceList2P.data.Price ?? [];\n\n  var cur_order_id = tableShipments.selectedRow.order_id;\n  var total = 0;\n  for (var item of tableShipments.data) {\n    if(item.order_id===cur_order_id) {\n      const sku = String(item.offer_sku ?? "").trim().toUpperCase();\n\n      const i = skus.indexOf(sku);\n      if (i < 0) {\n        console.warn("No match for SKU:", sku);\n        return;\n      }\n\n      const rawPrice = prices[i];\n      const priceStr = String(rawPrice ?? "").replace(/[^0-9.]/g, "");\n      if (!priceStr) {\n        console.warn("Empty/invalid price for index", i, rawPrice);\n        return;\n      }\n\n      const price = Number(priceStr);\n      if (Number.isNaN(price)) {\n        console.warn("Price parsed to NaN:", rawPrice);\n        return;\n      }\n      total += price * item.quantity;\n    }\n  }\n/*  \n  const sku = String(table1.selectedRow?.offer_sku ?? "")\n    .trim()\n    .toUpperCase();\n\n  const i = skus.indexOf(sku);\n  if (i < 0) {\n    console.warn("No match for SKU:", sku);\n    return;\n  }\n\n  const rawPrice = prices[i];\n  const priceStr = String(rawPrice ?? "").replace(/[^0-9.]/g, "");\n  if (!priceStr) {\n    console.warn("Empty/invalid price for index", i, rawPrice);\n    return;\n  }\n\n  const price = Number(priceStr);\n  if (Number.isNaN(price)) {\n    console.warn("Price parsed to NaN:", rawPrice);\n    return;\n  }\n  textArea4.setValue("$" + String(price * table1.selectedRow.quantity));\n*/\n  textArea4.setValue("$" + String(total));\n\n})();\n',
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="741c3abe"
        event="click"
        method="run"
        params={{
          map: {
            src: "isLoading.setValue(true);\nisBulkUpload.setValue(true);\n\nawait send_to_sage.trigger({\n  additionalScope: {\n    payload: SageImport.value.replace(/\\r\\n$|\\n$/, '').replace(/\\r\\n|\\n/g, '~')+'END~END'\n  }\n});\n\nawait AddOrUpdateInvoice2P.trigger({\n  additionalScope: {\n    in_OrderID: orderID.value,\n    in_SellerID: BPDropdown.value,\n    in_SellerInvoiceID: InvoiceID.value,\n    in_SageX3InvoiceID: 1,\n    in_SageX3InvoiceAmount: productTotal.value\n  }\n});\n\nisLoading.setValue(false);\nisBulkUpload.setValue(false);\n",
          },
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="button4"
      style={{ ordered: [] }}
      styleVariant="outline"
      text="Cancel"
    >
      <Event
        id="be0d74e2"
        event="click"
        method="hide"
        params={{ ordered: [] }}
        pluginId="modalFrameShipment"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </View>
</Container>
