<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="training_nomination.aspx.cs" Inherits="BIIS_PORTAL.BIeti.training_calendar" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">


</script>
    <style>
        .dxtcLite_MaterialCompact.dxtc-left > .dxtc-stripContainer {
            padding-left: 3px;
            MARGIN: 30PX 0 0 0;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row container">
        <div class="col s12">

            <dx:ASPxPageControl ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" TabPosition="Left">
                <TabPages>
                    <dx:TabPage Text="Training Course">
                        <ContentCollection>
                            <dx:ContentControl>




                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <dx:TabPage Text="Nomination">
                        <ContentCollection>
                            <dx:ContentControl>
                                <dx:ASPxFormLayout ID="form_profile" ClientInstanceName="form_profile" Width="100%" runat="server">
                                    <SettingsItemCaptions Location="Left" />
                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                                    <Items>
                                        <dx:LayoutGroup Caption="">
                                            <Items>
                                                <dx:LayoutItem FieldName="" Caption="">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <div>
                                                                <dx:ASPxLabel ID="ASPxLabel1" Font-Bold="true" Font-Size="Large" runat="server" Text="BORDER CONTROL OFFICER MODULE 1 (BCOM1)"></dx:ASPxLabel>
                                                            </div>
                                                            <div>
                                                                <dx:ASPxLabel ID="ASPxLabel2" runat="server" Text="April 22 - OCT. 22, 2019"></dx:ASPxLabel>
                                                            </div>
                                                            <div>
                                                                <dx:ASPxLabel ID="ASPxLabel3" runat="server" Text="Philippine Immigration Academy and Port Operation NAIA
">
                                                                </dx:ASPxLabel>
                                                            </div>

                                                            <dx:ASPxGridView runat="server" EnableRowsCache="true" ID="grid_nomination" Width="100%" KeyFieldName="APPLIC_ID" ClientInstanceName="grid_nomination" AutoGenerateColumns="False">
                                                                <Images>
                                                                    <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                </Images>
                                                                <EditFormLayoutProperties>
                                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                    <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                                </EditFormLayoutProperties>
                                                                <SettingsLoadingPanel ImagePosition="Top" />
                                                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowSelectByRowClick="true" AllowFocusedRow="true" />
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
                                                                <Toolbars>
                                                                    <dx:GridViewToolbar   Visible="true">
                                                                        <Items>
                                                                            <dx:GridViewToolbarItem>
                                                                                <Template>
                                                                                    <dx:ASPxButtonEdit ID="txtSearch" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                                                </Template>
                                                                            </dx:GridViewToolbarItem>
                                                                            <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                        </Items>
                                                                    </dx:GridViewToolbar>
                                                                </Toolbars>
                                                                <Columns>
                                                                    <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="PID NO.">
                                                                        <EditFormSettings />
                                                                        <PropertiesTextEdit>
                                                                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                <RequiredField IsRequired="True" ErrorText="Required" />
                                                                            </ValidationSettings>
                                                                        </PropertiesTextEdit>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="PROFILE_ID" Caption="TITLE">
                                                                        <EditFormSettings />
                                                                        <PropertiesTextEdit>
                                                                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                <RequiredField IsRequired="True" ErrorText="Required" />
                                                                            </ValidationSettings>
                                                                        </PropertiesTextEdit>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="ITEM">
                                                                        <EditFormSettings />
                                                                        <PropertiesTextEdit>
                                                                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                <RequiredField IsRequired="True" ErrorText="Required" />
                                                                            </ValidationSettings>
                                                                        </PropertiesTextEdit>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="DESIGNATION">
                                                                        <EditFormSettings />
                                                                        <PropertiesTextEdit>
                                                                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                <RequiredField IsRequired="True" ErrorText="Required" />
                                                                            </ValidationSettings>
                                                                        </PropertiesTextEdit>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="OFFICE">
                                                                        <EditFormSettings />
                                                                        <PropertiesTextEdit>
                                                                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                <RequiredField IsRequired="True" ErrorText="Required" />
                                                                            </ValidationSettings>
                                                                        </PropertiesTextEdit>
                                                                    </dx:GridViewDataTextColumn>
                                                                </Columns>
                                                            </dx:ASPxGridView>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                            </Items>
                                        </dx:LayoutGroup>
                                    </Items>
                                </dx:ASPxFormLayout>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <dx:TabPage Text="Participantss">
                        <ContentCollection>
                            <dx:ContentControl>






                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                </TabPages>
            </dx:ASPxPageControl>
        </div>
    </div>

</asp:Content>
