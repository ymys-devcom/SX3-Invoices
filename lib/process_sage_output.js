isLoading.setValue(true);

console.log(send_to_sage.data);

async function saveSageImport(message, origDocNum) {

  var po = "";
  if (message != null /*&& message.type?.[0] == "1" */
      && message.message?.[0]?.startsWith("|Creation of "))
  {
    po = message?.message?.[0]?.replace("|Creation of ", "") ?? "";
  }

  //if (po !== "") {
    await sage_import_add.trigger({
      additionalScope: {
        ReqNum: (ReqNum === "0" ? null : ReqNum),
        DocNum: po,
        Messages: error_msg,
        OrigDocNum: origDocNum
      }
    });
    utils.showNotification({
      title: error_msg !== "" ? "SAGE import warnings" : "SAGE import success",
      description: error_msg !== ""
        ? `PO has been created on Sage: ${po}\nWarnings: ${error_msg}`
        : `PO has been created on Sage: ${po}`,
      notificationType: error_msg !== "" ? "warning" : "success",
      duration: 10
    });

  //}
}

let error_msg = '';
let ReqNum = null;
let Status = 0;

try {
  
  if (send_to_sage.data == null || send_to_sage.data.parsedXml == null) {
    return;
  }
    
  const envelope = send_to_sage.data?.parsedXml?.["soapenv:Envelope"];
  const body = envelope?.["soapenv:Body"]?.[0];
  const runResponse = body?.["wss:runResponse"]?.[0]?.runReturn?.[0];
  
  const resulStatus = runResponse?.status?.[0]?.["_"] ?? null;
  const resultXml = runResponse?.resultXml?.[0] ?? null;
  const resultMessages = body?.["multiRef"] ?? null;
  
  if (!body || !runResponse) {
    await sage_import_add.trigger({
      additionalScope: {
        ReqNum: null,
        DocNum: null,
        Messages: `SAGE import for Order ${currentOrder.value} failed. Unexpected response structure from Sage:\n${send_to_sage.data.rawXml}`,
        OrigDocNum: currentOrder.value
      }
    });

    utils.showNotification({
      title: "SAGE import failed",
      description: "Unexpected response structure from Sage.",
      notificationType: "error",
      duration: 10
    });
    isLoading.setValue(false);
    return;
  }
  
  if (resultXml?.["_"] !== undefined) {
    try {
      const json = JSON.parse(resultXml["_"]);
      ReqNum = json?.GRP1?.O_REQNUM ?? null;
      Status = json?.GRP1?.O_STATUS ?? null;
    } catch (e) {
      console.error("Failed to parse resultXml JSON:", e, resultXml["_"]);
      await sage_import_add.trigger({
        additionalScope: {
          ReqNum: ReqNum,
          DocNum: null,
          Messages: `SAGE import for Order ${currentOrder.value} failed. Unexpected response structure from Sage:\n${send_to_sage.data.rawXml}\nError Message:\n${e}`,
          OrigDocNum: currentOrder.value
        }
      });

      utils.showNotification({
        title: "SAGE import failed",
        description: "Could not parse Sage response XML.",
        notificationType: "error",
        duration: 10
      });
      isLoading.setValue(false);
      return;
    }
  }
  
  if (Array.isArray(resultMessages)) {
    resultMessages.forEach(m => {
      if (m?.type?.[0] === "2" || m?.type?.[0] === "3") {
        error_msg += m.message?.[0] + "\n";
      }
    });
  } else if (resultMessages && (resultMessages?.type?.[0] === "2" || resultMessages?.type?.[0] === "3")) {
    error_msg += resultMessages.message?.[0] + "\n";
  }
  
  console.log(error_msg);
  
  if (resulStatus === "0") {
    utils.showNotification({
      title: "SAGE import failed",
      description: "Sage errors: " + error_msg,
      notificationType: "error",
      duration: 10
  });
  } else if (resulStatus === "1") {
    // Handle PO message for success
  
    var odn = currentOrder.value;
    var invoice_message = null;
    if (isBulkUpload.value == true && bulkImportOrders.value?.length > 0) {
      for (let i = 0; i < bulkImportOrders.value?.length; i++) { //for await (const m of resultMessages)
        odn = bulkImportOrders.value[i].PO_NUMBER;
        if (Array.isArray(resultMessages)) {
          invoice_message = resultMessages[i];
          //odn = bulkImportOrders.value[resultMessages.indexOf(m)].PO_NUMBER
        } else {
          invoice_message = null;
          error_msg = `SAGE import for Order ${odn} succeded without PIN provided.`;
        }
  
        await saveSageImport(invoice_message, odn)
      }
    } else if (resultMessages != null) {
      let messages = resultMessages;
      if (Array.isArray(resultMessages)) {
        messages = resultMessages[0];
      }
      //console.log(messages);
      invoice_message = (messages?.type?.[0] === "1" && messages?.message?.[0]?.startsWith("|Creation of ")) ? messages : null;
      //console.log(invoice_message);
  
      await saveSageImport(invoice_message, odn);
    } else {
      error_msg = `SAGE import for Order ${odn} succeded without PIN provided.`;
      await saveSageImport(invoice_message, odn);
    }
  }
} catch (e) {
  console.error("SAGE import error:", e);
  await sage_import_add.trigger({
    additionalScope: {
      ReqNum: (ReqNum === "0" ? null : ReqNum),
      DocNum: null,
      Messages: `SAGE import for Order ${currentOrder.value} failed. \nSAGE Result:\n${send_to_sage.data.rawXml} \nError Message:\n${e}`,
      OrigDocNum: currentOrder.value
    }
  });

  utils.showNotification({
    title: "SAGE import error",
    description: e.message,
    notificationType: "error",
    duration: 10
  });
} finally {
  modalFrameShipment.hide();
  modalBulkPreview.hide();
  import_file.clearValue();
  SageImport.clearValue();
  bulkImportOrders.setValue(null);
  bulkImportDuplicates.setValue(null);
  bulkImportPayload.setValue(null);
  
  isLoading.setValue(false);
}

//  if (send_to_sage.data == null || send_to_sage.data.parsedXml == null) {
//    return
//  }

//  const result = send_to_sage.data.parsedXml["soapenv:Envelope"]["soapenv:Body"][0];

//  const resulStatus = result["wss:runResponse"][0].runReturn[0].status[0]["_"];
//  const resultXml = result["wss:runResponse"][0].runReturn[0].resultXml[0];
//  const resultMessages = result["multiRef"];

//  var error_msg = '';
//  var ReqNum = null;
//  var Status = 0;
//  if (resultXml && resultXml["_"] != undefined) {
//    const json = JSON.parse(resultXml["_"]);
//    //json = JSON.parse(resultXml);
//    ReqNum = json.GRP1.O_REQNUM;
//    Status = json.GRP1.O_STATUS;
//  }

//  /*
//  if (Array.isArray(resultMessages)) {
//    resultMessages.forEach(m =>
//      error_msg += (m.type?.[0] == "2" || m.type?.[0] == "3" ? m.message?.[0] + "\n" : "")
//    );
//  }
//  */
//  resultMessages.forEach(m => 
//    error_msg += (m.type[0] == "2" || m.type[0] == "3" ? m.message[0] + "\n" : "")
//  );
//  console.log(error_msg);

//  if (resulStatus == "0") { // error
//    utils.showNotification({ title: "SAGE import failed", description: "Sage errors: " + error_msg, notificationType: "error", duration: 10 });
//  } else if (resulStatus == "1") { // success?
//    const poMessage = resultMessages.find(m => m.type[0] == "1" && m.message[0].startsWith("|Creation of "));
//    //console.log(poMessage);
//    /*
//    const poMessage = Array.isArray(resultMessages)
//    ? resultMessages.find(m => m.type?.[0] === "1" && m.message?.[0]?.startsWith("|Creation of "))
//    : null;
//    */
//    const po = poMessage.message[0].replace("|Creation of ", "");
//    if (po != "") {
//      sage_import_add.trigger({
//        additionalScope: {
//          ReqNum: (ReqNum == "0" ? null : ReqNum),
//          DocNum: po,
//          Messages: error_msg
//        }
//      });
//      if (error_msg != "") {
//        utils.showNotification({ title: "SAGE import success", description: "PO has been created on Sage: " + po, notificationType: "success" });
//      } else {
//        utils.showNotification({ title: "SAGE import warnings", description: "PO has been created on Sage: " + po + "   \n Warnings: " + error_msg, notificationType: "warning", duration: 10 });
//      }
//    }  
//    SageImport.clearValue();
//  }
