<ModalFrame
  id="modalBulkPreview"
  footerPadding="8px 12px"
  headerPadding="8px 12px"
  hidden={true}
  hideOnEscape={true}
  isHiddenOnMobile={true}
  overlayInteraction={true}
  padding="8px 12px"
  showFooter={true}
  showHeader={true}
  showOverlay={true}
  size="medium"
>
  <Header>
    <Text id="modalTitle1" value="### Bulk Import" verticalAlign="center" />
    <Button
      id="modalCloseButton1"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ ordered: [{ border: "transparent" }] }}
      styleVariant="outline"
    >
      <Event
        id="eb99f5f6"
        event="click"
        method="setHidden"
        params={{ ordered: [{ hidden: true }] }}
        pluginId="modalBulkPreview"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <Body>
    <TextArea
      id="textAreaBulkImport"
      autoResize={true}
      label=""
      labelPosition="top"
      maxLines="30"
      minLines={2}
      readOnly="true"
      style={{ map: { background: "canvas" } }}
      value="{{ bulkImportPayload.value }}"
    />
    <Text
      id="text2"
      hidden="{{ !bulkImportDuplicates.value || bulkImportDuplicates.value.length == 0 }}"
      style={{ map: { color: "danger" } }}
      value="**Some Orders in the file are already imported and skipped from the payload:**"
      verticalAlign="center"
    />
    <TextArea
      id="textAreaBulkDuplicates"
      autoResize={true}
      hidden="{{ !bulkImportDuplicates.value || bulkImportDuplicates.value.length == 0 }}"
      label=""
      labelPosition="top"
      margin="0"
      maxLines="10"
      minLines={2}
      readOnly="true"
      style={{ border: "surfacePrimary", text: "primary" }}
      value={'{{ bulkImportDuplicates.value.join(", ") }}'}
    />
  </Body>
  <Footer>
    <ButtonGroup2 id="buttonGroup10" hidden="" overflowPosition={4}>
      <ButtonGroup2-Button
        id="e0a9d"
        disabled={'{{ isLoading.value || textAreaBulkImport.value == ""}}'}
        icon={
          '{{ isLoading.value ? "/icon:bold/interface-page-controller-loading-half" : "" }}'
        }
        iconPosition="left"
        styleVariant="solid"
        text="Send to SAGE"
      >
        <Event
          id="e83d1b6e"
          event="click"
          method="run"
          params={{
            map: {
              src: "isLoading.setValue(true);\nisBulkUpload.setValue(true);\n\nawait send_to_sage.trigger({\n  additionalScope: {\n    payload: textAreaBulkImport.value.replace(/\\r\\n$|\\n$/, '').replace(/\\r\\n|\\n/g, '~')+'END~END'\n  }\n});\nawait AddOrUpdateInvoice2P.trigger({\n  additionalScope: {\n    in_OrderID: 1,\n    in_SellerID: BPDropdown.value,\n    in_SellerInvoiceID: InvoiceID.value,\n    in_SageX3InvoiceID: 1,\n    in_SageX3InvoiceAmount: textArea5.value.replace(/[^0-9.]/g, \"\")\n  }\n});\n\nisLoading.setValue(false);\nisBulkUpload.setValue(false);\n",
            },
          }}
          pluginId=""
          type="script"
          waitMs="0"
          waitType="debounce"
        />
      </ButtonGroup2-Button>
      <ButtonGroup2-Button
        id="ad4dc"
        disabled={'{{ textAreaBulkImport.value == ""}}'}
        icon="bold/interface-download-button-2"
        iconPosition="left"
        styleVariant="outline"
        text="Download"
      >
        <Event
          id="7b813236"
          event="click"
          method="run"
          params={{
            ordered: [
              {
                src: 'utils.downloadFile(textAreaBulkImport.value, moment().format("YYMMDDHHmm") +  "Summary", null);\n',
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
        disabled={'{{ textAreaBulkImport.value == ""}}'}
        icon="line/interface-align-front"
        iconPosition="left"
        styleVariant="outline"
        text="Copy to Clipboard"
      >
        <Event
          id="96829a15"
          event="click"
          method="copyToClipboard"
          params={{ ordered: [{ value: "{{textAreaBulkImport.value}}" }] }}
          pluginId=""
          type="util"
          waitMs="0"
          waitType="debounce"
        />
      </ButtonGroup2-Button>
      <ButtonGroup2-Button id="bb60e" styleVariant="outline" text="Close">
        <Event
          id="5b084f44"
          event="click"
          method="hide"
          params={{}}
          pluginId="modalBulkPreview"
          type="widget"
          waitMs="0"
          waitType="debounce"
        />
      </ButtonGroup2-Button>
    </ButtonGroup2>
  </Footer>
  <Event
    id="c1c493d3"
    event="hide"
    method="trigger"
    params={{}}
    pluginId="init"
    type="datasource"
    waitMs="0"
    waitType="debounce"
  />
</ModalFrame>
