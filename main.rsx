<App>
  <Include src="./functions.rsx" />
  <UrlFragments
    id="$urlFragments"
    value={{
      ordered: [
        { startdate: "{{ dateRange.value.start }}" },
        { enddate: "{{ dateRange.value.end }}" },
      ],
    }}
  />
  <Include src="./src/modalBulkPreview.rsx" />
  <Include src="./src/modalFrame2.rsx" />
  <Include src="./src/modalFrameImportSummary.rsx" />
  <Include src="./src/modalFrameShipment.rsx" />
  <Include src="./src/modalFrameVerifyAmount.rsx" />
  <Frame
    id="$main"
    enableFullBleed={false}
    isHiddenOnDesktop={false}
    isHiddenOnMobile={false}
    padding="8px 12px"
    sticky={null}
    type="main"
  >
    <Module
      id="mainmenu1"
      margin="0"
      name="mainmenu"
      pageUuid="50d452ce-f68c-11ee-ac70-d7553e1d679c"
    />
    <Breadcrumbs
      id="breadcrumbs1"
      itemMode="static"
      value="{{ retoolContext.appUuid }}"
    >
      <Option
        id="00030"
        appTarget="eeabf8ca-8a30-11ef-8344-73807388da85"
        itemType="app"
        label="Home"
      />
      <Option
        id="00031"
        appTarget="20e1cd3c-55c0-11f0-880c-eb34ab828400"
        itemType="app"
        label="BP Purchase Invoices"
      />
    </Breadcrumbs>
    <Spacer id="spacer1" marginType="normal" />
    <Text
      id="text1"
      marginType="normal"
      value="## BP Purchase Invoices"
      verticalAlign="center"
    />
    <ButtonGroup2 id="buttonGroup6" hidden="true" overflowPosition={2}>
      <ButtonGroup2-Button
        id="e37e4"
        icon="bold/interface-content-book-2"
        iconPosition="left"
        styleVariant="danger"
        text="Summary"
      >
        <Event
          id="26222415"
          event="click"
          method="run"
          params={{
            ordered: [
              {
                src: "if (modalBulkPreview.hidden === true) {\n  modalBulkPreview.setHidden(false);\n}\nelse if (modalBulkPreview.hidden === false) {\n  modalBulkPreview.setHidden(true);\n}",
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
        id="78cb1"
        styleVariant="transparent"
        text="SX3 Import"
      >
        <Event
          id="4d85ea56"
          event="click"
          method="run"
          params={{
            ordered: [
              {
                src: "if (modalFrame2.hidden === true) {\n  modalFrame2.setHidden(false);\n}\nelse if (modalFrame2.hidden === false) {\n  modalFrame2.setHidden(true);\n}",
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
    <Spacer id="spacer8" marginType="normal" />
    <Container
      id="group1"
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
        <Container
          id="container6"
          _direction="vertical"
          _gap="0px"
          _justify="space-between"
          _type="stack"
          footerPadding="4px 12px"
          headerPadding="4px 12px"
          heightType="fill"
          loading="{{ isLoading.value }}"
          overflowType="hidden"
          padding="12px"
          showBody={true}
          showHeader={true}
        >
          <Header>
            <Text
              id="containerTitle4"
              value="#### Bulk Import Invoices"
              verticalAlign="center"
            />
          </Header>
          <View id="29ff7" viewKey="View 1">
            <FileDropzone
              id="import_file"
              _isUpgraded={true}
              accept="['xlsx', 'xls', 'csv', 'txt']"
              appendNewSelection={true}
              disabled="{{ !BPDropdown.value }}"
              iconBefore="bold/programming-browser-search"
              label=""
              labelPosition="top"
              parseFiles={true}
              placeholder="Select or drag and drop"
              style={{
                ordered: [
                  { background: "surfacePrimary" },
                  { border: "primary" },
                ],
              }}
            >
              <Event
                id="9adf3ac2"
                enabled="{{import_file.value != 0}}"
                event="parse"
                method="trigger"
                params={{ ordered: [] }}
                pluginId="parseBulkImportInvoices"
                type="datasource"
                waitMs="0"
                waitType="debounce"
              />
              <Event
                id="e283cd6a"
                event="parse"
                method="run"
                params={{
                  ordered: [
                    {
                      src: "if (!import_file.value || import_file.value.length === 0) {\n  //BPDropdown.clearValue();\n  bulkImportOrders.setValue(0);\n}\n",
                    },
                  ],
                }}
                pluginId=""
                type="script"
                waitMs="0"
                waitType="debounce"
              />
            </FileDropzone>
            <Button
              id="buttonBulkPrreview"
              disabled="{{ !import_file.value?.length }}"
              text="Preview ({{ bulkImportOrders.value.length }} Orders)"
            >
              <Event
                id="bcc35d5c"
                event="click"
                method="show"
                params={{}}
                pluginId="modalBulkPreview"
                type="widget"
                waitMs="0"
                waitType="debounce"
              />
            </Button>
            <Text
              id="textBPWarning2"
              heightType="fill"
              hidden="{{ BPDropdown.value }}"
              overflowType="hidden"
              style={{ map: { color: "danger" } }}
              value="**Please select SX3 BP ID to continue**"
              verticalAlign="bottom"
            />
          </View>
        </Container>
        <Include src="./src/container2.rsx" />
      </View>
    </Container>
    <Spacer id="spacer7" marginType="normal" />
    <Include src="./src/collapsibleContainer4.rsx" />
    <DateRange
      id="dateRange"
      dateFormat="MMM d, yyyy"
      endPlaceholder="End date"
      hidden="true"
      iconBefore="bold/interface-calendar-remove"
      label="Shipment Date Range"
      labelWidth="150"
      labelWidthUnit="px"
      startPlaceholder="Start date"
      textBetween="-"
      value={{
        ordered: [
          {
            start:
              "{{ sharedFrom.value ? sharedFrom.value : moment().subtract(1, 'week')}}",
          },
          { end: "{{ sharedTo.value ? sharedTo.value : moment() }}" },
        ],
      }}
    >
      <Event
        id="62bede07"
        event="change"
        method="run"
        params={{
          ordered: [
            {
              src: "const start = dateRange.value.start;\nconst end = dateRange.value.end;\n\ntableShipments.setFilterStack({\n  filters: [\n    {\n      columnId: 'created_date',\n      operator: 'isAfter',\n      value: start,\n    },\n    {\n      columnId: 'created_date',\n      operator: 'isBefore',\n      value: end,\n    },\n  ],\n  operator: 'and',\n});",
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </DateRange>
    <TextInput
      id="SellerIDInput"
      hidden="true"
      label="Seller ID #"
      placeholder="Enter the Seller ID #"
    >
      <Event
        id="6ba15b4c"
        event="change"
        method="setValue"
        params={{
          ordered: [
            {
              value:
                '{{ {\n  "3117": "1001473942",\n  "3183": "1003105129",\n  "3223": "1001500980"\n}[SellerIDInput.value] || SellerIDInput.value }}',
            },
          ],
        }}
        pluginId="BPDropdown"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </TextInput>
    <Container
      id="collapsibleContainer3"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      hidden="true"
      padding="12px"
      showBody={true}
      showHeader={true}
    >
      <Header>
        <Text
          id="collapsibleTitle2"
          style={{ ordered: [] }}
          value="#### Summary and Price Calculation"
          verticalAlign="center"
        />
        <ButtonGroup2 id="buttonGroup5" hidden="" overflowPosition={3}>
          <ButtonGroup2-Button
            id="ad4dc"
            icon="bold/interface-download-button-2"
            iconPosition="left"
            styleVariant="outline"
            text="Download"
          >
            <Event
              id="f83c96e1"
              event="click"
              method="run"
              params={{
                ordered: [
                  {
                    src: 'utils.downloadFile(SummaryOutput.value, moment().format("YYMMDDHHmm") +  "Summary", null);\n',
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
            icon="line/interface-align-front"
            iconPosition="left"
            styleVariant="outline"
            text="Copy to Clipboard"
          >
            <Event
              id="dab430be"
              event="click"
              method="copyToClipboard"
              params={{ ordered: [{ value: "{{SummaryOutput.value}}" }] }}
              pluginId=""
              type="util"
              waitMs="0"
              waitType="debounce"
            />
          </ButtonGroup2-Button>
          <ButtonGroup2-Button
            id="5dc37"
            styleVariant="solid"
            text="Price List"
          />
        </ButtonGroup2>
        <ToggleButton
          id="collapsibleToggle3"
          horizontalAlign="right"
          iconForFalse="bold/interface-arrows-button-down"
          iconForTrue="bold/interface-arrows-button-up"
          iconPosition="replace"
          styleVariant="outline"
          text="{{ self.value ? 'Hide' : 'Show' }}"
          value="{{ collapsibleContainer3.showBody }}"
        >
          <Event
            id="505f8b27"
            event="change"
            method="setShowBody"
            params={{ ordered: [{ showBody: "{{ self.value }}" }] }}
            pluginId="collapsibleContainer3"
            type="widget"
            waitMs="0"
            waitType="debounce"
          />
        </ToggleButton>
      </Header>
      <View id="38431" viewKey="View 1">
        <TextArea
          id="SummaryOutput"
          autoResize={true}
          disabled="true"
          label=""
          labelPosition="top"
          maxLines="30"
          minLines="2"
          style={{ ordered: [] }}
        >
          <Event
            id="aa1dc69e"
            event="change"
            method="run"
            params={{ ordered: [{ src: "" }] }}
            pluginId=""
            type="script"
            waitMs="0"
            waitType="debounce"
          />
        </TextArea>
      </View>
    </Container>
  </Frame>
</App>
