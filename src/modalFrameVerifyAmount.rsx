<ModalFrame
  id="modalFrameVerifyAmount"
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
    <Text id="modalTitle4" value="### Verify Amount" verticalAlign="center" />
    <Button
      id="modalCloseButton4"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ ordered: [{ border: "transparent" }] }}
      styleVariant="outline"
    >
      <Event
        id="3d306726"
        event="click"
        method="setHidden"
        params={{ ordered: [{ hidden: true }] }}
        pluginId="modalFrameVerifyAmount"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <Body>
    <TextArea
      id="textArea4"
      autoResize={true}
      disabled="true"
      label="Amount"
      minLines="1"
      placeholder="Enter value"
      value="{{ AmountTax.value }}"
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
    </TextArea>
    <TextArea
      id="textArea5"
      autoResize={true}
      label="Seller Invoice Amount"
      minLines="1"
      placeholder="Enter value"
      value={'{{ "$" + SellerInvoiceAmount.value }}'}
    />
    <TextArea
      id="textArea6"
      autoResize={true}
      hideLabel={true}
      labelPosition="top"
      minLines="1"
      readOnly="true"
      style={{ ordered: [{ border: "rgba(0, 0, 0, 0)" }] }}
      value={
        '{{textArea4.value == textArea5.value ? "                                         ✔️ Amounts Match" : "                                    ❌ Amounts Do Not Match" }}'
      }
    />
  </Body>
  <Footer>
    <ButtonGroup2 id="buttonGroup12" overflowPosition={2}>
      <ButtonGroup2-Button id="1d823" styleVariant="outline" text="Cancel">
        <Event
          id="ece0bb95"
          event="click"
          method="hide"
          params={{ ordered: [] }}
          pluginId="modalFrameVerifyAmount"
          type="widget"
          waitMs="0"
          waitType="debounce"
        />
      </ButtonGroup2-Button>
      <ButtonGroup2-Button
        id="a7b7d"
        icon="bold/mail-send-forward-email"
        iconPosition="left"
        styleVariant="solid"
        text="Send To Sage"
      >
        <Event
          id="3c070229"
          event="click"
          method="run"
          params={{ ordered: [{ src: "send_to_sage.trigger();" }] }}
          pluginId=""
          type="script"
          waitMs="0"
          waitType="debounce"
        />
        <Event
          id="98567cfe"
          event="click"
          method="run"
          params={{
            ordered: [
              {
                src: 'await AddOrUpdateInvoice2P.trigger({\n  additionalScope: {\n    in_OrderID: 1,\n    in_SellerID: BPDropdown.value,\n    in_SellerInvoiceID: InvoiceID.value,\n    in_SageX3InvoiceID: 1,\n    in_SageX3InvoiceAmount: textArea5.value.replace(/[^0-9.]/g, "")\n  }\n});',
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
  </Footer>
</ModalFrame>
