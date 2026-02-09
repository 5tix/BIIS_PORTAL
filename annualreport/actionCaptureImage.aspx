<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="actionCaptureImage.aspx.cs" Inherits="BIIS_PORTAL.annualreport.actionCaptureImage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function setfilter() {
            refreshGrid.PerformCallback();
            gvmain.Refresh();
        }
    </script>
    <link href="css/style.css" rel="stylesheet" />
    <style>
        .profile_img1 {
            position:absolute;
            right:5px;
            top:2px;
            width: 200px;
            height: 200px;
            object-fit:scale-down!important;
            border:1px solid #ddd;
            background-color:#eee;
           border-radius:0%!important;
        }
        .cbody2{
            font-weight:bold!important;
            letter-spacing:1px!important;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <dx:ASPxCallback runat="server" ClientInstanceName="refreshGrid"></dx:ASPxCallback>
    <br />
    <br />
    <div class="container">
        <div class="row col s12">
            <div class="col s5">
                <dx:ASPxComboBox Caption="OFFICE LOCATION" Width="100%" runat="server" ID="cmboffloc" ClientInstanceName="cmboffloc" DataSourceID="sqloffloc" TextField="LOCATION_NAME" ValueField="LOCATION_CODE" AllowNull="false">
                    <CaptionStyle Font-Size="Medium" Font-Bold="true"></CaptionStyle>
                    <CaptionSettings Position="Top" />
                </dx:ASPxComboBox>
            </div>
            <div class="col s3">
                <dx:ASPxDateEdit Caption="START DATE" Width="100%" runat="server" ID="destart" ClientInstanceName="deend" AllowNull="false">
                    <CaptionStyle Font-Size="Medium" Font-Bold="true"></CaptionStyle>
                    <CaptionSettings Position="Top" />
                </dx:ASPxDateEdit>
            </div>
            <div class="col s3">
                <dx:ASPxDateEdit Caption="END DATE" Width="100%" runat="server" ID="deend" ClientInstanceName="deend" AllowNull="false">
                    <CaptionStyle Font-Size="Medium" Font-Bold="true"></CaptionStyle>
                    <CaptionSettings Position="Top" />
                    <DateRangeSettings StartDateEditID="destart" />
                </dx:ASPxDateEdit>
            </div>
            <div class="col s1" style="padding-top: 39px">
                <dx:ASPxButton runat="server" AutoPostBack="false" Text="&#xf00c;" Width="100%" Font-Size="Medium" Height="45px">
                    <ClientSideEvents Click="setfilter" />
                </dx:ASPxButton>
            </div>
        </div>
    </div>

    <div class="container">
        <dx:ASPxGridView runat="server" ID="gvmain" DataSourceID="sqlmainlist" ClientInstanceName="gvmain" OnCustomColumnDisplayText="gvmain_CustomColumnDisplayText">
            <Paddings Padding="19" />

             <Toolbars>
                <dx:GridViewToolbar Visible="true">
                             <Items>


                                  <dx:GridViewToolbarItem BeginGroup="true" Command="ExportToXls" />
                                          </Items>

                                </dx:GridViewToolbar>

                            </Toolbars>
            <Images>
                <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
            </Images>
            <SettingsLoadingPanel ImagePosition="Top" />
            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
            <SettingsBehavior AllowFocusedRow="true" EnableRowHotTrack="true" />
            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="200" ShowEmptyDataRows="false">
                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
            </SettingsPager>
            <SettingsSearchPanel CustomEditorID="txtSearch" />
            <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
            <Settings ShowColumnHeaders="false" />
            <Styles>
                <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
                <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                <FocusedRow BackColor="#F5F5F5" ForeColor="Black"></FocusedRow>
            </Styles>
            <Columns>
                <dx:GridViewDataBinaryImageColumn FieldName="CAPTURED_IMAGE" Caption="-"></dx:GridViewDataBinaryImageColumn>
                <dx:GridViewDataTextColumn FieldName="APP_ID" Caption="-"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="CREATED" Caption="-"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="USER_FULLNAME" Caption="-"></dx:GridViewDataTextColumn>
                 <dx:GridViewDataTextColumn FieldName="ICARD_NO" Caption="-"></dx:GridViewDataTextColumn>
                 <dx:GridViewDataTextColumn FieldName="REF_NO" Caption="-"></dx:GridViewDataTextColumn>
                
            </Columns>
            <Templates>
                <DataRow>
                    <div style="padding: 5px">

                        <div class="card" style="padding:20px;">
 
                            <div class="card-body1">
                                <dx:ASPxBinaryImage ID="ProfileImage" runat="server" CssClass="profile_img1" AlternateText="IMG" Value='<%# Eval("CAPTURED_IMAGE") %>' />
                                <table id="tb_icarddetails">
                                    <tr>
                                    <th>ACR I-Card No. :</th>
                                    <td><dx:ASPxLabel ID="lblICard" ClientInstanceName="lblICard" runat="server" CssClass="cbody2" Text='<%# Eval("ICARD_NO") %>'></dx:ASPxLabel></td>
                                    </tr>
                                    <tr>
                                    <th>Reference No. :</th>
                                    <td><dx:ASPxLabel ID="lblRefNo" ClientInstanceName="lblRefNo" runat="server" CssClass="cbody2" Text='<%# Eval("REF_NO") %>'></dx:ASPxLabel></td>
                                    </tr>
                                    <tr>
                                    <th>Captured By :</th>
                                    <td><dx:ASPxLabel ID="lblCapturedBy" ClientInstanceName="lblCapturedBy" runat="server" CssClass="cbody2" Text='<%# Eval("USER_FULLNAME") %>'></dx:ASPxLabel></td>
                                    </tr>
                                    <tr>
                                    <th>Date & Time Captured :</th>
                                    <td><dx:ASPxLabel ID="lblDtCaptured" ClientInstanceName="lblDtCaptured" runat="server" CssClass="cbody2" Text='<%# Eval("CREATED") %>'></dx:ASPxLabel></td>
                                    </tr>
                                    

                                </table>
                                                                    
                            </div>
                        </div>



                        <%--<table id="templateTable">
                            <tr>
                                <td class="imageCell" rowspan="5">
                                    <dx:ASPxBinaryImage ID="ASPxBinaryImage1" runat="server" Value='<%# Eval("CAPTURED_IMAGE") %>' />
                                </td>
                            </tr>
                            <tr>
                                <td class="cls1">REFERENCE NO.:
                                </td>
                                <td class="value">
                                    <dx:ASPxLabel ID="ASPxLabel4" runat="server" Text='<%# Eval("REF_NO") %>' />
                                </td>
                            </tr>
                            <tr>
                                <td>ACR I-CARD NO.:
                                </td>
                                <td class="value">
                                    <dx:ASPxLabel ID="ASPxLabel3" runat="server" Text='<%# Eval("ICARD_NO") %>' />
                                </td>
                            </tr>
                            <tr>
                                <td>DATE & TIME CAPTURED:
                                </td>
                                <td class="value">
                                    <dx:ASPxLabel ID="ASPxLabel1" runat="server" Text='<%# Eval("CREATED") %>' />
                                </td>
                            </tr>
                            <tr>
                                <td>CAPTURED BY:
                                </td>
                                <td class="value">
                                    <dx:ASPxLabel ID="ASPxLabel2" runat="server" Text='<%# Eval("USER_FULLNAME") %>' />
                                </td>
                            </tr>
                        </table>--%>
                    </div>
                </DataRow>
            </Templates>

                 <%--EXPORT TO EXCEL FILE--%>
                            <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" />

        </dx:ASPxGridView>
    </div>
    <asp:SqlDataSource ID="sqloffloc" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT LOCATION_CODE, LOCATION_NAME FROM BI_PORTAL.LOCATION ORDER BY LOCATION_NAME ASC"></asp:SqlDataSource>

    <asp:SqlDataSource ID="sqlmainlist" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT A.REF_NO, A.ICARD_NO, B.APP_ID, C.CAPTURED_IMAGE, C.CREATED, B.USER_FULLNAME FROM APPS A INNER JOIN APP_ACTIONS B ON A.ID = B.APP_ID INNER JOIN APP_ACTION_CAPTURE C ON B.ID = C.APP_ACTION_ID WHERE A.OFFLOC_ID = :OFFLOC_ID AND TRUNC(B.MODIFIED) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) ORDER BY C.CREATED DESC">
        <SelectParameters>
            <asp:Parameter Name="OFFLOC_ID" Type="String" />
            <asp:Parameter Name="DATE1" Type="DateTime" />
            <asp:Parameter Name="DATE2" Type="DateTime" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
