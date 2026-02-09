<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="reprintops.aspx.cs" Inherits="BIIS_PORTAL.annualreport.RePrintOPS" Async="true" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <link href="css/style.css" rel="stylesheet" />
    <script type="text/javascript">
        function onDetailsClick(s, e) {
            if (e.buttonID == 'PRINT') {
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REF_NO;OPS_NO;ICARD_NO;APPTYPE_ID', OnDetailsValues);
            }
        }
        function OnDetailsValues(values) {

            $("#hidApplicID").val(values[0]);
            $("#hidRefNo").val(values[1]);
            $("#hidOPSno").val(values[2]);
            $("#hidICardNo").val(values[3]);
            $("#hidAppTypeID").val(values[4]);

            cbpGetDetails.PerformCallback();
        }

        function cbpGetDetailsEndCB() {

            var result = $("#hidStat").val();
            if (result == "success") {
                let ApplicationID = $("#hidApplicID").val();
                let url_string = "./reports/PrintDocumentOPS.aspx";
                let urlParams = url_string + "?ApplicID=" + ApplicationID;
                document.getElementById("FrameToPrint").src = urlParams;
            }
        }
    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <iframe id="FrameToPrint" name="PrintingFrame" style="position: center; display: none; height:500px ; width: 1000px"></iframe>
    <div class="container1" style="margin:0px 50px;">
        <div class="row">
            <div class="col s12">
                <h5 class="lblPageTitleHead">Annual Report OPS Re-Print</h5>
                <dx:ASPxLabel ID="lblUserLocation" ClientInstanceName="lblUserLocation" runat="server" CssClass="lblUserLoc"></dx:ASPxLabel>
                <dx:ASPxLabel ID="lblLoggedInUser" ClientInstanceName="lblLoggedInUser" runat="server" Style="float:left; width:100%; text-align:center; font-size:12px; font-weight:700; letter-spacing:1px; color:#171717; margin-bottom:10px; letter-spacing:0.5px;"></dx:ASPxLabel>                    

                <dx:ASPxCallbackPanel runat="server" ID="cbpGetDetails" ClientInstanceName="cbpGetDetails" OnCallback="cbpGetDetails_Callback">
                    <ClientSideEvents EndCallback="cbpGetDetailsEndCB" />
                    <PanelCollection>
                        <dx:PanelContent>

                            <asp:HiddenField ID="hidStat" ClientIDMode="Static" runat="server" />
                            <asp:HiddenField ID="hidApplicID" ClientIDMode="Static" runat="server" />
                            <asp:HiddenField ID="hidRefNo" ClientIDMode="Static" runat="server" />
                            <asp:HiddenField ID="hidOPSno" ClientIDMode="Static" runat="server" />
                            <asp:HiddenField ID="hidICardNo" ClientIDMode="Static" runat="server" />
                            <asp:HiddenField ID="hidAppTypeID" ClientIDMode="Static" runat="server" />

                            <dx:ASPxGridView ID="MainGrid" ClientInstanceName="MainGrid" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" OnDataBinding="MainGrid_DataBinding">
                                <ClientSideEvents CustomButtonClick="onDetailsClick" />
                                <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Transaction....." />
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
                                    <dx:GridViewDataTextColumn FieldName="ID" Caption="APPLICATION ID" ReadOnly="True" VisibleIndex="1" Visible="true">
                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                    </dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="REF_NO" Caption="REFERENCE NO" VisibleIndex="2">
                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                    </dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="APPLICANT_NAME" Caption="APPLICANT NAME" ReadOnly="True" VisibleIndex="3">
                                        <CellStyle HorizontalAlign="Left"></CellStyle>
                                    </dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="ICARD_NO" Caption="ICARD NO" VisibleIndex="4">
                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                    </dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="OPS_NO" Caption="OPS NO" VisibleIndex="5">
                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                    </dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="OPS_BY_USERNAME" Caption="OPS BY" VisibleIndex="6">
                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                    </dx:GridViewDataTextColumn>
                                    <dx:GridViewDataDateColumn FieldName="OPS_DATE" PropertiesDateEdit-DisplayFormatString="MMMM dd, yyyy" SortOrder="Descending" Caption="OPS DATE" VisibleIndex="6">
                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                    </dx:GridViewDataDateColumn>
                                    <dx:GridViewDataTextColumn FieldName="APPTYPE_ID" Caption="APPTYPE_ID" VisibleIndex="7" Visible="false"></dx:GridViewDataTextColumn>
                                            
                                    <dx:GridViewCommandColumn Caption="ACTION" VisibleIndex="7">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <CustomButtons>
                                            <dx:GridViewCommandColumnCustomButton ID="PRINT" Text="RE-PRINT" Visibility="AllDataRows">
                                                <Styles Style-ForeColor="#333333"></Styles>
                                            </dx:GridViewCommandColumnCustomButton>
                                        </CustomButtons>
                                    </dx:GridViewCommandColumn>
                                </Columns>
                                <Styles>
                                    <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>  
                                    <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                                    <FocusedRow BackColor="#F5F5F5" ForeColor="Black"></FocusedRow>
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
                                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                        </Items>
                                    </dx:GridViewToolbar>
                                </Toolbars>
                            </dx:ASPxGridView>

                            <div class="row" style="padding:0px 15px;">
                                <dx:ASPxLabel ID="lblMsg" ClientInstanceName="lblMsg" runat="server" Text="" style="text-transform:none; float:right; font-size:16px; margin:2px 5px !important; width:auto; text-align:left; font-weight:bold; letter-spacing:0.5px; color:#26580F;"></dx:ASPxLabel>
                            </div>

                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>

                



            </div>
        </div>
    </div>

</asp:Content>
