<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="spo-grid-editor.aspx.cs" Inherits="BIIS_PORTAL.spo.spo_grid_editor" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function inserttodatabase() {
            if (cmbnew1.GetText() != "" && cmbnew2.GetText() != "" && mnew1.GetText() != "") {
                if (ucnewjustify.GetText() == "") {
                    cbinsertplan.PerformCallback();
                    spogridmain.Refresh();
                    cbpnew3.PerformCallback();
                } else {
                    ucnewjustify.Upload();
                }
            } else {
                alert("Please fill-up required field.");
            }
        }

        function clearcontentcallback() {
            mnew1.SetText('');
            senewperc.SetText('');
            //cmbnewperc.SetSelectedIndex(-1);
            ucnewjustify.ClearText();
            mnew2.SetText('');
            mnew3.SetText('');
            tbnewoffice.SetText('');
            denewtime.SetText('');
        }

        function openhyperlink(s, e, index) {
            window.open("attachments/" + s.GetText(), '_blank');
        }

        //BATCH UPLOAD FILE
        var browseClicked;
        function estartedit(s, e) {
            spogridmain.GetRowValues(spogridmain.GetFocusedRowIndex(), 'STRAT_ID', OnGetRowValues);
            browseClicked = false;
            hf.Set("visibleIndex", e.visibleIndex);
            var fileNameColumn = s.GetColumnByField("JUSTIFICATION");
            if (!e.rowValues.hasOwnProperty(fileNameColumn.index))
                return;
            var cellInfo = e.rowValues[fileNameColumn.index];

            setTimeout(function () {
                SetUCText(cellInfo.value);
            }, 0);
        }

        function OnGetRowValues(value) {
            var currdate = new Date();
            var tempmonth = currdate.getMonth() + 1;
            var currmonth = tempmonth.toString();
            var currday =  currdate.getDate().toString();
            var curryear =  currdate.getFullYear().toString();
            var currhour =  currdate.getHours().toString();
            var currminute =  currdate.getMinutes().toString();
            var currsecond =  currdate.getSeconds().toString();
            var currmili =  currdate.getMilliseconds().toString();
            var sumtext = currmonth + currday + curryear + currhour + currminute + currsecond + currmili;
            //alert(currmonth + currday + curryear + currhour + currminute + currsecond + currmili);
            hf2.Set("ID", sumtext);
        }

        function eshowconfirm(s, e) {
            e.cancel = browseClicked;
        }
        function euploadcomplete(s, e) {
            spogridmain.batchEditApi.EndEdit();
            spogridmain.batchEditApi.SetCellValue(hf.Get("visibleIndex"), "JUSTIFICATION", e.callbackData);

        }
        function etextchanged(s, e) {
            if (s.GetText()) {
                browseClicked = true;
                s.Upload();
            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div style="padding-left: 30px;">
        <dx:ASPxLabel runat="server" ID="lblheaderofficer" ClientInstanceName="lblheaderoffice" Font-Size="Large"></dx:ASPxLabel>
    </div>

    <dx:ASPxHiddenField runat="server" ID="hf" ClientInstanceName="hf"></dx:ASPxHiddenField>
    <dx:ASPxHiddenField runat="server" ID="hf2" ClientInstanceName="hf2" Item="ID"></dx:ASPxHiddenField>
    <br />
    <div class="col s12 container" style="padding-left: 30px; padding-right: 30px">
        <dx:ASPxRoundPanel runat="server" Width="100%" ShowCollapseButton="true" HeaderText="New Entry Form" AllowCollapsingByHeaderClick="true" Collapsed="true">
            <PanelCollection>
                <dx:PanelContent>
                    <dx:ASPxFormLayout runat="server" ID="flmain" ClientInstanceName="flmain" Width="100%">
                        <Items>
                            <dx:LayoutGroup ColCount="3" Caption="GROUP">
                                <SettingsItemCaptions Location="Top" />
                                <Items>
                                    <dx:LayoutItem Caption="DOJ STRATEGY">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxComboBox runat="server" ID="cmbnew1" ClientInstanceName="cmbnew1" DataSourceID="sqlnewdojparent" TextField="STRAT_NAME" ValueField="STRAT_ID" Width="100%">
                                                    <ClientSideEvents SelectedIndexChanged="function(){ cmbnew2.SetValue(null); cmbnew3.SetValue(null); cbpnew2.PerformCallback(); cbpnew3.PerformCallback(); }" />
                                                    <ValidationSettings ErrorDisplayMode="None">
                                                        <RequiredField IsRequired="true" />
                                                    </ValidationSettings>
                                                </dx:ASPxComboBox>
                                                <asp:SqlDataSource ID="sqlnewdojparent" runat="server" ConnectionString='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT STRAT_ID, STRAT_ID ||' ' || STRAT_NAME AS STRAT_NAME FROM DOJ_STRAT ORDER BY STRAT_ID"></asp:SqlDataSource>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="(SUB) DOJ STRATEGY">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxCallbackPanel runat="server" ID="cbpnew2" ClientInstanceName="cbpnew2" OnCallback="cbpnew2_Callback">
                                                    <SettingsLoadingPanel Enabled="false" />
                                                    <PanelCollection>
                                                        <dx:PanelContent>
                                                            <dx:ASPxComboBox runat="server" ID="cmbnew2" ClientInstanceName="cmbnew2" DataSourceID="sqlnewdojsubparent" TextField="STRAT_NAME" ValueField="STRAT_ID" Width="100%">
                                                                <ClientSideEvents SelectedIndexChanged="function(){ cmbnew3.SetValue(null); cbpnew3.PerformCallback(); }" />
                                                                <ValidationSettings ErrorDisplayMode="None">
                                                                    <RequiredField IsRequired="true" />
                                                                </ValidationSettings>
                                                            </dx:ASPxComboBox>
                                                            <asp:SqlDataSource ID="sqlnewdojsubparent" runat="server" ConnectionString='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT STRAT_ID, STRAT_PARENT || UPPER(STRAT_SEQ) || ' ' || STRAT_NAME AS STRAT_NAME FROM DOJ_SUB_STRAT WHERE STRAT_PARENT = :STRAT_PARENT ORDER BY STRAT_NAME">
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
                                    <dx:LayoutItem Caption="BI PLAN DROPDOWN">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxCallbackPanel runat="server" ID="cbpnew3" ClientInstanceName="cbpnew3" OnCallback="cbpnew3_Callback">
                                                    <ClientSideEvents EndCallback="clearcontentcallback" />
                                                    <SettingsLoadingPanel Enabled="false" />
                                                    <PanelCollection>
                                                        <dx:PanelContent>
                                                            <dx:ASPxComboBox runat="server" ID="cmbnew3" ClientInstanceName="cmbnew3" DataSourceID="sqlnewbiparent" TextField="STRAT_TEXT" ValueField="STRAT_ID" Width="100%" AllowNull="true">
                                                            </dx:ASPxComboBox>
                                                            <asp:SqlDataSource ID="sqlnewbiparent" runat="server" ConnectionString='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT STRAT_ID, STRAT_TEXT FROM STRAT_PLAN WHERE (DOJ_PARENT = :DOJ_PARENT AND DOJ_SUB_PARENT = :DOJ_SUB_PARENT AND BI_PARENT IS NULL) AND OFFICE_ID = :OFFICE_ID ORDER BY STRAT_ID">
                                                                <SelectParameters>
                                                                    <asp:Parameter Name="SQL_DOJ_PARENT" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="SQL_DOJ_SUB_PARENT" Type="String"></asp:Parameter>
                                                                    <asp:SessionParameter Name="OFFICE_ID" SessionField="STRAT_PID" />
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
                            <dx:LayoutGroup Caption="NEW BI PLAN/ACTION STEP">
                                <SettingsItemCaptions Location="Top" />
                                <Items>
                                    <dx:LayoutItem Caption="Max character: 500">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxMemo runat="server" ID="mnew1" ClientInstanceName="mnew1" Rows="5" MaxLength="500">
                                                    <ValidationSettings ErrorDisplayMode="None">
                                                        <RequiredField IsRequired="true" />
                                                    </ValidationSettings>
                                                </dx:ASPxMemo>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                </Items>
                            </dx:LayoutGroup>
                            <dx:LayoutGroup ColCount="2" Caption="Details (ONLY FILL THESE FIELDS UP WHEN ENTERING A NEW ACTION-STEP)">
                                <SettingsItemCaptions Location="Top" />
                                <Items>
                                    <dx:LayoutItem Caption="PERCENTAGE OF COMPLETION" Width="50%">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxSpinEdit runat="server" ID="senewperc" ClientInstanceName="cmbnewperc" MinValue="0" MaxValue="100" Number="0" AllowNull="false"></dx:ASPxSpinEdit>
                                                <%-- <dx:ASPxComboBox runat="server" ID="cmbnewperc" ClientInstanceName="cmbnewperc" SelectedIndex="0" Width="100%" AllowNull="true">
                                                    <Items>
                                                        <dx:ListEditItem Text="Ongoing" Value="0" />
                                                        <dx:ListEditItem Text="Complete" Value="1" />
                                                    </Items>
                                                </dx:ASPxComboBox>--%>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="FILE ATTACHMENT" Width="50%">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxUploadControl runat="server" ID="ucnewjustify" ClientInstanceName="ucnewjustify" ShowProgressPanel="true" FileUploadMode="OnPageLoad" OnFileUploadComplete="ucnewjustify_FileUploadComplete">
                                                    <ClientSideEvents FileUploadComplete="function(){ spogridmain.Refresh(); cbpnew3.PerformCallback(); }" />
                                                </dx:ASPxUploadControl>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="TARGET OF THE ACTION STEP" ColSpan="2">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxMemo runat="server" ID="mnew2" ClientInstanceName="mnew2" Rows="15" MaxLength="500"></dx:ASPxMemo>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="JUSTIFICATION OF STATUS/REMARKS" ColSpan="2">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxMemo runat="server" ID="mnew3" ClientInstanceName="mnew3" Rows="15" MaxLength="500"></dx:ASPxMemo>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="OFFICE/S RESPONSIBLE">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxTextBox runat="server" ID="tbnewoffice" ClientInstanceName="tbnewoffice" Width="100%"></dx:ASPxTextBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="COMMITTED TIMELINE">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxDateEdit runat="server" ID="denewtime" ClientInstanceName="denewtime" Width="100%" AllowNull="true"></dx:ASPxDateEdit>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                </Items>
                            </dx:LayoutGroup>
                            <dx:LayoutGroup Caption="">
                                <Items>
                                    <dx:LayoutItem Caption="" ColSpan="1">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <div class="pull-right">
                                                    <%--<dx:ASPxButton runat="server" ID="btnnew1" ClientInstanceName="btnnew1" AutoPostBack="false" Text="&#xf12d; Clear"></dx:ASPxButton>--%>
                                                    <dx:ASPxButton runat="server" ID="btnnew2" ClientInstanceName="btnnew2" AutoPostBack="false" Text="&#xf0c7; Save">
                                                        <ClientSideEvents Click="inserttodatabase" />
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


    <div class="col s12 row" style="height: 100%">
        <dx:ASPxGridView runat="server" ID="spogridmain" ClientInstanceName="spogridmain" DataSourceID="sqlstratplanmain" KeyFieldName="STRAT_ID" OnRowUpdating="spogridmain_RowUpdating" OnRowDeleting="spogridmain_RowDeleting" OnHtmlRowPrepared="spogridmain_HtmlRowPrepared" OnHtmlDataCellPrepared="spogridmain_HtmlDataCellPrepared">
            <ClientSideEvents BatchEditStartEditing="estartedit" BatchEditConfirmShowing="eshowconfirm" />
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
            <SettingsBehavior AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AutoExpandAllGroups="true" />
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
            <SettingsEditing Mode="Batch" EditFormColumnCount="2"></SettingsEditing>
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
            <Settings GroupFormat="{1}" ShowColumnHeaders="true" />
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
            <Columns>
                <dx:GridViewDataTextColumn FieldName="STRAT_ID" Caption="ID" Visible="false">
                    <EditFormSettings Visible="False" />
                </dx:GridViewDataTextColumn>

                <dx:GridViewDataTextColumn FieldName="DOJ_PARENT" Caption="DOJ Strategy" GroupIndex="0" SortIndex="0" SortOrder="Ascending">
                    <EditFormSettings Visible="False" />
                </dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="DOJ_SUB_PARENT" Caption="DOJ Strategy" GroupIndex="1" SortIndex="1" SortOrder="Ascending">
                    <EditFormSettings Visible="False" />
                </dx:GridViewDataTextColumn>

                <dx:GridViewDataTextColumn FieldName="BI_PARENT" Caption="BI Plan" Settings-AllowCellMerge="True" SortIndex="2" SortOrder="Ascending">
                    <EditFormSettings Visible="False" />
                </dx:GridViewDataTextColumn>

                <dx:GridViewDataTextColumn FieldName="STRAT_TEXT" Caption="Action Step" SortIndex="3" SortOrder="Ascending"></dx:GridViewDataTextColumn>

                <%--<dx:GridViewDataComboBoxColumn FieldName="PERC_COMP" Caption="Status">
                    <PropertiesComboBox AllowNull="true">
                        <Items>
                            <dx:ListEditItem Text="Ongoing" Value="0" />
                            <dx:ListEditItem Text="Complete" Value="1" />
                        </Items>
                    </PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>--%>

                <dx:GridViewDataSpinEditColumn FieldName="PERC_COMP" Caption="Status">
                    <PropertiesSpinEdit AllowNull="true" MinValue="0" MaxValue="100">
                    </PropertiesSpinEdit>
                </dx:GridViewDataSpinEditColumn>

                <dx:GridViewDataTextColumn FieldName="JUSTIFICATION_OF" Caption="Justification"></dx:GridViewDataTextColumn>

                <dx:GridViewDataTextColumn FieldName="JUSTIFICATION" Caption="Attached File">
                    <DataItemTemplate>
                        <dx:ASPxHyperLink runat="server" ID="JUSTLINK" Target="_blank" Text='<%# Eval("JUSTIFICATION") %>' Cursor="pointer" OnInit="JUSTLINK_Init">
                        </dx:ASPxHyperLink>
                    </DataItemTemplate>
                </dx:GridViewDataTextColumn>

                <dx:GridViewDataTextColumn FieldName="TARGET_RESULT" Caption="Target of the Action Step"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="OFFICE_RESPONSIBLE" Caption="Office/s Responsible"></dx:GridViewDataTextColumn>
                <dx:GridViewDataDateColumn FieldName="COMMITTED_TIMELINE" Caption="Committed Timeline"></dx:GridViewDataDateColumn>

                <dx:GridViewDataTextColumn Caption="---">
                    <DataItemTemplate>
                        <div class="center">
                            <dx:ASPxLabel runat="server" Text="&#xf0c6;"></dx:ASPxLabel>
                        </div>
                    </DataItemTemplate>
                    <EditItemTemplate>
                        <dx:ASPxUploadControl ShowTextBox="false" runat="server" ID="eucnewjustify" ClientInstanceName="eucnewjustify" ShowProgressPanel="true" FileUploadMode="OnPageLoad" OnFileUploadComplete="eucnewjustify_FileUploadComplete">
                            <ClientSideEvents TextChanged="etextchanged" FileUploadComplete="euploadcomplete" />
                        </dx:ASPxUploadControl>
                    </EditItemTemplate>
                </dx:GridViewDataTextColumn>
            </Columns>
        </dx:ASPxGridView>
    </div>

    <dx:ASPxCallback runat="server" ID="cbinsertplan" ClientInstanceName="cbinsertplan" OnCallback="cbinsertplan_Callback"></dx:ASPxCallback>

    <asp:SqlDataSource ID="sqlstratplanmain" runat="server" ConnectionString='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient.ProviderName %>'
        SelectCommand="SELECT A.STRAT_ID, B.STRAT_ID || ' ' || B.STRAT_NAME AS DOJ_PARENT, C.STRAT_PARENT || UPPER(C.STRAT_SEQ) || ' ' || C.STRAT_NAME AS DOJ_SUB_PARENT, D.STRAT_TEXT AS BI_PARENT, A.STRAT_TEXT, A.PERC_COMP, A.JUSTIFICATION, A.JUSTIFICATION_OF, A.TARGET_RESULT, A.OFFICE_RESPONSIBLE, A.COMMITTED_TIMELINE FROM STRAT_PLAN A INNER JOIN DOJ_STRAT B ON A.DOJ_PARENT = B.STRAT_ID INNER JOIN DOJ_SUB_STRAT C ON A.DOJ_SUB_PARENT = C.STRAT_ID LEFT OUTER JOIN STRAT_PLAN D ON A.BI_PARENT = D.STRAT_ID WHERE A.BI_PARENT IS NOT NULL AND A.OFFICE_ID = :OFFICE_ID"
        UpdateCommand="UPDATE STRAT_PLAN SET STRAT_TEXT = :STRAT_TEXT, PERC_COMP = :PERC_COMP, JUSTIFICATION = :JUSTIFICATION, JUSTIFICATION_OF = :JUSTIFICATION_OF, TARGET_RESULT = :TARGET_RESULT, OFFICE_RESPONSIBLE = :OFFICE_RESPONSIBLE, COMMITTED_TIMELINE = :COMMITTED_TIMELINE WHERE STRAT_ID = :STRAT_ID"
        DeleteCommand="DELETE FROM STRAT_PLAN WHERE STRAT_ID = :STRAT_ID">
        <SelectParameters>
            <asp:Parameter Name="OFFICE_ID" Type="String"></asp:Parameter>
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="STRAT_TEXT" Type="String"></asp:Parameter>
            <asp:Parameter Name="PERC_COMP" Type="Int32"></asp:Parameter>
            <asp:Parameter Name="JUSTIFICATION" Type="String"></asp:Parameter>
            <asp:Parameter Name="JUSTIFICATION_OF" Type="String"></asp:Parameter>
            <asp:Parameter Name="TARGET_RESULT" Type="String"></asp:Parameter>
            <asp:Parameter Name="OFFICE_RESPONSIBLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="COMMITTED_TIMELINE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="STRAT_ID" Type="String"></asp:Parameter>
        </UpdateParameters>
        <DeleteParameters>
            <asp:Parameter Name="STRAT_ID" Type="String"></asp:Parameter>
        </DeleteParameters>
    </asp:SqlDataSource>
</asp:Content>
