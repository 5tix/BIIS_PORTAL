<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="Stop-Reporting.aspx.cs" Inherits="BIIS_PORTAL.IntelDivision.OutOnBail.Stop_Reporting" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">

       <script>

           function SuccessStopReport() {
               window.opener.ReloadData();
               alert('STOP REPORTING SUCCESS!');
               close();
           }


       </script>






</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">



    <div class="container">


        <div id="divAccessDenied" runat="server" visible="false">

            <h3>Access Denied.</h3>

        </div>


        <div id="divMain" runat="server">
            <h5>Office: <%=  Session["USER_LOC_NAME"]  %> ( <%= Session["USER_LOC_CODE"] %> )</h5>
            <h5>User: <%= Session["FULLNAME"] %></h5>


            <br />
            <h5>Stop Reporting</h5>


            <dx:ASPxGridView Width="100%" runat="server" ID="gridIntelReporting" ClientInstanceName="gridIntelReporting" AutoGenerateColumns="False" DataSourceID="" KeyFieldName="ID">
                <Styles>
                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                    <SearchPanel CssClass="col l4 s12"></SearchPanel>
                </Styles>
                <Images>
                    <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
                </Images>
                <SettingsBehavior AllowSort="false" />
                <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                <Columns>

                    <dx:GridViewDataTextColumn FieldName="ID" VisibleIndex="0" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="STATUS" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="LOC_CODE" Caption="Location" VisibleIndex="1">
                        <PropertiesComboBox DataSourceID="dsLocation" ValueField="LOCATION_CODE" TextField="LOCATION_NAME">
                        </PropertiesComboBox>
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataTextColumn FieldName="DOCKET_NO" Caption="Docket #" VisibleIndex="1"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="RELEASED_SIGNBY" Caption="Sign By" VisibleIndex="2"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="RELEASED_SIGNDATE" Caption="Sign Date" VisibleIndex="3"></dx:GridViewDataDateColumn>
                    <dx:GridViewDataDateColumn FieldName="RELEASED_DATE" Caption="Released Date" VisibleIndex="4"></dx:GridViewDataDateColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="REPORTING_SCHED" Caption="Reporting" VisibleIndex="5">
                        <PropertiesComboBox>
                            <Items>
                                <dx:ListEditItem Text="1ST MONDAY, 3RD MONDAY" Value="M1,M3" />
                                <dx:ListEditItem Text="2ND MONDAY, 4TH MONDAY" Value="M2,M4" />
                            </Items>
                        </PropertiesComboBox>
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataTextColumn FieldName="CONTACT_PER_NAME" Caption="Contact " VisibleIndex="6"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="CONTACT_PER_NO" Caption="Contact #" VisibleIndex="7"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="CONTACT_PER_RELATION" Caption="Relationship" VisibleIndex="8"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="CONTACT_PER_EMAIL" Caption="Email" VisibleIndex="9"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="CONTACT_PER_ADDR" Caption="Address" VisibleIndex="10"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="Remarks" VisibleIndex="11"></dx:GridViewDataTextColumn>
                </Columns>

                <Styles>
                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                    <SearchPanel CssClass="col l4 s12"></SearchPanel>
                </Styles>


            </dx:ASPxGridView>
            <br />
            <hr />
            <br />
            <dx:ASPxComboBox runat="server" CssClass="col s12 m12" ID="cboEndReason" Width="100%" Caption="Reason">
                <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                <ValidationSettings Display="Dynamic" >
                    <RequiredField IsRequired="true" ErrorText="Required Field" />
                </ValidationSettings>
                <Items>
                    <dx:ListEditItem Text="DEPORTED" Value="DEPORTED" />
                    <dx:ListEditItem Text="DISMISSED" Value="DISMISSED" />
                </Items>
            </dx:ASPxComboBox>

            <dx:ASPxTextBox runat="server" CssClass="col s12 m12" ID="txtEndRemarks" Width="100%" Caption="Remarks">
                <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                <ValidationSettings Display="Dynamic" >
                    <RequiredField IsRequired="true" ErrorText="Required Field" />
                </ValidationSettings>
            </dx:ASPxTextBox>

            <dx:ASPxTextBox runat="server" ClientInstanceName="txtStopOrder" Caption="Transfer Order" ReadOnly="true" Width="100%" Height="25">
                <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                <ValidationSettings Display="Dynamic">
                    <RequiredField IsRequired="true" ErrorText="Required Field" />
                </ValidationSettings>
            </dx:ASPxTextBox>
             <dx:ASPxUploadControl runat="server" ID="uploadStopOrder" ShowTextBox="false" UploadMode="Standard">

                <ValidationSettings AllowedFileExtensions=".rtf, .pdf, .doc, .docx, .odt, .txt, .xls, .xlsx, .ods, .ppt, .pptx, .odp, .jpe, .jpeg, .jpg, .gif, .png"
                    MaxFileSize="4194304">
                </ValidationSettings>
                <ClientSideEvents TextChanged="function(s,e) { txtStopOrder.SetText(s.GetText()); }" />
            </dx:ASPxUploadControl>


            <br />

            <dx:ASPxButton runat="server" ID="btnSubmit" CssClass="red" ClientInstanceName="btnSubmit" Width="100%" UseSubmitBehavior="true" Text="STOP NOW" OnClick="btnSubmit_Click">
            </dx:ASPxButton>

        </div>




    </div>


    <script>

        const form = document.querySelector('form');

        form.addEventListener('submit', function (e) {

            var btn = e.submitter;

            if (btn.name.indexOf('btnSubmit') > 0) {
                if (!confirm('ARE YOU SURE YOU WANT TO TRANSFER LOCATION THE REPORTING OF THE SUBJECT?')) {
                    e.preventDefault();
                }
            }

        });
    </script>





    <asp:SqlDataSource runat="server" ID="dsLocation" ConnectionString='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT LOCATION_CODE, LOCATION_NAME FROM LOCATION WHERE IS_REMOTE = :IS_REMOTE ORDER BY LOCATION_NAME'>
        <SelectParameters>
            <asp:Parameter Name="IS_REMOTE" DefaultValue="0" />
        </SelectParameters>

    </asp:SqlDataSource>
















</asp:Content>
