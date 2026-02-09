<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="ecc-manageEmail-form.aspx.cs" Inherits="BIIS_PORTAL.ecc_approval.Approval.ecc_releasing_form" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function onActiveCLick(s, e) {
            if (e.buttonID == 'activate') {
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID', OnActiveValues);
            }
        }
        function OnActiveValues(values) {
            var r = confirm("Press OK to confirm");
            if (r == true) {
                ChangeEmail.PerformCallback(values);
            }
        }

        function OnEndChangeEmail() {
            releasing_grid.Refresh();
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="container">
        <div class="row">
            <div class="col s12">
                <h4 style="color: black; text-align: center">EMIGRATION CLEARANCE CERTIFICATE</h4>
                <h5 style="color: black; text-align: center">MANAGE EMAIL PROVIDER</h5>
                <dx:ASPxCallbackPanel ID="ChangeEmail" ClientInstanceName="ChangeEmail" runat="server" OnCallback="ChangeEmail_Callback">
                    <ClientSideEvents EndCallback="OnEndChangeEmail" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxGridView ID="releasing_grid" ClientInstanceName="releasing_grid" runat="server" AutoGenerateColumns="false" Width="100%" DataSourceID="ECC_EMAILSQL" KeyFieldName="ID" OnRowInserting="releasing_grid_RowInserting" OnHtmlDataCellPrepared="releasing_grid_HtmlDataCellPrepared">
                                <ClientSideEvents CustomButtonClick="onActiveCLick" />
                                <SettingsLoadingPanel ImagePosition="Top" />
                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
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
                                    <dx:GridViewDataTextColumn FieldName="ID" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="EMAIL" VisibleIndex="1" PropertiesTextEdit-ValidationSettings-RequiredField-IsRequired="true">
                                    </dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="PASSWORD" Visible="false" VisibleIndex="2" PropertiesTextEdit-ValidationSettings-RequiredField-IsRequired="true">
                                        <EditFormSettings Visible="True" />
                                    </dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="STATUS" VisibleIndex="4">
                                        <EditFormSettings Visible="False" />
                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                    </dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="EMAIL_SENT" Caption="Mail Sent" VisibleIndex="3">
                                        <EditFormSettings Visible="False" />
                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                    </dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="BY_USER" Visible="false" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="BY_USERID" Visible="false" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataDateColumn FieldName="BY_DATE" Visible="false" VisibleIndex="7"></dx:GridViewDataDateColumn>
                                    <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="5">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <CustomButtons>
                                            <dx:GridViewCommandColumnCustomButton ID="activate" Text="ACTIVATE" Visibility="AllDataRows">
                                            </dx:GridViewCommandColumnCustomButton>
                                        </CustomButtons>
                                    </dx:GridViewCommandColumn>

                                </Columns>
                                <Styles>
                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                </Styles>
                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                </SettingsPager>

                                <Toolbars>
                                    <dx:GridViewToolbar Visible="true">
                                        <Items>

                                            <dx:GridViewToolbarItem>
                                                <Template>
                                                    <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                    </dx:ASPxButtonEdit>
                                                </Template>
                                            </dx:GridViewToolbarItem>
                                            <dx:GridViewToolbarItem Command="New" Text="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                            <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                            <dx:GridViewToolbarItem Command="Delete" BeginGroup="true" DisplayMode="Image" />
                                        </Items>
                                    </dx:GridViewToolbar>
                                </Toolbars>

                            </dx:ASPxGridView>

                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
                <asp:SqlDataSource runat="server" ID="ECC_EMAILSQL"
                    ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>'
                    ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>'
                    InsertCommand='INSERT INTO "ECC_EMAIL_PROVIDER" ("ID", "EMAIL","PASSWORD","STATUS","EMAIL_SENT","BY_USER","BY_USERID","BY_DATE") VALUES (:ID,:EMAIL,:PASSWORD,:STATUS,:EMAIL_SENT,:BY_USER,:BY_USERID,:BY_DATE)'
                    UpdateCommand='UPDATE "ECC_EMAIL_PROVIDER" SET "EMAIL" = :EMAIL, "PASSWORD" = :PASSWORD WHERE "ID" = :ID'
                    DeleteCommand="DELETE FROM ECC_EMAIL_PROVIDER WHERE (ID = :ID)"
                    SelectCommand='SELECT * FROM "ECC_EMAIL_PROVIDER" ORDER BY STATUS DESC'>
                    <DeleteParameters>
                        <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                    </DeleteParameters>
                    <InsertParameters>
                        <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                        <asp:Parameter Name="EMAIL" Type="String"></asp:Parameter>
                        <asp:Parameter Name="PASSWORD" Type="String"></asp:Parameter>
                        <asp:Parameter Name="STATUS" Type="String"></asp:Parameter>
                        <asp:Parameter Name="EMAIL_SENT" Type="String"></asp:Parameter>
                        <asp:Parameter Name="BY_USER" Type="String"></asp:Parameter>
                        <asp:Parameter Name="BY_USERID" Type="String"></asp:Parameter>
                        <asp:Parameter Name="BY_DATE" Type="DateTime"></asp:Parameter>
                    </InsertParameters>
                    <UpdateParameters>
                        <asp:Parameter Name="EMAIL" Type="String"></asp:Parameter>
                        <asp:Parameter Name="PASSWORD" Type="String"></asp:Parameter>
                        <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                    </UpdateParameters>

                </asp:SqlDataSource>
            </div>
        </div>
    </div>
</asp:Content>
