<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="weg_files.aspx.cs" Inherits="BIIS_PORTAL.cqss.weg_files" %>

<%@ Register TagPrefix="pdfviewerTag" TagName="PdfViewer" Src="~/ASCX/PdfViewer.ascx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style>
        td {
            border-radius: 0px !important;
        }

        .title1 {
            float: left;
            font-size: 1.3rem;
            color: #0c7c72;
            font-weight: 700;
            letter-spacing: 0.5px;
            margin-left: 0px;
            color: #194569;
            padding-left: 5px;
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

        .tmp {
            margin-left: 10px !important;
        }
    </style>
    <script type="text/javascript">
        function onClickGridViewPdf(s, e) {
            s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onSetDetailGridView);
        }

        function onSetDetailGridView(value) {
            document.getElementById('hiddenPdfId').value = value;
            cbPdfViewer.PerformCallback(value);
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <asp:HiddenField ID="hiddenPdfId" runat="server" ClientIDMode="Static" />
    <div class="container1" style="margin: 10px 50px;">
        <div class="row">
            <div style="padding-top: 10px; margin-bottom: 0px;">
                <div class="row" style="margin-bottom: 5px;">
                    <dx:ASPxLabel ID="lblRefNo" ClientInstanceName="lblRefNo" runat="server" CssClass="head1"></dx:ASPxLabel>
                    <dx:ASPxLabel ID="lblFullName" ClientInstanceName="lblFullName" runat="server" CssClass="head1"></dx:ASPxLabel>
                </div>
                <div class="row" style="padding-bottom: 10px; background: #eeeeee; padding-left: 25px;">
                    <dx:ASPxLabel ID="lblDOB" ClientInstanceName="lblDOB" runat="server" CssClass="sm12"></dx:ASPxLabel>
                    <dx:ASPxLabel ID="lblGender" ClientInstanceName="lblGender" runat="server" CssClass="sm12"></dx:ASPxLabel>
                    <dx:ASPxLabel ID="lblCitz" ClientInstanceName="lblCitz" runat="server" CssClass="sm12"></dx:ASPxLabel>
                    <dx:ASPxLabel ID="lblPassportNo" ClientInstanceName="lblPassportNo" runat="server" CssClass="sm12"></dx:ASPxLabel>
                </div>
            </div>
        </div>
        <div class="row">
            <div class="col s6">
                <div class="row" style="padding:20px;">
                    <asp:SqlDataSource runat="server" ID="sqlGvDetailPage" ConnectionString='<%$ connectionstrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ connectionstrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>'
                        SelectCommand="SELECT EWR.ID, EWR.NAME, EWR.ATTACHMENT_FILENAME FROM EFORMS_WEG_REQUIREMENTS EWR
        INNER JOIN EFORMS_WEG EW ON EW.ID = EWR.EFORMS_WEG_ID WHERE EW.REFERENCE_NO = :REFERENCE_NO">
                        <SelectParameters>
                            <asp:Parameter Name="REFERENCE_NO" Type="String"></asp:Parameter>
                        </SelectParameters>
                    </asp:SqlDataSource>

                    <label class="title1">UPLOADED FILES</label>
                    <dx:ASPxGridView runat="server" ID="gridViewFileDetail" ClientInstanceName="gridViewFileDetail" AutoGenerateColumns="false" DataSourceID="sqlGvDetailPage" KeyFieldName="ID">
                        <ClientSideEvents CustomButtonClick="onClickGridViewPdf" />
                        <SettingsLoadingPanel ImagePosition="Top" Mode="ShowOnStatusBar" />
                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                        <SettingsBehavior AllowDragDrop="false" AllowSort="false" AllowFocusedRow="true" />
                        <Images>
                            <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                        </Images>
                        <Columns>
                            <dx:GridViewDataTextColumn Caption="ID" FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn Caption="TYPE" FieldName="NAME" CellStyle-HorizontalAlign="Left"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn Caption="FILENAME" FieldName="ATTACHMENT_FILENAME" CellStyle-HorizontalAlign="Left"></dx:GridViewDataTextColumn>
                            <dx:GridViewCommandColumn Caption="ACTION" Width="20%" HeaderStyle-HorizontalAlign="Center">
                                <CustomButtons>
                                    <dx:GridViewCommandColumnCustomButton ID="VIEW" Text="View Image" Image-IconID="view_card_16x16devav" Visibility="AllDataRows">
                                        <Styles Style-ForeColor="#333333"></Styles>
                                    </dx:GridViewCommandColumnCustomButton>
                                </CustomButtons>
                            </dx:GridViewCommandColumn>
                        </Columns>
                        <Styles>
                            <Header Font-Bold="false" HorizontalAlign="Left" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
                            <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                            <FocusedRow BackColor="#F5F5F5" ForeColor="Black"></FocusedRow>
                        </Styles>
                    </dx:ASPxGridView>
                </div>


            </div>
            <div class="col s6">
                <dx:ASPxCallbackPanel runat="server" ID="cbPdfViewer" ClientInstanceName="cbPdfViewer" OnCallback="cbPdfViewer_Callback">
                    <PanelCollection>
                        <dx:PanelContent>
                            <pdfviewerTag:PdfViewer ID="pdfViewer" runat="server" />
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </div>
        </div>
    </div>
</asp:Content>
