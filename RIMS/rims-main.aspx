<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="rims-main.aspx.cs" Inherits="BIIS_PORTAL.RIMS.WebForm1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

   
    <div class="row">
        <div class="col s12">
            <div class="row ">
                <div class="col l3 m4 s6">
                    <dx:ASPxTextBox runat="server" ID="txt_searchNumber" Caption="" AutoPostBack="false" ClientInstanceName="txt_searchNumber" NullText="&#xf002;  APPLICATION NO./NAME......" Font-Bold="true" Font-Size="Large" Width="100%">
                    </dx:ASPxTextBox>
                </div>

                <div class="col l3 m3 s6">
                    <dx:ASPxDateEdit ID="date_of_birth" Caption="DATE OF BIRTH" ClientInstanceName="date_of_birth" DisplayFormatString="dd MMM yyyy" EditFormatString="MM/dd/yyyy" Font-Bold="true" NullText="MM/dd/yyyy" runat="server" >
                        <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                        <CaptionSettings Position="Left" VerticalAlign="Middle" />
                    </dx:ASPxDateEdit>
                </div>

                <div class="col l3 m4 s6">
                    <dx:ASPxButton runat="server" ID="cmdSearch" ClientInstanceName="cmdSearch" Height="60px" Text="SEARCH" Width="30%" AutoPostBack="false">
                        <ClientSideEvents Click="function (s,e) { cb_grid_hits.PerformCallback(); }" />
                    </dx:ASPxButton>    
                </div>
            </div>

            <dx:ASPxCallbackPanel runat="server" ID="cb_grid_hits" ClientInstanceName="cb_grid_hits" OnCallback="cb_grid_hits_Callback">
                <ClientSideEvents EndCallback="function (s,e) { popuphits.Show(); }" />
                <PanelCollection>
                    <dx:PanelContent>
                        <dx:ASPxPopupControl ID="popuphits" runat="server" Modal="True" Theme="Material" ClientInstanceName="popuphits" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderStyle-Font-Size="25px" HeaderText="SEARCH HITS" HeaderStyle-HorizontalAlign="Center" EnableViewState="False" Height="100%" Width="1000px" CloseAction="None" ShowCloseButton="false" ShowOnPageLoad="False" CssClass="popup-panel" ModalBackgroundStyle-Opacity="-1">
                            <HeaderStyle CssClass="popup-header" />
                            <ContentCollection>
                                <dx:PopupControlContentControl runat="server">

                                    <dx:ASPxGridView runat="server" Settings-GridLines="Horizontal" DataSourceID="SqlDataSource1" Caption=" " ID="gridviewHITS" Width="100%" ClientInstanceName="gridviewHITS" AutoGenerateColumns="false">
                                        <ClientSideEvents RowDblClick=" function(s, e) { get_vims_records_date.PerformCallback();  popuphits.Hide();} " />
                                        <Images>
                                            <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                        </Images>
                                        <EditFormLayoutProperties>
                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                            <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                        </EditFormLayoutProperties>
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
                                        <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                        <SettingsEditing EditFormColumnCount="4"></SettingsEditing>
                                        <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <SettingsSearchPanel CustomEditorID="txtSearch" />
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                        </Styles>
                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC ID" SortOrder="Descending" VisibleIndex="0" ReadOnly="True"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="APPLIC_CODE" Caption="APPLIC CODE" VisibleIndex="1" ></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME" VisibleIndex="2" ReadOnly="True"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="BDATE" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" Caption="DATE OF BIRTH" VisibleIndex="4" ReadOnly="True"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="GENDER" Caption="GENDER" VisibleIndex="3" ReadOnly="True"></dx:GridViewDataTextColumn>
                                        </Columns>
                                    </dx:ASPxGridView>
                                    <div style="width: 100%">
                                        <dx:ASPxButton ID="close_gr" runat="server" Text="Close" Width="100%" AutoPostBack="False" CssClass="btn btn-black ">
                                            <ClientSideEvents Click="function (s,e) { popuphits.Hide();}" />
                                        </dx:ASPxButton>
                                    </div>
                                </dx:PopupControlContentControl>
                            </ContentCollection>
                        </dx:ASPxPopupControl>
                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxCallbackPanel>

            <dx:ASPxCallback runat="server" ID="get_vims_records_date" ClientInstanceName="get_vims_records_date" OnCallback="get_vims_records_date_Callback">
                <ClientSideEvents CallbackComplete="function (s,e) { grid_vims_profile.Refresh();  grid_records.Refresh(); }" />
            </dx:ASPxCallback>
            <dx:ASPxPageControl ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" TabPosition="Top">
                <TabPages>
                    <dx:TabPage Text="VIMS DATA">
                        <ContentCollection>
                            <dx:ContentControl>
                                <dx:ASPxGridView runat="server" ID="grid_vims_profile" Width="100%" KeyFieldName="APPLIC_ID" DataSourceID="SQL_GRID_OREXPR" ClientInstanceName="grid_vims_profile" AutoGenerateColumns="False">
                                    <ClientSideEvents RowDblClick=" function(s, e) { get_applic_id.PerformCallback(); } " />
                                    <Images>
                                        <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                    </Images>
                                    <EditFormLayoutProperties>
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                    </EditFormLayoutProperties>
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
                                    <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                    <SettingsEditing EditFormColumnCount="4"></SettingsEditing>
                                    <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                    </SettingsPager>
                                    <SettingsSearchPanel CustomEditorID="txtSearch" />
                                    <Styles>
                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                    </Styles>
                                    <Columns>
                                        <dx:GridViewCommandColumn Visible="false" SelectAllCheckboxMode="AllPages" ShowSelectCheckbox="true" VisibleIndex="0"></dx:GridViewCommandColumn>
                                        <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC ID">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                </ValidationSettings>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                </ValidationSettings>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataDateColumn FieldName="BDATE" Caption="DATE OF BIRTH">
                                            <EditFormSettings />
                                            <PropertiesDateEdit DisplayFormatString="dd MMM yyyy" AllowMouseWheel="false" NullText="MM/DD/YYYY">
                                            </PropertiesDateEdit>
                                        </dx:GridViewDataDateColumn>
                                        <dx:GridViewDataTextColumn FieldName="GENDER" Caption="GENDER">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="CTRY_CITZ" Caption="CITIZENSHIP">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="APPLIC_DESC" Visible="false" Caption="APPLICATION DESC">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                         <dx:GridViewDataDateColumn FieldName="VALIDUNTIL" Caption="VALID UNTIL">
                                            <EditFormSettings />
                                            <PropertiesDateEdit DisplayFormatString="dd MMM yyyy" AllowMouseWheel="false" NullText="MM/DD/YYYY">
                                            </PropertiesDateEdit>
                                        </dx:GridViewDataDateColumn>
                                           <dx:GridViewDataDateColumn FieldName="RETENTION_PERIOD" Caption="RETENTION PERIOD">
                                            <EditFormSettings />
                                            <PropertiesDateEdit DisplayFormatString="dd MMM yyyy" AllowMouseWheel="false" NullText="MM/DD/YYYY">
                                            </PropertiesDateEdit>
                                        </dx:GridViewDataDateColumn>
                                         <dx:GridViewDataDateColumn FieldName="AGENDA_DATE" Caption="BOC AGENDA DATE">
                                            <EditFormSettings />
                                            <PropertiesDateEdit DisplayFormatString="dd MMM yyyy" AllowMouseWheel="false" NullText="MM/DD/YYYY">
                                            </PropertiesDateEdit>
                                        </dx:GridViewDataDateColumn>
                                        <dx:GridViewDataTextColumn FieldName="VISA_TYPE" Caption="VISA APPROVED">
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataDateColumn FieldName="VALIDITY" Caption="VALIDITY">
                                            <EditFormSettings />
                                            <PropertiesDateEdit DisplayFormatString="dd MMM yyyy" AllowMouseWheel="false" NullText="MM/DD/YYYY">
                                            </PropertiesDateEdit>
                                        </dx:GridViewDataDateColumn>
                                        <dx:GridViewDataTextColumn FieldName="PETITIONER" Caption="PETITIONER">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="NAME_DEPENDENTS" Caption="DEPENDENT">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                    </Columns>
                                </dx:ASPxGridView>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <dx:TabPage Text="ADD INFO">
                        <ContentCollection>
                            <dx:ContentControl>

                                <dx:ASPxGridView runat="server" Settings-GridLines="Horizontal" DataSourceID="SQL_addrecords" ID="grid_records" OnRowInserting="grid_records_RowInserting" Width="100%" KeyFieldName="APPLIC_ID" ClientInstanceName="grid_records">
                                    <Images>
                                        <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                    </Images>
                                    <EditFormLayoutProperties>
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                    </EditFormLayoutProperties>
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
                                    <SettingsDetail AllowOnlyOneMasterRowExpanded="true" />
                                    <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                    <SettingsEditing EditFormColumnCount="4"></SettingsEditing>
                                    <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                    </SettingsPager>
                                    <SettingsSearchPanel CustomEditorID="record_search" />
                                     <Toolbars>
                                        <dx:GridViewToolbar   Visible="true">
                                            <Items>
                                                <%--<dx:GridViewToolbarItem>
                                                    <Template>
                                                        <dx:ASPxButtonEdit ID="FILE_search" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                    </Template>
                                                </dx:GridViewToolbarItem>--%>
                                                <dx:GridViewToolbarItem Command="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                            </Items>
                                        </dx:GridViewToolbar>
                                    </Toolbars>
                                    <Columns>
                                         <dx:GridViewDataTextColumn FieldName="RECORDS_ID" Caption="RECORDS ID">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                </ValidationSettings>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                </ValidationSettings>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataDateColumn FieldName="BIRTH_DATE" Caption="DATE OF BIRTH">
                                            <EditFormSettings />
                                            <PropertiesDateEdit DisplayFormatString="dd MMM yyyy" AllowMouseWheel="false" NullText="MM/DD/YYYY">
                                            </PropertiesDateEdit>
                                        </dx:GridViewDataDateColumn>
                                        <dx:GridViewDataTextColumn FieldName="SEX" Caption="GENDER">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="CITIZENSHIP" Caption="CITIZENSHIP">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                           <dx:GridViewDataTextColumn FieldName="RELATION" Caption="RELATION">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                         <dx:GridViewDataDateColumn FieldName="BOC_AGENDA_DATE" Caption="BOC AGENDA DATE">
                                            <EditFormSettings />
                                            <PropertiesDateEdit DisplayFormatString="dd MMM yyyy" AllowMouseWheel="false" NullText="MM/DD/YYYY">
                                            </PropertiesDateEdit>
                                        </dx:GridViewDataDateColumn>
                                           <dx:GridViewDataTextColumn FieldName="VISA_APPROVED" Caption="VISA APPROVED">
                                        </dx:GridViewDataTextColumn>
                                         <dx:GridViewDataDateColumn FieldName="VALIDITY" Caption="VALIDITY">
                                            <EditFormSettings />
                                            <PropertiesDateEdit DisplayFormatString="dd MMM yyyy" AllowMouseWheel="false" NullText="MM/DD/YYYY">
                                            </PropertiesDateEdit>
                                        </dx:GridViewDataDateColumn>
                                        <dx:GridViewDataTextColumn FieldName="PETITIONER" Caption="PETITIONER">
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="DEPENDENT" Caption="DEPENDENT">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                     
                                    </Columns>
                                    <Styles>
                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                        <Footer Font-Bold="true" Font-Names="Tahoma" Font-Size="Large"></Footer>
                                    </Styles>
                                </dx:ASPxGridView>

                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>

                </TabPages>
            </dx:ASPxPageControl>

            <%-- ---------------------------------------------------------------------------------------------------------------- --%>

            <dx:ASPxPageControl ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" TabPosition="Top">
                <TabPages>
                    <dx:TabPage Text="FILE LOCATION">
                        <ContentCollection>
                            <dx:ContentControl>

                                <dx:ASPxGridView runat="server" EnableRowsCache="true" Settings-GridLines="Horizontal" ID="grid_filelocation" KeyFieldName="APPLIC_ID" OnRowInserting="grid_filelocation_RowInserting" OnRowUpdating="grid_filelocation_RowUpdating" DataSourceID="SQL_FILELOCATION" Width="100%" ClientInstanceName="grid_filelocation">
                                    <Images>
                                        <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                    </Images>
                                    <EditFormLayoutProperties>
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                    </EditFormLayoutProperties>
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
                                    <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                    <SettingsEditing EditFormColumnCount="4"></SettingsEditing>
                                    <SettingsPager Position="Bottom" AlwaysShowPager="true" PageSize="5" Mode="ShowPager">
                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                    </SettingsPager>
                                    <SettingsSearchPanel CustomEditorID="filelocation_search" />
                                    <Toolbars>
                                        <dx:GridViewToolbar   Visible="true">
                                            <Items>
                                                <dx:GridViewToolbarItem>
                                                    <Template>
                                                        <dx:ASPxButtonEdit ID="filelocation_search" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                    </Template>
                                                </dx:GridViewToolbarItem>
                                                <dx:GridViewToolbarItem Command="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                               
                                            </Items>
                                        </dx:GridViewToolbar>
                                    </Toolbars>

                                    <Columns>
                                        <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC ID">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>

                                        <dx:GridViewDataTextColumn FieldName="RACK_NO" Caption="RACK NO">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>

                                        <dx:GridViewDataTextColumn FieldName="SHELF_NO" Caption="SHELF NO">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>

                                        <dx:GridViewDataTextColumn FieldName="BOX_NO" Caption="BOX NO">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>

                                        <dx:GridViewDataTextColumn FieldName="BATCH_NO" Caption="BATCH NO">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>

                                        <dx:GridViewDataTextColumn FieldName="RECORDS_REMARKS" Caption="REMARKS">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>

                                    </Columns>
                                    <Styles>
                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                        <Footer Font-Bold="true" Font-Names="Tahoma" Font-Size="Large"></Footer>
                                    </Styles>
                                </dx:ASPxGridView>

                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>

                    <dx:TabPage Text="SERVICING">
                        <ContentCollection>
                            <dx:ContentControl>

                               <%-- <dx:ASPxGridView runat="server" DataSourceID="SQL_SERVICING" Settings-GridLines="Horizontal" KeyFieldName="RECORDS_ID" ID="grid_servicing" Width="100%" ClientInstanceName="grid_servicing" OnRowInserting="grid_servicing_RowInserting" OnRowUpdating="grid_servicing_RowUpdating">
                                    <Images>
                                        <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                    </Images>
                                    <EditFormLayoutProperties>
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                    </EditFormLayoutProperties>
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
                                    <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                    <SettingsEditing EditFormColumnCount="4"></SettingsEditing>
                                    <SettingsPager Position="Bottom" AlwaysShowPager="true" PageSize="5" Mode="ShowPager">
                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                    </SettingsPager>
                                    <SettingsSearchPanel CustomEditorID="FILE_search" />
                                    <Toolbars>
                                        <dx:GridViewToolbar   Visible="true">
                                            <Items>
                                                <dx:GridViewToolbarItem>
                                                    <Template>
                                                        <dx:ASPxButtonEdit ID="FILE_search" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                    </Template>
                                                </dx:GridViewToolbarItem>
                                                <dx:GridViewToolbarItem Command="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                            </Items>
                                        </dx:GridViewToolbar>
                                    </Toolbars>
                                    <Columns>
                                        <dx:GridViewDataTextColumn FieldName="RECORDS_ID" Caption="RECORDS ID">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>

                                        <dx:GridViewDataTextColumn FieldName="TYPE" Caption="TYPE">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>

                                        <dx:GridViewDataTextColumn FieldName="ISSUED_PAGE_COUNT" Caption="ISSUED PAGE COUNT">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>

                                        <dx:GridViewDataDateColumn FieldName="ISSUED_DATE" Caption="ISSUED DATE">
                                            <EditFormSettings />
                                            <PropertiesDateEdit DisplayFormatString="dd MMM yyyy" AllowMouseWheel="false" NullText="MM/DD/YYYY">
                                            </PropertiesDateEdit>
                                        </dx:GridViewDataDateColumn>

                                        <dx:GridViewDataTextColumn Visible="false" FieldName="ISSUED_BY_ID" Caption="ISSUED_BY_ID">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>

                                        <dx:GridViewDataTextColumn EditFormSettings-Visible="False" FieldName="ISSUED_BY" Caption="ISSUED BY">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>

                                        <dx:GridViewDataTextColumn FieldName="ISSUED_TO" Caption="ISSUED TO">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>

                                        <dx:GridViewDataTextColumn FieldName="ISSUED_OFFICE" Caption="ISSUED OFFICE">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>

                                        <dx:GridViewDataTextColumn FieldName="ISSUED_PURPOSE" Caption="ISSUED PURPOSE">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>

                                        <dx:GridViewDataTextColumn FieldName="RETURNED_PAGE_COUNT" Caption="RETURNED COUNT">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>

                                        <dx:GridViewDataDateColumn FieldName="RETURNED_DATE" Caption="DATE RETURNED">
                                            <EditFormSettings />
                                            <PropertiesDateEdit DisplayFormatString="dd MMM yyyy" AllowMouseWheel="false" NullText="MM/DD/YYYY">
                                            </PropertiesDateEdit>
                                        </dx:GridViewDataDateColumn>

                                        <dx:GridViewDataTextColumn FieldName="RETURNED_BY" Caption="RETURNED BY">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>

                                        <dx:GridViewDataTextColumn EditFormSettings-Visible="False" FieldName="RETURNED_TO" Caption="RETURNED TO">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>

                                        <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="REMARKS">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>

                                    </Columns>
                                    <Styles>
                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                        <Footer Font-Bold="true" Font-Names="Tahoma" Font-Size="Large"></Footer>
                                    </Styles>
                                </dx:ASPxGridView>--%>



                                <dx:ASPxGridView runat="server" DataSourceID="SQL_SERVICING" Settings-GridLines="Horizontal" KeyFieldName="ID" ID="grid_servicing" Width="100%" ClientInstanceName="grid_servicing" OnRowInserting="grid_servicing_RowInserting" OnRowUpdating="grid_servicing_RowUpdating">
                                    <Images>
                                        <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                    </Images>
                                    <EditFormLayoutProperties>
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                    </EditFormLayoutProperties>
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
                                    <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                    <SettingsEditing EditFormColumnCount="4"></SettingsEditing>
                                    <SettingsPager Position="Bottom" AlwaysShowPager="true" PageSize="5" Mode="ShowPager">
                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                    </SettingsPager>
                                    <SettingsSearchPanel CustomEditorID="FILE_search" />
                                    <Toolbars>
                                        <dx:GridViewToolbar   Visible="true">
                                            <Items>
                                                <dx:GridViewToolbarItem>
                                                    <Template>
                                                        <dx:ASPxButtonEdit ID="FILE_search" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                    </Template>
                                                </dx:GridViewToolbarItem>
                                                <dx:GridViewToolbarItem Command="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                <%--<dx:GridViewToolbarItem Command="Delete" Text="Delete" BeginGroup="true" DisplayMode="ImageWithText" />--%>
                                            </Items>
                                        </dx:GridViewToolbar>
                                    </Toolbars>
                                    <Columns>
                                            <dx:GridViewDataTextColumn Visible="false" FieldName="ID" Caption="ID">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="RECORDS_ID" Caption="RECORDS ID">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="TYPE" Caption="TYPE">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="ISSUED_PAGE_COUNT" Caption="ISSUED PAGE COUNT">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataDateColumn FieldName="ISSUED_DATE" Caption="ISSUED DATE">
                                            <EditFormSettings />
                                            <PropertiesDateEdit AllowMouseWheel="false" NullText="MM/DD/YYYY">
                                            </PropertiesDateEdit>

                                        </dx:GridViewDataDateColumn>
                                        <dx:GridViewDataTextColumn Visible="false" FieldName="ISSUED_BY_ID" Caption="ISSUED_BY_ID">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn EditFormSettings-Visible="False" FieldName="ISSUED_BY" Caption="ISSUED BY">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="ISSUED_TO" Caption="ISSUED TO">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="ISSUED_OFFICE" Caption="ISSUED OFFICE">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="ISSUED_PURPOSE" Caption="ISSUED PURPOSE">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="RETURNED_PAGE_COUNT" Caption="RETURNED COUNT">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataDateColumn FieldName="RETURNED_DATE" Caption="DATE RETURNED">
                                            <EditFormSettings />
                                            <PropertiesDateEdit AllowMouseWheel="false" NullText="MM/DD/YYYY">
                                            </PropertiesDateEdit>
                                        </dx:GridViewDataDateColumn>
                                        <dx:GridViewDataTextColumn FieldName="RETURNED_BY" Caption="RETURNED BY">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn EditFormSettings-Visible="False" FieldName="RETURNED_TO" Caption="RETURNED TO">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="REMARKS">
                                            <EditFormSettings />
                                            <PropertiesTextEdit>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>


                                    </Columns>
                                    <Styles>
                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                        <Footer Font-Bold="true" Font-Names="Tahoma" Font-Size="Large"></Footer>
                                    </Styles>
                                </dx:ASPxGridView>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                </TabPages>
            </dx:ASPxPageControl>
            <dx:ASPxCallbackPanel runat="server" ID="cb_get_data" ClientInstanceName="cb_get_data" OnCallback="cb_get_data_Callback">
                <PanelCollection>
                    <dx:PanelContent>
                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxCallbackPanel>

        </div>
    </div>
    <asp:SqlDataSource runat="server" ID="SqlDataSource1" ConnectionString='<%$ ConnectionStrings:BIVAIS_TEST_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_TEST_OracleDataAccessClient.ProviderName %>' SelectCommand=''></asp:SqlDataSource>
   <%-- --%>
    <asp:SqlDataSource runat="server" ID="SQL_addrecords" ConnectionString='<%$ ConnectionStrings:BI_RIMS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_RIMS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT  * FROM RECORDS_DEPENDENTS WHERE RECORDS_ID = :APPLIC_ID' InsertCommand="INSERT INTO RECORDS_DEPENDENTS (RECORDS_ID, FULLNAME, BIRTH_DATE, SEX, CITIZENSHIP, RELATION, BOC_AGENDA_DATE, VISA_APPROVED, VALIDITY, PETITIONER, DEPENDENT, CREATED_BY, DATE_CREATED) VALUES (:RECORDS_ID, :FULLNAME, :BIRTH_DATE, :SEX, :CITIZENSHIP, :RELATION, :BOC_AGENDA_DATE, :VISA_APPROVED, :VALIDITY, :PETITIONER, :DEPENDENT, :CREATED_BY, :DATE_CREATED)">
        <SelectParameters>
            <asp:SessionParameter SessionField="GRID_APPLIC_ID" Name="APPLIC_ID" DefaultValue="1122223" />
        </SelectParameters>
        <InsertParameters>
            <asp:Parameter Name="RECORDS_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="BIRTH_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="SEX" Type="String"></asp:Parameter>
            <asp:Parameter Name="CITIZENSHIP" Type="String"></asp:Parameter>
            <asp:Parameter Name="RELATION" Type="String"></asp:Parameter>
            <asp:Parameter Name="BOC_AGENDA_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="VISA_APPROVED" Type="String"></asp:Parameter>
            <asp:Parameter Name="VALIDITY" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="PETITIONER" Type="String"></asp:Parameter>
            <asp:Parameter Name="DEPENDENT" Type="String"></asp:Parameter>
            <asp:Parameter Name="CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
        </InsertParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="SQL_FILELOCATION" EnableCaching="true"  ConnectionString='<%$ ConnectionStrings:BI_RIMS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_RIMS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM RECORDS_MAIN' InsertCommand="INSERT INTO RECORDS_MAIN (APPLIC_ID, RACK_NO, SHELF_NO, BOX_NO, BATCH_NO, RECORDS_REMARKS, CREATED_BY, DATE_CREATED) VALUES (:APPLIC_ID, :RACK_NO, :SHELF_NO, :BOX_NO, :BATCH_NO, :RECORDS_REMARKS, :CREATED_BY, :DATE_CREATED)" UpdateCommand="UPDATE RECORDS_MAIN SET RACK_NO = :RACK_NO, SHELF_NO = :SHELF_NO, BOX_NO = :BOX_NO, BATCH_NO = :BATCH_NO, RECORDS_REMARKS = :RECORDS_REMARKS, UP_BY_USER_ID = :UP_BY_USER_ID, UP_BY_FULLNAME = :UP_BY_FULLNAME, UP_DATE = :UP_DATE WHERE APPLIC_ID = :APPLIC_ID ">
        <InsertParameters>
            <asp:Parameter Name="APPLIC_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="RACK_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="SHELF_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="BOX_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="BATCH_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="RECORDS_REMARKS" Type="String"></asp:Parameter>
            <asp:Parameter Name="CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="RACK_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="SHELF_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="BOX_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="BATCH_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="RECORDS_REMARKS" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>
   
    <asp:SqlDataSource runat="server" ID="SQL_GRID_OREXPR" ConnectionString='<%$ ConnectionStrings:BIVAIS_TEST_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_TEST_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT distinct APPLIC_MSTR.APPLIC_ID,
        PROFILE_MSTR.LASTNAME || ','|| PROFILE_MSTR.FIRSTNAME || '' || PROFILE_MSTR.MIDDLENAME AS FULLNAME,
       PROFILE_MSTR.BDATE,
       PROFILE_MSTR.GENDER,
       PROFILE_MSTR.CTRY_CITZ,
       APPLIC_TYPE.APPLIC_DESC,
       APPROVAL.VALIDUNTIL,
       ADD_MONTHS(APPROVAL.VALIDUNTIL , :APPLICCODE) as RETENTION_PERIOD,
       AGENDA_LIST.AGENDA_DATE,
       AGENDA_LIST.VISA_TYPE,
       AGENDA_LIST.VALIDITY,
       AGENDA_LIST.PETITIONER,
       AGENDA_LIST.NAME_DEPENDENTS
  FROM BIVIMSDBA.APPLIC_MSTR
    INNER JOIN BIVIMSDBA.PROFILE_MSTR
      ON APPLIC_MSTR.PROFILE_ID = PROFILE_MSTR.PROFILE_ID
    INNER JOIN BIVIMSDBA.APPLIC_TYPE    
      ON APPLIC_MSTR.APPLIC_CODE = APPLIC_TYPE.APPLIC_CODE
    FULL OUTER JOIN BIVIMSDBA.APPROVAL
      ON APPLIC_MSTR.APPLIC_ID = APPROVAL.APPLIC_ID
    FULL OUTER JOIN BIVIMSDBA.AGENDA_LIST
      ON APPLIC_MSTR.APPLIC_ID = AGENDA_LIST.APPLIC_ID
  WHERE APPLIC_MSTR.APPLIC_ID = :GRID_APPLIC_ID">
        <SelectParameters>
            <asp:SessionParameter SessionField="APPLICCODE" Name="DURATION" DefaultValue="1" />
            <asp:SessionParameter SessionField="GRID_APPLIC_ID" Name="APPLIC_ID" DefaultValue="1122223" />
        </SelectParameters>
    </asp:SqlDataSource>
   <%-- <asp:SqlDataSource runat="server" ID="SQL_SERVICING" ConnectionString='<%$ ConnectionStrings:BI_RIMS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_RIMS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM RECORDS_SERVICING' InsertCommand="INSERT INTO RECORDS_SERVICING (RECORDS_ID, TYPE, ISSUED_PAGE_COUNT, ISSUED_DATE, ISSUED_BY_ID, ISSUED_BY, ISSUED_TO, ISSUED_OFFICE, ISSUED_PURPOSE, REMARKS ) VALUES (:RECORDS_ID, :TYPE, :ISSUED_PAGE_COUNT, :ISSUED_DATE, :ISSUED_BY_ID, :ISSUED_BY, :ISSUED_TO, :ISSUED_OFFICE, :ISSUED_PURPOSE, :REMARKS )" UpdateCommand="UPDATE RECORDS_SERVICING SET RETURNED_PAGE_COUNT = :RETURNED_PAGE_COUNT, RETURNED_DATE = :RETURNED_DATE, RETURNED_BY = :RETURNED_BY , RETURNED_TO = :RETURNED_TO, RETURNED_TO_ID = :RETURNED_TO_ID, REMARKS = :REMARKS  WHERE RECORDS_ID = :RECPRDS_ID">
        <InsertParameters>
            <asp:Parameter Name="RECORDS_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="ISSUED_PAGE_COUNT" Type="String"></asp:Parameter>
            <asp:Parameter Name="ISSUED_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="ISSUED_BY_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="ISSUED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="ISSUED_TO" Type="String"></asp:Parameter>
            <asp:Parameter Name="ISSUED_OFFICE" Type="String"></asp:Parameter>
            <asp:Parameter Name="ISSUED_PURPOSE" Type="String"></asp:Parameter>
            <asp:Parameter Name="REMARKS" Type="String"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="RETURNED_PAGE_COUNT" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="RETURNED_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="RETURNED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="RETURNED_TO" Type="String"></asp:Parameter>
            <asp:Parameter Name="RETURNED_TO_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="REMARKS" Type="String"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>--%>

    <asp:SqlDataSource runat="server" ID="SQL_SERVICING" ConnectionString='<%$ ConnectionStrings:BI_RIMS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_RIMS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM RECORDS_SERVICING' InsertCommand="INSERT INTO RECORDS_SERVICING (RECORDS_ID, TYPE, ISSUED_PAGE_COUNT, ISSUED_DATE, ISSUED_BY_ID, ISSUED_BY, ISSUED_TO, ISSUED_OFFICE, ISSUED_PURPOSE, REMARKS ) VALUES (:RECORDS_ID, :TYPE, :ISSUED_PAGE_COUNT, :ISSUED_DATE, :ISSUED_BY_ID, :ISSUED_BY, :ISSUED_TO, :ISSUED_OFFICE, :ISSUED_PURPOSE, :REMARKS )" UpdateCommand="UPDATE RECORDS_SERVICING SET RETURNED_PAGE_COUNT = :RETURNED_PAGE_COUNT, RETURNED_DATE = :RETURNED_DATE, RETURNED_BY = :RETURNED_BY , RETURNED_TO = :RETURNED_TO, RETURNED_TO_ID = :RETURNED_TO_ID, REMARKS = :REMARKS  WHERE ID = :ID">
        <InsertParameters>
            <asp:Parameter Name="RECORDS_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="ISSUED_PAGE_COUNT" Type="String"></asp:Parameter>
            <asp:Parameter Name="ISSUED_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="ISSUED_BY_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="ISSUED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="ISSUED_TO" Type="String"></asp:Parameter>
            <asp:Parameter Name="ISSUED_OFFICE" Type="String"></asp:Parameter>
            <asp:Parameter Name="ISSUED_PURPOSE" Type="String"></asp:Parameter>
            <asp:Parameter Name="REMARKS" Type="String"></asp:Parameter>

        </InsertParameters>

        <UpdateParameters>
            <asp:Parameter Name="RETURNED_PAGE_COUNT" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="RETURNED_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="RETURNED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="RETURNED_TO" Type="String"></asp:Parameter>
            <asp:Parameter Name="RETURNED_TO_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="REMARKS" Type="String"></asp:Parameter>

        </UpdateParameters>
        </asp:SqlDataSource>

</asp:Content>
