PriceList2P.trigger({
  additionalScope: {
    startDate: moment(AccountingDate.value).subtract(7, "day").format(),
    endDate: moment(AccountingDate.value).add(7, "day").format() 
  }
});