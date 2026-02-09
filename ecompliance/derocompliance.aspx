<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="derocompliance.aspx.cs" Inherits="BIIS_PORTAL.ecompliance.derocompliance" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <link href="css/style.css" rel="stylesheet" />
    <script type="text/javascript">

        function onBackClick() {
            var indexTab = (MainPageControl.GetActiveTab()).index;
            MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab - 1));
            location.reload();
        }

        function onDetailsClick(s, e) {
            if (e.buttonID == 'DETAILS') {
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REFERENCE_NO;PASSPORT_NO;APPLICANT;DOB;CITIZENSHIP', OnDetailsValues);
            }
        }
        function OnDetailsValues(values) {

            $("#hidSelEComplianceId").val(values[0]);
            $("#hidSelRefNo").val(values[1]);
            $("#hidSelPassportNo").val(values[2]);
            $("#hidSelFullname").val(values[3]);

            $("#hidSelCitz").val(values[5]);

            var tmpDOB = values[4];
            var myNewDOBDate = new Date(tmpDOB);
            //alert(myNewDOBDate.toLocaleDateString('en-GB'));
            $("#hidSelDOB").val(myNewDOBDate.toLocaleDateString('en-GB'));

            cbpGetDetails.PerformCallback("1");
        }

        function cbpGetDetailsEndCB() {

            var panelActionStatus = $('#cbPanelAction').val();
            if (panelActionStatus === '200') {
                var indexTab = (MainPageControl.GetActiveTab()).index;
                MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab + 1));
            }
            else if (panelActionStatus === '400') {
                lblPopupMessageHead.SetText("Oops, something went wrong.");
                lblPopupMessage.SetText("Error [D]. Call Administrator");
                popupMessage.Show();
            }


        }

        function NTSPEndCB() {
            //alert("11");
            cbpGetDetails.PerformCallback("2");
            //alert("11");
        }

        function startSearchNTSP() {
            cbpNTSPDetails.PerformCallback("1");
        }

        function onSaving_Confirm() {
            popupConfirmSaving.Show();
        }

        function saveActionDetails() {
            $("#hidComplianceAction").val("saveComplianceDetails");
            cbpActions.PerformCallback();
        }

        function ComplianceAction_EndCallback() {
            var result = $("#hidComplianceActionEndCalllback").val();
            //alert(result);
            if (result == "success") {
                //lblMsg.GetMainElement().style.color = 'Green';
                popupConfirmSaving.Hide();
                lblPopupMessageHead.SetText("Action Successfully Saved");
                lblPopupMessage.SetText("APPROVED");
                popupMessage.Show();

                btnNextApplication.SetText("NEXT TRANSACTION");
            }
            else if (result == "success_rejected") {
                popupConfirmSaving.Hide();
                lblPopupMessageHead.SetText("Action Successfully Saved");
                lblPopupMessage.SetText("REJECTED");
                popupMessage.Show();

                btnNextApplication.SetText("NEXT TRANSACTION");
            }
            else if (result == "failed") {
                popupConfirmSaving.Hide();
                lblPopupMessageHead.SetText("Error on Saving");
                lblPopupMessage.SetText("Error [S]. Call Administrator");
                popupMessage.Show();
                
            }
            else if (result == "no_ntsp_hit") {
                popupConfirmSaving.Hide();
                lblPopupMessageHead.SetText("NO CONTROL NUMBER MATCHED");
                lblPopupMessage.SetText("No Control Number matched for Derogatory Records and NTSP Details");
                popupMessage.Show();
                
            }
        }



    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <dx:ASPxCallbackPanel runat="server" ID="cbpGetDetails" ClientInstanceName="cbpGetDetails" OnCallback="cbpGetDetails_Callback">
        <ClientSideEvents EndCallback="cbpGetDetailsEndCB" />
        <PanelCollection>
            <dx:PanelContent>

                <asp:HiddenField ID="cbPanelAction" ClientIDMode="Static" runat="server" />
                <asp:HiddenField runat="server" ID="hidSelEComplianceId" ClientIDMode="Static" />
                <asp:HiddenField runat="server" ID="hidSelRefNo" ClientIDMode="Static" />
                <asp:HiddenField runat="server" ID="hidSelPassportNo" ClientIDMode="Static" />
                <asp:HiddenField runat="server" ID="hidSelFullname" ClientIDMode="Static" />
                <asp:HiddenField runat="server" ID="hidSelDOB" ClientIDMode="Static" />
                <asp:HiddenField runat="server" ID="hidSelCitz" ClientIDMode="Static" />

                <dx:ASPxPageControl ID="MainPageControl" ClientInstanceName="MainPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
                    <TabPages>
                        <dx:TabPage Text="Main">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <div class="container1" style="margin: 0px 150px;">
                                        <div class="row">
                                            <div class="col s12 m12 l12 xl12">
                                                <h5 class="lblPageTitleHead">E-Services Transaction</h5>
                                                <dx:ASPxLabel ID="lblpakyu" ClientInstanceName="lblpakyu" runat="server" CssClass="lblUserLoc" Text="For Compliance"></dx:ASPxLabel>

                                                <dx:ASPxGridView ID="MainGrid" ClientInstanceName="MainGrid" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" OnDataBinding="MainGrid_DataBinding" OnHtmlDataCellPrepared="MainGrid_HtmlDataCellPrepared">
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
                                                        <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" ReadOnly="True" VisibleIndex="0" Visible="false">
                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="REFERENCE_NO" Caption="REFERENCE NO" VisibleIndex="1" Visible="true">
                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="PASSPORT_NO" Caption="PASSPORT NO" VisibleIndex="2" Visible="true">
                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="APPLICANT" Caption="APPLICANT NAME" VisibleIndex="2" Visible="true">
                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataDateColumn FieldName="DOB" PropertiesDateEdit-DisplayFormatString="MMM dd, yyyy" SortOrder="Ascending" Caption="DOB" VisibleIndex="3">
                                                            <PropertiesDateEdit DisplayFormatString="MMM dd, yyyy"></PropertiesDateEdit>
                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                        </dx:GridViewDataDateColumn>
                                                        <dx:GridViewDataTextColumn FieldName="CITIZENSHIP" Caption="CITIZENSHIP" VisibleIndex="4" Visible="true">
                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="STATUS" Caption="STATUS" VisibleIndex="5" Visible="false">
                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="COMPLIANCE_TYPE" Caption="TYPE" VisibleIndex="6" Visible="false">
                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                        </dx:GridViewDataTextColumn>

                                                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" PropertiesDateEdit-DisplayFormatString="MMM dd, yyyy" SortOrder="Ascending" Caption="TRANSACTION DATE" VisibleIndex="7">
                                                            <PropertiesDateEdit DisplayFormatString="MMM dd, yyyy"></PropertiesDateEdit>
                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                        </dx:GridViewDataDateColumn>

                                                        <dx:GridViewCommandColumn Caption=" " VisibleIndex="8">
                                                            <HeaderStyle HorizontalAlign="Center" />
                                                            <CustomButtons>
                                                                <dx:GridViewCommandColumnCustomButton ID="DETAILS" Text="Details" Image-IconID="view_card_16x16devav" Visibility="AllDataRows">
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
                                                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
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

                                            </div>
                                        </div>
                                    </div>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>

                        <dx:TabPage Text="Details">
                            <ContentCollection>
                                <dx:ContentControl>

                                    <div class="container1" style="margin: 0px 50px;">
                                        <div style="padding-top: 20px; margin-bottom: 20px;">
                                            <div class="row">
                                                <a href="#" onclick="onBackClick()" class="flow-text" style="float: left; color: #D0D0D0; margin-left: 20px;"><i class="fa fa-arrow-left"></i>&nbsp;BACK |</a>

                                                <dx:ASPxLabel ID="lblSelRefNo" ClientInstanceName="lblSelRefNo" runat="server" CssClass="head1"></dx:ASPxLabel>

                                                <dx:ASPxLabel ID="lblSelFullname" ClientInstanceName="lblSelFullname" runat="server" CssClass="sm11"></dx:ASPxLabel>
                                                <dx:ASPxLabel ID="lblSelDOB" ClientInstanceName="lblSelDOB" runat="server" CssClass="sm12"></dx:ASPxLabel>
                                                <dx:ASPxLabel ID="lblSelCitz" ClientInstanceName="lblSelCitz" runat="server" CssClass="sm12"></dx:ASPxLabel>
                                                <dx:ASPxLabel ID="lblSelPassportNo" ClientInstanceName="lblSelPassportNo" runat="server" CssClass="sm12"></dx:ASPxLabel>

                                                <dx:ASPxLabel ID="lblUser_Location" ClientInstanceName="lblUser_Location" runat="server" CssClass="sm13" Style="margin-right: 40px;"></dx:ASPxLabel>
                                                <dx:ASPxLabel ID="lblUser_Name" ClientInstanceName="lblUser_Name" runat="server" CssClass="sm13"></dx:ASPxLabel>
                                            </div>
                                        </div>

                                        <div class="row" style="border-top: 1px solid #eee; padding-top: 20px;">
                                            <div class="col s6">
                                                <dx:ASPxLabel ID="ASPxLabel1" ClientInstanceName="ASPxLabel1" runat="server" CssClass="title1" Text="DEROGATORY RECORD(S)"></dx:ASPxLabel>
                                                <dx:ASPxGridView ID="GridDeroHits" ClientInstanceName="GridDeroHits" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="CONTROLNO" OnDataBinding="GridDeroHits_DataBinding" OnHtmlDataCellPrepared="GridDeroHits_HtmlDataCellPrepared">
                                                    <%--<ClientSideEvents CustomButtonClick="onDetailsClick" />--%>
                                                    <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading. Please wait..." />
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

                                                    <SettingsSearchPanel CustomEditorID="txtSearch1" Delay="1000" />
                                                    <Columns>
                                                        <dx:GridViewDataTextColumn FieldName="CONTROLNO" Caption="CONTROL NO" VisibleIndex="1">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="SURNAME" Caption="SURNAME" VisibleIndex="2">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="FIRSTNAME" Caption="FIRSTNAME" VisibleIndex="3">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataDateColumn FieldName="DOB" PropertiesDateEdit-DisplayFormatString="MMM dd, yyyy" Caption="DOB" VisibleIndex="4">
                                                            <PropertiesDateEdit DisplayFormatString="MMM dd, yyyy"></PropertiesDateEdit>
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataDateColumn>
                                                        <dx:GridViewDataTextColumn FieldName="CITZ" Caption="CITZ" VisibleIndex="5">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="PASSPORT_NO" Caption="PASSPORT NO" VisibleIndex="6">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>

                                                    </Columns>
                                                    <Styles>
                                                        <Header Font-Bold="false" HorizontalAlign="Left" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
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
                                                                        <dx:ASPxButtonEdit ID="txtSearch1" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                        </dx:ASPxButtonEdit>
                                                                    </Template>
                                                                </dx:GridViewToolbarItem>
                                                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                            </Items>
                                                        </dx:GridViewToolbar>
                                                    </Toolbars>
                                                </dx:ASPxGridView>
                                            </div>
                                            <div class="col s6">

                                                <dx:ASPxCallbackPanel runat="server" ID="cbpNTSPDetails" ClientInstanceName="cbpNTSPDetails" OnCallback="cbpNTSPDetails_Callback">
                                                    <ClientSideEvents EndCallback="NTSPEndCB" />
                                                    <PanelCollection>
                                                        <dx:PanelContent>
                                                            <dx:ASPxLabel ID="ASPxLabel2" ClientInstanceName="ASPxLabel2" runat="server" CssClass="title1" Text="NTSP DETAILS"></dx:ASPxLabel>

                                                            <div style="float: left; height: auto; padding: 17px 3px;">
                                                                <dx:ASPxTextBox ID="txtControlNo" ClientInstanceName="txtControlNo" runat="server" Style="float: left !important;"></dx:ASPxTextBox>
                                                                <dx:ASPxButton ID="btnSearch" ClientInstanceName="btnSearch" runat="server" Text="Search" AutoPostBack="false" CssClass="btn blue" Style="float: left !important; padding: 7px !important; margin-left: 10px;">
                                                                    <ClientSideEvents Click="startSearchNTSP" />
                                                                </dx:ASPxButton>
                                                                <%--<dx:ASPxLabel ID="lblSearchedNTSPControlNo" ClientInstanceName="lblSearchedNTSPControlNo" runat="server" CssClass="sm13"></dx:ASPxLabel>--%>
                                                            </div>

                                                            <dx:ASPxGridView ID="GridNTSPHits" ClientInstanceName="GridNTSPHits" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="CONTROL_NO" OnDataBinding="GridNTSPHits_DataBinding" OnHtmlDataCellPrepared="GridNTSPHits_HtmlDataCellPrepared">
                                                                <%-- <ClientSideEvents EndCallback="test" BeginCallback="test" />--%>
                                                                <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading. Please wait..." />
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

                                                                <SettingsSearchPanel CustomEditorID="txtSearchNTSPControlNo" Delay="1000" />
                                                                <Columns>
                                                                    <dx:GridViewDataTextColumn FieldName="NTSP_FOLDER_ID" Caption="NTSP_FOLDER_ID" VisibleIndex="1" Visible="false">
                                                                        <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="CONTROL_NO" Caption="CONTROL NO" VisibleIndex="2">
                                                                        <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="DERO_TYPE" Caption="DERO_TYPE" VisibleIndex="3">
                                                                        <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME" VisibleIndex="4">
                                                                        <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="ORD_REF_NO" Caption="ORDER REF NO" VisibleIndex="5">
                                                                        <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataDateColumn FieldName="ORD_DATE" PropertiesDateEdit-DisplayFormatString="MMM dd, yyyy" Caption="ORDER DATE" VisibleIndex="6">
                                                                        <PropertiesDateEdit DisplayFormatString="MMM dd, yyyy"></PropertiesDateEdit>
                                                                        <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                    </dx:GridViewDataDateColumn>
                                                                </Columns>
                                                                <Styles>
                                                                    <Header Font-Bold="false" HorizontalAlign="Left" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
                                                                    <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                                                                    <FocusedRow BackColor="#F5F5F5" ForeColor="Black"></FocusedRow>
                                                                </Styles>
                                                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                </SettingsPager>
                                                                <%--<Toolbars>
                                                                    <dx:GridViewToolbar Visible="true">
                                                                        <Items>
                                                                            <dx:GridViewToolbarItem Name="txtSearchTB">
                                                                                <Template>
                                                                                    <dx:ASPxButtonEdit ID="txtSearchNTSPControlNo" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; NTSP Control Number...">
                                                                                    </dx:ASPxButtonEdit>
                                                                                </Template>
                                                                            </dx:GridViewToolbarItem>
                                                                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                        </Items>
                                                                    </dx:GridViewToolbar>
                                                                </Toolbars>--%>
                                                            </dx:ASPxGridView>
                                                        </dx:PanelContent>
                                                    </PanelCollection>
                                                </dx:ASPxCallbackPanel>


                                            </div>
                                        </div>

                                        <div class="row" style="border-top: 1px solid #eee; padding-top: 10px;">

                                            <div class="col s12 m12 l4 xl4">

                                                <dx:ASPxCallbackPanel runat="server" ID="cbpActions" ClientInstanceName="cbpActions" OnCallback="cbpActions_Callback">
                                                    <ClientSideEvents EndCallback="ComplianceAction_EndCallback" />
                                                    <PanelCollection>
                                                        <dx:PanelContent>

                                                            <asp:HiddenField ID="hidComplianceAction" ClientIDMode="Static" runat="server" />
                                                            <asp:HiddenField ID="hidComplianceActionEndCalllback" ClientIDMode="Static" runat="server" />
                                                            <asp:HiddenField ID="hidTransMsg" ClientIDMode="Static" runat="server" />

                                                            <dx:ASPxLabel ID="ASPxLabel3" ClientInstanceName="ASPxLabel1" runat="server" CssClass="title1" Text="ACTION"></dx:ASPxLabel>
                                                            <div class="row" style="padding: 5px">
                                                                <dx:ASPxComboBox runat="server" ID="cmbApproveReject" ClientInstanceName="cmbApproveReject" Width="250px">
                                                                    <Items>
                                                                        <dx:ListEditItem Text="APPROVE" Value="APPROVE" />
                                                                        <dx:ListEditItem Text="REJECT" Value="REJECT" />
                                                                    </Items>
                                                                </dx:ASPxComboBox>

                                                                <dx:ASPxMemo runat="server" ID="txtRemarks" ClientInstanceName="txtRemarks" Rows="5" MaxLength="1000" Caption="Remarks" Style="width: 100%; margin-bottom: 5px;" CaptionSettings-Position="Top">
                                                                    <CaptionSettings Position="Top"></CaptionSettings>
                                                                    <CaptionStyle CssClass="lbl124"></CaptionStyle>
                                                                </dx:ASPxMemo>
                                                            </div>


                                                            <div class="row" style="padding: 5px">
                                                                <dx:ASPxButton runat="server" ID="btnSubmit" ClientInstanceName="btnSubmit" AutoPostBack="false" CssClass="btn pull-right blue" Visible="true" Text="SUBMIT" Style="margin-top: 10px;">
                                                                    <ClientSideEvents Click="onSaving_Confirm" />
                                                                </dx:ASPxButton>
                                                                <dx:ASPxButton runat="server" ID="btnNextApplication" ClientInstanceName="btnNextApplication" AutoPostBack="false" CssClass="btn pull-right red" Visible="false" Text="BACK" Style="margin: 10px;">
                                                                    <ClientSideEvents Click="onBackClick" />
                                                                </dx:ASPxButton>
                                                            </div>

                                                            <div class="row" style="padding: 0px 15px;">
                                                                <dx:ASPxLabel ID="lblMsg" ClientInstanceName="lblMsg" runat="server" Text="" Style="text-transform: none; float: right; font-size: 16px; margin: 2px 5px !important; width: auto; text-align: left; font-weight: bold; letter-spacing: 0.5px; color: #26580F;"></dx:ASPxLabel>
                                                            </div>

                                                            <%-- POPUP CONFIRMATION MESSAGE --%>
                                                            <dx:ASPxPopupControl ID="popupConfirmSaving" ClientInstanceName="popupConfirmSaving" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
                                                                PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowFooter="false" ShowHeader="false"
                                                                AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
                                                                <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="450px" />
                                                                <ContentCollection>
                                                                    <dx:PopupControlContentControl runat="server">
                                                                        <div class="container1" style="padding: 40px;">
                                                                            <div class="row">
                                                                                <h4 style="text-align: center;">Confirm Saving Action</h4>
                                                                                <label style="text-align: center; float: left; width: 100%; font-size: 16px; margin-bottom: 30px; color: #000000; font-weight: 500;">Are you sure you want to <b>SAVE</b> your action for this application?</label>
                                                                            </div>
                                                                            <div class="row center-align">
                                                                                <dx:ASPxButton ID="btnCloseConfirm" ClientInstanceName="btnCloseConfirm" runat="server" Text="No, Close!" AutoPostBack="false" CssClass="btn red" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                                                                    <ClientSideEvents Click="function(s,e){popupConfirmSaving.Hide();}" />
                                                                                </dx:ASPxButton>
                                                                                <dx:ASPxButton ID="btnConfirmSave" ClientInstanceName="btnConfirmSave" runat="server" Text="Yes, Save It!" AutoPostBack="false" CssClass="btn green" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                                                                    <ClientSideEvents Click="saveActionDetails" />
                                                                                </dx:ASPxButton>
                                                                            </div>
                                                                        </div>
                                                                    </dx:PopupControlContentControl>
                                                                </ContentCollection>
                                                            </dx:ASPxPopupControl>

                                                        </dx:PanelContent>
                                                    </PanelCollection>
                                                </dx:ASPxCallbackPanel>

                                            </div>

                                        </div>

                                        <div class="row right-align">
                                        </div>

                                    </div>


                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                    </TabPages>
                </dx:ASPxPageControl>

                <%-- POPUP CONFIRMATION MESSAGE --%>
                <dx:ASPxPopupControl ID="popupMessage" ClientInstanceName="popupMessage" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
                    PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowFooter="false" ShowHeader="false"
                    AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
                    <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="700px" />
                    <ContentCollection>
                        <dx:PopupControlContentControl runat="server">
                            <div class="container1" style="padding: 40px;">
                                <div class="row">
                                    <%--<label style="float:left; text-align:center; color:#333333; letter-spacing:1px; width:100%; font-size:34px;">Oops, something went wrong. Please</label>--%>
                                    <dx:ASPxLabel ID="lblPopupMessageHead" ClientInstanceName="lblPopupMessageHead" runat="server" Text="" Style="float: left; text-align: center; color: #333333; letter-spacing: 1px; width: 100%; font-size: 28px; margin-bottom: 20px;"></dx:ASPxLabel>
                                    <dx:ASPxLabel ID="lblPopupMessage" ClientInstanceName="lblPopupMessage" runat="server" Text="" Style="float: left; text-align: center; color: #9d2626; letter-spacing: 1px; width: 100%; font-size: 28px;"></dx:ASPxLabel>
                                </div>
                                <div class="row center-align" style="margin-top: 50px;">
                                    <dx:ASPxButton ID="ASPxButton2" ClientInstanceName="ASPxButton2" runat="server" Text="Close" AutoPostBack="false" CssClass="btn red" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                        <ClientSideEvents Click="function(s,e){popupMessage.Hide();}" />
                                    </dx:ASPxButton>
                                </div>
                            </div>
                        </dx:PopupControlContentControl>
                    </ContentCollection>
                </dx:ASPxPopupControl>

            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>
</asp:Content>
