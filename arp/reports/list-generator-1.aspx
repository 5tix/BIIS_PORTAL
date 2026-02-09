<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="list-generator-1.aspx.cs" Inherits="BIIS_PORTAL.arp.reports.list_generator_1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <div class="container">
        <h3>Arps List</h3>




        <div class="row">
            <h5>Parameters</h5>
            <div class="col s12 m3 l2">
                <dx:ASPxDateEdit runat="server" ID="dateFrom" Caption="From" Width="100%">
                    <CaptionSettings Position="Top" />
                    <ValidationSettings Display="Dynamic">
                        <RequiredField IsRequired="true" />
                    </ValidationSettings>
                </dx:ASPxDateEdit>


                <dx:ASPxDateEdit runat="server" ID="dateTo" Caption="To" Width="100%">
                    <CaptionSettings Position="Top" />
                    <DateRangeSettings StartDateEditID="dateFrom" />
                    <ValidationSettings Display="Dynamic">
                        <RequiredField IsRequired="true" />
                    </ValidationSettings>
                </dx:ASPxDateEdit>

                <br />

                <dx:ASPxButton runat="server" ID="btnSubmit" Text="Submit" Width="100%" OnClick="btnSubmit_Click"></dx:ASPxButton>


            </div>
            <div class="col s12 m9 l10">


                <dx:ASPxGridView runat="server" Width="100%" ID="gridviewResult" AutoGenerateColumns="false" KeyFieldName="Id">

                    <SettingsPager Mode="ShowPager" Visible="true" AlwaysShowPager="true" PageSize="10">
                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                    </SettingsPager>

                    <SettingsAdaptivity HideDataCellsAtWindowInnerWidth="400" AdaptivityMode="HideDataCells"></SettingsAdaptivity>

                    <SettingsExport ExportSelectedRowsOnly="true" ExportEmptyDetailGrid="false" EnableClientSideExportAPI="true"></SettingsExport>

                    <Settings HorizontalScrollBarMode="Auto" />



                    <Toolbars>
                        <dx:GridViewToolbar Name="Hello">
                            <Items>
                                <dx:GridViewToolbarItem Command="ExportToXlsx" Text="Xlsx (selected)"></dx:GridViewToolbarItem>
                            </Items>
                        </dx:GridViewToolbar>
                    </Toolbars>

                    <Columns>


                        <dx:GridViewCommandColumn ShowSelectCheckbox="true" SelectCheckBoxPosition="Left" SelectAllCheckboxMode="AllPages"></dx:GridViewCommandColumn>
                        <dx:GridViewDataTextColumn>
                            <DataItemTemplate>
                             
                                <a href="profile1.aspx?id=<%# Container.KeyValue %>" target="_blank">Details</a>
                            </DataItemTemplate>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Id" Visible="false"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="SSRN"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Location">
                            <Settings  AllowHeaderFilter="True"  />
                            <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="LastName"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="FirstName"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="MiddleName"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataDateColumn FieldName="BirthDate" >
                            <PropertiesDateEdit DisplayFormatString="dd MMM, yyyy"></PropertiesDateEdit>
                        </dx:GridViewDataDateColumn>
                        <dx:GridViewDataTextColumn FieldName="Sex">
                            <Settings  AllowHeaderFilter="True"  />
                            <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Citizenship">
                            <Settings  AllowHeaderFilter="True"  />
                            <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="CivilStatus"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="MobileNumber"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="EMail"></dx:GridViewDataTextColumn>
                    </Columns>

                </dx:ASPxGridView>
            </div>
        </div>



    </div>
</asp:Content>
