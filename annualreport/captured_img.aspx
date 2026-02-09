<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="captured_img.aspx.cs" Inherits="BIIS_PORTAL.annualreport.captured_img" Async="true" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <link href="css/style.css" rel="stylesheet" />
    <script type="text/javascript">
        //function refreshgrid() {
        //    gridPhoto.Refresh();
        //}
        function selectedLoc() {
            cbpGetDetails.PerformCallback();
        }
    </script>
    <style>
        .card {
            position: relative;
            height: 200px !important;
            width: 250px !important;
        }

            .card img {
                display: block;
                margin: auto;
                padding: 15px 0;
            }

            .card .info {
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                bottom: 0;
                color: white;
                background-color: black;
                opacity: 0;
                text-align: left;
                transition: all 0.4s ease-in-out;
                -webkit-transition: all 0.4s ease-in-out;
                -moz-transition: all 0.4s ease-in-out;
                -ms-transition: all 0.4s ease-in-out;
                -o-transition: all 0.4s ease-in-out;
            }

            .card:hover .info {
                opacity: 0.8;
            }

        .info .address {
            padding: 10px 25px;
        }

        .info p {
            margin-top: 45px;
        }

        .card .info p,
        .card .info span {
            font-size: 15pt;
            color: white;
            opacity: 0;
            -webkit-transition: all 0.3s ease-out;
            -moz-transition: all 0.3s ease-out;
            -ms-transition: all 0.3s ease-out;
            -o-transition: all 0.3s ease-out;
            transition: all 0.3s ease-out;
            -moz-transform: scale(0);
            -webkit-transform: scale(0);
            -o-transform: scale(0);
            -ms-transform: scale(0);
            transform: scale(0);
        }

        .card .info .address span {
            font-size: 10pt;
        }

        .card:hover .info p,
        .card:hover .info span {
            opacity: 1;
            -moz-transform: scale(1);
            -webkit-transform: scale(1);
            -o-transform: scale(1);
            -ms-transform: scale(1);
            transform: scale(1);
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
   <dx:ASPxCallbackPanel runat="server" ID="cbpGetDetails" ClientInstanceName="cbpGetDetails" OnCallback="cbpGetDetails_Callback">
       <PanelCollection>
           <dx:PanelContent>

               <div class="container1" style="padding: 50px;">
                   <div class="row" style="padding: 10px 10px;">
                        <dx:ASPxComboBox runat="server" ID="cmbLocation" ClientInstanceName="cmbLocation" Caption="LOCATION" Width="350px" CaptionSettings-Position="Top" CaptionStyle-Font-Size="Medium" DataSourceID="LocationDBPortalSQL" TextField="LOCATION_NAME" ValueField="LOCATION_CODE" TextFormatString="{0} [{1}]">
                            <ClientSideEvents SelectedIndexChanged="selectedLoc" />
                            <Columns>
                                <dx:ListBoxColumn FieldName="LOCATION_CODE" Caption="Location Code" />
                                <dx:ListBoxColumn FieldName="LOCATION_NAME" Caption="Location Name" />
                            </Columns>
                        </dx:ASPxComboBox>
                        <asp:SqlDataSource runat="server" ID="LocationDBPortalSQL" ConnectionString='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "LOCATION_CODE", "LOCATION_NAME" FROM "LOCATION" ORDER BY "LOCATION_NAME"'></asp:SqlDataSource>
                    </div>

                   <div class="row">

                       <asp:SqlDataSource ID="sqlCapturedDS" runat="server"
                            ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>'
                            SelectCommand=""></asp:SqlDataSource>

                       <dx:ASPxCardView ID="CardView" ClientInstanceName="CardView" runat="server" AutoGenerateColumns="false" EnableCardsCache="false" OnDataBinding="CardView_DataBinding">
                            <SettingsPager SettingsTableLayout-RowsPerPage="2" SettingsTableLayout-ColumnCount="4" EnableAdaptivity="true" />
                            <Columns>
                                <dx:CardViewBinaryImageColumn FieldName="CAPTURED_IMAGE">
                                    <PropertiesBinaryImage ImageWidth="150px" ImageHeight="150px" />
                                </dx:CardViewBinaryImageColumn>
                                <dx:CardViewColumn FieldName="ID" />
                                <dx:CardViewColumn FieldName="ID1" UnboundType="String" UnboundExpression="'Application No.:&nbsp;' + [ID]" />
                                <dx:CardViewColumn FieldName="FIRSTNAME" />
                                <dx:CardViewColumn FieldName="LASTNAME" />
                                <dx:CardViewColumn FieldName="FULLNAME" UnboundType="String" UnboundExpression="[FIRSTNAME] + '&nbsp;' + [LASTNAME]" />
                                <dx:CardViewColumn FieldName="DOB" />
                                <dx:CardViewColumn FieldName="DOB1" UnboundType="String" UnboundExpression="'Birthdate:&nbsp;' + [DOB]" />
                                <dx:CardViewColumn FieldName="LOCATION_NAME" />
                                <dx:CardViewColumn FieldName="LOCATION_NAME1" UnboundType="String" UnboundExpression="'Transacting Office:&nbsp;' + [LOCATION_NAME]" />
                                <dx:CardViewColumn FieldName="REF_NO" />
                                <dx:CardViewColumn FieldName="REF_NO1" UnboundType="String" UnboundExpression="'Reference No.:&nbsp;' + [REF_NO]" />
                                <dx:CardViewColumn FieldName="ICARD_NO" />
                                <dx:CardViewColumn FieldName="ICARD_NO1" UnboundType="String" UnboundExpression="'ICARD No.:&nbsp;' + [ICARD_NO]" />
                                <dx:CardViewColumn FieldName="CITZ" />
                                <dx:CardViewColumn FieldName="SEX" />
                                <dx:CardViewColumn FieldName="NUMS" UnboundType="String" UnboundExpression="[REF_NO] + '&nbsp;' + [ICARD_NO]" />
                                <dx:CardViewColumn FieldName="DOBCITZ" UnboundType="String" UnboundExpression="[DOB] + '&nbsp;|&nbsp;' + [CITZ] + '&nbsp;|&nbsp;' + [SEX]" />
                                <dx:CardViewColumn FieldName="STATUS" />
                                <dx:CardViewColumn FieldName="STATUS_DESC" />
                                <dx:CardViewColumn FieldName="USER_FULLNAME" />
                                <dx:CardViewColumn FieldName="USER_FULLNAME1" UnboundType="String" UnboundExpression="'Assessor:&nbsp;' + [USER_FULLNAME]" />
                                <dx:CardViewColumn FieldName="CREATED" Settings-AllowHeaderFilter="True" />
                                <dx:CardViewColumn FieldName="CREATED1" UnboundType="String" UnboundExpression="'Transaction Date:&nbsp;' + [CREATED]" />
                            </Columns>
                            <Templates>
                                <Card>
                                    <dx:ASPxBinaryImage ID="Photo" runat="server" Value='<%# Eval("CAPTURED_IMAGE") %>' />
                                    <div class="info">
                                        <p style="text-align: center !important;">
                                            <dx:ASPxLabel runat="server" Text='<%# Eval("FULLNAME") %>' />
                                        </p>

                                        <div class="address">
                                            <dx:ASPxLabel runat="server" Text='<%# Eval("DOB1") %>' />
                                            <br />
                                            <dx:ASPxLabel runat="server" Text='<%# Eval("ID1") %>' />
                                            <br />
                                            <dx:ASPxLabel runat="server" Text='<%# Eval("REF_NO1") %>' />
                                            <br />
                                            <dx:ASPxLabel runat="server" Text='<%# Eval("ICARD_NO1") %>' />
                                            <br />
                                            <dx:ASPxLabel runat="server" Text='<%# Eval("LOCATION_NAME1") %>' />
                                            <br />
                                            <dx:ASPxLabel runat="server" Text='<%# Eval("USER_FULLNAME1") %>' />
                                            <br />
                                            <dx:ASPxLabel runat="server" Text='<%# Eval("CREATED1") %>' />
                                        </div>
                                    </div>
                                </Card>
                            </Templates>
                            <Styles>
                                <Card CssClass="card" />
                            </Styles>
                        </dx:ASPxCardView>

                   </div>
               </div>

           </dx:PanelContent>
       </PanelCollection>
   </dx:ASPxCallbackPanel>
</asp:Content>
