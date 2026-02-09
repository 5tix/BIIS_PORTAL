<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="for_disposal.aspx.cs" Inherits="BIIS_PORTAL.RIMS.for_disposal" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">


    



    <dx:ASPxGridView runat="server" DataSourceID="SQL_SERVICING" Settings-GridLines="Horizontal" KeyFieldName="RECORDS_ID" ID="grid_servicing" Width="100%" ClientInstanceName="grid_servicing">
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
                                   <%-- <Toolbars>
                                        <dx:GridViewToolbar EnableAdaptivity="true" Visible="true">
                                            <Items>
                                                <dx:GridViewToolbarItem>
                                                    <Template>
                                                        <dx:ASPxButtonEdit ID="FILE_search" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                    </Template>
                                                </dx:GridViewToolbarItem>
                                                <dx:GridViewToolbarItem Command="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                <dx:GridViewToolbarItem Command="Delete" Text="Delete" BeginGroup="true" DisplayMode="ImageWithText" />
                                            </Items>
                                        </dx:GridViewToolbar>
                                    </Toolbars>--%>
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
                                </dx:ASPxGridView>
















</asp:Content>
