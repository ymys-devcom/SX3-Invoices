<Container
  id="container2"
  _direction="vertical"
  _gap="0px"
  _type="stack"
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  padding="12px"
  showBody={true}
  showHeader={true}
>
  <Header>
    <Text
      id="containerTitle2"
      style={{ ordered: [] }}
      value="#### SX3 BP Invoice Header"
      verticalAlign="center"
    />
  </Header>
  <View id="c3e71" viewKey="View 1">
    <Date
      id="AccountingDate"
      dateFormat="MMM d, yyyy"
      datePlaceholder="{{ self.dateFormat.toUpperCase() }}"
      hideLabel={false}
      iconBefore="bold/interface-calendar"
      label="Order Date"
      value="{{ new Date() }}"
    >
      <Event
        id="ab01c89f"
        enabled="{{ BPDropdown.value != null }}"
        event="change"
        method="run"
        params={{
          ordered: [
            {
              src: 'PriceList2P.trigger({\n  additionalScope: {\n    startDate: moment(AccountingDate.value).subtract(7, "day").format(),\n    endDate: moment(AccountingDate.value).add(7, "day").format() \n  },\n  onSuccess: function(data) {\n    SX3Import.trigger();\n  }\n});',
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Date>
    <Select
      id="orderSiteDropdown"
      captionByIndex=""
      colorByIndex=""
      data=""
      disabled="true"
      disabledByIndex=""
      emptyMessage="No options"
      fallbackTextByIndex=""
      hiddenByIndex=""
      hideLabel={false}
      iconByIndex=""
      imageByIndex=""
      itemMode="static"
      label="SX3 Site"
      labels=""
      labelWidth="0"
      labelWidthUnit="px"
      overlayMaxHeight={375}
      placeholder="Select the Order Site"
      showSelectionIndicator={true}
      tooltipByIndex=""
      value="OH01"
      values=""
    >
      <Option
        id="9c949"
        disabled={false}
        hidden={false}
        label="OH01"
        value="OH01"
      />
      <Option
        id="ce5b2"
        disabled={false}
        hidden={false}
        label="UT01"
        value="UT01"
      />
      <Option id="25787" disabled={false} hidden={false} value="AM01" />
      <Event
        id="baa2408a"
        event="change"
        method="run"
        params={{ ordered: [{ src: "SX3Import.trigger();" }] }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Select>
    <Select
      id="BPDropdown"
      captionByIndex=""
      colorByIndex=""
      data="{{ getSupplier.data }}"
      disabledByIndex=""
      emptyMessage="No options"
      fallbackTextByIndex=""
      hiddenByIndex="{{ item.SellerID == null  }}"
      hideLabel={false}
      iconByIndex=""
      imageByIndex=""
      label="SX3 BP ID"
      labels="{{ item.SageCode }} - {{ item.SageDescription }}"
      labelWidth="0"
      labelWidthUnit="px"
      overlayMaxHeight={375}
      placeholder="Select the BP"
      required={true}
      showClear={true}
      showSelectionIndicator={true}
      tooltipByIndex=""
      values="{{ item.SageCode }}"
    >
      <Event
        id="2133f041"
        event="change"
        method="run"
        params={{
          ordered: [
            {
              src: 'PriceList2P.trigger({\n  additionalScope: {\n    startDate: moment(AccountingDate.value).subtract(7, "day").format(),\n    endDate: moment(AccountingDate.value).add(7, "day").format() \n  },\n  onSuccess: function(data) {\n    SX3Import.trigger();\n  }\n});',
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="b572ef52"
        enabled="false"
        event="change"
        method="setFilter"
        params={{
          map: {
            filter: {
              id: "{{ self.id }}",
              columnId: "seller_id",
              operator: "=",
              value:
                "{{ self.selectedItem ? self.selectedItem.SellerID : null }}",
            },
          },
        }}
        pluginId="tableShipments"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Select>
    <TextArea
      id="AmountTax"
      autoResize={true}
      hidden="true"
      label="AmountLessTax"
      minLines="1"
      placeholder="Enter value"
    >
      <Event
        id="24251d96"
        event="change"
        method="run"
        params={{ ordered: [{ src: "SX3Import.trigger();" }] }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </TextArea>
    <TextInput
      id="GeneralAccounts"
      disabled="true"
      label="SX3 GL Products Account"
      placeholder="Enter the General Account"
      value={
        '{{ glAccounts.data.find(a => a.SageDescription == "Supplier Invoice Cogs GL Account")?.SageCode }}'
      }
    >
      <Event
        id="0b320f82"
        event="change"
        method="run"
        params={{ ordered: [{ src: "SX3Import.trigger();" }] }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </TextInput>
    <TextInput
      id="SourceDocument"
      hidden="true"
      label="Source Document"
      maxLength="20"
      placeholder="Enter the Source Document"
    >
      <Event
        id="ada261df"
        event="change"
        method="run"
        params={{ ordered: [{ src: "SX3Import.trigger();" }] }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </TextInput>
    <TextInput
      id="GeneralAccountsShipping"
      disabled="true"
      label="SX3 GL Shipping Account"
      placeholder="Enter the General Account"
      value={
        '{{ glAccounts.data.find(a => a.SageDescription == "Supplier Invoice Shipping GL Account")?.SageCode }}'
      }
    >
      <Event
        id="0b320f82"
        event="change"
        method="run"
        params={{ ordered: [{ src: "SX3Import.trigger();" }] }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </TextInput>
  </View>
</Container>
