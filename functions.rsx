<GlobalFunctions>
  <RESTQuery
    id="MiraklOrders"
    _additionalScope={[]}
    headers={'[{"key":"","value":""}]'}
    importedQueryInputs={{
      start_date: "{{ moment(AccountingDate.value).format() }}",
      end_date: '{{ moment(AccountingDate.value).add(1, "day").format() }}',
      shop_ids:
        '{{ BPDropdown.selectedItem ? BPDropdown.selectedItem.SellerID : "" }}',
      order_ids: '""',
    }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="mirakl_orders_get"
    playgroundQueryUuid="1e347efd-32f1-455a-9100-d3fdd6fd3f94"
    query="orders?max=100&order_state_codes=CLOSED,SHIPPED,RECEIVED&start_date={{ start_date }}&end_date={{ end_date }}&shop_ids={{ shop_ids }}&order_ids={{ order_ids }}"
    resourceDisplayName="Mirakl API - PROD"
    resourceName="b330cf0b-0973-41a4-8171-17559f300b2b"
    showLatestVersionUpdatedWarning={true}
    showSuccessToaster={false}
  >
    <Event
      id="37addbb0"
      event="success"
      method="trigger"
      params={{}}
      pluginId="ParseMiraklData"
      type="datasource"
      waitMs="0"
      waitType="debounce"
    />
  </RESTQuery>
  <RESTQuery
    id="MiraklShipments"
    _additionalScope={[]}
    headers={'[{"key":"","value":""}]'}
    importedQueryInputs={{
      start_date:
        '{{ moment(AccountingDate.value).subtract(2, "day").format() }}',
      end_date: '{{ moment(AccountingDate.value).add(1, "day").format() }}',
    }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="mirakl_shipments_get"
    playgroundQueryUuid="391c8cc7-683d-45c8-b2ba-1009f3b8ef6e"
    query="shipments?limit=100&sort=dateCreated,DESC&last_updated_from={{ start_date }}&last_updated_to={{ end_date }}"
    resourceDisplayName="Mirakl API - PROD"
    resourceName="b330cf0b-0973-41a4-8171-17559f300b2b"
    runWhenModelUpdates={false}
    showLatestVersionUpdatedWarning={true}
    showSuccessToaster={false}
    transformer=""
  >
    <Event
      id="ece4e77e"
      enabled="false"
      event="success"
      method="trigger"
      params={{}}
      pluginId="ParseMiraklData"
      type="datasource"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="5f3c41b2"
      event="success"
      method="trigger"
      params={{}}
      pluginId="Summary"
      type="datasource"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="b7c287b2"
      event="success"
      method="run"
      params={{
        map: {
          src: "const shipments = MiraklShipments.data.data;\nconst orderIds = shipments.map(s => s.order_id).filter(Boolean);\n\nconst orderIdsParam = orderIds.join(',');\n\nMiraklOrders.trigger({\n  additionalScope: {\n    order_ids: orderIdsParam\n  }\n});\n",
        },
      }}
      pluginId=""
      type="script"
      waitMs="0"
      waitType="debounce"
    />
  </RESTQuery>
  <SqlQueryUnified
    id="getSupplier"
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="lookup_suppliers_get"
    playgroundQueryUuid="1c755930-2ed5-49f1-b79a-b5539af352bf"
    query={include("./lib/getSupplier.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    showSuccessToaster={false}
    warningCodes={[]}
  />
  <RESTQuery
    id="send_to_sage"
    body={
      '<soapenv:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wss="http://www.adonix.com/WSS">\n<soapenv:Header/>\n<soapenv:Body>\n<wss:run soapenv:encodingStyle="http://schemas.xmlsoap.org/soap/encoding/">\n<callContext xsi:type="wss:CAdxCallContext">\n<codeLang xsi:type="xsd:string">ENG</codeLang>\n<poolAlias xsi:type="xsd:string">{{configPoolAlias}}</poolAlias>\n<poolId xsi:type="xsd:string"></poolId>\n<requestConfig xsi:type="xsd:string">\n<![CDATA[adxwss.optreturn=JSON&adxwss.beautify=true&adxwss.trace.on=off]]>\n</requestConfig>\n</callContext>\n<publicName xsi:type="xsd:string">AOWSIMPORT</publicName>\n<inputXml xsi:type="xsd:string"><![CDATA[{\n"GRP1": {\n"I_MODIMP": "{{i_modimp}}",\n"I_AOWSTA": "YES",\n"I_EXEC": "REALTIME",\n"I_RECORDSEP": "~",\n"I_FILE": "{{i_file}}"\n}}]]>\n</inputXml>\n</wss:run>\n</soapenv:Body>\n</soapenv:Envelope>'
    }
    bodyType="raw"
    headers={
      '[{"key":"soapAction","value":"#POST"},{"key":"Authorization","value":"Basic V1M6aHFyTHgyNDc="},{"key":"Content-Type","value":"application/xml"}]'
    }
    importedQueryInputs={{
      configPoolAlias: "{{ retoolContext.configVars.poolAliasAOWS }}",
      i_modimp: "YBIS3AOWS",
      i_file: "{{ payload }}",
    }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="sage_AOWSIMPORT"
    playgroundQueryUuid="25cc6d62-2d4d-41e9-b564-f68f4738d9d4"
    query="CAdxWebServiceXmlCC?wsdl"
    resourceDisplayName="Sage X3"
    resourceName="998e6daa-1367-41a2-8faf-e9157300993a"
    retoolVersion="3.114.13"
    runWhenModelUpdates={false}
    showLatestVersionUpdatedWarning={true}
    showSuccessToaster={false}
    type="POST"
  >
    <Event
      id="70b392fd"
      enabled="false"
      event="success"
      method="run"
      params={{
        map: {
          src: 'const parser = new XMLParser();\nconst xml = parser.parse(send_to_sage.data.rawXml);\n\nconst resultXml = xml["soapenv:Envelope"]["soapenv:Body"]["wss:runResponse"].runReturn.resultXml;\n\nvar json;\nvar ReqNum = 0;\nvar Status = 0;\nif(resultXml!=\'\') {\n  json = JSON.parse(resultXml);\n  ReqNum = json.GRP1.O_REQNUM;\n  Status = json.GRP1.O_STATUS;\n}\n\nconst multiRef = xml["soapenv:Envelope"]["soapenv:Body"].multiRef;\n\nvar error_msg = \'\';\nif(multiRef) {\n  if(multiRef.length>0) {\n    for(i=0;i<multiRef.length;i++) {\n      error_msg +=   \n  multiRef[i].message+" | ";\n    }\n  } else {\n    error_msg = multiRef.message;\n  }\n}\n\nif(ReqNum>0) {\n  utils.showNotification({ title: "SAGE import success", description: "ReqNum has been created on Sage: " + ReqNum, notificationType: "success", duration: 10 });\n  sage_import_add.trigger({\n  additionalScope: {\n    ReqNum: ReqNum\n}});  \n  SageImport.clearValue();\n} else if(Status>0) {\n  utils.showNotification({ title: "SAGE import failed", description: "Sage error: " + json.GRP1.O_MESSA, notificationType: "error", duration: 10 });\n} else {\n  utils.showNotification({ title: "SAGE import failed", description: "Sage errors: " + error_msg, notificationType: "error", duration: 10 });\n}\n',
        },
      }}
      pluginId=""
      type="script"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="2d4ec99a"
      event="success"
      method="trigger"
      params={{}}
      pluginId="process_sage_output"
      type="datasource"
      waitMs="0"
      waitType="debounce"
    />
  </RESTQuery>
  <State id="sharedFrom" value="null" />
  <State id="sharedTo" value="null" />
  <JavascriptQuery
    id="ParseMiraklData"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/ParseMiraklData.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <JavascriptQuery
    id="Summary"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/Summary.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <JavascriptQuery
    id="SX3Import"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/SX3Import.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <JavascriptQuery
    id="TestMiraklPageToken"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/TestMiraklPageToken.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <State id="TestTempState" value="" />
  <JavascriptQuery
    id="process_sage_output"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/process_sage_output.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <SqlQueryUnified
    id="sage_import_add"
    importedQueryInputs={{
      SageMode: "YBIS3AOWS",
      ReqNum: "{{ReqNum}} ",
      DocNum: "{{DocNum}}",
      Messages: "{{Messages}}",
      User: "{{current_user.fullName}}",
      OrigDocNum: "{{ OrigDocNum }}",
    }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="sage_import_add"
    playgroundQueryUuid="a0a035ab-0712-463e-9ef8-8645ee4c495e"
    query={include("./lib/sage_import_add.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    runWhenModelUpdates={false}
    showLatestVersionUpdatedWarning={true}
    showSuccessToaster={false}
    warningCodes={[]}
  >
    <Event
      id="af734ce8"
      event="success"
      method="trigger"
      params={{}}
      pluginId="sage_import_get"
      type="datasource"
      waitMs="0"
      waitType="debounce"
    />
  </SqlQueryUnified>
  <SqlQueryUnified
    id="sage_import_get"
    importedQueryInputs={{ map: { SageMode: "YBIS3AOWS" } }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="sage_import_get"
    playgroundQueryUuid="3366853f-2a6c-4cd8-8401-113087d61639"
    query={include("./lib/sage_import_get.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.114.13"
    showSuccessToaster={false}
    warningCodes={[]}
  >
    <Event
      id="b21d1e02"
      event="success"
      method="trigger"
      params={{}}
      pluginId="ParseMiraklData"
      type="datasource"
      waitMs="0"
      waitType="debounce"
    />
  </SqlQueryUnified>
  <S3Query
    id="sage_logs"
    enableTransformer={true}
    resourceDisplayName="s3-sage-logs"
    resourceName="63ce6871-ce38-43ff-a0ed-f65a3277c966"
    transformer={
      'return formatDataAsArray(data).filter(e => e.Contents.Key.endsWith(".tra"))'
    }
  />
  <S3Query
    id="download_sage_log"
    actionType="download"
    enableTransformer={true}
    fileKey="{{ fileKey }}"
    resourceDisplayName="s3-sage-logs"
    resourceName="63ce6871-ce38-43ff-a0ed-f65a3277c966"
    runWhenModelUpdates={false}
    transformer={
      'return formatDataAsArray(data).filter(e => e.Contents.Key.endsWith(".tra"))'
    }
  />
  <S3Query
    id="get_sage_log"
    actionType="read"
    enableTransformer={true}
    fileKey="{{ fileKey }}"
    resourceDisplayName="s3-sage-logs"
    resourceName="63ce6871-ce38-43ff-a0ed-f65a3277c966"
    runWhenModelUpdates={false}
    transformer={
      'return formatDataAsArray(data).filter(e => e.Contents.Key.endsWith(".tra"))'
    }
  />
  <State id="currentMessage" value="null" />
  <SqlQueryUnified
    id="AddOrUpdateInvoice2P"
    importedQueryInputs={{
      in_OrderID: "{{ in_OrderID }}",
      in_SellerID: "{{ in_SellerID }}",
      in_SellerInvoiceID: "{{ in_SellerInvoiceID }}",
      in_SageX3InvoiceID: "{{ in_SageX3InvoiceID }}",
      in_SageX3InvoiceAmount: "{{ in_SageX3InvoiceAmount }}",
    }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="Add_Or_Update_Invoice_2P"
    playgroundQueryUuid="e72ca786-a30b-4f56-8905-3dbe64c80821"
    query={include("./lib/AddOrUpdateInvoice2P.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.114.13"
    runWhenModelUpdates={false}
    showLatestVersionUpdatedWarning={true}
    showSuccessToaster={false}
    warningCodes={[]}
  />
  <SqlQueryUnified
    id="PriceList2P"
    importedQueryInputs={{
      DateFrom: "{{ startDate }}",
      DateTo: "{{ endDate }}",
      SellerID:
        '{{ BPDropdown.selectedItem ? BPDropdown.selectedItem.SellerID : "" }}',
    }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="price_list_2P_get"
    playgroundQueryUuid="b55a8565-c994-4eda-b627-e4695b47d1ed"
    query={include("./lib/PriceList2P.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.114.13"
    runWhenModelUpdates={false}
    showLatestVersionUpdatedWarning={true}
    showSuccessToaster={false}
    warningCodes={[]}
  />
  <SqlQueryUnified
    id="glAccounts"
    enableTransformer={true}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="lookup_gl_accounts_get"
    playgroundQueryUuid="f2348b5e-ca54-450b-aace-a812cd93aa6c"
    query={include("./lib/glAccounts.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.334.0"
    showSuccessToaster={false}
    transformer="return formatDataAsArray(data);"
    warningCodes={[]}
  />
  <JavascriptQuery
    id="parseBulkImportInvoices"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/parseBulkImportInvoices.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <State id="bulkImportPayload" />
  <State id="bulkImportOrders" value="[]" />
  <RESTQuery
    id="MiraklOrdersBulk"
    _additionalScope={[]}
    headers={'[{"key":"","value":""}]'}
    importedQueryInputs={{
      start_date: "{{ startDate }}",
      end_date: "{{ endDate }}",
      shop_ids:
        '{{ "" /*BPDropdown.selectedItem ? BPDropdown.selectedItem.SellerID : ""*/ }}',
      order_ids: "{{ orderIDs }}",
    }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="mirakl_orders_get"
    playgroundQueryUuid="1e347efd-32f1-455a-9100-d3fdd6fd3f94"
    query="orders?max=100&order_state_codes=CLOSED,SHIPPED,RECEIVED&start_date={{ start_date }}&end_date={{ end_date }}&shop_ids={{ shop_ids }}&order_ids={{ order_ids }}"
    resourceDisplayName="Mirakl API - PROD"
    resourceName="b330cf0b-0973-41a4-8171-17559f300b2b"
    runWhenModelUpdates={false}
    showLatestVersionUpdatedWarning={true}
    showSuccessToaster={false}
  />
  <JavascriptQuery
    id="init"
    notificationDuration={4.5}
    query={include("./lib/init.js", "string")}
    resourceName="JavascriptQuery"
    runWhenPageLoads={true}
    showSuccessToaster={false}
  />
  <JavascriptQuery
    id="process_sage_output2"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/process_sage_output2.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <State id="isLoading" value="false" />
  <State id="isBulkUpload" value="false" />
  <State id="currentOrder" />
  <State id="bulkImportDuplicates" value="[]" />
</GlobalFunctions>
