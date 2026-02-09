<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="cruise-visa.aspx.cs" Inherits="BIIS_PORTAL.ecompliance.cruise_visa" %>

<%@ Register TagPrefix="kantutan" TagName="PdfViewer" Src="~/ASCX/PdfViewer.ascx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style type="text/css">
        .dxgvControl_MaterialCompact .dxgvTable_MaterialCompact .dxgvFocusedRow_MaterialCompact a, .dxgvControl_MaterialCompact .dxgvTable_MaterialCompact .dxgvFocusedGroupRow_MaterialCompact a {
            color: #35B86B;
        }
    </style>
    <script type="text/javascript"> //grid view main scripts
        function gridclick() {
            lpmain.Show();
            gvmainlist.GetRowValues(gvmainlist.GetFocusedRowIndex(), 'REF_NO;VESSEL_NAME;NAME', OnGetRowValues);
        }

        function OnGetRowValues(values) {
            hfvalues.Set("refno", values[0]);
            hfvalues.Set("vesselname", values[1]);
            hfvalues.Set("repname", values[2]);
            hfvalues.Set("callback", "sub");
            pcmain.SetActiveTabIndex(1);
            cbpsubgrid.PerformCallback();
        }
    </script>
    <script type="text/javascript"> //grid view sub scripts
        function gridclicksub() {
            lpmain.Show();
            gvsublist.GetRowValues(gvsublist.GetFocusedRowIndex(), 'LASTNAME;FIRSTNAME;MIDDLENAME;COUNTRY;BIRTHDATE;GENDER;PASSPORT_NO', OnGetRowValuesSub);
        }

        function OnGetRowValuesSub(values) {
            hfvalues.Set("lname", values[0]);
            hfvalues.Set("fname", values[1]);
            hfvalues.Set("mname", values[2]);
            hfvalues.Set("citz", values[3]);
            hfvalues.Set("bday", values[4]);
            hfvalues.Set("gender", values[5]);
            hfvalues.Set("ppnum", values[6]);
            hfvalues.Set("callback", "details");
            pcmain.SetActiveTabIndex(2);
            cbpdetails.PerformCallback();
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <%--page loading panel--%>
    <dx:ASPxLoadingPanel ID="lpmain" runat="server" ClientInstanceName="lpmain" Width="100px" Modal="True"></dx:ASPxLoadingPanel>
    <dx:ASPxCallbackPanel runat="server" ID="cbpupdatestatus" ClientInstanceName="cbpupdatestatus">
        <PanelCollection>
            <dx:PanelContent>
                <dx:ASPxHiddenField runat="server" ID="hfvalues" ClientInstanceName="hfvalues"></dx:ASPxHiddenField>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>


    <div class="row container">
        <dx:ASPxPageControl runat="server" ClientInstanceName="pcmain" Width="100%" ShowTabs="false">
            <TabPages>
                <dx:TabPage>
                    <ContentCollection>
                        <dx:ContentControl>
                            <dx:ASPxGridView runat="server" ID="gvmainlist" ClientInstanceName="gvmainlist" DataSourceID="sqlmainlist">
                                <ClientSideEvents CustomButtonClick="gridclick" />
                                <Paddings Padding="19" />
                                <Images>
                                    <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                </Images>
                                <SettingsLoadingPanel ImagePosition="Top" Mode="ShowOnStatusBar" />
                                <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                <SettingsBehavior AllowFocusedRow="true" EnableRowHotTrack="true" />
                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10" ShowEmptyDataRows="true"></SettingsPager>
                                <SettingsSearchPanel CustomEditorID="txtSearch1" />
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
                                                    <dx:ASPxButtonEdit ID="txtSearch1" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search using Applic #, Reference #, or OPS #" Width="300px"></dx:ASPxButtonEdit>
                                                </Template>
                                            </dx:GridViewToolbarItem>
                                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                        </Items>
                                    </dx:GridViewToolbar>
                                </Toolbars>
                                <Columns>
                                    <dx:GridViewDataTextColumn FieldName="REF_NO" Caption="REFERENCE NO." CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="NAME" Caption="REPRESENTATIVE NAME"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="VESSEL_NAME" Caption="VESSEL NAME"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="DURATION_OF_STAY" Caption="DURATION OF STAY" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="APP_COUNT" Caption="NO. OF APPLICANTS" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="EVALUATION" Caption="FOR VERIFICATION" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="APPROVED" Caption="APPROVED" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="COMPLIANCE" Caption="FOR COMPLIANCE" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="DISAPPROVED" Caption="DISAPPROVED" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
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
                <dx:TabPage>
                    <ContentCollection>
                        <dx:ContentControl>
                            <dx:ASPxCallbackPanel runat="server" ClientInstanceName="cbpsubgrid">
                                <SettingsLoadingPanel Enabled="false" />
                                <ClientSideEvents EndCallback="function(){ lpmain.Hide(); }" />
                                <PanelCollection>
                                    <dx:PanelContent>
                                        <div class="row">
                                            <div class="col s12">
                                                <div class="col s12">
                                                    <dx:ASPxLabel runat="server" Text="&#xf060;    Back" Font-Bold="false" Font-Size="X-Large" Cursor="pointer" ForeColor="#627085">
                                                        <ClientSideEvents Click='function(){ pcmain.SetActiveTabIndex(0); }' />
                                                    </dx:ASPxLabel>
                                                    <hr />
                                                    <br />
                                                </div>
                                                <div class="col s12" style="margin-left: 15px;">
                                                    <dx:ASPxLabel runat="server" ID="lblrefno" Font-Bold="true" Font-Size="X-Large"></dx:ASPxLabel>
                                                </div>
                                                <div class="col s12" style="margin-left: 15px;">
                                                    <dx:ASPxLabel runat="server" ID="lblcruisename" Font-Bold="false" Font-Size="X-Large" ForeColor="#194569"></dx:ASPxLabel>
                                                </div>
                                                <div class="col s12" style="margin-left: 15px;">
                                                    <dx:ASPxLabel runat="server" ID="lblrepname" Font-Bold="false" Font-Size="X-Large" ForeColor="#194569"></dx:ASPxLabel>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row">
                                            <div class="col s12">
                                                <dx:ASPxGridView runat="server" ID="gvsublist" ClientInstanceName="gvsublist" DataSourceID="sqlsublist" OnCustomColumnDisplayText="gvsublist_CustomColumnDisplayText">
                                                    <ClientSideEvents CustomButtonClick="gridclicksub" />
                                                    <Paddings Padding="19" />
                                                    <Images>
                                                        <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                                    </Images>
                                                    <SettingsLoadingPanel ImagePosition="Top" Mode="ShowOnStatusBar" />
                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                                    <SettingsBehavior AllowFocusedRow="true" EnableRowHotTrack="true" />
                                                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10" ShowEmptyDataRows="true"></SettingsPager>
                                                    <SettingsSearchPanel CustomEditorID="txtSearch2" />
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
                                                                        <dx:ASPxButtonEdit ID="txtSearch2" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search using Applic #, Reference #, or OPS #" Width="300px"></dx:ASPxButtonEdit>
                                                                    </Template>
                                                                </dx:GridViewToolbarItem>
                                                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                            </Items>
                                                        </dx:GridViewToolbar>
                                                    </Toolbars>
                                                    <Columns>
                                                        <dx:GridViewDataTextColumn FieldName="LASTNAME" Caption="LASTNAME" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="FIRSTNAME" Caption="FIRSTNAME" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="MIDDLENAME" Caption="MIDDLENAME" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="COUNTRY" Caption="CITIZENSHIP" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataDateColumn FieldName="BIRTHDATE" Caption="BIRTHDATE" CellStyle-HorizontalAlign="Center"></dx:GridViewDataDateColumn>
                                                        <dx:GridViewDataTextColumn FieldName="GENDER" Caption="GENDER" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataDateColumn FieldName="PASSPORT_NO" Caption="PASSPORT NO." CellStyle-HorizontalAlign="Center"></dx:GridViewDataDateColumn>
                                                        <dx:GridViewDataTextColumn FieldName="STATUS" Caption="STATUS" CellStyle-HorizontalAlign="Center">
                                                            <Settings AllowHeaderFilter="True" />
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewCommandColumn Caption=" ">
                                                            <CustomButtons>
                                                                <dx:GridViewCommandColumnCustomButton Text="&#xf002; Search Records" Styles-FocusRectStyle-Font-Size="Large">
                                                                </dx:GridViewCommandColumnCustomButton>
                                                            </CustomButtons>
                                                        </dx:GridViewCommandColumn>
                                                    </Columns>
                                                </dx:ASPxGridView>
                                            </div>
                                        </div>
                                    </dx:PanelContent>
                                </PanelCollection>
                            </dx:ASPxCallbackPanel>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:TabPage>
                <dx:TabPage>
                    <ContentCollection>
                        <dx:ContentControl>
                            <dx:ASPxCallbackPanel runat="server" ClientInstanceName="cbpdetails">
                                <SettingsLoadingPanel Enabled="false" />
                                <ClientSideEvents EndCallback="function(){ lpmain.Hide(); }" />
                                <PanelCollection>
                                    <dx:PanelContent>
                                        <div class="row">
                                            <div class="col s12">
                                                <div class="col s12">
                                                    <dx:ASPxLabel runat="server" Text="&#xf060;    Back" Font-Bold="false" Font-Size="X-Large" Cursor="pointer" ForeColor="#627085">
                                                        <ClientSideEvents Click='function(){ pcmain.SetActiveTabIndex(1); }' />
                                                    </dx:ASPxLabel>
                                                    <hr />
                                                    <br />
                                                </div>
                                                <div class="col s10">
                                                    <div class="col s12" style="margin-left: 15px;">
                                                        <dx:ASPxLabel runat="server" ID="lblfullname" Font-Bold="true" Font-Size="Large"></dx:ASPxLabel>
                                                    </div>
                                                    <div class="col s12" style="margin-left: 15px;">
                                                        <dx:ASPxLabel runat="server" ID="lblcitz" Font-Bold="true" Font-Size="Large"></dx:ASPxLabel>
                                                    </div>
                                                    <div class="col s12" style="margin-left: 15px;">
                                                        <dx:ASPxLabel runat="server" ID="lblbday" Font-Bold="true" Font-Size="Large"></dx:ASPxLabel>
                                                    </div>
                                                    <div class="col s12" style="margin-left: 15px;">
                                                        <dx:ASPxLabel runat="server" ID="lblgender" Font-Bold="true" Font-Size="Large"></dx:ASPxLabel>
                                                    </div>
                                                    <div class="col s12" style="margin-left: 15px;">
                                                        <dx:ASPxLabel runat="server" ID="lblppnum" Font-Bold="true" Font-Size="Large"></dx:ASPxLabel>
                                                    </div>
                                                    <div class="col s12" style="margin-left: 15px;">
                                                        <br />
                                                        <dx:ASPxLabel runat="server" Text="&#xf0c5; View Application Files" Font-Bold="true" Font-Size="Large" ForeColor="#005aab" Cursor="pointer">
                                                            <ClientSideEvents Click="function() { ppcfiles.Show(); }" />
                                                        </dx:ASPxLabel>
                                                    </div>
                                                </div>
                                                <div class="col s2">
                                                    <div class="col s12" style="padding-bottom:10px;">
                                                        <dx:ASPxButton runat="server" Text="Approve" Width="100%" AutoPostBack="false">
                                                            <ClientSideEvents Click="function(){ ppconfirm.Show() }" />
                                                        </dx:ASPxButton>
                                                    </div>
                                                    <div class="col s12" style="padding-bottom:10px;">
                                                        <dx:ASPxButton runat="server" Text="Compliance" Width="100%" BackColor="#b2b333" AutoPostBack="false">
                                                            <ClientSideEvents Click="function(){ ppconfirm.Show() }" />
                                                        </dx:ASPxButton>
                                                    </div>
                                                    <div class="col s12" style="padding-bottom:10px;">
                                                        <dx:ASPxButton runat="server" Text="Disapprove" Width="100%" BackColor="#bb5555" AutoPostBack="false">
                                                            <ClientSideEvents Click="function(){ ppconfirm.Show() }" />
                                                        </dx:ASPxButton>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row">
                                            <div class="col s12" style="padding-top:20px">
                                                <dx:ASPxPageControl runat="server" Width="100%" TabAlign="Justify">
                                                    <TabPages>
                                                        <dx:TabPage Text="&#xf03a; Dero Records">
                                                            <TabStyle Font-Size="X-Large"></TabStyle>
                                                            <ContentCollection>
                                                                <dx:ContentControl>
                                                                    <dx:ASPxGridView runat="server" ID="gvdero">
                                                                        <Paddings Padding="19" />
                                                                        <Images>
                                                                            <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                        </Images>
                                                                        <SettingsLoadingPanel ImagePosition="Top" Mode="ShowOnStatusBar" />
                                                                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                                                        <SettingsBehavior AllowFocusedRow="true" EnableRowHotTrack="true" />
                                                                        <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10" ShowEmptyDataRows="true"></SettingsPager>
                                                                        <SettingsSearchPanel CustomEditorID="txtSearch3" />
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
                                                                                            <dx:ASPxButtonEdit ID="txtSearch3" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search using Applic #, Reference #, or OPS #" Width="300px"></dx:ASPxButtonEdit>
                                                                                        </Template>
                                                                                    </dx:GridViewToolbarItem>
                                                                                    <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                </Items>
                                                                            </dx:GridViewToolbar>
                                                                        </Toolbars>
                                                                        <Columns>
                                                                            <dx:GridViewDataTextColumn FieldName="CTRL_NO" Caption="CTRL NO."></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="DERO_TYPE" Caption="DERO TYPE"></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="DERO_STATUS" Caption="STATUS"></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="SURNAME" Caption="LASTNAME"></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="FIRSTNAME" Caption="FIRSTNAME"></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="MIDDLENAME" Caption="MIDDLENAME"></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataDateColumn FieldName="BIRTHDATE" Caption="BIRTHDATE"></dx:GridViewDataDateColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="PASSPORT_NO" Caption="PASSPORT NO."></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="ORD_REF_NO" Caption="ORDER REF NO."></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="SCORE" Caption="SCORE"></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="PPHIT" Caption="PASSPORT HIT"></dx:GridViewDataTextColumn>
                                                                        </Columns>
                                                                    </dx:ASPxGridView>
                                                                </dx:ContentControl>
                                                            </ContentCollection>
                                                        </dx:TabPage>
                                                        <dx:TabPage Text="&#xf03a; Interpol Records">
                                                            <TabStyle Font-Size="X-Large"></TabStyle>
                                                            <ContentCollection>
                                                                <dx:ContentControl>
                                                                </dx:ContentControl>
                                                            </ContentCollection>
                                                        </dx:TabPage>
                                                        <dx:TabPage Text="&#xf03a; Interpol Records">
                                                            <TabStyle Font-Size="X-Large"></TabStyle>
                                                            <ContentCollection>
                                                                <dx:ContentControl>
                                                                </dx:ContentControl>
                                                            </ContentCollection>
                                                        </dx:TabPage>
                                                    </TabPages>
                                                </dx:ASPxPageControl>
                                            </div>
                                        </div>
                                    </dx:PanelContent>
                                </PanelCollection>
                            </dx:ASPxCallbackPanel>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:TabPage>
            </TabPages>
        </dx:ASPxPageControl>
    </div>

    <dx:ASPxPopupControl ClientInstanceName="ppcfiles" runat="server" ShowOnPageLoad="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="&#xf0c5; File Attachments" Modal="true" Width="1000px" Height="900px" ShowCloseButton="false" ScrollBars="Auto">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <div class="row">
                    <div class="col s12">
                        <div class="col s12" style="margin-bottom:20px;">
                            <dx:ASPxComboBox runat="server" ID="cmbfiles" ClientInstanceName="cmbfiles" TextField="FILENAME" ValueField="ID" Height="100%" DataSourceID="sqlfiles">
                                <ClientSideEvents SelectedIndexChanged='function(){ hfvalues.Set("filename", cmbfiles.GetValue()); cbpfiles.PerformCallback(); }' />
                            </dx:ASPxComboBox>
                        </div>
                        <div class="col s12">
                            <dx:ASPxCallbackPanel runat="server" ID="cbpfiles" ClientInstanceName="cbpfiles" OnCallback="cbpfiles_Callback">
                                <ClientSideEvents BeginCallback="function(){  lpmain.Show(); }" EndCallback="function(){  lpmain.Hide(); }"/>
                                <SettingsLoadingPanel Enabled="false" />
                                <PanelCollection>
                                    <dx:PanelContent>
                                        <kantutan:PdfViewer ID="viewer" runat="server" />
                                    </dx:PanelContent>
                                </PanelCollection>
                            </dx:ASPxCallbackPanel>
                        </div>
                    </div>
                </div>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <dx:ASPxPopupControl runat="server" ID="ppconfirm" ClientInstanceName="ppconfirm" HeaderText="&#xf29c; Confirm Action" ShowOnPageLoad="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" Modal="true" HeaderStyle-BackColor="#ededed" Border-BorderWidth="0">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <dx:ASPxFormLayout runat="server" ID="c2flmain" ClientInstanceName="c2flmain" Width="600px">
                    <Paddings PaddingLeft="15px" PaddingBottom="20px" />
                    <SettingsItemCaptions Location="Top" />
                    <Items>
                        <dx:LayoutGroup Caption="" ColCount="2" Width="50%" Height="100%" GroupBoxDecoration="None">
                            <SettingsItemCaptions Location="Top" />
                            <Items>
                                <dx:LayoutItem Caption="Remarks:" ColumnSpan="2" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxMemo runat="server" ID="mmcancel" ClientInstanceName="mmcancel" Rows="5" MaxLength="600"></dx:ASPxMemo>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                        <dx:LayoutGroup Caption="" ColumnCount="2" GroupBoxDecoration="None">
                            <Items>
                                <dx:EmptyLayoutItem ColumnSpan="1" Width="95%"></dx:EmptyLayoutItem>
                                <dx:LayoutItem Caption="" ColumnSpan="1" Width="5%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxButton runat="server" Text="&#xf058; Submit" Width="100%" Height="30px" AutoPostBack="false">
                                            </dx:ASPxButton>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <asp:SqlDataSource ID="sqlmainlist" runat="server" ConnectionString='<%$ ConnectionStrings:VAIS2TEST %>' ProviderName='<%$ ConnectionStrings:VAIS2TEST.ProviderName %>'
        SelectCommand="SELECT A.REF_NO, B.LASTNAME || ' ' || B.FIRSTNAME || ' ' || B.MIDDLENAME AS NAME, C.VESSEL_NAME, C.DURATION_OF_STAY, C.APP_COUNT, C.EVALUATION, C.APPROVED, C.COMPLIANCE, C.DISAPPROVED, A.CREATED FROM APPS A
INNER JOIN BI_ESERVICES.PROFILE_INFORMATION B ON A.PROFILE_ID = B.USER_ID
LEFT JOIN (SELECT DISTINCT REFERENCE_NO, VESSEL_NAME, DURATION_OF_STAY, COUNT(0) AS APP_COUNT, SUM(CASE WHEN STATUS = '0' THEN 1 ELSE 0 END) AS EVALUATION, SUM(CASE WHEN STATUS = '1' THEN 1 ELSE 0 END) AS APPROVED, SUM(CASE WHEN STATUS = '2' THEN 1 ELSE 0 END) AS COMPLIANCE, SUM(CASE WHEN STATUS = '3' THEN 1 ELSE 0 END) AS DISAPPROVED FROM CRUISE_VISA_MAIN GROUP BY REFERENCE_NO, VESSEL_NAME, DURATION_OF_STAY) C ON A.REF_NO = C.REFERENCE_NO
WHERE A.APPTYPE_ID = '800' AND A.STATUS = '1'"></asp:SqlDataSource>
    <asp:SqlDataSource ID="sqlsublist" runat="server" ConnectionString='<%$ ConnectionStrings:VAIS2TEST %>' ProviderName='<%$ ConnectionStrings:VAIS2TEST.ProviderName %>'
        SelectCommand="SELECT LASTNAME, FIRSTNAME, MIDDLENAME, COUNTRY, BIRTHDATE, GENDER, PASSPORT_NO, STATUS FROM CRUISE_VISA_MAIN A
WHERE REFERENCE_NO = :REF_NO">
        <SelectParameters>
            <asp:Parameter Name="REF_NO" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="sqlfiles" runat="server" ConnectionString='<%$ ConnectionStrings:VAIS2TEST %>' ProviderName='<%$ ConnectionStrings:VAIS2TEST.ProviderName %>' SelectCommand="SELECT ID, FILE_NAME AS FILENAME FROM BI_ESERVICES.EFORMS_VC_DOCUMENTS WHERE REFERENCE_NO = : REFNO">
        <SelectParameters>
            <asp:Parameter Name="REFNO" Type="String" DefaultValue="BI23020F57123"/>
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
