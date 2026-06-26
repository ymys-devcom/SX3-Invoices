<Container
  id="collapsibleContainer4"
  _direction="vertical"
  _gap="0px"
  _type="stack"
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  hoistFetching={true}
  loading="{{ MiraklOrders.isFetching || PriceList2P.isFetching }}"
  padding="12px"
  showBody={true}
  showHeader={true}
>
  <Header>
    <Tabs
      id="tabs1"
      itemMode="static"
      navigateContainer={true}
      targetContainerId="collapsibleContainer4"
      value="{{ self.values[0] }}"
    >
      <Option id="00030" value="Tab 1" />
      <Option id="00031" value="Tab 2" />
      <Option id="00032" value="Tab 3" />
    </Tabs>
  </Header>
  <View id="29886" label="Mirakl Invoices" viewKey="Mirakl">
    <Container
      id="group3"
      _align="center"
      _flexWrap={true}
      _gap="0px"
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
        <TextInput
          id="search_field"
          iconBefore="bold/interface-search"
          label=""
          labelPosition="top"
          marginType="normal"
          placeholder="Search"
          showClear={true}
          style={{ map: { background: "canvas" } }}
        />
        <Switch
          id="switchInvoice"
          hidden="true"
          label="Show not Invoiced"
          marginType="normal"
          value="false"
        >
          <Event
            id="f37dfcbc"
            event="change"
            method="run"
            params={{
              ordered: [
                {
                  src: 'if (switchInvoice.value) {\n  tableShipments.setFilter({\n    columnId: "carrier_name",\n    operator: "isEmpty"\n  });\n} else {\n  const targetFilter = tableShipments.filterStack.filters.find(f => f.columnId === "carrier_name");\n\n  if (targetFilter) {\ntableShipments.clearFilter(targetFilter.id);\n  }\n}\n',
                },
              ],
            }}
            pluginId=""
            type="script"
            waitMs="0"
            waitType="debounce"
          />
        </Switch>
        <Switch
          id="switchShowSubmitted"
          label="Show submitted"
          marginType="normal"
          value="false"
        >
          <Event
            id="f37dfcbc"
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
            pluginId="ParseMiraklData"
            type="datasource"
            waitMs="0"
            waitType="debounce"
          />
        </Switch>
      </View>
    </Container>
    <Table
      id="tableShipments"
      cellSelection="none"
      clearChangesetOnSave={true}
      data="{{ ParseMiraklData.data }}"
      defaultSelectedRow={{ mode: "index", indexType: "display", index: 0 }}
      emptyMessage="No rows found"
      enableSaveActions={true}
      groupByColumns={{}}
      heightType="auto"
      overflowType="pagination"
      primaryKeyColumnId="c3598"
      rowHeight="small"
      searchTerm="{{ search_field.value }}"
      showBorder={true}
      showFooter={true}
      showHeader={true}
      templatePageSize="10"
    >
      <Column
        id="c3598"
        alignment="left"
        editable="false"
        format="link"
        formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
        groupAggregationMode="none"
        key="order_id"
        label="Order ID"
        placeholder="Enter value"
        position="center"
        size={133.1875}
        summaryAggregationMode="none"
      >
        <Event
          id="abfcc677"
          event="clickCell"
          method="show"
          pluginId="modalFrameShipment"
          type="widget"
          waitMs={0}
          waitType="debounce"
        />
      </Column>
      <Column
        id="2097b"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="order_line_id"
        label="Order line ID"
        placeholder="Enter value"
        position="center"
        size={134}
        summaryAggregationMode="none"
      />
      <Column
        id="85918"
        alignment="left"
        editable={false}
        format="string"
        groupAggregationMode="none"
        key="offer_sku"
        label="Offer SKU"
        placeholder="Enter value"
        position="center"
        size={119}
        summaryAggregationMode="none"
      />
      <Column
        id="cc968"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        key="quantity"
        label="Quantity"
        placeholder="Enter value"
        position="center"
        size={69.421875}
        summaryAggregationMode="none"
      />
      <Column
        id="c7afa"
        alignment="left"
        editableOptions={{ spellCheck: false }}
        format="string"
        groupAggregationMode="none"
        key="seller"
        label="Seller"
        placeholder="Enter value"
        position="center"
        size={153.140625}
        summaryAggregationMode="none"
      />
      <Column
        id="c72c3"
        alignment="left"
        format="datetime"
        groupAggregationMode="none"
        key="created_date"
        label="Created "
        placeholder="Enter value"
        position="center"
        size={153.9375}
        summaryAggregationMode="none"
      />
      <Column
        id="cde8b"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        hidden="true"
        key="id"
        label="ID"
        placeholder="Enter value"
        position="center"
        size={281.625}
        summaryAggregationMode="none"
      />
      <Column
        id="2b927"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        hidden="true"
        key="invoice_reference"
        label="Invoice reference"
        placeholder="Enter value"
        position="center"
        size={113.734375}
        summaryAggregationMode="none"
      />
      <Column
        id="38eb0"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        hidden="true"
        key="payment_details"
        label="Payment details"
        placeholder="Enter value"
        position="center"
        size={106.546875}
        summaryAggregationMode="none"
      />
      <Column
        id="8203f"
        alignment="left"
        cellTooltipMode="overflow"
        format="tags"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        hidden="true"
        key="shipment_additional_information"
        label="Shipment additional information"
        placeholder="Select options"
        position="center"
        size={196.125}
        summaryAggregationMode="none"
      />
      <Column
        id="d33a4"
        alignment="left"
        format="datetime"
        groupAggregationMode="none"
        hidden="true"
        key="shipped_date"
        label="Shipped "
        placeholder="Enter value"
        position="center"
        size={173.9375}
        summaryAggregationMode="none"
      />
      <Column
        id="c7599"
        alignment="left"
        format="datetime"
        groupAggregationMode="none"
        hidden="false"
        key="last_updated_date"
        label="Last updated "
        placeholder="Enter value"
        position="center"
        size={146.265625}
        summaryAggregationMode="none"
      />
      <Column
        id="fd149"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        hidden="true"
        key="shipping_from"
        label="Shipping from"
        placeholder="Enter value"
        position="center"
        size={94.96875}
        summaryAggregationMode="none"
      />
      <Column
        id="9f421"
        alignment="left"
        format="tag"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        hidden="true"
        key="status_customer_debit"
        label="Status customer debit"
        placeholder="Select option"
        position="center"
        size={141.53125}
        summaryAggregationMode="none"
        valueOverride="{{ _.startCase(item) }}"
      />
      <Column
        id="a542f"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        hidden="true"
        key="package_reference"
        label="Package reference"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="85270"
        alignment="left"
        format="tag"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        hidden="true"
        key="carrier_code"
        label="Carrier code"
        placeholder="Select option"
        position="center"
        size={100}
        summaryAggregationMode="none"
        valueOverride="{{ _.startCase(item) }}"
      />
      <Column
        id="182b3"
        alignment="left"
        format="tag"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        key="carrier_name"
        label="Carrier"
        placeholder="Select option"
        position="center"
        size={100}
        summaryAggregationMode="none"
        valueOverride="{{ _.startCase(item) }}"
      />
      <Column
        id="08fa2"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        hidden="true"
        key="carrier_standard_code"
        label="Carrier standard code"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="c29dd"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        hidden="true"
        key="last_known_location"
        label="Last known location"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="d373c"
        alignment="left"
        cellTooltipMode="overflow"
        format="tags"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        hidden="true"
        key="milestones"
        label="Milestones"
        placeholder="Select options"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="4ddb1"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        hidden="true"
        key="tracking_number"
        label="Tracking number"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="4b55a"
        alignment="left"
        format="link"
        formatOptions={{ showUnderline: "hover" }}
        groupAggregationMode="none"
        hidden="true"
        key="tracking_url"
        label="Tracking URL"
        position="center"
        size={100}
        summaryAggregationMode="none"
      >
        <Event
          id="def67814"
          event="clickCell"
          method="openUrl"
          params={{ ordered: [{ url: "{{ item }}" }] }}
          pluginId=""
          type="util"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="591fc"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        hidden="true"
        key="validity_status"
        label="Validity status"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="a2f48"
        alignment="left"
        editableOptions={{ spellCheck: false }}
        format="string"
        groupAggregationMode="none"
        hidden="true"
        key="seller_id"
        label="Seller ID"
        placeholder="Enter value"
        position="center"
        referenceId="seller_id"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="c71ec"
        alignment="center"
        format="tag"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        key="status"
        label="Status"
        optionList={{ mode: "manual" }}
        placeholder="Select option"
        position="right"
        size={107.734375}
        summaryAggregationMode="none"
        valueOverride="{{ _.startCase(item) }}"
      />
      <Column
        id="2b8c8"
        alignment="left"
        editableOptions={{ spellCheck: false }}
        format="link"
        formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
        groupAggregationMode="none"
        hidden="true"
        placeholder="Enter value"
        position="right"
        referenceId="verify_send"
        size={157}
        summaryAggregationMode="none"
        valueOverride="Verify & Send to SX3"
      >
        <Event
          id="dc129d06"
          event="clickCell"
          method="show"
          pluginId="modalFrameShipment"
          type="widget"
          waitMs={0}
          waitType="debounce"
        />
      </Column>
      <ToolbarButton
        id="1a"
        icon="bold/interface-text-formatting-filter-2"
        label="Filter"
        type="filter"
      />
      <ToolbarButton
        id="9ed8e"
        icon="bold/interface-arrows-round-left"
        label="Refresh"
        type="custom"
      >
        <Event
          id="460144e3"
          event="clickToolbar"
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
          pluginId="MiraklOrders"
          type="datasource"
          waitMs="0"
          waitType="debounce"
        />
      </ToolbarButton>
      <Event
        id="3a583b71"
        event="doubleClickRow"
        method="show"
        params={{ ordered: [] }}
        pluginId="modalFrameShipment"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Table>
  </View>
  <View id="00031" label="Raw Mirakl Data" viewKey="Raw Mirakl Data">
    <Table
      id="table3"
      cellSelection="none"
      clearChangesetOnSave={true}
      data="{{ ParseMiraklData.data }}"
      defaultSelectedRow={{ mode: "index", indexType: "display", index: 0 }}
      emptyMessage="No rows found"
      enableSaveActions={true}
      groupByColumns={{}}
      overflowType="pagination"
      primaryKeyColumnId="2bc69"
      rowHeight="small"
      searchTerm="{{ textInput2.value }}"
      showBorder={true}
      showFooter={true}
      showHeader={true}
      templatePageSize="10"
    >
      <Column
        id="907ce"
        alignment="left"
        format="datetime"
        groupAggregationMode="none"
        key="created_date"
        label="Created date"
        placeholder="Enter value"
        position="center"
        size={184}
      />
      <Column
        id="2bc69"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="id"
        label="ID"
        placeholder="Enter value"
        position="center"
        size={317}
      />
      <Column
        id="a5c52"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="invoice_reference"
        label="Invoice reference"
        placeholder="Enter value"
        position="center"
        size={148}
      />
      <Column
        id="aaa1c"
        alignment="left"
        format="datetime"
        groupAggregationMode="none"
        key="last_updated_date"
        label="Last updated date"
        placeholder="Enter value"
        position="center"
        size={163}
      />
      <Column
        id="9215b"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="order_id"
        label="Order ID"
        placeholder="Enter value"
        position="center"
        size={178}
      />
      <Column
        id="70464"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="payment_details"
        label="Payment details"
        placeholder="Enter value"
        position="center"
        size={132}
      />
      <Column
        id="2b39d"
        alignment="left"
        cellTooltipMode="overflow"
        format="tags"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        key="shipment_additional_information"
        label="Shipment additional information"
        placeholder="Select options"
        position="center"
        size={217}
      />
      <Column
        id="fd0ad"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="offer_sku"
        label="Offer SKU"
        placeholder="Enter value"
        position="center"
        referenceId="column8"
        size={122}
        summaryAggregationMode="none"
      />
      <Column
        id="9999c"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="order_line_id"
        label="Order line ID"
        placeholder="Enter value"
        position="center"
        size={179}
        summaryAggregationMode="none"
      />
      <Column
        id="d61fb"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="package_reference"
        label="Package reference"
        placeholder="Enter value"
        position="center"
        size={130.1875}
        summaryAggregationMode="none"
      />
      <Column
        id="fcd96"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        key="quantity"
        label="Quantity"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="e6d81"
        alignment="left"
        format="datetime"
        groupAggregationMode="none"
        key="shipped_date"
        label="Shipped date"
        placeholder="Enter value"
        position="center"
        referenceId="column12"
        size={182}
        summaryAggregationMode="none"
      />
      <Column
        id="beb01"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="shipping_city"
        label="Shipping city"
        placeholder="Enter value"
        position="center"
        size={111}
        summaryAggregationMode="none"
      />
      <Column
        id="51e21"
        alignment="left"
        format="tag"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        key="shipping_country"
        label="Shipping country"
        placeholder="Select option"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="c6edd"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="shipping_state"
        label="Shipping state"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="5c205"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="shipping_street_1"
        label="Shipping street 1"
        placeholder="Enter value"
        position="center"
        size={148}
        summaryAggregationMode="none"
      />
      <Column
        id="b2eac"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="shipping_street_2"
        label="Shipping street 2"
        placeholder="Enter value"
        position="center"
        size={156}
        summaryAggregationMode="none"
      />
      <Column
        id="a7b35"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="shipping_zip"
        label="Shipping Zip Code"
        placeholder="Enter value"
        position="center"
        size={152}
        summaryAggregationMode="none"
      />
      <Column
        id="893e8"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="shipping_warehouse"
        label="Shipping Warehouse"
        placeholder="Enter value"
        position="center"
        referenceId="shippingWarehouse"
        size={162}
        summaryAggregationMode="none"
      />
      <Column
        id="b5e2a"
        alignment="left"
        format="tag"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        key="status"
        label="Shipping Status"
        placeholder="Select option"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="27997"
        alignment="left"
        format="tag"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        key="status_customer_debit"
        label="Shipping Customer Debit"
        placeholder="Select option"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="7ab3a"
        alignment="left"
        format="tag"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        key="carrier_code"
        label="Carrier Code"
        placeholder="Select option"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="057e7"
        alignment="left"
        format="tag"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        key="carrier_name"
        label="Carrier Name"
        placeholder="Select option"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="60260"
        alignment="left"
        format="tag"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        key="carrier_standard_code"
        label="Carrier Standard Code"
        placeholder="Select option"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="5eaf0"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="last_known_location"
        label="Last Known Location"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="8cfc3"
        alignment="left"
        format="tags"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        key="milestones"
        label="Milestones"
        placeholder="Select options"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="77060"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="tracking_number"
        label="Tracking Number"
        placeholder="Enter value"
        position="center"
        size={220}
        summaryAggregationMode="none"
      />
      <Column
        id="2f8f8"
        alignment="left"
        format="link"
        formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
        groupAggregationMode="none"
        key="tracking_url"
        label="Tracking URL"
        placeholder="Enter value"
        position="center"
        size={576}
        summaryAggregationMode="none"
      />
      <Column
        id="67e4b"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="validity_status"
        label="Validity Status"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <ToolbarButton
        id="1a"
        icon="bold/interface-text-formatting-filter-2"
        label="Filter"
        type="filter"
      />
    </Table>
    <TextInput
      id="textInput2"
      iconBefore="bold/interface-search"
      label=""
      labelPosition="top"
      placeholder="Search in the table"
      style={{ map: { background: "canvas" } }}
    />
  </View>
  <View
    id="934eb"
    disabled={false}
    hidden={false}
    iconPosition="left"
    label="Imported Records"
    viewKey="Imported Records"
  >
    <TextInput
      id="textInput1"
      iconBefore="bold/interface-search"
      label=""
      labelPosition="top"
      placeholder="Search in the table"
      style={{ map: { background: "canvas" } }}
    />
    <Table
      id="table2"
      cellSelection="none"
      clearChangesetOnSave={true}
      data="{{ sage_import_get.data }}"
      defaultSelectedRow={{ mode: "index", indexType: "display", index: 0 }}
      defaultSort={[
        { object: { columnId: "f7260", direction: "desc" } },
        { object: { columnId: "8ecc2", direction: "desc" } },
      ]}
      dynamicRowHeights={true}
      emptyMessage="No rows found"
      enableSaveActions={true}
      groupByColumns={{}}
      heightType="auto"
      hidden=""
      overflowType="pagination"
      primaryKeyColumnId="8ecc2"
      rowHeight="small"
      searchMode="caseInsensitive"
      searchTerm="{{textInput1.value}}"
      showBorder={true}
      showFooter={true}
      showHeader={true}
      style={{ borderRadius: "10px" }}
      templatePageSize="20"
    >
      <Column
        id="8ecc2"
        alignment="left"
        editable="false"
        format="link"
        formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
        groupAggregationMode="none"
        label="Import #"
        placeholder="Enter value"
        position="center"
        referenceId="import"
        size={105.5}
        statusIndicatorOptions={{
          manualData: [
            {
              showWhen: "true",
              label: "",
              icon: '{{ /*sage_logs.data.some(e => e.Contents.Key.endsWith(currentSourceRow.ReqNum + ".tra"))*/ currentSourceRow.Messages != null && currentSourceRow.Messages.trim() != "" ?  "/icon:bold/interface-edit-view" : "" }}',
            },
          ],
        }}
        summaryAggregationMode="none"
        valueOverride="{{ 'AOWS'+currentSourceRow.ID }}"
      >
        <Event
          id="5ccf5537"
          enabled="{{ currentSourceRow.Messages != null }}"
          event="clickCell"
          method="run"
          params={{
            ordered: [
              {
                src: '/*const keyFile = sage_logs.data.find(e => e.Contents.Key.endsWith(currentSourceRow.ReqNum + ".tra"));\n\nif (keyFile) {\n  get_sage_log.trigger({\n    additionalScope: {\n      fileKey: keyFile.Contents.Key\n    },\n    onSuccess: function (data) {\n      modalFrame1.show();\n    }\n  });  \n}*/\nawait currentMessage.setValue(currentSourceRow.Messages);\nmodalFrameImportSummary.show();\n',
              },
            ],
          }}
          pluginId=""
          type="script"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="61b31"
        alignment="left"
        format="link"
        formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
        groupAggregationMode="none"
        key="DocNum"
        label="Invoice #"
        placeholder="Enter value"
        position="center"
        referenceId="poNumber"
        size={150.96875}
        statusIndicatorOptions={{
          manualData: [
            {
              ordered: [
                { showWhen: "{{item}}" },
                { label: "" },
                { icon: "bold/interface-link-square-alternate" },
                { color: "" },
              ],
            },
          ],
        }}
        summaryAggregationMode="none"
      >
        <Event
          id="5510997d"
          event="clickCell"
          method="openUrl"
          params={{
            ordered: [
              {
                url: 'http://{{ urlparams.href.startsWith("https://admin-uat.") ? "v12uat:8124/syracuse-main/html/main.html?url=%2Ftrans%2Fx3%2Ferp%2FUAT0407%2F%24sessions%3Ff%3DGESBIS%2F2%2F%2FM%2F" : "prodsage:8124/syracuse-main/html/main.html?url=%2Ftrans%2Fx3%2Ferp%2FPRODV12%2F%24sessions%3Ff%3DGESBIS%2F2%2F%2FM%2F" }}{{ item }}',
              },
            ],
          }}
          pluginId=""
          type="util"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="084e2"
        alignment="left"
        editableOptions={{ spellCheck: false }}
        format="string"
        groupAggregationMode="none"
        key="OrigDocNumber"
        label="Orig Doc #"
        placeholder="Enter value"
        position="center"
        size={126}
        summaryAggregationMode="none"
      />
      <Column
        id="ac1ca"
        alignment="left"
        editableOptions={{ showStepper: true }}
        format="string"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        key="ReqNum"
        label="Req Number"
        placeholder="Enter value"
        position="center"
        referenceId="reqNumber"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="07509"
        alignment="left"
        cellTooltipMode="overflow"
        format="multilineString"
        groupAggregationMode="none"
        key="Messages"
        label="Messages"
        placeholder="Enter value"
        position="center"
        size={347}
        summaryAggregationMode="none"
      >
        <Event
          id="04bbf6cb"
          event="clickCell"
          method="run"
          params={{
            ordered: [
              {
                src: "await currentMessage.setValue(currentSourceRow.Messages);",
              },
            ],
          }}
          pluginId=""
          type="script"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="237a3"
        alignment="left"
        format="datetime"
        groupAggregationMode="none"
        key="Date"
        label="Submission Time"
        placeholder="Enter value"
        position="center"
        referenceId="Submission Time"
        size={198.0625}
        summaryAggregationMode="none"
      />
      <Column
        id="042e6"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="User"
        label="User"
        placeholder="Enter value"
        position="center"
        size={149.265625}
        summaryAggregationMode="none"
      />
      <Column
        id="05bfb"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="link"
        formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
        groupAggregationMode="sum"
        hidden="true"
        key="ReqNum"
        placeholder="Enter value"
        position="center"
        size={102.609375}
        statusIndicatorOptions={{
          manualData: [
            {
              ordered: [
                { showWhen: '{{ item != "" }}' },
                { label: "" },
                { icon: "bold/interface-download-button-2" },
                { color: "" },
              ],
            },
          ],
        }}
        summaryAggregationMode="none"
        valueOverride={
          '{{ sage_logs.data.some(e => e.Contents.Key.endsWith(currentSourceRow.ReqNum + ".tra")) ? "Download" : "" }}'
        }
      >
        <Event
          id="54199215"
          event="clickCell"
          method="run"
          params={{
            ordered: [
              {
                src: 'const keyFile = sage_logs.data.find(e => e.Contents.Key.endsWith(currentSourceRow.ReqNum + ".tra"));\n\nif (keyFile) {\n  download_sage_log.trigger({\n    additionalScope: {\n      fileKey: keyFile.Contents.Key\n    }\n  });  \n}\n',
              },
            ],
          }}
          pluginId=""
          type="script"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <ToolbarButton
        id="1a"
        icon="bold/interface-text-formatting-filter-2"
        label="Filter"
        type="filter"
      />
      <ToolbarButton
        id="ba60e"
        icon="bold/interface-arrows-round-left"
        label="Refresh"
        type="custom"
      >
        <Event
          id="20c1ee1d"
          event="clickToolbar"
          method="refresh"
          pluginId="table2"
          type="widget"
          waitMs="0"
          waitType="debounce"
        />
      </ToolbarButton>
      <Event
        id="0906fede"
        enabled="{{ currentSourceRow != null && currentSourceRow.Messages }}"
        event="selectRow"
        method="run"
        params={{
          ordered: [
            {
              src: "await currentMessage.setValue(currentSourceRow.Messages);",
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Table>
  </View>
</Container>
