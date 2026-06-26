let allShipments = [];
let nextPageToken = null;
let pageCount = 0;
const maxPages = 2;

await MiraklShipments.trigger({
  additionalScope: {
    query: "limit=100"
  }
});

let response = MiraklShipments.data;
allShipments = allShipments.concat(response.data || []);
nextPageToken = response.next_page_token;
pageCount++;

while (nextPageToken && pageCount < maxPages) {
  await MiraklShipments.trigger({
    additionalScope: {
      query: `limit=100&page_token=${encodeURIComponent(nextPageToken)}`
    }
  });

  response = MiraklShipments.data;
  allShipments = allShipments.concat(response.data || []);
  nextPageToken = response.next_page_token;
  pageCount++;
}

return allShipments;
