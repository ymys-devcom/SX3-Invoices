<ModalFrame
  id="modalFrameImportSummary"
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
    <Text id="modalTitle5" value="### Summary" verticalAlign="center" />
    <Button
      id="modalCloseButton5"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ map: { border: "transparent" } }}
      styleVariant="outline"
    >
      <Event
        id="f6aa3e29"
        event="click"
        method="setHidden"
        params={{ map: { hidden: true } }}
        pluginId="modalFrameImportSummary"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <Body>
    <TextArea
      id="textAreaInvoiceSummary"
      autoResize={true}
      hideLabel={true}
      labelPosition="top"
      minLines={2}
      placeholder="Enter value"
      readOnly="true"
      value="{{ table2.selectedRow?.Messages }}"
    />
  </Body>
  <Footer>
    <ButtonGroup2 id="buttonGroup14" hidden="" overflowPosition={2}>
      <ButtonGroup2-Button
        id="ad4dc"
        disabled={'{{ textAreaInvoiceSummary.value == "" }}'}
        icon="bold/interface-download-button-2"
        iconPosition="left"
        styleVariant="outline"
        text="Download"
      >
        <Event
          id="7d3767fe"
          event="click"
          method="run"
          params={{
            ordered: [
              {
                src: 'utils.downloadFile(textAreaInvoiceSummary.value, moment().format("YYMMDDHHmm") +  "_Summary_" + table2.selectedRow.importNumber, null);\n',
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
        disabled={'{{ textAreaInvoiceSummary.value == "" }}'}
        icon="line/interface-align-front"
        iconPosition="left"
        styleVariant="outline"
        text="Copy to Clipboard"
      >
        <Event
          id="85a1d94b"
          event="click"
          method="copyToClipboard"
          params={{ ordered: [{ value: "{{textAreaInvoiceSummary.value}}" }] }}
          pluginId=""
          type="util"
          waitMs="0"
          waitType="debounce"
        />
      </ButtonGroup2-Button>
    </ButtonGroup2>
  </Footer>
</ModalFrame>
