<ModalFrame
  id="modalFrameShipment"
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
    <Text
      id="modalTitle3"
      value="### Verify Shipment Info"
      verticalAlign="center"
    />
    <Button
      id="modalCloseButton3"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ ordered: [{ border: "transparent" }] }}
      styleVariant="outline"
    >
      <Event
        id="a44ce5cf"
        event="click"
        method="setHidden"
        params={{ ordered: [{ hidden: true }] }}
        pluginId="modalFrameShipment"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="90567874"
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: "InvoiceID.clearValue();\nSellerInvoiceAmount.clearValue();",
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <Body>
    <Include src="./container7.rsx" />
  </Body>
  <Footer>
    <Include src="./group2.rsx" />
  </Footer>
  <Event
    id="9ae55af4"
    enabled=""
    event="show"
    method="trigger"
    params={{
      map: {
        options: {
          object: { onSuccess: null, onFailure: null, additionalScope: null },
        },
      },
    }}
    pluginId="SX3Import"
    type="datasource"
    waitMs="0"
    waitType="debounce"
  />
  <Event
    id="a1188b5d"
    event="hide"
    method="run"
    params={{
      map: {
        src: "InvoiceID.clearValue();\nSellerInvoiceAmount.clearValue();\nshippingTotal.clearValue();",
      },
    }}
    pluginId=""
    type="script"
    waitMs="0"
    waitType="debounce"
  />
</ModalFrame>
