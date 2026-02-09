 <%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="assessment.aspx.cs" Inherits="BIIS_PORTAL.conversion.assessment" %>

<%@ Register TagPrefix="kantutan" TagName="PdfViewer" Src="~/ASCX/PdfViewer.ascx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript"> //grid view scripts
        function gridclick() {
            lpmain.Show();
            gvmain.GetRowValues(gvmain.GetFocusedRowIndex(), 'APP_ID;PARENT_ID;APPLIC_TYPE;AEP_NUMBER;NUMBER_YEARS_APPLIED', OnGetRowValues);
        }

        function OnGetRowValues(values) {
            lblrefno.SetText("REF NO: " + values[0]);
            hfmain.Set("apptype", values[2]);

            if (values[2] == "PRINCIPAL APPLICATION") {
                hfmain.Set("param1", values[0]);
                hfmain.Set("param2", values[0]);
                hfmain.Set("param3", values[3]);
                hfmain.Set("cmbparam", values[4] - 1);
            } else if (values[2] == "DEPENDENT APPLICATION") {
                hfmain.Set("param1", values[1]);
                hfmain.Set("param2", values[0]);
                hfmain.Set("param3", values[3]);
            }
            cbpmain.PerformCallback();
        }

        function cbpmaincbcomplete() {
            var flitem1 = flprincipal1.GetItemByName('noyears');
            var flitem2 = flprincipal1.GetItemByName('noyearsnote');


            if (hfmain.Get("apptype") == "PRINCIPAL APPLICATION") {
                pcsub1.GetTab(0).SetVisible(false);
                pcsub1.GetTab(1).SetVisible(false);
                flitem1.SetVisible(true);
                flitem2.SetVisible(true);
                cmbnoyears.SetSelectedIndex(hfmain.Get("cmbparam"));
            } else {
                pcsub1.GetTab(0).SetVisible(true);
                pcsub1.GetTab(1).SetVisible(true);
                flitem1.SetVisible(false);
                flitem2.SetVisible(false);
            }
            pcmain.SetActiveTabIndex(1);
            pcsub1.SetActiveTabIndex(1);
            pcsub1.SetActiveTabIndex(1);
            pcsub1.SetActiveTabIndex(0);
            pcsub2.SetActiveTabIndex(0);

            lpmain.Hide();
        }
    </script>
    <script type="text/javascript"> //button scripts
        function comply() {
            if (confirm("Confirm Update?")) {
                cbpcomplyapplication.PerformCallback();
            }
        }

        function reject() {
            if (confirm("Confirm Update?")) {
                cbprejectapplication.PerformCallback();
            }
        }

        function approve() {
            if (confirm("Confirm Update?")) {
                cbpapproveapplication.PerformCallback();
            }
        }

        function updatedone() {
            lpmain.Hide();
            ppcdone.Show();
            gvmain.Refresh();
        }
    </script>
    <script type="text/javascript">
        function changeselectedfile() {
            hfmain.Set("fileid", lbfiles.GetValue());
            cbpfiles.PerformCallback();
        }
        function changeselectedfiledep() {
            hfmain.Set("fileiddep", lbdepfiles.GetValue());
            cbpdepfiles.PerformCallback();
        }
    </script>
    <style type="text/css">
        .dxgvControl_MaterialCompact .dxgvTable_MaterialCompact .dxgvFocusedRow_MaterialCompact a, .dxgvControl_MaterialCompact .dxgvTable_MaterialCompact .dxgvFocusedGroupRow_MaterialCompact a {
            /*color: #35B86B;*/
            color: #194569;
        }

        .dxrpControl_MaterialCompact .dxrpHeader_MaterialCompact .dxrpCollapseButton {
            background-color: #ffffff;
        }

            .dxrpControl_MaterialCompact .dxrpHeader_MaterialCompact .dxrpCollapseButton.dxrp-collapseBtnHover, .dxrpControl_MaterialCompact .dxrpHeader_MaterialCompact .dxrpCollapseButton.dxrp-collapseBtnPressed {
                background-color: #585858;
            }

        .dxtcLite_MaterialCompact.dxtc-top > .dxtc-stripContainer .dxtc-activeTab {
            background-color: #def5ff;
            border-bottom: 3px solid #75c1ff;
        }

        a.dxbButton_MaterialCompact {
            color: #194569;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <dx:ASPxHiddenField runat="server" ID="hfmain" ClientInstanceName="hfmain"></dx:ASPxHiddenField>
    <dx:ASPxLoadingPanel runat="server" ID="lpmain" ClientInstanceName="lpmain" Width="100px" Modal="True"></dx:ASPxLoadingPanel>
    <%--reject application--%>
    <dx:ASPxCallbackPanel runat="server" ID="cbprejectapplication" ClientInstanceName="cbprejectapplication" OnCallback="cbprejectapplication_Callback">
        <ClientSideEvents
            BeginCallback="function(){ ppcdenial.Hide(); lpmain.Show(); }"
            EndCallback='function(){ testlb.SetText(hfdenial.Get("text")); updatedone(); }' />
        <SettingsLoadingPanel Enabled="false" />
        <PanelCollection>
            <dx:PanelContent>
                <dx:ASPxHiddenField runat="server" ID="hfdenial" ClientInstanceName="hfdenial"></dx:ASPxHiddenField>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>
    <%--comply application--%>
    <dx:ASPxCallbackPanel runat="server" ID="cbpcomplyapplication" ClientInstanceName="cbpcomplyapplication" OnCallback="cbpcomplyapplication_Callback">
        <ClientSideEvents
            BeginCallback="function(){ ppccompliance.Hide(); lpmain.Show(); }"
            EndCallback='function(){ testlb.SetText(hfcompliance.Get("text")); updatedone(); }' />
        <SettingsLoadingPanel Enabled="false" />
        <PanelCollection>
            <dx:PanelContent>
                <dx:ASPxHiddenField runat="server" ID="hfcompliance" ClientInstanceName="hfcompliance"></dx:ASPxHiddenField>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>
    <%--approve application--%>
    <dx:ASPxCallbackPanel runat="server" ID="cbpapproveapplication" ClientInstanceName="cbpapproveapplication" OnCallback="cbpapproveapplication_Callback">
        <ClientSideEvents
            BeginCallback="function(){ ppcconfirm.Hide(); lpmain.Show(); }"
            EndCallback='function(){ testlb.SetText(hfapproval.Get("text")); updatedone(); }' />
        <SettingsLoadingPanel Enabled="false" />
        <PanelCollection>
            <dx:PanelContent>
                <dx:ASPxHiddenField runat="server" ID="hfapproval" ClientInstanceName="hfapproval"></dx:ASPxHiddenField>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>
    <div class="container">
        <dx:ASPxPageControl runat="server" ID="pcmain" ClientInstanceName="pcmain" Width="100%" ShowTabs="false">
            <TabPages>
                <dx:TabPage Name="maingridview">
                    <ContentCollection>
                        <dx:ContentControl>
                            <dx:ASPxGridView runat="server" ID="gvmain" ClientInstanceName="gvmain" DataSourceID="sqlmain" OnHtmlRowPrepared="gvmain_HtmlRowPrepared">
                                <ClientSideEvents CustomButtonClick="gridclick" />
                                <Paddings Padding="19" />
                                <Images>
                                    <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                </Images>
                                <SettingsLoadingPanel ImagePosition="Top" Mode="ShowOnStatusBar" />
                                <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                <SettingsBehavior AllowFocusedRow="true" EnableRowHotTrack="true" />
                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10" ShowEmptyDataRows="false"></SettingsPager>
                                <SettingsSearchPanel CustomEditorID="txtSearch" />
                                <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
                                <Styles>
                                    <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
                                    <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                                    <FocusedRow BackColor="#d7d7d7" ForeColor="Black" Font-Bold="true" Font-Italic="true"></FocusedRow>
                                </Styles>
                                <Toolbars>
                                    <dx:GridViewToolbar Visible="true">
                                        <Items>
                                            <dx:GridViewToolbarItem>
                                                <Template>
                                                    <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search using Reference Number" Width="300px"></dx:ASPxButtonEdit>
                                                </Template>
                                            </dx:GridViewToolbarItem>
                                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                        </Items>
                                    </dx:GridViewToolbar>
                                </Toolbars>
                                <Columns>
                                    <dx:GridViewDataTextColumn FieldName="APP_ID" Caption="Reference No." CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="Name"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="SEX" Caption="Sex" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="CITIZENSHIP" Caption="Citizenship" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="AEP_NUMBER" Caption="AEP No." CellStyle-HorizontalAlign="Center" SortIndex="0" SortOrder="Ascending"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="APPLIC_TYPE" Caption="Application" CellStyle-HorizontalAlign="Center" SortIndex="1" SortOrder="Descending"></dx:GridViewDataTextColumn>

                                    <dx:GridViewDataTextColumn FieldName="PRESENT_IMMIG_STATUS" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="PARENT_ID" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="IS_COMPLIANCE" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="NUMBER_YEARS_APPLIED" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="STATUS" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewCommandColumn Caption=" ">
                                        <CustomButtons>
                                            <dx:GridViewCommandColumnCustomButton Text="&#xf044; Details" Styles-FocusRectStyle-Font-Size="Large">
                                            </dx:GridViewCommandColumnCustomButton>
                                        </CustomButtons>
                                    </dx:GridViewCommandColumn>
                                </Columns>
                            </dx:ASPxGridView>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:TabPage>
                <dx:TabPage Name="maindetails">
                    <ContentCollection>
                        <dx:ContentControl>
                            <div class="col s6" style="padding-top: 19px">
                                <div class="row">
                                    <div class="col s12">
                                        <div class="col s1">
                                            <dx:ASPxLabel runat="server" Text="&#xf060;    Back" Font-Bold="false" Font-Size="X-Large" Cursor="pointer" ForeColor="#627085">
                                                <ClientSideEvents Click="function(){ pcmain.SetActiveTabIndex(0); pcsub1.SetActiveTabIndex(0); pcsub2.SetActiveTabIndex(0); }" />
                                            </dx:ASPxLabel>
                                            <%-- <hr />--%>
                                        </div>
                                        <div class="col s4">
                                            <dx:ASPxLabel runat="server" ClientInstanceName="lblrefno" Text="" Font-Bold="false" Font-Size="X-Large" ForeColor="#194569"></dx:ASPxLabel>
                                        </div>
                                        <div class="col s7 right-align">
                                            <dx:ASPxLabel runat="server" Text="&#xf059; Application Action" Font-Bold="false" Font-Size="X-Large" Cursor="pointer" ForeColor="#627085">
                                                <ClientSideEvents Click="function(){ ppcconfirm.Show(); }" />
                                            </dx:ASPxLabel>
                                            <%-- <hr />--%>
                                        </div>
                                    </div>
                                </div>
                                <div class="row">
                                    <dx:ASPxCallbackPanel runat="server" ClientInstanceName="cbpmain" OnCallback="Unnamed_Callback">
                                        <ClientSideEvents EndCallback="cbpmaincbcomplete" />
                                        <PanelCollection>
                                            <dx:PanelContent>
                                                <dx:ASPxPageControl runat="server" ClientInstanceName="pcsub1" Width="100%" TabAlign="Justify">
                                                    <TabPages>
                                                        <dx:TabPage Text="&#xf1ae; DEPENDENT APPLICATION">
                                                            <ContentCollection>
                                                                <dx:ContentControl>
                                                                    <dx:ASPxPageControl runat="server" ClientInstanceName="pcsub2" TabPosition="Left" TabStyle-HorizontalAlign="Left" Width="100%">
                                                                        <TabPages>
                                                                            <dx:TabPage Text="&#xf044; APPLICATION INFORMATION">
                                                                                <ContentCollection>
                                                                                    <dx:ContentControl>
                                                                                        <dx:ASPxRoundPanel HeaderText="APPLICATION INFORMATION" runat="server" AllowCollapsingByHeaderClick="true" ShowCollapseButton="false" HeaderContent-BackColor="#194569" ForeColor="White" HeaderStyle-Font-Bold="true">
                                                                                            <PanelCollection>
                                                                                                <dx:PanelContent>
                                                                                                    <dx:ASPxFormLayout runat="server" ID="fldependent1" Width="100%" DataSourceID="sqldepdetails">
                                                                                                        <Items>
                                                                                                            <dx:LayoutGroup Caption="Applicant's Information" ShowCaption="False" GroupBoxStyle-Border-BorderStyle="None" GroupBoxStyle-BorderTop-BorderStyle="Inset" ColumnCount="3">
                                                                                                                <GroupBoxStyle>
                                                                                                                    <Caption Font-Bold="true" Font-Size="Large"></Caption>
                                                                                                                </GroupBoxStyle>
                                                                                                                <SettingsItemCaptions Location="Top" />
                                                                                                                <Items>
                                                                                                                    <dx:LayoutItem Caption="Relation to Principal" FieldName="PETITIONER_RELATION">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                                                                                                    <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Last Name" FieldName="LASTNAME">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="First Name" FieldName="FIRSTNAME">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" ID="tbdepfname" ClientInstanceName="tbdepfname" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Middle Name" FieldName="MIDDLENAME">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" ID="tbdepmiddlename" ClientInstanceName="tbdepmiddlename" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Gender" FieldName="SEX">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" ID="tbdepgender" ClientInstanceName="tbdepgender" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Date of Birth" FieldName="DOB">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" ID="tbdepdob" ClientInstanceName="tbdepdob" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Citizenship" FieldName="CITIZENSHIP">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" ID="tbdepcitz" ClientInstanceName="tbdepcitz" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                </Items>
                                                                                                            </dx:LayoutGroup>
                                                                                                        </Items>
                                                                                                    </dx:ASPxFormLayout>
                                                                                                </dx:PanelContent>
                                                                                            </PanelCollection>
                                                                                        </dx:ASPxRoundPanel>
                                                                                    </dx:ContentControl>
                                                                                </ContentCollection>
                                                                            </dx:TabPage>
                                                                            <dx:TabPage Text="&#xf2ba; PASSPORT INFORMATION">
                                                                                <ContentCollection>
                                                                                    <dx:ContentControl>
                                                                                        <dx:ASPxRoundPanel HeaderText="PASSPORT INFORMATION" runat="server" AllowCollapsingByHeaderClick="true" ShowCollapseButton="false" HeaderContent-BackColor="#194569" ForeColor="White" HeaderStyle-Font-Bold="true">
                                                                                            <PanelCollection>
                                                                                                <dx:PanelContent>
                                                                                                    <dx:ASPxFormLayout runat="server" ID="fldependent2" Width="100%" DataSourceID="sqldepdetails">
                                                                                                        <Items>
                                                                                                            <dx:LayoutGroup Caption="Applicant's Information" ShowCaption="False" GroupBoxStyle-Border-BorderStyle="None" GroupBoxStyle-BorderTop-BorderStyle="Inset" ColumnCount="3">
                                                                                                                <GroupBoxStyle>
                                                                                                                    <Caption Font-Bold="true" Font-Size="Large"></Caption>
                                                                                                                </GroupBoxStyle>
                                                                                                                <SettingsItemCaptions Location="Top" />
                                                                                                                <Items>
                                                                                                                    <dx:LayoutItem Caption="Passport Number" FieldName="PASSPORT_NO">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" ClientInstanceName="tbdeppassnum" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Place of Issuance" FieldName="PASSPORT_ISSUED_BY">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" ClientInstanceName="tbdeppassissuance" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Expiration Date" FieldName="PASSPORT_EXP">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" ClientInstanceName="tbdeppassexpiry" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                </Items>
                                                                                                            </dx:LayoutGroup>
                                                                                                        </Items>
                                                                                                    </dx:ASPxFormLayout>
                                                                                                </dx:PanelContent>
                                                                                            </PanelCollection>
                                                                                        </dx:ASPxRoundPanel>
                                                                                    </dx:ContentControl>
                                                                                </ContentCollection>
                                                                            </dx:TabPage>
                                                                        </TabPages>
                                                                    </dx:ASPxPageControl>
                                                                </dx:ContentControl>
                                                            </ContentCollection>
                                                        </dx:TabPage>
                                                        <dx:TabPage Text="&#xf1c1; DEPENDENT ATTACHMENTS">
                                                            <ContentCollection>
                                                                <dx:ContentControl>
                                                                    <div class="col s12">
                                                                        <dx:ASPxSplitter runat="server" Width="100%" Height="1080" Border-BorderWidth="0px" BackColor="Transparent">
                                                                            <Panes>
                                                                                <dx:SplitterPane ShowCollapseBackwardButton="True" AutoWidth="true">
                                                                                    <ContentCollection>
                                                                                        <dx:SplitterContentControl>
                                                                                            <dx:ASPxListBox runat="server" ID="lbdepfiles" ClientInstanceName="lbdepfiles" TextField="FILENAME" ValueField="ID" Height="100%" DataSourceID="sqldependentfiles">
                                                                                                <%----%>
                                                                                                <Border BorderWidth="0px" />
                                                                                                <ClientSideEvents ValueChanged="changeselectedfiledep" />
                                                                                            </dx:ASPxListBox>
                                                                                        </dx:SplitterContentControl>
                                                                                    </ContentCollection>
                                                                                </dx:SplitterPane>
                                                                                <dx:SplitterPane ScrollBars="Both">
                                                                                    <ContentCollection>
                                                                                        <dx:SplitterContentControl>
                                                                                            <dx:ASPxCallbackPanel runat="server" ID="cbpdepfiles" ClientInstanceName="cbpdepfiles" OnCallback="cbpdepfiles_Callback">
                                                                                                <PanelCollection>
                                                                                                    <dx:PanelContent>
                                                                                                        <kantutan:PdfViewer ID="viewerdep" runat="server" />
                                                                                                    </dx:PanelContent>
                                                                                                </PanelCollection>
                                                                                            </dx:ASPxCallbackPanel>
                                                                                        </dx:SplitterContentControl>
                                                                                    </ContentCollection>
                                                                                </dx:SplitterPane>
                                                                            </Panes>
                                                                        </dx:ASPxSplitter>
                                                                    </div>
                                                                </dx:ContentControl>
                                                            </ContentCollection>
                                                        </dx:TabPage>
                                                        <dx:TabPage Text="&#xf007; PRINCIPAL APPLICATION">
                                                            <ContentCollection>
                                                                <dx:ContentControl>
                                                                    <dx:ASPxPageControl runat="server" ClientInstanceName="pcsub2" TabPosition="Left" TabStyle-HorizontalAlign="Left" Width="100%">
                                                                        <TabPages>
                                                                            <dx:TabPage Text="&#xf044; APPLICATION INFORMATION">
                                                                                <ContentCollection>
                                                                                    <dx:ContentControl>
                                                                                        <dx:ASPxRoundPanel HeaderText="APPLICATION INFORMATION" runat="server" AllowCollapsingByHeaderClick="true" ShowCollapseButton="false" HeaderContent-BackColor="#194569" ForeColor="White" HeaderStyle-Font-Bold="true">
                                                                                            <PanelCollection>
                                                                                                <dx:PanelContent>
                                                                                                    <dx:ASPxFormLayout runat="server" ID="flprincipal1" ClientInstanceName="flprincipal1" Width="100%" DataSourceID="sqlprincipaldetails">
                                                                                                        <Items>
                                                                                                            <dx:LayoutGroup Caption="Applicant's Information" ShowCaption="False" GroupBoxStyle-Border-BorderStyle="None" GroupBoxStyle-BorderTop-BorderStyle="Inset" ColumnCount="2">
                                                                                                                <GroupBoxStyle>
                                                                                                                    <Caption Font-Bold="true" Font-Size="Large"></Caption>
                                                                                                                </GroupBoxStyle>
                                                                                                                <SettingsItemCaptions Location="Top" />
                                                                                                                <Items>
                                                                                                                    <dx:LayoutItem Caption="Present Immigration Status" FieldName="PRESENT_IMMIG_STATUS">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Name="noyears" Caption="Number of Years Applied" FieldName="NUMBER_YEARS_APPLIED">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <%-- <dx:ASPxTextBox runat="server" ID="tbnoyears"  Text='<%# Eval("NUMBER_YEARS_APPLIED") %>' ClientInstanceName="tbnoyears" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>--%>
                                                                                                                                <dx:ASPxComboBox runat="server" ID="cmbnoyears" ClientInstanceName="cmbnoyears" Width="100%" Font-Size="Large">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                    <Items>
                                                                                                                                        <dx:ListEditItem Text="1 Year" Value="1" />
                                                                                                                                        <dx:ListEditItem Text="2 Years" Value="2" />
                                                                                                                                        <dx:ListEditItem Text="3 Years" Value="3" />
                                                                                                                                    </Items>
                                                                                                                                </dx:ASPxComboBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Name="noyearsnote" Caption=" " ShowCaption="False" ColumnSpan="2">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <br />
                                                                                                                                <dx:ASPxLabel runat="server" Text="Note: Please verify whether the [Number of years Applied for] matches the applicant's [AEP validity] found the Employment Information Section." ForeColor="Red" Font-Size="Medium" Font-Bold="true"></dx:ASPxLabel>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                </Items>
                                                                                                            </dx:LayoutGroup>
                                                                                                        </Items>
                                                                                                    </dx:ASPxFormLayout>
                                                                                                </dx:PanelContent>
                                                                                            </PanelCollection>
                                                                                        </dx:ASPxRoundPanel>
                                                                                    </dx:ContentControl>
                                                                                </ContentCollection>
                                                                            </dx:TabPage>
                                                                            <dx:TabPage Text="&#xf072; APPLICANT'S TRAVEL INFORMATION">
                                                                                <ContentCollection>
                                                                                    <dx:ContentControl>
                                                                                        <dx:ASPxRoundPanel HeaderText="APPLICANT'S TRAVEL INFORMATION" runat="server" AllowCollapsingByHeaderClick="true" ShowCollapseButton="false" HeaderContent-BackColor="#194569" ForeColor="White" HeaderStyle-Font-Bold="true">
                                                                                            <PanelCollection>
                                                                                                <dx:PanelContent>
                                                                                                    <dx:ASPxFormLayout runat="server" ID="flprincipal2" Width="100%" DataSourceID="sqlprincipaldetails">
                                                                                                        <Items>
                                                                                                            <dx:LayoutGroup Caption="Applicant's Travel Information" ShowCaption="False" GroupBoxStyle-Border-BorderStyle="None" GroupBoxStyle-BorderTop-BorderStyle="Inset" ColumnCount="3">
                                                                                                                <GroupBoxStyle>
                                                                                                                    <Caption Font-Bold="true" Font-Size="Large"></Caption>
                                                                                                                </GroupBoxStyle>
                                                                                                                <SettingsItemCaptions Location="Top" />
                                                                                                                <Items>
                                                                                                                    <dx:LayoutItem Caption="Passport Number" FieldName="PASSPORT_NO">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Passport Expiry Date" FieldName="PASSPORT_EXP">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Place of Issuance" FieldName="PASSPORT_ISSUED_BY">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Date of Latest Arrival" FieldName="LATEST_ARRIVAL">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Flight Number" FieldName="FLIGHT_NUMBER">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Last Date of Authorized Stay" FieldName="LAST_AUTH_STAY">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                </Items>
                                                                                                            </dx:LayoutGroup>
                                                                                                        </Items>
                                                                                                    </dx:ASPxFormLayout>
                                                                                                </dx:PanelContent>
                                                                                            </PanelCollection>
                                                                                        </dx:ASPxRoundPanel>
                                                                                    </dx:ContentControl>
                                                                                </ContentCollection>
                                                                            </dx:TabPage>
                                                                            <dx:TabPage Text="&#xf2c3; APPLICANT'S PERSONAL INFORMATION">
                                                                                <ContentCollection>
                                                                                    <dx:ContentControl>
                                                                                        <dx:ASPxRoundPanel HeaderText="APPLICANT'S PERSONAL INFORMATION" runat="server" AllowCollapsingByHeaderClick="true" ShowCollapseButton="false" HeaderContent-BackColor="#194569" ForeColor="White" HeaderStyle-Font-Bold="true">
                                                                                            <PanelCollection>
                                                                                                <dx:PanelContent>
                                                                                                    <dx:ASPxFormLayout runat="server" ID="flprincipal3" Width="100%" DataSourceID="sqlprincipaldetails">
                                                                                                        <Items>
                                                                                                            <dx:LayoutGroup Caption="Applicant's Personal Information" ShowCaption="False" GroupBoxStyle-Border-BorderStyle="None" GroupBoxStyle-BorderTop-BorderStyle="Inset" ColumnCount="3">
                                                                                                                <GroupBoxStyle>
                                                                                                                    <Caption Font-Bold="true" Font-Size="Large"></Caption>
                                                                                                                </GroupBoxStyle>
                                                                                                                <SettingsItemCaptions Location="Top" />
                                                                                                                <Items>
                                                                                                                    <dx:LayoutItem Caption="Last Name" FieldName="LASTNAME">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="First Name" FieldName="FIRSTNAME">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Middle Name" FieldName="MIDDLENAME">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Other Names/Aliases" FieldName="OTHERNAMES">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Date of Birth" FieldName="DOB">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Gender" FieldName="SEX">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Country of Citizenship" FieldName="CITIZENSHIP">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Civil Status" FieldName="CIVIL_STATUS">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Height (cm)" FieldName="HEIGHT">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Weight (kg)" FieldName="WEIGHT">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Profession/Occupation" FieldName="OCCUPATION">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Mobile Number" FieldName="MOBILE_NUMBER">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Landline Number" FieldName="LANDLINE_NUMBER">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Taxpayer's Identification Number" FieldName="TAXIDNUMBER">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                </Items>
                                                                                                            </dx:LayoutGroup>
                                                                                                        </Items>
                                                                                                    </dx:ASPxFormLayout>
                                                                                                </dx:PanelContent>
                                                                                            </PanelCollection>
                                                                                        </dx:ASPxRoundPanel>
                                                                                    </dx:ContentControl>
                                                                                </ContentCollection>
                                                                            </dx:TabPage>
                                                                            <dx:TabPage Text="&#xf041; RESIDENTIAL ADDRESS IN THE PHILIPPINES AND ABROAD">
                                                                                <ContentCollection>
                                                                                    <dx:ContentControl>
                                                                                        <dx:ASPxRoundPanel HeaderText="RESIDENTIAL ADDRESS IN THE PHILIPPINES AND ABROAD" runat="server" AllowCollapsingByHeaderClick="true" ShowCollapseButton="false" HeaderContent-BackColor="#194569" ForeColor="White" HeaderStyle-Font-Bold="true">
                                                                                            <PanelCollection>
                                                                                                <dx:PanelContent>
                                                                                                    <dx:ASPxFormLayout runat="server" ID="flprincipal4" Width="100%" DataSourceID="sqlprincipaldetails">
                                                                                                        <Items>
                                                                                                            <dx:LayoutGroup Caption="Residential Address in the Philippines and Abroad" ShowCaption="False" GroupBoxStyle-Border-BorderStyle="None" GroupBoxStyle-BorderTop-BorderStyle="Inset" ColumnCount="3">
                                                                                                                <GroupBoxStyle>
                                                                                                                    <Caption Font-Bold="true" Font-Size="Large"></Caption>
                                                                                                                </GroupBoxStyle>
                                                                                                                <SettingsItemCaptions Location="Top" />
                                                                                                                <Items>
                                                                                                                    <dx:LayoutItem Caption="Region" FieldName="VCREGION">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Province" FieldName="VCPROVINCE">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Municipality" FieldName="VCMUNICIPALITY">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Barangay" FieldName="VCBARANGAY">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Address Line (Philippines)" FieldName="PH_FULL_ADDRESS">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Postal Code" FieldName="PH_ZIPCODE">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Full Address (Abroad)" ColumnSpan="3" FieldName="ABROAD_FULL_ADDRESS">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                </Items>
                                                                                                            </dx:LayoutGroup>
                                                                                                        </Items>
                                                                                                    </dx:ASPxFormLayout>
                                                                                                </dx:PanelContent>
                                                                                            </PanelCollection>
                                                                                        </dx:ASPxRoundPanel>
                                                                                    </dx:ContentControl>
                                                                                </ContentCollection>
                                                                            </dx:TabPage>
                                                                            <dx:TabPage Text="&#xf1ad; EMPLOYMENT INFORMATION">
                                                                                <ContentCollection>
                                                                                    <dx:ContentControl>
                                                                                        <dx:ASPxRoundPanel HeaderText="EMPLOYMENT INFORMATION" runat="server" AllowCollapsingByHeaderClick="true" ShowCollapseButton="false" HeaderContent-BackColor="#194569" ForeColor="White" HeaderStyle-Font-Bold="true">
                                                                                            <PanelCollection>
                                                                                                <dx:PanelContent>
                                                                                                    <dx:ASPxFormLayout runat="server" ID="flprincipal5" Width="100%" DataSourceID="sqlprincipaldetails">
                                                                                                        <Items>
                                                                                                            <dx:LayoutGroup Caption="Employment Information" ShowCaption="False" GroupBoxStyle-Border-BorderStyle="None" GroupBoxStyle-BorderTop-BorderStyle="Inset" ColumnCount="2">
                                                                                                                <GroupBoxStyle>
                                                                                                                    <Caption Font-Bold="true" Font-Size="Large"></Caption>
                                                                                                                </GroupBoxStyle>
                                                                                                                <SettingsItemCaptions Location="Top" />
                                                                                                                <Items>
                                                                                                                    <dx:LayoutItem Caption="Alien Employment Permit (AEP) Number" FieldName="AEP_NUMBER">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Alien Employment Permit (AEP) Expiry" FieldName="AEP_ISSUEDATE">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Position in the Organization" FieldName="WORK_POSITION">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Expiration of Contract" FieldName="AEP_EXPIRY">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Actual Monthly Gross Salary (Php)" FieldName="MONTHLY_GROSS">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                </Items>
                                                                                                            </dx:LayoutGroup>
                                                                                                        </Items>
                                                                                                    </dx:ASPxFormLayout>
                                                                                                </dx:PanelContent>
                                                                                            </PanelCollection>
                                                                                        </dx:ASPxRoundPanel>
                                                                                    </dx:ContentControl>
                                                                                </ContentCollection>
                                                                            </dx:TabPage>
                                                                            <dx:TabPage Text="&#xf2be; PETITIONER'S INFORMATION">
                                                                                <ContentCollection>
                                                                                    <dx:ContentControl>
                                                                                        <dx:ASPxRoundPanel HeaderText="PETITIONER'S INFORMATION" runat="server" AllowCollapsingByHeaderClick="true" ShowCollapseButton="false" HeaderContent-BackColor="#194569" ForeColor="White" HeaderStyle-Font-Bold="true">
                                                                                            <PanelCollection>
                                                                                                <dx:PanelContent>
                                                                                                    <dx:ASPxFormLayout runat="server" ID="flprincipal6" Width="100%" DataSourceID="sqlprincipaldetails">
                                                                                                        <Items>
                                                                                                            <dx:LayoutGroup Caption="Petitioner's Information" ShowCaption="False" GroupBoxStyle-Border-BorderStyle="None" GroupBoxStyle-BorderTop-BorderStyle="Inset" ColumnCount="2">
                                                                                                                <GroupBoxStyle>
                                                                                                                    <Caption Font-Bold="true" Font-Size="Large"></Caption>
                                                                                                                </GroupBoxStyle>
                                                                                                                <SettingsItemCaptions Location="Top" />
                                                                                                                <Items>
                                                                                                                    <dx:LayoutItem Caption="Company Name" FieldName="COMPANY_NAME">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Petitioner's Complete Address" FieldName="COMPANY_ADDRESS">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Petitioner's Last Name" FieldName="PETITIONER_LASTNAME">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Petitioner's First Name" FieldName="PETITIONER_FIRSTNAME">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Nature of Institution" FieldName="COMPANY_NATURE">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                                                                    <Border BorderWidth="0" />
                                                                                                                                    <BorderBottom BorderWidth="1" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                </Items>
                                                                                                            </dx:LayoutGroup>
                                                                                                        </Items>
                                                                                                    </dx:ASPxFormLayout>
                                                                                                </dx:PanelContent>
                                                                                            </PanelCollection>
                                                                                        </dx:ASPxRoundPanel>
                                                                                    </dx:ContentControl>
                                                                                </ContentCollection>
                                                                            </dx:TabPage>
                                                                        </TabPages>
                                                                    </dx:ASPxPageControl>
                                                                </dx:ContentControl>
                                                            </ContentCollection>
                                                        </dx:TabPage>
                                                        <dx:TabPage Text="&#xf1c1; PRINCIPAL ATTACHMENTS">
                                                            <ContentCollection>
                                                                <dx:ContentControl>
                                                                    <div class="col s12">
                                                                        <dx:ASPxSplitter runat="server" Width="100%" Height="1080" Border-BorderWidth="0px" BackColor="Transparent">
                                                                            <Panes>
                                                                                <dx:SplitterPane ShowCollapseBackwardButton="True" AutoWidth="true">
                                                                                    <ContentCollection>
                                                                                        <dx:SplitterContentControl>
                                                                                            <dx:ASPxListBox runat="server" ID="lbfiles" ClientInstanceName="lbfiles" TextField="FILENAME" ValueField="ID" Height="100%" DataSourceID="sqlprincipalfiles">
                                                                                                <%----%>
                                                                                                <Border BorderWidth="0px" />
                                                                                                <ClientSideEvents ValueChanged="changeselectedfile" />
                                                                                            </dx:ASPxListBox>
                                                                                        </dx:SplitterContentControl>
                                                                                    </ContentCollection>
                                                                                </dx:SplitterPane>
                                                                                <dx:SplitterPane ScrollBars="Both">
                                                                                    <ContentCollection>
                                                                                        <dx:SplitterContentControl>
                                                                                            <dx:ASPxCallbackPanel runat="server" ID="cbpfiles" ClientInstanceName="cbpfiles" OnCallback="cbpfiles_Callback">
                                                                                                <PanelCollection>
                                                                                                    <dx:PanelContent>
                                                                                                        <kantutan:PdfViewer ID="viewer" runat="server" />
                                                                                                    </dx:PanelContent>
                                                                                                </PanelCollection>
                                                                                            </dx:ASPxCallbackPanel>
                                                                                        </dx:SplitterContentControl>
                                                                                    </ContentCollection>
                                                                                </dx:SplitterPane>
                                                                            </Panes>
                                                                        </dx:ASPxSplitter>
                                                                    </div>
                                                                </dx:ContentControl>
                                                            </ContentCollection>
                                                        </dx:TabPage>
                                                        <dx:TabPage Text="&#xf0c0; DEPENDENT DECLARATION">
                                                            <ContentCollection>
                                                                <dx:ContentControl>
                                                                    <dx:ASPxGridView ID="gvdepmain" runat="server" Width="100%" EnableRowsCache="false" DataSourceID="sqldepmain">
                                                                        <Paddings Padding="19" />
                                                                        <Images>
                                                                            <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                        </Images>
                                                                        <SettingsLoadingPanel ImagePosition="Top" Mode="ShowOnStatusBar" />
                                                                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                                                        <SettingsBehavior AllowFocusedRow="true" EnableRowHotTrack="true" />
                                                                        <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10" ShowEmptyDataRows="true"></SettingsPager>
                                                                        <SettingsSearchPanel CustomEditorID="txtSearch" />
                                                                        <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
                                                                        <Styles>
                                                                            <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
                                                                            <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                                                                            <FocusedRow BackColor="#F5F5F5" ForeColor="Black"></FocusedRow>
                                                                        </Styles>
                                                                        <Toolbars>
                                                                            <dx:GridViewToolbar Visible="true">
                                                                                <Items>
                                                                                    <dx:GridViewToolbarItem>
                                                                                        <Template>
                                                                                            <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search using Reference Number" Width="300px"></dx:ASPxButtonEdit>
                                                                                        </Template>
                                                                                    </dx:GridViewToolbarItem>
                                                                                    <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                </Items>
                                                                            </dx:GridViewToolbar>
                                                                        </Toolbars>
                                                                        <Columns>
                                                                            <dx:GridViewDataColumn FieldName="RELATIONSHIP" Caption="Relation" />
                                                                            <dx:GridViewDataColumn FieldName="FULLNAME" Caption="Fullname" />
                                                                            <dx:GridViewDataColumn FieldName="GENDER" Caption="Sex" />
                                                                            <dx:GridViewDataColumn FieldName="DOB" Caption="Birthdate" />
                                                                            <dx:GridViewDataColumn FieldName="CITIZENSHIP" Caption="Citizenship" />
                                                                            <%--<dx:GridViewDataColumn FieldName="PASSPORT_NO" Caption="Passport No" />
                                                                            <dx:GridViewDataColumn FieldName="PASSPORT_ISSUED_BY" Caption="Passport Issuance" />
                                                                            <dx:GridViewDataColumn FieldName="PASSPORT_EXP" Caption="Passport Expiry" />
                                                                            <dx:GridViewDataColumn FieldName="STATUS" Caption="Status" />--%>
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
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:TabPage>
            </TabPages>
        </dx:ASPxPageControl>
    </div>

    <dx:ASPxPopupControl runat="server" ClientInstanceName="ppcconfirm" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowOnPageLoad="false" ShowCloseButton="false" HeaderText="&#xf059; Application Action" Width="700px" Height="170px">
        <HeaderStyle Font-Bold="true" BackColor="#194569" ForeColor="White" />
        <ContentCollection>
            <dx:PopupControlContentControl>
                <br />
                <br />
                <div class="row">
                    <div class="col s12 center">
                        <dx:ASPxLabel runat="server" Text="Update Application Status?" Font-Size="X-Large"></dx:ASPxLabel>
                    </div>
                </div>
                <br />
                <br />
                <br />
                <div class="row" style="padding-left: 20px">
                    <%--<div class="col s4">
                        <dx:ASPxButton runat="server" Text="&#xf00d; Deny Application" AutoPostBack="false" BackColor="#c94646" Width="100%">
                            <ClientSideEvents Click="function(){ ppcconfirm.Hide(); ppcdenial.Show(); }" />
                        </dx:ASPxButton>
                    </div>--%>
                    <div class="col s6">
                        <dx:ASPxButton runat="server" Text="&#xf0c5; For Compliance" AutoPostBack="false" BackColor="#747474" Width="100%">
                            <ClientSideEvents Click="function(){ ppcconfirm.Hide(); ppccompliance.Show(); }" />
                        </dx:ASPxButton>
                    </div>
                    <div class="col s6">
                        <dx:ASPxButton runat="server" Text="&#xf00c; Recommend Application" AutoPostBack="false" Width="100%">
                            <ClientSideEvents Click="approve" />
                        </dx:ASPxButton>
                    </div>
                </div>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <dx:ASPxPopupControl runat="server" ClientInstanceName="ppcdone" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowOnPageLoad="false" ShowCloseButton="false" HeaderText="&#xf059; Application Action" Width="700px" Height="170px">
        <ClientSideEvents CloseUp="function(){ pcmain.SetActiveTabIndex(0); }" />
        <HeaderStyle Font-Bold="true" BackColor="#194569" ForeColor="White" />
        <ContentCollection>
            <dx:PopupControlContentControl>
                <br />
                <br />
                <div class="row">
                    <div class="col s12 center">
                        <dx:ASPxLabel runat="server" ClientInstanceName="testlb" Text="Application has been successfully updated." Font-Size="X-Large"></dx:ASPxLabel>
                    </div>
                </div>
                <br />
                <br />
                <br />
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <dx:ASPxPopupControl runat="server" ClientInstanceName="ppccompliance" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowOnPageLoad="false" ShowCloseButton="false" HeaderText="&#xf057; Reject Application?" Width="700px" Height="170px">
        <ClientSideEvents CloseUp="function(){ pcmain.SetActiveTabIndex(0); }" />
        <HeaderStyle Font-Bold="true" BackColor="#7e7e7e" ForeColor="White" />
        <ContentCollection>
            <dx:PopupControlContentControl>
                <br />
                <div class="row" style="padding-left: 20px">
                    <div class="col s12">
                        <dx:ASPxLabel runat="server" Text="REMARKS (max 1000 characters):"></dx:ASPxLabel>
                    </div>
                    <div class="col s12 center">
                        <dx:ASPxMemo runat="server" ID="mmcompliance" ClientInstanceName="mmcompliance" Rows="10" MaxLength="500"></dx:ASPxMemo>
                    </div>
                    <div class="col s12 right-align">
                        <br />
                        <dx:ASPxButton runat="server" Text="&#xf046; Submit" AutoPostBack="false">
                            <ClientSideEvents Click="comply" />
                        </dx:ASPxButton>
                    </div>
                </div>
                <br />
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <dx:ASPxPopupControl runat="server" ClientInstanceName="ppcdenial" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowOnPageLoad="false" ShowCloseButton="false" HeaderText="&#xf059; Application Action" Width="700px" Height="170px">
        <ClientSideEvents CloseUp="function(){ pcmain.SetActiveTabIndex(0); }" />
        <HeaderStyle Font-Bold="true" BackColor="#9b2f2f" ForeColor="White" />
        <ContentCollection>
            <dx:PopupControlContentControl>
                <br />
                <div class="row" style="padding-left: 20px">
                    <div class="col s12">
                        <dx:ASPxLabel runat="server" Text="REMARKS (max 1000 characters):"></dx:ASPxLabel>
                    </div>
                    <div class="col s12 center">
                        <dx:ASPxMemo runat="server" ID="mmdenial" ClientInstanceName="mmdenial" Rows="10" MaxLength="500"></dx:ASPxMemo>
                    </div>
                    <div class="col s12 right-align">
                        <br />
                        <dx:ASPxButton runat="server" Text="&#xf046; Submit" AutoPostBack="false">
                            <ClientSideEvents Click="reject" />
                        </dx:ASPxButton>
                    </div>
                </div>
                <br />
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <asp:SqlDataSource ID="sqlmain" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient.ProviderName %>' SelectCommand="
           SELECT  A.APP_ID, A.PARENT_ID, A.LASTNAME || ' ' || A.FIRSTNAME ||  ' ' || A.MIDDLENAME AS FULLNAME, A.SEX, A.CITIZENSHIP, A.AEP_NUMBER,
           (CASE WHEN A.PARENT_ID IS NULL THEN 'PRINCIPAL APPLICATION' ELSE 'DEPENDENT APPLICATION' END) AS APPLIC_TYPE, A.IS_COMPLIANCE, C.NUMBER_YEARS_APPLIED, B.STATUS
           FROM BI_VAIS_2.AEP_MAIN A
           INNER JOIN BI_VAIS_2.APPS B ON A.APP_ID = B.ID
           INNER JOIN EFORMS_VISA_CONVERSION C ON (CASE WHEN A.PARENT_ID IS NULL THEN A.APP_ID ELSE A.PARENT_ID END) = C.REFERENCE_NO
           WHERE B.STATUS IN ('3', '3A')"></asp:SqlDataSource>


    <%--<asp:SqlDataSource ID="sqldepmain" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient.ProviderName %>' SelectCommand="
           SELECT A.PETITIONER_RELATION, A.LASTNAME || ' ' || A.FIRSTNAME ||  ' ' || A.MIDDLENAME AS FULLNAME, A.SEX, A.DOB, A.CITIZENSHIP, A.PASSPORT_NO, A.PASSPORT_ISSUED_BY, A.PASSPORT_EXP, B.STATUS
           FROM BI_VAIS_2.AEP_MAIN A 
           INNER JOIN BI_VAIS_2.APPS B ON A.APP_ID = B.ID
           WHERE A.PARENT_ID IS NOT NULL AND A.AEP_NUMBER = :AEP">
        <SelectParameters>
            <asp:Parameter Name="AEP" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>--%>

    <asp:SqlDataSource ID="sqldepmain" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient.ProviderName %>' SelectCommand="
           SELECT A.RELATIONSHIP, A.LASTNAME || ' ' || A.FIRSTNAME ||  ' ' || A.MIDDLENAME AS FULLNAME, A.DOB, A.GENDER, B.CITIZENSHIP
           FROM BI_VAIS_2.VC_DEPENDENT_DECLARATION A
           INNER JOIN COUNTRIES B ON A.CITIZENSHIP = B.COUNTRY_ID">
        <SelectParameters>
            <asp:Parameter Name="AEP" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="sqlprincipaldetails" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient.ProviderName %>' SelectCommand="
           SELECT 
           B.PRESENT_IMMIG_STATUS, B.NUMBER_YEARS_APPLIED,
           A.PASSPORT_NO, A.PASSPORT_EXP, A.PASSPORT_ISSUED_BY,
           B.LATEST_ARRIVAL, B.FLIGHT_NUMBER, B.LAST_AUTH_STAY,
           A.LASTNAME, A.FIRSTNAME, A.MIDDLENAME,
           B.OTHERNAMES, A.DOB, A.SEX,
           A.CITIZENSHIP, B.CIVIL_STATUS, B.HEIGHT,
           B.WEIGHT, B.OCCUPATION, B.MOBILE_NUMBER, 
           B.LANDLINE_NUMBER, B.TAXIDNUMBER,
           B.VCREGION, B.VCPROVINCE, B.VCMUNICIPALITY, B.VCBARANGAY,
           B.PH_FULL_ADDRESS, B.PH_ZIPCODE,
           B.ABROAD_FULL_ADDRESS,
           A.AEP_NUMBER, A.AEP_ISSUEDATE,
           A.WORK_POSITION, A.AEP_EXPIRY,
           A.MONTHLY_GROSS,
           A.COMPANY_NAME, A.COMPANY_CITY || ' ' || A.COMPANY_BRGY || ' ' || A.COMPANY_ADDRESS AS COMPANY_ADDRESS,
           A.PETITIONER_LASTNAME, A.PETITIONER_FIRSTNAME,
           A.COMPANY_NATURE
           FROM BI_VAIS_2.AEP_MAIN A
           INNER JOIN EFORMS_VISA_CONVERSION B ON A.APP_ID = B.REFERENCE_NO
           INNER JOIN EFORMS_PASSPORT C ON A.APP_ID = C.REFERENCE_NO
           WHERE A.APP_ID = :PARAM">
        <SelectParameters>
            <asp:Parameter Name="PARAM" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="sqldepdetails" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient.ProviderName %>' SelectCommand="
        SELECT A.PETITIONER_RELATION, A.LASTNAME, A.FIRSTNAME, A.MIDDLENAME, A.SEX, A.DOB, A.CITIZENSHIP, A.PASSPORT_NO, A.PASSPORT_ISSUED_BY, A.PASSPORT_EXP
        FROM BI_VAIS_2.AEP_MAIN A
        WHERE A.APP_ID = :PARAM">
        <SelectParameters>
            <asp:Parameter Name="PARAM" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="sqlprincipalfiles" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT ID, FILE_NAME AS FILENAME FROM EFORMS_VC_DOCUMENTS WHERE REFERENCE_NO = : REFNO">
        <SelectParameters>
            <asp:Parameter Name="REFNO" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="sqldependentfiles" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT ID, FILE_NAME AS FILENAME FROM EFORMS_VC_DOCUMENTS WHERE REFERENCE_NO = : REFNO">
        <SelectParameters>
            <asp:Parameter Name="REFNO" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="sqlcmbyears" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT DISTINCT(QTY) AS YEARS FROM APP_FEES"></asp:SqlDataSource>
</asp:Content>
