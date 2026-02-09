<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="ccis_signature.aspx.cs" Inherits="BIIS_PORTAL.ccis.ccis_signature" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <div class="row container">

        <div class="col s12 ">
            <h2>For Signature</h2>
            <div class="row ">
                <div class="col l3 m4 s6">
                    <dx:ASPxTextBox runat="server" ID="applc_txt" AutoPostBack="false" ClientInstanceName="applc_txt" Font-Bold="true" NullText="APPLIC NO....." Font-Size="Large" NullTextStyle-Font-Italic="true" Width="100%">
                    </dx:ASPxTextBox>
                </div>
                <div class="col l3 m4 s6">
                    <dx:ASPxButton runat="server" ID="cmdSearch" ClientInstanceName="cmdSearch" Height="60px" Text="SEARCH" Width="30%" AutoPostBack="false">
                        <ClientSideEvents Click=" function (s,e) { cb_getapplic.PerformCallback();}" />
                    </dx:ASPxButton>
                </div>
            </div>
            <dx:ASPxCallbackPanel runat="server" ID="cb_getapplic" ClientInstanceName="cb_getapplic" OnCallback="cb_getapplic_Callback">
                <PanelCollection>
                    <dx:PanelContent>
                        <dx:ASPxPageControl ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" TabPosition="Left">
                            <TabPages>
                                <dx:TabPage Text="APPLIC SEARCH">
                                    <ContentCollection>
                                        <dx:ContentControl>

                                            <dx:ASPxGridView runat="server" ID="grid_sign_approval" Width="100%" DataSourceID="SQL_inbox" OnRowUpdating="grid_sign_approval_RowUpdating" ClientInstanceName="grid_sign_approval" KeyFieldName="APPLIC_ID" OnRowInserting="grid_sign_approval_RowInserting">
                                                <ClientSideEvents CustomButtonClick="" />
                                                <Images>
                                                    <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                                </Images>
                                                <Settings GridLines="Horizontal" />
                                                <EditFormLayoutProperties>
                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                    <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                </EditFormLayoutProperties>
                                                <SettingsLoadingPanel ImagePosition="Top" />
                                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" EnableRowHotTrack="true" AllowFocusedRow="true" AllowSelectByRowClick="true" />
                                                <Settings ColumnMinWidth="90" />
                                                <SettingsEditing Mode="Batch">
                                                    <BatchEditSettings EditMode="Cell" StartEditAction="Click" />
                                                </SettingsEditing>
                                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="15">
                                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                </SettingsPager>
                                                <Styles>
                                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                </Styles>
                                                <Toolbars>
                                                </Toolbars>
                                                <Columns>
                                                    <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC ID" VisibleIndex="1" ReadOnly="True"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME" VisibleIndex="2" ReadOnly="True"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="ORNO" Caption="ORNO" SortOrder="Descending" VisibleIndex="3" ReadOnly="True"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="OR_DATE" Caption="OR DATE" VisibleIndex="4" ReadOnly="True"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="APPLIC_CODE" Caption="APPLICATION CODE" VisibleIndex="5" ReadOnly="True" Width="10%"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="CCS_STATUS_INBOX" VisibleIndex="6" ReadOnly="True" Visible="false" Width="10%"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataComboBoxColumn FieldName="STATUS" Caption="Status" VisibleIndex="7">
                                                        <PropertiesComboBox>
                                                            <Items>
                                                                <dx:ListEditItem Text="SIGNED" Value="SIGNED" />
                                                                <dx:ListEditItem Text="PENDING" Value="PENDING" Selected="true" />
                                                            </Items>
                                                        </PropertiesComboBox>
                                                    </dx:GridViewDataComboBoxColumn>
                                                </Columns>
                                            </dx:ASPxGridView>

                                        </dx:ContentControl>
                                    </ContentCollection>
                                </dx:TabPage>
                                <dx:TabPage Text="SIGNED APPLICATION">
                                    <ContentCollection>
                                        <dx:ContentControl>
                                               <dx:ASPxGridView runat="server" ID="grid_signed" Width="100%" DataSourceID="sql_signed_application"  ClientInstanceName="grid_signed" KeyFieldName="APPLIC_ID">
                                                <Images>
                                                    <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                                </Images>
                                                <Settings GridLines="Horizontal" />
                                                <EditFormLayoutProperties>
                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                    <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                </EditFormLayoutProperties>
                                                <SettingsLoadingPanel ImagePosition="Top" />
                                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" EnableRowHotTrack="true" AllowFocusedRow="true" AllowSelectByRowClick="true" />
                                                <Settings ColumnMinWidth="90" />
                                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="15">
                                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                </SettingsPager>
                                                <Styles>
                                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                </Styles>
                                                <Toolbars>
                                                </Toolbars>
                                                <Columns>
                                                    <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC ID" VisibleIndex="1" ReadOnly="True"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME" VisibleIndex="2" ReadOnly="True"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="ORNO" Caption="ORNO" SortOrder="Descending" VisibleIndex="3" ReadOnly="True"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="OR_DATE" Caption="OR DATE" VisibleIndex="4" ReadOnly="True"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="APPLIC_CODE" Caption="APPLICATION CODE" VisibleIndex="5" ReadOnly="True" Width="10%"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="CCS_STATUS_INBOX" VisibleIndex="6" ReadOnly="True" Visible="false" Width="10%"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="STATUS" VisibleIndex="7" ReadOnly="True" Visible="TRUE" Width="10%"></dx:GridViewDataTextColumn>
                                                </Columns>
                                            </dx:ASPxGridView>
                                        </dx:ContentControl>
                                    </ContentCollection>
                                </dx:TabPage>
                            </TabPages>
                        </dx:ASPxPageControl>
                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxCallbackPanel>
        </div>
    </div>
    <asp:SqlDataSource ID="SQL_inbox" runat="server" ConnectionString='<%$ ConnectionStrings:BIVAIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT APPLIC_MSTR.APPLIC_ID AS APPLIC_ID, PROFILE_MSTR.LASTNAME | | ', ' | | PROFILE_MSTR.FIRSTNAME | | ' ' | |   PROFILE_MSTR.MIDDLENAME AS FULLNAME, ORMISC.MORNO AS ORNO, ORMISC.MORDATE AS OR_DATE, APPLIC_MSTR.APPLIC_CODE, CCS_CERT_REQ.CCS_STATUS_INBOX, CCS_CERT_REQ.STATUS FROM BIVIMSDBA.APPLIC_MSTR FULL OUTER JOIN BIVIMSDBA.ORMISC  ON APPLIC_MSTR.APPLIC_ID = ORMISC.APPLIC_ID  FULL OUTER JOIN BIVIMSDBA.PROFILE_MSTR  ON APPLIC_MSTR.PROFILE_ID = PROFILE_MSTR.PROFILE_ID  FULL OUTER JOIN BIVIMSDBA.CCS_CERT_REQ  ON APPLIC_MSTR.APPLIC_ID = CCS_CERT_REQ.APPLIC_ID WHERE APPLIC_MSTR.APPLIC_ID = :APPLIC_ID" UpdateCommand="UPDATE CCS_CERT_REQ SET STATUS = :STATUS, UP_USER_ID = :UP_USER_ID WHERE APPLIC_ID = :APPLIC_ID">
        <UpdateParameters>
            <asp:Parameter Name="APPLIC_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="STATUS" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_USER_ID" Type="String"></asp:Parameter>
        </UpdateParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="applc_txt" PropertyName="Value" Name="APPLIC_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
    </asp:SqlDataSource>
     <asp:SqlDataSource ID="sql_signed_application" runat="server" ConnectionString='<%$ ConnectionStrings:BIVAIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT APPLIC_MSTR.APPLIC_ID AS APPLIC_ID, PROFILE_MSTR.LASTNAME | | ', ' | | PROFILE_MSTR.FIRSTNAME | | ' ' | |   PROFILE_MSTR.MIDDLENAME AS FULLNAME, ORMISC.MORNO AS ORNO, ORMISC.MORDATE AS OR_DATE, APPLIC_MSTR.APPLIC_CODE, CCS_CERT_REQ.CCS_STATUS_INBOX, CCS_CERT_REQ.STATUS FROM BIVIMSDBA.APPLIC_MSTR FULL OUTER JOIN BIVIMSDBA.ORMISC  ON APPLIC_MSTR.APPLIC_ID = ORMISC.APPLIC_ID  FULL OUTER JOIN BIVIMSDBA.PROFILE_MSTR  ON APPLIC_MSTR.PROFILE_ID = PROFILE_MSTR.PROFILE_ID  FULL OUTER JOIN BIVIMSDBA.CCS_CERT_REQ  ON APPLIC_MSTR.APPLIC_ID = CCS_CERT_REQ.APPLIC_ID WHERE APPLIC_MSTR.STATUS_CODE = '051' AND CCS_CERT_REQ.STATUS = 'SIGNED'" >
    </asp:SqlDataSource>
</asp:Content>
