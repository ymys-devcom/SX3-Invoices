if (send_to_sage.data == null || send_to_sage.data.parsedXml == null) {
  return;
}

const parser = new XMLParser();
const xml = parser.parse(send_to_sage.data.rawXml);

const resultXml = xml["soapenv:Envelope"]["soapenv:Body"]["wss:runResponse"].runReturn.resultXml;

var json;
var ReqNum = 0;
var Status = 0;
if(resultXml!='') {
  json = JSON.parse(resultXml);
  ReqNum = json.GRP1.O_REQNUM;
  Status = json.GRP1.O_STATUS;
}

const multiRef = xml["soapenv:Envelope"]["soapenv:Body"].multiRef;

var error_msg = '';
if(multiRef) {
  if(multiRef.length>0) {
    for(i=0;i<multiRef.length;i++) {
      error_msg +=   
  multiRef[i].message+" | ";
    }
  } else {
    error_msg = multiRef.message;
  }
}

if(ReqNum>0) {
  utils.showNotification({ title: "SAGE import success", description: "ReqNum has been created on Sage: " + ReqNum, notificationType: "success", duration: 10 });
  sage_import_add.trigger({
  additionalScope: {
    ReqNum: ReqNum
}});  
  SageImport.clearValue();
} else if(Status>0) {
  utils.showNotification({ title: "SAGE import failed", description: "Sage error: " + json.GRP1.O_MESSA, notificationType: "error", duration: 10 });
} else {
  utils.showNotification({ title: "SAGE import failed", description: "Sage errors: " + error_msg, notificationType: "error", duration: 10 });
}
