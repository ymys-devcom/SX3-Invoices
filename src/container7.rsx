<Container
  id="container7"
  _direction="vertical"
  _gap="0px"
  _type="stack"
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  margin="0"
  padding="0"
  showBody={true}
  showBorder={false}
>
  <Header>
    <Text
      id="containerTitle5"
      value="#### Container title"
      verticalAlign="center"
    />
  </Header>
  <View id="00030" viewKey="View 1">
    <Text
      id="textBPWarning"
      hidden="{{ BPDropdown.value }}"
      style={{ map: { color: "danger" } }}
      value="**Please select X3 BP ID (Invoice Header section) to continue**"
      verticalAlign="center"
    />
    <Text
      id="textDuplicateWarning"
      hidden={
        '{{ !(formatDataAsArray(sage_import_get.data)?.some(o => o.OrigDocNumber == orderID.value && (o.DocNum ?? "") != "" ) ?? true)}}'
      }
      style={{ map: { color: "danger" } }}
      value="**The Order {{orderID.value }} is already imported**"
      verticalAlign="center"
    />
    <Text
      id="textDuplicateWarning2"
      hidden={
        '{{ !(formatDataAsArray(sage_import_get.data)?.some(o => o.OrigDocNumber == orderID.value && (o.DocNum ?? "") == "" ) ?? true)}}'
      }
      style={{ map: { color: "danger" } }}
      value="**The Order {{orderID.value }} has failed import attempt.
Please check the messages in the Imported Records table before sending to avoid duplicates in SAGE.**"
      verticalAlign="center"
    />
    <TextInput
      id="InvoiceID"
      label="Seller Invoice ID"
      placeholder="Enter Seller Invoice ID"
      required={true}
    >
      <Event
        id="3e045037"
        event="blur"
        method="trigger"
        params={{}}
        pluginId="SX3Import"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </TextInput>
    <TextInput
      id="SellerInvoiceAmount"
      hidden="true"
      label="Seller Invoice Amount"
      placeholder="Enter Seller Invoice Amount"
    />
    <TextInput
      id="orderID"
      disabled="true"
      label="Order ID"
      placeholder="Enter the General Account"
      value="{{ tableShipments.selectedRow?.order_id }}"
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
    <Date
      id="InvoiceDate"
      dateFormat="MMM d, yyyy"
      datePlaceholder="{{ self.dateFormat.toUpperCase() }}"
      hideLabel={false}
      iconBefore="bold/interface-calendar"
      label="Invoice Date"
      value="{{ new Date() }}"
    >
      <Event
        id="ab01c89f"
        enabled=""
        event="change"
        method="trigger"
        params={{
          map: {
            options: {
              object: {
                onSuccess: null,
                onFailure: null,
                additionalScope: null,
              },
            },
          },
        }}
        pluginId="SX3Import"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="40394864"
        enabled="false"
        event="change"
        method="run"
        params={{
          map: {
            src: 'PriceList2P.trigger({\n  additionalScope: {\n    startDate: moment(AccountingDate.value).subtract(7, "day").format(),\n    endDate: moment(AccountingDate.value).add(7, "day").format() \n  },\n  onSuccess: function(data) {\n    SX3Import.trigger();\n  }\n});',
          },
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Date>
    <NumberInput
      id="shippingTotal"
      currency="USD"
      format="currency"
      inputValue={0}
      label="Shipping/Handling Amount"
      min="0"
      placeholder="Enter the Shipping Total"
      showClear={true}
      showSeparators={true}
      value="0"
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
    </NumberInput>
    <NumberInput
      id="productTotal"
      currency="USD"
      disabled="true"
      format="currency"
      inputValue={0}
      label="Products Total"
      placeholder="Enter value"
      showSeparators={true}
      value="{{  AmountTax.value }}"
    >
      <Event
        id="b46070fd"
        event="change"
        method="setValue"
        params={{ ordered: [] }}
        pluginId="textArea6"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </NumberInput>
    <Container
      id="collapsibleContainer5"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      hidden=""
      padding="12px"
      showBody={true}
      showHeader={true}
      style={{ map: { background: "canvas" } }}
    >
      <Header>
        <Text
          id="collapsibleTitle3"
          style={{ ordered: [] }}
          value="###### SX3 Import Format"
          verticalAlign="center"
        />
        <ButtonGroup2 id="buttonGroup13" hidden="" overflowPosition={3}>
          <ButtonGroup2-Button
            id="ad4dc"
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
            icon="bold/interface-download-button-2"
            iconPosition="replace"
            styleVariant="outline"
            text="Download"
            tooltip="Download"
          >
            <Event
              id="1e0d3b61"
              event="click"
              method="run"
              params={{
                ordered: [
                  {
                    src: 'utils.downloadFile(SageImport.value, moment().format("YYMMDDHHmm") +  "SAGE_InvoiceImport", null);\n',
                  },
                ],
              }}
              pluginId=""
              type="script"
              waitMs="0"
              waitType="debounce"
            />
          </ButtonGroup2-Button>
          <ButtonGroup2-Button
            id="faa13"
            disabled="{{  
  !BPDropdown.value || 
  !orderSiteDropdown.value || 
  !GeneralAccounts.value /*|| 
  GeneralAccounts.value.length !== 5*/ || 
  //!AmountTax.value || 
  !AccountingDate.value
  //!SourceDocument.value
}}
"
            icon="line/interface-align-front"
            iconPosition="replace"
            styleVariant="outline"
            text="Copy"
            tooltip="Copy to clipboard"
          >
            <Event
              id="c522fc48"
              event="click"
              method="copyToClipboard"
              params={{ ordered: [{ value: "{{SageImport.value}}" }] }}
              pluginId=""
              type="util"
              waitMs="0"
              waitType="debounce"
            />
          </ButtonGroup2-Button>
          <ButtonGroup2-Button
            id="9c37a"
            disabled="{{  
  !BPDropdown.value || 
  !orderSiteDropdown.value || 
  !GeneralAccounts.value || 
  GeneralAccounts.value.length !== 5 || 
  !AmountTax.value || 
  !AccountingDate.value||
  !SourceDocument.value
}}"
            hidden="true"
            icon="bold/mail-send-forward-email"
            iconPosition="left"
            styleVariant="solid"
            text="Send to Sage"
          >
            <Event
              id="48c5181c"
              event="click"
              method="run"
              params={{ ordered: [{ src: "send_to_sage.trigger();" }] }}
              pluginId=""
              type="script"
              waitMs="0"
              waitType="debounce"
            />
            <Event
              id="938c48bb"
              event="click"
              method="run"
              params={{
                ordered: [
                  {
                    src: 'await AddOrUpdateInvoice2P.trigger({\n  additionalScope: {\n    in_OrderID: 1,\n    in_SellerID: BPDropdown.value,\n    in_SellerInvoiceID: SourceDocument.value,\n    in_SageX3InvoiceID: 123,\n    in_SageX3InvoiceAmount: AmountTax.value.replace(/[^0-9.]/g, "")\n  }\n});',
                  },
                ],
              }}
              pluginId=""
              type="script"
              waitMs="0"
              waitType="debounce"
            />
          </ButtonGroup2-Button>
        </ButtonGroup2>
      </Header>
      <View id="38431" viewKey="View 1">
        <TextArea
          id="SageImport"
          autoResize={true}
          disabled="true"
          label=""
          labelPosition="top"
          margin="0"
          maxLines="30"
          minLines="2"
        />
      </View>
    </Container>
  </View>
</Container>
