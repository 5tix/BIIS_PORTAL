<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="FileUpload_Dero.aspx.cs" Inherits="BIIS_PORTAL.Batch_Dero.FileUpload_Dero" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style>
        td{
            border-radius:0px!important;
        }
        .dxgvControl_MaterialCompact a{
            color:#0da271!important;
            font-weight:bold;
            letter-spacing:1px;
            font-size:18px;
            text-decoration:none;
        }
        .dxgvControl_MaterialCompact a:hover{
            text-decoration:underline;
        }
        /*.dxgvControl_MaterialCompact .dxgvTable_MaterialCompact .dxgvFocusedRow_MaterialCompact a, .dxgvControl_MaterialCompact .dxgvTable_MaterialCompact .dxgvFocusedGroupRow_MaterialCompact a{
            color:darkblue!important;
        }*/
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <div class="container1" style="margin: 50px;">
        <div class="row">
            <div class="col s12" style="padding-top: 10px;">
                <label style="font-size: 15px; font-weight: normal; color: black;">File Attachment(s)</label>
                <dx:ASPxUploadControl ID="ASPxUploadControl2" runat="server" AutoStartUpload="true" UploadMode="Auto" OnFileUploadComplete="ASPxUploadControl2_FileUploadComplete" AdvancedModeSettings-EnableMultiSelect="true" Width="300px">
                    <ClientSideEvents FileUploadComplete="function(s,e){ GridView1.Refresh(); }" />
                    <AdvancedModeSettings EnableMultiSelect="True" EnableFileList="True" EnableDragAndDrop="True" />
                </dx:ASPxUploadControl>
            </div>

            <dx:ASPxCallbackPanel runat="server" ID="cb_insert_data" ClientInstanceName="cb_insert_data" OnCallback="cb_insert_data_Callback">
                <ClientSideEvents EndCallback="" />
            </dx:ASPxCallbackPanel>

            <div class="col s12">
                <asp:Label runat="server" ID="Label1"></asp:Label>
                <dx:ASPxGridView runat="server" EnableRowsCache="true" ID="GridView1" Width="100%" ClientInstanceName="GridView1" AutoGenerateColumns="False">

                    <Images>
                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                    </Images>
                    <EditFormLayoutProperties>
                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                    </EditFormLayoutProperties>
                    <SettingsLoadingPanel ImagePosition="Top" />
                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" AllowSelectByRowClick="true" />
                    <Settings ColumnMinWidth="90" />
                    <SettingsCommandButton>
                        <CancelButton Text="Cancel">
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
                        <Header Font-Bold="false" HorizontalAlign="Left" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
                        <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                        <FocusedRow BackColor="#F5F5F5" ForeColor="Black"></FocusedRow>
                    </Styles>
                    <Toolbars>
                        <dx:GridViewToolbar Visible="true">
                            <Items>
                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                            </Items>
                        </dx:GridViewToolbar>
                    </Toolbars>
                    <Columns>
                        <dx:GridViewDataTextColumn FieldName="FlightNumber" Caption="FLIGHT NUMBER"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataDateColumn FieldName="DepartureDateDate" Caption="DEPARTURE"></dx:GridViewDataDateColumn>
                        <dx:GridViewDataTextColumn FieldName="PassportNumber" Caption="PASSPORT NUMBER"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="LastName" Caption="LAST NAME"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="FirstName" Caption="FIRST NAME"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataDateColumn FieldName="DepartureDate" Caption="DEPARTURE"></dx:GridViewDataDateColumn>
                        <dx:GridViewDataHyperLinkColumn FieldName="HyperLinkColumn" Caption="COUNT(S)" UnboundExpression="'~/batch_dero/derobatchdetails.aspx?ln=' + [LastName] + '&fn=' + [FirstName] + '&pn=' + [PassportNumber] + '&c=' + [Count] + '&flt=' + [FlightNumber] + '&dd=' + [DepartureDate]" UnboundType="String">
                            <PropertiesHyperLinkEdit TextField="Count" Target="_blank">
                            </PropertiesHyperLinkEdit>
                        </dx:GridViewDataHyperLinkColumn>
                    </Columns>
                </dx:ASPxGridView>
            </div>



        </div>
    </div>


</asp:Content>
<%--NavigateUrlFormatString="~/Batch_Dero/deroBatchDetails.aspx?a={1}&b={2}&c={3}&d={}"--%>