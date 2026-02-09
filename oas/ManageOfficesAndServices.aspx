<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="ManageOfficesAndServices.aspx.cs" Inherits="BIIS_PORTAL.oas.ManageOfficesAndServices" Async="true" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style type="text/css">
        .dxflRequired_MaterialCompact {
            color: red !important;
        }
    </style>
    <script type="text/javascript">
        function gvOfficesOnEndCallback(s, e) {
            if (s.cpResultMessage) {
                alert(s.cpResultMessage);
                s.cpResultMessage = null;
                s.Refresh();
            }
        }

        function gvOfficesOnToolbarItemClick(s, e) {
            switch (e.item.name) {
                case 'ToolbarAssignService':
                    pcAssignService.Show();
                    break;
            }
        }

        function btnAssignServiceOnClick(s, e) {
            if (ASPxClientEdit.ValidateGroup('vgAssignService')) {
                cpAssignService.PerformCallback();
            }
        }

        function cpAssignServiceOnEndCallback(s, e) {
            if (lblMessage.GetText()) {
                ASPxClientEdit.ClearGroup('vgAssignService');
                setTimeout(function () {
                    lblMessage.SetText(null);
                    lblMessage.SetVisible(false);
                }, 3000);
            }
        }

        function pcAssignServiceOnClosing(s, e) {
            ASPxClientEdit.ClearGroup('vgAssignService');
            gvOffices.Refresh();
        }

        function gvAssignedServicesOnEndCallback(s, e) {
            if (s.cpResultMessage) {
                alert(s.cpResultMessage);
                s.cpResultMessage = null;
                s.Refresh();
            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
            <div class="center-align">
                <h3>ONLINE APPOINTMENT SYSTEM</h3>
                <hr />
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col s12">
            <h5>LIST OF OFFICES</h5>
            <hr />
            <dx:ASPxGridView runat="server" ID="gvOffices" ClientInstanceName="gvOffices" Width="100%" KeyFieldName="OFFICE_ID" AutoGenerateColumns="False" OnRowUpdating="gvOffices_RowUpdating" OnRowInserting="gvOffices_RowInserting" OnRowDeleting="gvOffices_RowDeleting" OnDataBinding="gvOffices_DataBinding">
                <ClientSideEvents ToolbarItemClick="gvOfficesOnToolbarItemClick" EndCallback="gvOfficesOnEndCallback" />
                <Styles>
                    <Header Font-Bold="True" VerticalAlign="Middle" HorizontalAlign="Center"></Header>
                    <Cell VerticalAlign="Middle" HorizontalAlign="Center"></Cell>
                    <LoadingPanel BackColor="Transparent" CssClass="z-depth-0" Border-BorderWidth="0" />
                </Styles>
                <SettingsAdaptivity AdaptivityMode="HideDataCells" />
                <SettingsLoadingPanel ImagePosition="Top" Mode="ShowAsPopup" />
                <SettingsDetail ShowDetailRow="true" AllowOnlyOneMasterRowExpanded="True" />
                <Images>
                    <LoadingPanel Height="120px" Url="../../assets/images/rolling.svg" />
                </Images>
                <SettingsPager Mode="ShowPager" SEOFriendly="Enabled" PageSize="10" Position="TopAndBottom" AlwaysShowPager="True" />
                <SettingsBehavior AllowSelectByRowClick="True" AllowSelectSingleRowOnly="True" ConfirmDelete="True" />
                <Settings ShowFilterRow="True" />
                <Toolbars>
                    <dx:GridViewToolbar>
                        <Items>
                            <dx:GridViewToolbarItem Enabled="True" Name="ToolbarAssignService" Text="Assign Service" BeginGroup="True">
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Height="50px" />
                                <Image IconID="people_assignto_32x32office2013" />
                            </dx:GridViewToolbarItem>
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>
                <Columns>
                    <dx:GridViewDataTextColumn FieldName="OFFICE_ID" Visible="False">
                        <PropertiesTextEdit Width="100%">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="LOCATION_CODE" Caption="Location Code">
                        <PropertiesTextEdit Width="100%">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="OFFICE_NAME" Caption="Office" SortOrder="Ascending" SortIndex="0">
                        <PropertiesTextEdit Width="100%">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="ADDRESS" Caption="Address">
                        <PropertiesTextEdit Width="100%">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataSpinEditColumn FieldName="MAX_BUSINESS_DAYS" Caption="Day Slot Display">
                        <PropertiesSpinEdit MinValue="0" MaxValue="10000" NumberType="Integer" Increment="1">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesSpinEdit>
                    </dx:GridViewDataSpinEditColumn>
                    <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Date Added">
                        <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy hh:mm tt" />
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewCommandColumn ShowNewButtonInHeader="True" ShowEditButton="True" ShowDeleteButton="True" />
                </Columns>
                <EditFormLayoutProperties AlignItemCaptions="True">
                    <SettingsItemCaptions Location="Top" />
                    <SettingsAdaptivity GridSettings-StretchLastItem="True" />
                    <Items>
                        <dx:GridViewColumnLayoutItem ColumnName="OFFICE_ID" ClientVisible="False" />
                        <dx:GridViewColumnLayoutItem ColumnName="LOCATION_CODE" Caption="Location Code" />
                        <dx:GridViewColumnLayoutItem ColumnName="OFFICE_NAME" Caption="Office" />
                        <dx:GridViewColumnLayoutItem ColumnName="ADDRESS" Caption="Address" />
                        <dx:GridViewColumnLayoutItem ColumnName="MAX_BUSINESS_DAYS" Caption="Max Business Days" />
                        <dx:EditModeCommandLayoutItem Width="100%" HorizontalAlign="Right" />
                    </Items>
                </EditFormLayoutProperties>
                <Templates>
                    <DetailRow>
                        <div class="row">
                            <div class="col s12">
                                <h5 class="center-align">LIST OF ASSIGNED SERVICES</h5>
                                <hr />
                                <dx:ASPxGridView runat="server" ID="gvAssignedServices" ClientInstanceName="gvAssignedServices" Width="100%" KeyFieldName="ID" OnBeforePerformDataSelect="gvAssignedServices_BeforePerformDataSelect" OnRowDeleting="gvAssignedServices_RowDeleting">
                                    <ClientSideEvents EndCallback="gvAssignedServicesOnEndCallback" />
                                    <Styles>
                                        <Header Font-Bold="True" VerticalAlign="Middle" HorizontalAlign="Center"></Header>
                                        <Cell VerticalAlign="Middle" HorizontalAlign="Center"></Cell>
                                        <LoadingPanel BackColor="Transparent" CssClass="z-depth-0" Border-BorderWidth="0" />
                                    </Styles>
                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" />
                                    <SettingsLoadingPanel ImagePosition="Top" Mode="ShowAsPopup" />
                                    <Images>
                                        <LoadingPanel Height="120px" Url="../../assets/images/rolling.svg" />
                                    </Images>
                                    <SettingsBehavior AllowSelectByRowClick="True" AllowSelectSingleRowOnly="True" ConfirmDelete="True" />
                                    <Settings ShowFilterRow="True"></Settings>
                                    <Columns>
                                        <dx:GridViewDataColumn FieldName="ID" Visible="False"></dx:GridViewDataColumn>
                                        <dx:GridViewDataTextColumn FieldName="Service.SERVICE_NAME" Caption="Service" SortOrder="Ascending">
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="AccountType.ACCOUNT_TYPE_NAME" Caption="Account Type">
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataCheckColumn FieldName="HAS_SPECIFIC_SLOTS" Caption="Specific Slots">
                                            <PropertiesCheckEdit ValueType="System.Byte" />
                                            <PropertiesCheckEdit DisplayTextChecked="Yes" DisplayTextUnchecked="No" ValueChecked="1" ValueUnchecked="0" />
                                        </dx:GridViewDataCheckColumn>
                                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Date Added">
                                            <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy hh:mm tt" />
                                        </dx:GridViewDataDateColumn>
                                        <dx:GridViewCommandColumn ShowDeleteButton="True" />
                                    </Columns>
                                </dx:ASPxGridView>
                            </div>
                        </div>
                    </DetailRow>
                </Templates>
            </dx:ASPxGridView>
        </div>
    </div>
    <div class="row">
        <div class="col s12">
            <h5>LIST OF SERVICES</h5>
            <hr />
            <dx:ASPxGridView runat="server" ID="gvServices" ClientInstanceName="gvServices" Width="100%" KeyFieldName="SERVICE_ID" AutoGenerateColumns="False" OnRowInserting="gvServices_RowInserting" OnRowUpdating="gvServices_RowUpdating" OnRowDeleting="gvServices_RowDeleting" OnDataBinding="gvServices_DataBinding">
                <Styles>
                    <Header Font-Bold="True" VerticalAlign="Middle" HorizontalAlign="Center"></Header>
                    <Cell VerticalAlign="Middle" HorizontalAlign="Center"></Cell>
                    <LoadingPanel BackColor="Transparent" CssClass="z-depth-0" Border-BorderWidth="0" />
                </Styles>
                <SettingsAdaptivity AdaptivityMode="HideDataCells" />
                <SettingsLoadingPanel ImagePosition="Top" Mode="ShowAsPopup" />
                <Images>
                    <LoadingPanel Height="120px" Url="../../assets/images/rolling.svg" />
                </Images>
                <SettingsPager Mode="ShowPager" SEOFriendly="Enabled" PageSize="10" Position="TopAndBottom" AlwaysShowPager="True" />
                <SettingsBehavior AllowSelectByRowClick="True" AllowSelectSingleRowOnly="True" ConfirmDelete="True" />
                <Settings ShowFilterRow="True"></Settings>
                <Columns>
                    <dx:GridViewDataTextColumn FieldName="SERVICE_ID" Visible="False">
                        <PropertiesTextEdit Width="100%">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="APPLIC_CODE" Caption="Applic Code">
                        <PropertiesTextEdit Width="100%">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="SERVICE_NAME" Caption="Service" SortOrder="Ascending" SortIndex="0">
                        <PropertiesTextEdit Width="100%">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="SERVICE_LOCATION" Caption="Location">
                        <PropertiesTextEdit Width="100%">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Date Added">
                        <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy hh:mm tt" />
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewCommandColumn ShowNewButtonInHeader="True" ShowEditButton="True" ShowDeleteButton="True" />
                </Columns>
                <EditFormLayoutProperties AlignItemCaptions="True">
                    <SettingsItemCaptions Location="Top" />
                    <SettingsAdaptivity GridSettings-StretchLastItem="True" />
                    <Items>
                        <dx:GridViewColumnLayoutItem ColumnName="SERVICE_ID" ClientVisible="False" />
                        <dx:GridViewColumnLayoutItem ColumnName="APPLIC_CODE" Caption="Applic Code" />
                        <dx:GridViewColumnLayoutItem ColumnName="SERVICE_NAME" Caption="Service" />
                        <dx:GridViewColumnLayoutItem ColumnName="SERVICE_LOCATION" Caption="Location" />
                        <dx:EditModeCommandLayoutItem Width="100%" HorizontalAlign="Right" />
                    </Items>
                </EditFormLayoutProperties>
            </dx:ASPxGridView>
        </div>
    </div>
    <dx:ASPxPopupControl runat="server" ID="pcAssignService" ClientInstanceName="pcAssignService" Modal="true" CloseOnEscape="true" PopupVerticalAlign="WindowCenter" PopupHorizontalAlign="WindowCenter" CloseAction="CloseButton" Width="700" Height="700" AutoUpdatePosition="true" ScrollBars="Auto" HeaderText="Assign Service" ShowFooter="False" PopupAnimationType="Fade">
        <ClientSideEvents Closing="pcAssignServiceOnClosing" />
        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle"></HeaderStyle>
        <SettingsAdaptivity Mode="Always" HorizontalAlign="WindowCenter" VerticalAlign="WindowCenter"></SettingsAdaptivity>
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel runat="server" ID="cpAssignService" ClientInstanceName="cpAssignService" Width="100%" OnCallback="cpAssignService_Callback">
                    <ClientSideEvents EndCallback="cpAssignServiceOnEndCallback" />
                    <PanelCollection>
                        <dx:PanelContent runat="server">
                            <dx:ASPxFormLayout runat="server" ID="flAssignService" ClientInstanceName="flAssignService" Width="100%">
                                <SettingsItemCaptions Location="Top" />
                                <SettingsAdaptivity GridSettings-StretchLastItem="True" />
                                <Items>
                                    <dx:LayoutItem ShowCaption="False" HorizontalAlign="Center">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" ID="lblMessage" ClientInstanceName="lblMessage" Font-Bold="true" Font-Size="Medium" ClientVisible="False" Width="100%" />
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Office">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxTokenBox runat="server" ID="tbOffice" ClientInstanceName="tbOffice" Width="100%" DataSourceID="dsOffice" ItemValueType="System.String" ValueField="OFFICE_ID" TextField="OFFICE_NAME" AllowCustomTokens="False" IncrementalFilteringMode="StartsWith">
                                                    <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAssignService" Display="Dynamic">
                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxTokenBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Service">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxTokenBox runat="server" ID="tbService" ClientInstanceName="tbService" Width="100%" DataSourceID="dsService" ItemValueType="System.String" ValueField="SERVICE_ID" TextField="SERVICE_NAME" AllowCustomTokens="False" IncrementalFilteringMode="StartsWith">
                                                    <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAssignService" Display="Dynamic">
                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxTokenBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Account Type">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxTokenBox runat="server" ID="tbAccountType" ClientInstanceName="tbAccountType" Width="100%" DataSourceID="dsAccountType" ItemValueType="System.String" ValueField="ACCOUNT_TYPE_ID" TextField="ACCOUNT_TYPE_NAME" AllowCustomTokens="False" IncrementalFilteringMode="StartsWith">
                                                    <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAssignService" Display="Dynamic">
                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxTokenBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Has Specific Slots">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxCheckBox runat="server" ID="cbSpecificSlots" ClientInstanceName="cbSpecificSlots" Width="100%" ValueType="System.Byte">
                                                    <ValidationSettings SetFocusOnError="True" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAssignService" Display="Dynamic"></ValidationSettings>
                                                </dx:ASPxCheckBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:EmptyLayoutItem />
                                    <dx:LayoutItem ShowCaption="False">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxButton runat="server" ID="btnAssignService" ClientInstanceName="btnAssignService" Width="100%" Height="50px" Text="Assign Service &#xf1d9;" AutoPostBack="False" UseSubmitBehavior="False">
                                                    <ClientSideEvents Click="btnAssignServiceOnClick" />
                                                </dx:ASPxButton>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                </Items>
                            </dx:ASPxFormLayout>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>
    <asp:SqlDataSource runat="server" ID="dsOffice" ConnectionString="<%$ ConnectionStrings:BI_OAS %>" ProviderName="<%$ ConnectionStrings:BI_OAS.ProviderName %>" SelectCommand="SELECT * FROM OFFICES ORDER BY OFFICE_NAME" />
    <asp:SqlDataSource runat="server" ID="dsService" ConnectionString="<%$ ConnectionStrings:BI_OAS %>" ProviderName="<%$ ConnectionStrings:BI_OAS.ProviderName %>" SelectCommand="SELECT * FROM SERVICES ORDER BY SERVICE_NAME" />
    <asp:SqlDataSource runat="server" ID="dsAccountType" ConnectionString="<%$ ConnectionStrings:BI_OAS %>" ProviderName="<%$ ConnectionStrings:BI_OAS.ProviderName %>" SelectCommand="SELECT * FROM ACCOUNT_TYPE ORDER BY ACCOUNT_TYPE_NAME" />
</asp:Content>
