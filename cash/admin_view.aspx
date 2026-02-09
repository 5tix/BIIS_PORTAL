<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="admin_view.aspx.cs" Inherits="BIIS_PORTAL.cash.admin_view" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
            <div class="col s12 m6 l4 left">
                <dx:ASPxFormLayout Font-Bold="true" runat="server" Width="100%" CssClass="center-block">
                    <Items>
                        <dx:LayoutGroup Caption="" ColCount="4" GroupBoxStyle-Border-BorderStyle="None">
                            <Items>
                                <dx:LayoutItem Caption=" ">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxDateEdit ID="admin_date_from" Caption="DATE FROM" ClientInstanceName="admin_date_from" DisplayFormatString="dd MMM yyyy" EditFormatString="MM/dd/yyyy" NullText="MM/dd/yyyy" runat="server">
                                                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                            </dx:ASPxDateEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption=" ">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxDateEdit ID="admin_date_to" Caption="DATE TO" ClientInstanceName="admin_date_to" DateRangeSettings-StartDateEditID="date_from" runat="server" DisplayFormatString="dd MMM yyyy" EditFormatString="MM/dd/yyyy" NullText="MM/dd/yyyy">
                                                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                            </dx:ASPxDateEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption=" ">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxButton runat="server" ID="btn_search" AutoPostBack="false" Text="SEARCH">
                                                <ClientSideEvents Click=" function (s, e) { adminview.Refresh();}" />
                                            </dx:ASPxButton>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>
            </div>
            <dx:ASPxGridView runat="server" Settings-GridLines="Horizontal" ID="adminview" KeyFieldName="DEP_ID" DataSourceID="SQL_adminview" Width="100%" ClientInstanceName="adminview">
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
                    <dx:GridViewToolbar Visible="true">
                        <Items>
                            <dx:GridViewToolbarItem>
                                <Template>
                                    <dx:ASPxButtonEdit ID="filelocation_search" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                </Template>
                            </dx:GridViewToolbarItem>
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>
                <Columns>
                    <dx:GridViewDataTextColumn FieldName="USER_FULLNAME" Caption="USER FULLNAME">
                        <EditFormSettings Visible="True" />
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="DEP_ID" Caption="DEPOSITE ID">
                        <EditFormSettings Visible="False" />
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="OFFICE_ID" Visible="false" Caption="OFFICE ID">
                        <EditFormSettings Visible="False" />
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="OFFICE_NAME" Caption="OFFICE NAME">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="COLLECTION_DATE" Caption="COLLECTION DATE">
                        <PropertiesDateEdit DisplayFormatString="dd MMM yyyy" AllowMouseWheel="false" NullText="DD/MM/YYYY">
                        </PropertiesDateEdit>
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="DEP_AMOUNT" Caption="DEPOSITE AMOUNT">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="DEP_CODE" Caption="DEPOSITE CODE">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="DEP_DATE" Caption="DAPOSITE DATE">
                        <PropertiesDateEdit DisplayFormatString="dd MMM yyyy" AllowMouseWheel="false" NullText="DD/MM/YYYY">
                        </PropertiesDateEdit>
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="USER_ID" Caption="USER ID">
                        <EditFormSettings Visible="False" />
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="DATE_ENCODE" Caption="DATE ENCODE">
                        <EditFormSettings Visible="False" />
                        <PropertiesDateEdit DisplayFormatString="dd MMM yyyy" AllowMouseWheel="false" NullText="DD/MM/YYYY">
                        </PropertiesDateEdit>
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="REMARKS">
                    </dx:GridViewDataTextColumn>
                        <dx:GridViewDataBinaryImageColumn Caption="ATTACHMENT" FieldName="SCAN_DEP" ReadOnly="True">
                        <PropertiesBinaryImage ImageHeight="80" ImageWidth="200" >
                        </PropertiesBinaryImage>
                        <Settings AllowAutoFilter="False" AllowAutoFilterTextInputTimer="False" AllowCellMerge="False" AllowDragDrop="False" AllowEllipsisInText="False" AllowFilterBySearchPanel="False" AllowGroup="False" AllowHeaderFilter="False" AllowSort="False" ShowFilterRowMenu="False" ShowFilterRowMenuLikeItem="False" ShowInFilterControl="False" />
                        <DataItemTemplate>
                            <dx:ASPxImageZoom runat="server" ID="zoom" Height="100px" Width="200px" LargeImageLoadMode="OnPageLoad" ShowHintText="true"
                                ImageContentBytes='<%# (byte[])Eval("SCAN_DEP") %>' LargeImageContentBytes='<%# (byte[])Eval("SCAN_DEP") %>'>
                                <SettingsAutoGeneratedImages ImageCacheFolder="~/Thumb/" />
                                <SettingsZoomMode ZoomWindowWidth="2000px" ZoomWindowHeight="2000px" ZoomWindowPosition="Bottom" />
                                <Border BorderStyle="Solid" />
                            </dx:ASPxImageZoom>
                        </DataItemTemplate>
                    </dx:GridViewDataBinaryImageColumn>
                </Columns>
                <Styles>
                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                    <Footer Font-Bold="true" Font-Names="Tahoma" Font-Size="Large"></Footer>
                </Styles>
            </dx:ASPxGridView>
        </div>
    </div>
    <asp:SqlDataSource runat="server" ID="SQL_adminview" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand=''></asp:SqlDataSource>
</asp:Content>
