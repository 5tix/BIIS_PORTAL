<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage-action-steps.aspx.cs" Inherits="BIIS_PORTAL.stratplan.manage_action_steps" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function insertnewbiplan() {
            if (cmbdojstrat1.GetText() != "" && cmbdojstrat2.GetText() != "" && cmbdojstrat3.GetText() != "" && mactionstep.GetText() != "" && detimeline.GetText() != "") {
                cbinsertnewbiplan.PerformCallback();
                gvactionstep.Refresh();
            } else {
                alert("Please fill-up required field.");
            }
        }

        function selectoffice() {
            if (cmbcluster.GetText() != "" && cmboffice.GetText() != "") {
                ppcoffice.Hide();
                lblofficename.SetText('&#xf013; ' + cmboffice.GetText());
                cbchangeoffice.PerformCallback();
                cmbdojstrat2.SetValue(null);
                cbdojstrat.PerformCallback();
                cmbdojstrat3.SetValue(null);
                cbdojstrat2.PerformCallback();
                gvactionstep.Refresh();
            } else {
                alert("Please fill-up required field.");
            }
        }

         function gethf(s, e) {
            s.StartEditRow(e.visibleIndex);
            gvactionstep.GetRowValues(gvactionstep.GetFocusedRowIndex(), 'SI1', OnGetRowValuesSI1);
        }

        function OnGetRowValuesSI1(values) {
            hfsp1.Set('hfsp1', values);
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <%--HIDDEN FIELDS %>--%>
    <dx:ASPxHiddenField runat="server" ID="hfsp1" ClientInstanceName="hfsp1"></dx:ASPxHiddenField>

    <%--MANAGE OFFICE SELECTION--%>
    <div>
        <div class="col s12 row" style="height: 100%; padding-left: 30px">
            <br />
            <dx:ASPxLabel runat="server" ID="lblofficename" ClientInstanceName="lblofficename" Text="&#xf013; OFFICE NAME" Font-Bold="true" Font-Size="Large" Cursor="pointer">
                <ClientSideEvents Click="function(){ ppcoffice.Show(); }" />
            </dx:ASPxLabel>
        </div>
    </div>
    <dx:ASPxPopupControl runat="server" ID="ppcoffice" ClientInstanceName="ppcoffice" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowOnPageLoad="true" HeaderText="Select Office" Modal="true" Width="500px" ShowCloseButton="false">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <div style="padding-left: 25px; padding-bottom: 30px;">
                    <div class="col s12 row">
                        <dx:ASPxComboBox runat="server" ID="cmbcluster" ClientInstanceName="cmbcluster" Caption="Cluster" CaptionSettings-Position="Top" DataSourceID="sqlcluster" TextField="CLUSTER_NAME" ValueField="CLUSTER_ID" Width="100%">
                            <ClientSideEvents SelectedIndexChanged="function(){ cmboffice.SetValue(null); cbclusteroffice.PerformCallback(); }" />
                            <ValidationSettings ErrorDisplayMode="None">
                                <RequiredField IsRequired="true" />
                            </ValidationSettings>
                        </dx:ASPxComboBox>
                        <asp:SqlDataSource ID="sqlcluster" runat="server" ConnectionString='<%$ ConnectionStrings:BI_STRATPLAN %>' ProviderName='<%$ ConnectionStrings:BI_STRATPLAN.ProviderName %>' SelectCommand="SELECT CLUSTER_ID, CLUSTER_NAME FROM CLUSTER_LKP"></asp:SqlDataSource>
                    </div>
                    <div class="col s12 row">
                        <dx:ASPxCallbackPanel runat="server" ID="cbclusteroffice" ClientInstanceName="cbclusteroffice" OnCallback="cbclusteroffice_Callback">
                            <SettingsLoadingPanel Enabled="false" />
                            <PanelCollection>
                                <dx:PanelContent>
                                    <dx:ASPxComboBox runat="server" ID="cmboffice" ClientInstanceName="cmboffice" Caption="Division/Section/Unit" CaptionSettings-Position="Top" DataSourceID="sqloffice" TextField="SECTION_NAME" ValueField="SECTION_ID" Width="100%">
                                        <ValidationSettings ErrorDisplayMode="None">
                                            <RequiredField IsRequired="true" />
                                        </ValidationSettings>
                                    </dx:ASPxComboBox>
                                    <asp:SqlDataSource ID="sqloffice" runat="server" ConnectionString='<%$ ConnectionStrings:BI_STRATPLAN %>' ProviderName='<%$ ConnectionStrings:BI_STRATPLAN.ProviderName %>' SelectCommand="SELECT SECTION_ID, SECTION_NAME FROM SECTION_LKP WHERE CLUSTER_PARENT = :CLUSTER_PARENT">
                                        <SelectParameters>
                                            <asp:Parameter Name="CLUSTER_PARENT" Type="String"></asp:Parameter>
                                        </SelectParameters>
                                    </asp:SqlDataSource>
                                </dx:PanelContent>
                            </PanelCollection>
                        </dx:ASPxCallbackPanel>
                    </div>
                    <div class="col s12 row">
                        <dx:ASPxDateEdit runat="server" ID="deyear" ClientInstanceName="deyear" Caption="Year" PickerType="Years" CaptionSettings-Position="Top" Width="100%">
                            <ValidationSettings ErrorDisplayMode="None">
                                <RequiredField IsRequired="true" />
                            </ValidationSettings>
                        </dx:ASPxDateEdit>
                    </div>
                    <div class="col s12 row">
                        <div class="pull-right">
                            <dx:ASPxButton runat="server" AutoPostBack="false" Text="&#xf05d; Select">
                                <ClientSideEvents Click="selectoffice" />
                            </dx:ASPxButton>
                        </div>
                    </div>
                </div>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>
    <dx:ASPxCallback runat="server" ID="cbchangeoffice" ClientInstanceName="cbchangeoffice"></dx:ASPxCallback>

    <%--MANAGE STRAT PLAN FORM--%>
    <div class="col s12 container" style="padding-left: 30px; padding-right: 30px">
        <%--CALLBACK INSERT STRATPLAN--%>
        <dx:ASPxCallback runat="server" ID="cbinsertnewbiplan" ClientInstanceName="cbinsertnewbiplan" OnCallback="cbinsertnewbiplan_Callback"></dx:ASPxCallback>
        <%--ROUND PANEL--%>
        <dx:ASPxRoundPanel runat="server" Width="100%" ShowCollapseButton="true" HeaderText="New Action Step" AllowCollapsingByHeaderClick="true" Collapsed="true">
            <PanelCollection>
                <dx:PanelContent>
                    <dx:ASPxFormLayout runat="server" ID="flmain" ClientInstanceName="flmain" Width="100%">
                        <Items>
                            <dx:LayoutGroup ColCount="3" Caption="DOJ STRATEGY">
                                <SettingsItemCaptions Location="Top" />
                                <Items>
                                    <dx:LayoutItem Caption="DOJ STRATEGY">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <%--DOJ STRAT COMBO BOX--%>
                                                <dx:ASPxComboBox runat="server" ID="cmbdojstrat1" ClientInstanceName="cmbdojstrat1" DataSourceID="sqldojstrat1" TextField="STRAT_NAME" ValueField="STRAT_ID" Width="100%">
                                                    <ClientSideEvents SelectedIndexChanged="function(){ cmbdojstrat2.SetValue(null); cbdojstrat.PerformCallback(); cmbdojstrat3.SetValue(null); cbdojstrat2.PerformCallback(); }" />
                                                    <ValidationSettings ErrorDisplayMode="None">
                                                        <RequiredField IsRequired="true" />
                                                    </ValidationSettings>
                                                </dx:ASPxComboBox>
                                                <asp:SqlDataSource ID="sqldojstrat1" runat="server" ConnectionString='<%$ ConnectionStrings:BI_STRATPLAN %>' ProviderName='<%$ ConnectionStrings:BI_STRATPLAN.ProviderName %>' SelectCommand="SELECT STRAT_ID, STRAT_ID ||' ' || STRAT_NAME AS STRAT_NAME FROM DOJ_STRAT_LKP ORDER BY STRAT_ID"></asp:SqlDataSource>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="(SUB) DOJ STRATEGY">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <%--DOJ STRAT SUB COMBO BOX--%>
                                                <dx:ASPxCallbackPanel runat="server" ID="cbdojstrat" ClientInstanceName="cbdojstrat" OnCallback="cbdojstrat_Callback">
                                                    <SettingsLoadingPanel Enabled="false" />
                                                    <PanelCollection>
                                                        <dx:PanelContent>
                                                            <dx:ASPxComboBox runat="server" ID="cmbdojstrat2" ClientInstanceName="cmbdojstrat2" DataSourceID="sqldojstrat2" TextField="STRAT_NAME" ValueField="STRAT_ID" Width="100%">
                                                                <ClientSideEvents SelectedIndexChanged="function(){ cmbdojstrat3.SetValue(null); cbdojstrat2.PerformCallback(); }" />
                                                                <ValidationSettings ErrorDisplayMode="None">
                                                                    <RequiredField IsRequired="true" />
                                                                </ValidationSettings>
                                                            </dx:ASPxComboBox>
                                                            <asp:SqlDataSource ID="sqldojstrat2" runat="server" ConnectionString='<%$ ConnectionStrings:BI_STRATPLAN %>' ProviderName='<%$ ConnectionStrings:BI_STRATPLAN.ProviderName %>' SelectCommand="SELECT STRAT_ID, STRAT_PARENT || UPPER(STRAT_SEQ) || ' ' || STRAT_NAME AS STRAT_NAME FROM DOJ_STRAT_SUB_LKP WHERE STRAT_PARENT = :STRAT_PARENT ORDER BY STRAT_NAME">
                                                                <SelectParameters>
                                                                    <asp:Parameter Name="STRAT_PARENT" Type="String"></asp:Parameter>
                                                                </SelectParameters>
                                                            </asp:SqlDataSource>
                                                        </dx:PanelContent>
                                                    </PanelCollection>
                                                </dx:ASPxCallbackPanel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="BI PLAN">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <%--BI PLAN COMBO BOX--%>
                                                <dx:ASPxCallbackPanel runat="server" ID="cbdojstrat2" ClientInstanceName="cbdojstrat2" OnCallback="cbdojstrat2_Callback">
                                                    <SettingsLoadingPanel Enabled="false" />
                                                    <PanelCollection>
                                                        <dx:PanelContent>
                                                            <dx:ASPxComboBox runat="server" ID="cmbdojstrat3" ClientInstanceName="cmbdojstrat3" DataSourceID="sqldojstrat3" TextField="STRAT_NAME" ValueField="STRAT_ID" Width="100%">
                                                                <ValidationSettings ErrorDisplayMode="None">
                                                                    <RequiredField IsRequired="true" />
                                                                </ValidationSettings>
                                                            </dx:ASPxComboBox>
                                                            <asp:SqlDataSource ID="sqldojstrat3" runat="server" ConnectionString='<%$ ConnectionStrings:BI_STRATPLAN %>' ProviderName='<%$ ConnectionStrings:BI_STRATPLAN.ProviderName %>' SelectCommand="SELECT STRAT_ID, BI_PLAN AS STRAT_NAME FROM BI_PLAN WHERE STRAT_PARENT = :STRAT_PARENT AND STRAT_PARENT_SUB = :STRAT_PARENT_SUB AND OFFICE_ID = :OFFICE_ID ORDER BY STRAT_NAME">
                                                                <SelectParameters>
                                                                    <asp:Parameter Name="STRAT_PARENT" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="STRAT_PARENT_SUB" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="OFFICE_ID" Type="String"></asp:Parameter>
                                                                </SelectParameters>
                                                            </asp:SqlDataSource>
                                                        </dx:PanelContent>
                                                    </PanelCollection>
                                                </dx:ASPxCallbackPanel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                </Items>
                            </dx:LayoutGroup>
                            <dx:LayoutGroup Caption="ACTION STEP">
                                <SettingsItemCaptions Location="Top" />
                                <Items>
                                    <dx:LayoutItem Caption="Max character: 500">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxMemo runat="server" ID="mactionstep" ClientInstanceName="mactionstep" Rows="5" MaxLength="500">
                                                    <ValidationSettings ErrorDisplayMode="None">
                                                        <RequiredField IsRequired="true" />
                                                    </ValidationSettings>
                                                </dx:ASPxMemo>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                </Items>
                            </dx:LayoutGroup>
                            <dx:LayoutGroup ColCount="2" Caption="Details">
                                <SettingsItemCaptions Location="Top" />
                                <Items>
                                    <dx:LayoutItem Caption="TARGET OF THE ACTION STEP" ColSpan="2">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxMemo runat="server" ID="mtarget" ClientInstanceName="mtarget" Rows="5" MaxLength="500"></dx:ASPxMemo>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="OFFICE/S RESPONSIBLE">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxTextBox runat="server" ID="tboffices" ClientInstanceName="tboffices" Width="100%"></dx:ASPxTextBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="COMMITTED TIMELINE">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxDateEdit runat="server" ID="detimeline" ClientInstanceName="detimeline" Width="100%" AllowNull="false">
                                                     <ValidationSettings ErrorDisplayMode="None">
                                                        <RequiredField IsRequired="true" />
                                                    </ValidationSettings>
                                                </dx:ASPxDateEdit>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="PERCENTAGE OF COMPLETION" Width="50%">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxSpinEdit runat="server" ID="seprogress" ClientInstanceName="seprogress" MinValue="0" MaxValue="100" Number="0" AllowNull="false">
                                                </dx:ASPxSpinEdit>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="STATUS" Width="50%">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxComboBox runat="server" ID="cmb2ndstatus" ClientInstanceName="cmb2ndstatus" DataSourceID="editsql2ndstatus" TextField="STATUS_NAME" ValueField="STATUS_ID" Width="100%" SelectedIndex="0" AllowNull="false">
                                                    <ValidationSettings ErrorDisplayMode="None">
                                                        <RequiredField IsRequired="true" />
                                                    </ValidationSettings>
                                                </dx:ASPxComboBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="JUSTIFICATION OF STATUS/REMARKS" ColSpan="2">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxMemo runat="server" ID="mjustification" ClientInstanceName="mjustification" Rows="5" MaxLength="500"></dx:ASPxMemo>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                   <%--<dx:LayoutItem Caption="FILE ATTACHMENT" Width="50%">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                  <dx:ASPxUploadControl runat="server" ID="ucnewjustify" ClientInstanceName="ucnewjustify" ShowProgressPanel="true" FileUploadMode="OnPageLoad" OnFileUploadComplete="ucnewjustify_FileUploadComplete">
                                                    <ClientSideEvents FileUploadComplete="function(){ spogridmain.Refresh(); cbpnew3.PerformCallback(); }" />
                                                </dx:ASPxUploadControl>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>--%>
                                </Items>
                            </dx:LayoutGroup>
                            <dx:LayoutGroup Caption="">
                                <Items>
                                    <dx:LayoutItem Caption="" ColSpan="1">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <div class="pull-right">
                                                    <dx:ASPxButton runat="server" ID="btnbiplan" ClientInstanceName="btnbiplan" AutoPostBack="false" Text="&#xf0c7; Save">
                                                        <ClientSideEvents Click="insertnewbiplan" />
                                                    </dx:ASPxButton>
                                                </div>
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
    </div>

    <%--MANAGE STRAT PLAN GRIDVIEW--%>
    <div class="col s12 row" style="height: 100%">
        <dx:ASPxGridView runat="server" ID="gvactionstep" ClientInstanceName="gvactionstep" DataSourceID="sqlactionstep" KeyFieldName="STRAT_ID" OnRowUpdating="gvactionplan_RowUpdating" OnRowDeleting="gvactionplan_RowDeleting" OnCellEditorInitialize="gvactionstep_CellEditorInitialize" OnHtmlDataCellPrepared="gvactionstep_HtmlDataCellPrepared">
            <ClientSideEvents CustomButtonClick="gethf" />
            <Paddings Padding="19" />
            <Images>
                <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
            </Images>
            <EditFormLayoutProperties>
                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                <SettingsItemCaptions VerticalAlign="Middle" />
            </EditFormLayoutProperties>
            <SettingsLoadingPanel ImagePosition="Top" />
            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
            <SettingsBehavior AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AutoExpandAllGroups="true"/>
            <SettingsCommandButton>
                <CancelButton Text=" Cancel">
                    <Styles>
                        <Style CssClass="fa fa-times orange-text pull-right"></Style>
                    </Styles>
                </CancelButton>
                <DeleteButton Text="&#xf056;">
                    <Styles>
                        <Style CssClass="red-text" Font-Size="Large"></Style>
                    </Styles>
                </DeleteButton>
                <EditButton Text="&#xf044;">
                    <Styles>
                        <Style Font-Size="Large"></Style>
                    </Styles>
                </EditButton>
                <NewButton Text=" ">
                    <Styles>
                        <Style CssClass="fa fa-2x fa-plus-square"></Style>
                    </Styles>
                </NewButton>
                <UpdateButton Text=" Save">
                    <Styles>
                        <Style CssClass="fa fa-save pull-right"></Style>
                    </Styles>
                </UpdateButton>
            </SettingsCommandButton>
            <SettingsEditing Mode="EditForm" EditFormColumnCount="2"></SettingsEditing>
            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="20">
                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
            </SettingsPager>
            <SettingsPopup>
                <HeaderFilter Height="350" Width="250" />
            </SettingsPopup>
            <SettingsSearchPanel CustomEditorID="txtSearch" />
            <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
            <Styles>
                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                <SearchPanel CssClass="col l4 s12"></SearchPanel>
                <GroupRow CssClass="lighten-3 black-text" Font-Bold="true"></GroupRow>
            </Styles>
            <SettingsPager Mode="ShowPager">
                <PageSizeItemSettings ShowAllItem="true"></PageSizeItemSettings>
            </SettingsPager>
            <Toolbars>
                <dx:GridViewToolbar   Visible="true">
                    <Items>
                        <dx:GridViewToolbarItem>
                            <Template>
                                <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..." Height="68px"></dx:ASPxButtonEdit>
                            </Template>
                        </dx:GridViewToolbarItem>
                        <dx:GridViewToolbarItem Command="Delete" DisplayMode="Image" />
                        <dx:GridViewToolbarItem Command="FullExpand" BeginGroup="true" DisplayMode="Image" />
                        <dx:GridViewToolbarItem Command="FullCollapse" DisplayMode="Image" />
                        <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                    </Items>
                </dx:GridViewToolbar>
            </Toolbars>
            <Settings GroupFormat="{1}" ShowColumnHeaders="true" />
            <Columns>
                <dx:GridViewDataTextColumn FieldName="STRAT_ID" Visible="false" SortIndex="3" SortOrder="Ascending">
                    <EditFormSettings Visible="False" />
                </dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="SI1" Visible="false">
                    <EditFormSettings Visible="False" />
                </dx:GridViewDataTextColumn>
                 <dx:GridViewDataTextColumn FieldName="STRAT_SUB_ID" Visible="false">
                    <EditFormSettings Visible="False" />
                </dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="STRAT_PLAN" Caption="DOJ Strategy" SortIndex="0" SortOrder="Ascending" GroupIndex="0" Settings-AllowHeaderFilter="True">
                    <EditFormSettings Visible="False" />
                </dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="STRAT_SUB" Caption="DOJ Strategy" SortIndex="1" SortOrder="Ascending" GroupIndex="1" Settings-AllowHeaderFilter="True">
                    <EditFormSettings Visible="False" />
                </dx:GridViewDataTextColumn>
                <dx:GridViewDataComboBoxColumn FieldName="BI_PARENT" Caption="BI Plan" GroupIndex="2">
                    <PropertiesComboBox DataSourceID="editsqlbiplan" TextField="BI_PLAN" ValueField="STRAT_ID"></PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataTextColumn FieldName="ACTION_STEP" Caption="Action Step"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="TARGET_RESULT" Caption="Target of Action Step"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="OFFICE_RESPONSIBLE" Caption="Office/s Responsible"></dx:GridViewDataTextColumn>
                <dx:GridViewDataDateColumn FieldName="DEADLINE" Caption="Deadline">
                    <PropertiesDateEdit AllowNull="false"></PropertiesDateEdit>
                </dx:GridViewDataDateColumn>
                <dx:GridViewDataSpinEditColumn FieldName="PERC_COMP" Caption="Progress">
                     <PropertiesSpinEdit AllowNull="false" MinValue="0" MaxValue="100">
                    </PropertiesSpinEdit>
                </dx:GridViewDataSpinEditColumn>
                <dx:GridViewDataComboBoxColumn FieldName="STATUS_2" Caption="Status">
                    <PropertiesComboBox DataSourceID="editsql2ndstatus" TextField="STATUS_NAME" ValueField="STATUS_ID"></PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="Remarks"></dx:GridViewDataTextColumn>
                 <dx:GridViewCommandColumn>
                    <CustomButtons>
                        <dx:GridViewCommandColumnCustomButton Text="&#xf044;" Styles-FocusRectStyle-Font-Size="Large">
                        </dx:GridViewCommandColumnCustomButton>
                    </CustomButtons>
                </dx:GridViewCommandColumn>
            </Columns>
        </dx:ASPxGridView>
    </div>
    <asp:SqlDataSource ID="sqlactionstep" runat="server" ConnectionString='<%$ ConnectionStrings:BI_STRATPLAN %>' ProviderName='<%$ ConnectionStrings:BI_STRATPLAN.ProviderName %>'
        UpdateCommand="UPDATE ACTION_STEPS SET BI_PARENT = :BI_PARENT, ACTION_STEP = :ACTION_STEP, TARGET_RESULT = :TARGET_RESULT, OFFICE_RESPONSIBLE = :OFFICE_RESPONSIBLE, DEADLINE = :DEADLINE, PERC_COMP = :PERC_COMP, REMARKS = :REMARKS, STATUS_2 = :STATUS_2 WHERE STRAT_ID = :STRAT_ID"
        DeleteCommand="DELETE FROM ACTION_STEPS WHERE STRAT_ID = :STRAT_ID">
        <SelectParameters>
            <asp:Parameter Name="OFFICE_ID" Type="String"></asp:Parameter>
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="BI_PARENT" Type="String"></asp:Parameter>
            <asp:Parameter Name="ACTION_STEP" Type="String"></asp:Parameter>
            <asp:Parameter Name="TARGET_RESULT" Type="String"></asp:Parameter>
            <asp:Parameter Name="OFFICE_RESPONSIBLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="DEADLINE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="PERC_COMP" Type="String"></asp:Parameter>
            <asp:Parameter Name="REMARKS" Type="String"></asp:Parameter>
            <asp:Parameter Name="STATUS_2" Type="String"></asp:Parameter>
            <asp:Parameter Name="STRAT_ID" Type="String"></asp:Parameter>
        </UpdateParameters>
        <DeleteParameters>
            <asp:Parameter Name="STRAT_ID" Type="String"></asp:Parameter>
        </DeleteParameters>
    </asp:SqlDataSource>

    <%--DATA SOURCES--%>
    <asp:SqlDataSource ID="editsqlbiplan" runat="server" ConnectionString='<%$ ConnectionStrings:BI_STRATPLAN %>' ProviderName='<%$ ConnectionStrings:BI_STRATPLAN.ProviderName %>' SelectCommand="SELECT STRAT_ID, BI_PLAN FROM BI_PLAN WHERE STRAT_PARENT_SUB = :STRAT_PARENT_SUB ORDER BY STRAT_ID">
        <SelectParameters>
            <asp:Parameter Name="STRAT_PARENT_SUB" Type="String"></asp:Parameter>
        </SelectParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="editsql2ndstatus" runat="server" ConnectionString='<%$ ConnectionStrings:BI_STRATPLAN %>' ProviderName='<%$ ConnectionStrings:BI_STRATPLAN.ProviderName %>' SelectCommand="SELECT * FROM STATUS_2_LKP"></asp:SqlDataSource>
</asp:Content>
