<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="application-updating.aspx.cs" Inherits="BIIS_PORTAL.bi_bsi.Admin.NewFolder1.application_updating" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="container"
    <div class="col xl11 offset-xl1 s12 m12">
        <div class="col s12 m12 xl11">
            <h3 style="color: black; text-align: center; font-size: 36px">RA 9225 APPLICATION</h3>
            <h5 style="color: black; text-align: center; color: #194569">UPDATE APPLICATION INFORMATION</h5>
            <dx:ASPxGridView ID="MainGrid" ClientInstanceName="MainGrid" DataSourceID="sqlgridmain" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" Font-Names="Varela Round!important">
                <%--<ClientSideEvents CustomButtonClick="onDetailsClick" ToolbarItemClick="onComplianceClick" />--%>
                <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Transaction....." />
                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" AllowEllipsisInText="false" />
                <Settings ColumnMinWidth="90" />
                <SettingsCommandButton>
                    <CancelButton Text=" Cancel">
                        <Styles>
                            <Style CssClass="fa fa-times orange-text pull-right"></Style>
                        </Styles>
                    </CancelButton>
                    <UpdateButton Text=" Save">
                        <Styles>
                            <Style CssClass="fa fa-save pull-right"></Style>
                        </Styles>
                    </UpdateButton>
                </SettingsCommandButton>

                <SettingsPopup>
                    <HeaderFilter Height="350" Width="250" />
                </SettingsPopup>

                <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />
                <Columns>
                    <dx:GridViewDataTextColumn FieldName="ID" Caption="APPLICATION ID" ReadOnly="True" VisibleIndex="0" Visible="false">
                        <CellStyle HorizontalAlign="Center"></CellStyle>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="TRANSACTION_CODE" Caption="APPLICATION ID" ReadOnly="True" VisibleIndex="0">
                        <CellStyle HorizontalAlign="Center"></CellStyle>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="REFERENCE_NO" Caption="REFERENCE ID" VisibleIndex="1">
                        <CellStyle HorizontalAlign="Center"></CellStyle>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME" VisibleIndex="2">
                        <CellStyle HorizontalAlign="Center"></CellStyle>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="APPLIC_TYPE" Caption="APPLICATION TYPE" VisibleIndex="3">
                        <CellStyle HorizontalAlign="Center"></CellStyle>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="STATUS_DESC" Caption="APPLICATION STATUS" VisibleIndex="4">
                        <CellStyle HorizontalAlign="Center"></CellStyle>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="5">
                        <HeaderStyle HorizontalAlign="Center" />
                        <CustomButtons>
                            <dx:GridViewCommandColumnCustomButton ID="DETAILS" Text="DETAILS" Visibility="AllDataRows">
                                <Styles Style-ForeColor="#35B86B" Style-HoverStyle-Font-Underline="true"></Styles>
                            </dx:GridViewCommandColumnCustomButton>
                        </CustomButtons>
                    </dx:GridViewCommandColumn>
                </Columns>
                <Styles>
                    <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="None" Border-BorderColor="#7986CD" Border-BorderWidth="0" BackColor="#7986CD" ForeColor="White"></Header>
                    <Cell Border-BorderStyle="Solid" BorderBottom-BorderStyle="Solid"></Cell>
                    <FocusedRow BackColor="#fafbfc" ForeColor="Black"></FocusedRow>
                </Styles>
                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                </SettingsPager>
               <%-- <Toolbars>
                    <dx:GridViewToolbar Visible="true">
                        <Items>
                            <dx:GridViewToolbarItem>
                                <Template>
                                    <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                    </dx:ASPxButtonEdit>
                                </Template>
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                            <dx:GridViewToolbarItem BeginGroup="true" Name="COMPLIANCE" Text="FOR COMPLIANCE" DisplayMode="ImageWithText">
                                <Image IconID="richedit_documentproperties_svg_16x16"></Image>
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem BeginGroup="true" Name="CANCELATION" Text="FOR CANCELLATION" DisplayMode="ImageWithText">
                                <Image IconID="richedit_documentproperties_svg_16x16"></Image>
                            </dx:GridViewToolbarItem>
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>--%>
            </dx:ASPxGridView>
        </div>
    </div>

    <asp:SqlDataSource ID="sqlgridmain" runat="server" ConnectionString='<%$ ConnectionStrings:BI_BSI_DB %>' ProviderName='<%$ ConnectionStrings:BI_BSI_DB.ProviderName %>'
         SelectCommand="SELECT A.ID, A.TRANSACTION_CODE, A.REFERENCE_NO, B.FIRST_NAME || ' ' || B.MIDDLE_NAME || ' ' ||  B.LAST_NAME AS FULLNAME, 'PETITION FOR REACQUISITION/RETENTION OF PHILIPPINE CITIZENSHIP (PRINCIPAL)' AS APPLIC_TYPE, C.STATUS_DESC FROM APPLICATIONS A INNER JOIN PRINCIPALS B ON A.ID = B.APPLICATION_ID INNER JOIN APPLICATION_STATUS C ON A.APP_STATUS_ID = C.ID WHERE A.APP_STATUS_ID IN ('6', '7', '8', '9')"></asp:SqlDataSource>
</asp:Content>
