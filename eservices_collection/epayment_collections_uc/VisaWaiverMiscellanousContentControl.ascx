<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="VisaWaiverMiscellanousContentControl.ascx.cs" Inherits="BIIS_PORTAL.eservices_collection.epayment_collections_uc.VisaWaiverMiscellanousContentControl" %>
<dx:ASPxGridView runat="server" ID="gvVisaWaiverMiscCollections" ClientInstanceName="gvVisaWaiverMiscCollections" Width="100%" KeyFieldName="REF_NO" OnCustomUnboundColumnData="gvVisaWaiverMiscCollections_OnCustomUnboundColumnDatamnData">
    <Styles>
        <AlternatingRow Enabled="True" />
        <Header Font-Bold="true" HorizontalAlign="Center" VerticalAlign="Middle"></Header>
        <Cell HorizontalAlign="Center" VerticalAlign="Middle"></Cell>
        <LoadingPanel BackColor="Transparent" CssClass="z-depth-0" Border-BorderWidth="0" />
    </Styles>
    <SettingsBehavior AllowFocusedRow="True" />
    <Settings AutoFilterCondition="Contains" ShowHeaderFilterButton="True" ShowFooter="True" ShowFilterBar="Visible" ShowHeaderFilterBlankItems="True" />
    <SettingsBehavior AllowFocusedRow="True" AllowSelectByRowClick="True" />
    <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
    </SettingsPager>
    <SettingsAdaptivity AdaptivityMode="HideDataCells" AllowOnlyOneAdaptiveDetailExpanded="True" />
    <SettingsPopup>
        <HeaderFilter Height="200">
            <SettingsAdaptivity Mode="OnWindowInnerWidth" SwitchAtWindowInnerWidth="768" MinHeight="300" />
        </HeaderFilter>
    </SettingsPopup>
    <StylesToolbar>
        <Style BackColor="#fcfcfc"></Style>
    </StylesToolbar>
    <Toolbars>
        <dx:GridViewToolbar>
            <Items>
                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="True">
                    <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Height="50px" />
                </dx:GridViewToolbarItem>
            </Items>
        </dx:GridViewToolbar>
    </Toolbars>
    <Columns>
        <dx:GridViewCommandColumn ShowSelectCheckbox="True" SelectAllCheckboxMode="AllPages" />
        <dx:GridViewBandColumn Caption="Electronic Acknowledgement Receipt">
            <Columns>
                <dx:GridViewDataDateColumn FieldName="CREATED" Caption="Date" SortIndex="0" SortOrder="Descending" Settings-AllowHeaderFilter="False">
                    <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy hh:mm tt" />
                </dx:GridViewDataDateColumn>
                <dx:GridViewDataTextColumn FieldName="OR_ID" Caption="OR" />
                <dx:GridViewDataTextColumn FieldName="REF_NO" Caption="Reference No" />
                <dx:GridViewDataTextColumn FieldName="EPAYMENT_RECEIPTNO" Caption="Payment Ref">
                    <PropertiesTextEdit NullText="N/A" NullDisplayText="N/A" />
                </dx:GridViewDataTextColumn>
            </Columns>
        </dx:GridViewBandColumn>
        <dx:GridViewDataTextColumn Caption="Responsibility Center Code" FieldName="RESPONSIBILITY_CENTER_CODE">
            <PropertiesTextEdit NullText="N/A" NullDisplayText="N/A" />
        </dx:GridViewDataTextColumn>
        <dx:GridViewDataTextColumn Caption="Payor" FieldName="PAYOR_NAME" UnboundType="String" />
        <dx:GridViewDataTextColumn FieldName="FIRSTNAME" Visible="False" />
        <dx:GridViewDataTextColumn FieldName="MIDDLENAME" Visible="False" />
        <dx:GridViewDataTextColumn FieldName="LASTNAME" Visible="False" />
        <dx:GridViewDataTextColumn Caption="PREXC/PAP" FieldName="PREXC_PAP">
            <PropertiesTextEdit NullText="N/A" NullDisplayText="N/A" />
        </dx:GridViewDataTextColumn>
        <dx:GridViewBandColumn Caption="Fees">
            <Columns>
                <dx:GridViewDataSpinEditColumn Caption="621" FieldName="P_20001" ToolTip="VISA WAIVER APPLICATION FEE">
                    <PropertiesSpinEdit DisplayFormatString="{0:N}" />
                </dx:GridViewDataSpinEditColumn>
                <dx:GridViewDataSpinEditColumn Caption="628" FieldName="P_20002" ToolTip="VISA WAIVER">
                    <PropertiesSpinEdit DisplayFormatString="{0:N}" />
                </dx:GridViewDataSpinEditColumn>
                <dx:GridViewDataSpinEditColumn Caption="613" FieldName="P_0019" ToolTip="CERTIFICATE FEE">
                    <PropertiesSpinEdit DisplayFormatString="{0:N}" />
                </dx:GridViewDataSpinEditColumn>
                <dx:GridViewDataSpinEditColumn Caption="131" FieldName="P_0010" ToolTip="LEGAL RESEARCH FEE">
                    <PropertiesSpinEdit DisplayFormatString="{0:N}" />
                </dx:GridViewDataSpinEditColumn>
                <dx:GridViewDataSpinEditColumn Caption="629" FieldName="P_20015" ToolTip="VISA WAIVER FINE">
                    <PropertiesSpinEdit DisplayFormatString="{0:N}" />
                </dx:GridViewDataSpinEditColumn>
                <dx:GridViewDataSpinEditColumn Caption="628" FieldName="P_20017" ToolTip="MOTION FOR RECONSIDERATON">
                    <PropertiesSpinEdit DisplayFormatString="{0:N}" />
                </dx:GridViewDataSpinEditColumn>
            </Columns>
        </dx:GridViewBandColumn>
        <dx:GridViewDataSpinEditColumn FieldName="SUBTOTAL_MISC" Caption="Total Per AR" ToolTip="Total Miscellaneous">
            <PropertiesSpinEdit DisplayFormatString="{0:N}" />
        </dx:GridViewDataSpinEditColumn>
        <dx:GridViewDataComboBoxColumn FieldName="PAYMENT_CHANNEL" Caption="Payment Channel">
            <PropertiesComboBox DataSourceID="dsVisaWaiverMiscPaymentChannel" ValueField="NAME" TextField="NAME" ValueType="System.String" />
        </dx:GridViewDataComboBoxColumn>
    </Columns>
    <TotalSummary>
        <dx:ASPxSummaryItem FieldName="SUBTOTAL_MISC" SummaryType="Sum" ValueDisplayFormat="{0:N}"></dx:ASPxSummaryItem>
    </TotalSummary>
</dx:ASPxGridView>

<asp:SqlDataSource runat="server" ID="dsVisaWaiverMiscPaymentChannel" ConnectionString='<%$ ConnectionStrings:BI_OAS %>' ProviderName='<%$ ConnectionStrings:BI_OAS.ProviderName %>' SelectCommand="SELECT * FROM PAYMENT_CHANNEL WHERE DELETED_AT IS NULL" />
