<ModalFrame
  id="modalFrame2"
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
    <Text id="modalTitle2" value="### SX3 Import" verticalAlign="center" />
    <Button
      id="modalCloseButton2"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ ordered: [{ border: "transparent" }] }}
      styleVariant="outline"
    >
      <Event
        id="5b8ac685"
        event="click"
        method="setHidden"
        params={{ ordered: [{ hidden: true }] }}
        pluginId="modalFrame2"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <Body>
    <TextArea
      id="textArea3"
      autoResize={true}
      label=""
      labelPosition="top"
      maxLines="30"
      minLines={2}
      placeholder="Enter value"
    />
  </Body>
  <Footer>
    <ButtonGroup2 id="buttonGroup11" hidden="" overflowPosition={3}>
      <ButtonGroup2-Button
        id="ad4dc"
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
                src: 'utils.downloadFile(textArea3.value, moment().format("YYMMDDHHmm") +  "SAGE_InvoiceImport", null);\n',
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
          id="85a1d94b"
          event="click"
          method="copyToClipboard"
          params={{ ordered: [{ value: "{{textArea3.value}}" }] }}
          pluginId=""
          type="util"
          waitMs="0"
          waitType="debounce"
        />
      </ButtonGroup2-Button>
      <ButtonGroup2-Button
        id="9c37a"
        icon="bold/mail-send-forward-email"
        iconPosition="left"
        styleVariant="solid"
        text="Send to Sage"
      />
    </ButtonGroup2>
  </Footer>
</ModalFrame>
