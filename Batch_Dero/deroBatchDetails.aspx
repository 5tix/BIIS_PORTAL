<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="deroBatchDetails.aspx.cs" Inherits="BIIS_PORTAL.deropakshet.deroBatchDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style>
        td{
            border-radius:0px!important;
        }
        .head1 {
            float: left;
            font-size: 1.68rem;
            color: #0c7c72;
            font-weight: 700;
            letter-spacing: 0.5px;
            margin-left: 6px;
            color: #194569;
            padding-left: 20px;
        }

        .sm12 {
            float: left;
            margin: auto;
            padding-top: 10px;
            padding-left: 25px;
            letter-spacing: 0.5px;
            font-weight: 700;
            font-size: 16px;
            color: black;
        }
        .tmp{
            margin-left:10px!important;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <script>
        function saveTemporary() {
            if (confirm('Are you sure you want to save selected rows?')) {
                gvMain.PerformCallback('saveTemp');
            }
        }

        function gvMain_EndCallback(s, e) {
            //jsproperties

            if (s.cpSaveTempSuccess == "1") {
                alert('Save Success');
            }
        }

    </script>

    <div class="container1" style="margin: 50px;">

        <div class="row">
            <div style="padding-top: 10px; margin-bottom: 0px;">
                <div class="row" style="margin-bottom: 5px;">
                    <dx:ASPxLabel ID="lblFullName" ClientInstanceName="lblFullName" runat="server" CssClass="head1"></dx:ASPxLabel>
                </div>
                <div class="row" style="padding-bottom: 10px; background: #eeeeee; padding-left: 25px;">
                    <dx:ASPxLabel ID="lblPassportNo" ClientInstanceName="lblPassportNo" runat="server" CssClass="sm12"></dx:ASPxLabel>
                    <dx:ASPxLabel ID="lblFlightNo" ClientInstanceName="lblFlightNo" runat="server" CssClass="sm12"></dx:ASPxLabel>
                    <dx:ASPxLabel ID="lblDepDate" ClientInstanceName="lblDepDate" runat="server" CssClass="sm12"></dx:ASPxLabel>
                </div>
                <div class="row" style="padding-left: 20px; margin-bottom: 0px;">
                    <label style="font-size: 15px; font-weight: bold; color: #c11b0e; letter-spacing: 0.5px;">RESULT THRESHOLD</label>
                    <dx:ASPxComboBox runat="server" ID="cboScoreLimit" AutoPostBack="false" ClientInstanceName="cboScoreLimit" Font-Bold="true" NullTextStyle-Font-Italic="true" Width="130px" Style="font-size: 18px;">
                        <Items>
                            <dx:ListEditItem Value="40" />
                            <dx:ListEditItem Value="50" Selected="true" />
                            <dx:ListEditItem Value="60" />
                            <dx:ListEditItem Value="70" />
                            <dx:ListEditItem Value="80" />
                            <dx:ListEditItem Value="90" />
                        </Items>
                        <ClientSideEvents SelectedIndexChanged="function(s,e){ gvMain.Refresh();  }" />
                    </dx:ASPxComboBox>
                </div>
            </div>
        </div>
        <div class="row">
            <dx:ASPxGridView runat="server" ID="gvMain" ClientInstanceName="gvMain" KeyFieldName="CTRL_NO" OnCustomCallback="gvMain_CustomCallback">
                <Paddings Padding="19" />
                <ClientSideEvents EndCallback="function(s,e) { gvMain_EndCallback(s,e); }" />
                <Images>
                    <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                </Images>
                <SettingsLoadingPanel ImagePosition="Top" Mode="ShowOnStatusBar" />
                <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                <SettingsBehavior AllowFocusedRow="true" EnableRowHotTrack="true" />
                <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" />
                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="20" ShowEmptyDataRows="true"></SettingsPager>
                <SettingsSearchPanel CustomEditorID="txtSearch" />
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
                                    <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002;  Search here..." Width="250px"></dx:ASPxButtonEdit>
                                </Template>
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem Command="ExportToXls" />
                            <dx:GridViewToolbarItem Command="ExportToXlsx" ItemStyle-CssClass="tmp" />
                            <dx:GridViewToolbarItem>
                                <Template>
                                    <dx:ASPxButton runat="server" Text="Save Temporary" AutoPostBack="false" CssClass="btn btn-large blue">
                                        <ClientSideEvents Click="function(s,e) { saveTemporary(); }" />
                                    </dx:ASPxButton>
                                </Template>
                            </dx:GridViewToolbarItem>
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>

                <Columns>
                    <dx:GridViewCommandColumn ShowSelectCheckbox="true" SelectAllCheckboxMode="AllPages"></dx:GridViewCommandColumn>
                    <dx:GridViewDataTextColumn FieldName="DERO_TYPE" Caption="DERO TYPE"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="STATUS_DISPLAY" Caption="STATUS" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="ORD_REF_NO" Caption="ORDER REF NO." CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="SURNAME" Caption="LASTNAME" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="FIRSTNAME" Caption="FIRSTNAME" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="MIDDLENAME" Caption="MIDDLENAME" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="BIRTHDATE" Caption="BIRTHDATE" CellStyle-HorizontalAlign="Center"></dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="PASSPORT_NO" Caption="PASSPORT NO." CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>

                    <dx:GridViewDataTextColumn FieldName="CTRL_NO" Visible="false" Caption="CONTROL NO." CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                </Columns>
            </dx:ASPxGridView>
        </div>



    </div>



</asp:Content>
