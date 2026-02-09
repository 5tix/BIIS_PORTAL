<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="Profile-Reporting.aspx.cs" Inherits="BIIS_PORTAL.IntelDivision.Profile_Reporting" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">

    <script>
        function SuccessReport() {
            alert('SUBJECT IS SUCCESSFULLY REPORTED');
            // window.opener.ReloadData();
            close();
        }

        function SuccessStopReport() {
            window.opener.ReloadData();
            close();
        }


        function SuccessTransferLocation() {
            window.opener.ReloadData();
            close();
        }



        function ShowCamera() {
            window.open('../camera.aspx', 'null', 'width = 900, height = 520, toolbar = no, scrollbars = no, location = no, resizable = yes');
        }

        function CapturePhoto(img) {
            imgPhoto.GetMainElement().src = img;
            txtSubjectPhotoBase64.SetText(img);
        }


    </script>


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">


    <%if (IsReportingFound == false) %>
    <%{%>
    <div class="container">
        <h5>Office: <%=  Session["USER_LOC_NAME"]  %> ( <%= Session["USER_LOC_CODE"] %> )</h5>
        <h5>User: <%= Session["FULLNAME"] %></h5>
        <br />
        <br />
        <br />


        <h4>No Record Found.</h4>
    </div>
    <%} %>

    <%else if (IsUserAllowOnReportingLocation == false) %>
    <%{ %>
    <div class="container">

        <h5>Office: <%=  Session["USER_LOC_NAME"]  %> ( <%= Session["USER_LOC_CODE"] %> )</h5>
        <h5>User: <%= Session["FULLNAME"] %></h5>
        <br />
        <br />
        <br />


        <h4>Access Denied: Invalid Location.</h4>
    </div>
    <%} %>



    <%else %>
    <%{ %>

    <div class="container">


        <h5>Office: <%=  Session["USER_LOC_NAME"]  %> ( <%= Session["USER_LOC_CODE"] %> )</h5>
        <h5>User: <%= Session["FULLNAME"] %></h5>

        <h5>REPORTING (<span runat="server" id="labelReportStatus"></span>)</h5>


        <%-- <%if (CanStopReporting) %>
        <%{ %>

        <a id="btnStopReporting1" class="btn red right" rel="opener" target="_blank" href="stop-reporting.aspx?ID=<%= Request.QueryString["ID"] %>&ProfileId=<%= Request.QueryString["ProfileId"] %>">STOP REPORTING</a>

        <%} %>

        <i class="right">&nbsp;</i>

        <%if (CanTransferLocation) %>
        <%{ %>
        <a id="btnTransferLocation1" class="btn blue right" rel="opener" target="_blank" href="transfer-location.aspx?ID=<%= Request.QueryString["ID"] %>&ProfileId=<%= Request.QueryString["ProfileId"] %>">TRANSFER OFFICE</a>
        <%} %>--%>


        <dx:ASPxFormLayout runat="server" ID="formPhoto" DataSourceID="dsPhoto">
            <Styles>
                <LayoutItem>
                    <Caption Font-Bold="true" Font-Size="13"></Caption>
                    <NestedControl Font-Bold="true" Font-Size="13"></NestedControl>
                </LayoutItem>
            </Styles>
            <Items>
                <dx:LayoutItem FieldName="Photo">
                    <CaptionSettings Location="Top" />
                    <LayoutItemNestedControlCollection>
                        <dx:LayoutItemNestedControlContainer>
                            <dx:ASPxBinaryImage runat="server" Width="100%" Height="200"></dx:ASPxBinaryImage>
                        </dx:LayoutItemNestedControlContainer>
                    </LayoutItemNestedControlCollection>
                </dx:LayoutItem>
            </Items>
        </dx:ASPxFormLayout>

        <h5>Profile</h5>
        <dx:ASPxGridView Width="100%" runat="server" ID="gridProfile" ClientInstanceName="gridProfile" AutoGenerateColumns="False" DataSourceID="dsProfile" KeyFieldName="ProfileId">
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
                <dx:GridViewDataTextColumn FieldName="ProfileId" ReadOnly="True" VisibleIndex="0"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn Visible="false" FieldName="FullName" VisibleIndex="1"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn Visible="false" FieldName="FullName1" VisibleIndex="2"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="GivenName" VisibleIndex="3"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="Surname" VisibleIndex="4"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="MiddleName" VisibleIndex="5"></dx:GridViewDataTextColumn>
                <dx:GridViewDataComboBoxColumn FieldName="Suffix" VisibleIndex="6">
                    <PropertiesComboBox>
                        <Items>
                            <dx:ListEditItem Value="0" Text="NONE" />
                            <dx:ListEditItem Value="1" Text="JR" />
                            <dx:ListEditItem Value="2" Text="SR" />
                            <dx:ListEditItem Value="3" Text="III" />
                            <dx:ListEditItem Value="4" Text="IV" />
                            <dx:ListEditItem Value="5" Text="V" />
                        </Items>
                    </PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataTextColumn FieldName="Alias" VisibleIndex="7"></dx:GridViewDataTextColumn>
                <dx:GridViewDataComboBoxColumn FieldName="Sex" VisibleIndex="8">
                    <PropertiesComboBox>
                        <Items>
                            <dx:ListEditItem Value="1" Text="MALE" />
                            <dx:ListEditItem Value="2" Text="FEMALE" />
                        </Items>
                    </PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataDateColumn FieldName="BirthDate" VisibleIndex="9"></dx:GridViewDataDateColumn>
                <dx:GridViewDataComboBoxColumn FieldName="CountryOfCitizenship" VisibleIndex="10">
                    <PropertiesComboBox DataSourceID="dsCountries" ValueField="Alpha3Code" TextField="Country"></PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataComboBoxColumn FieldName="CountryOfBirth" VisibleIndex="11">
                    <PropertiesComboBox DataSourceID="dsCountries" ValueField="Alpha3Code" TextField="Country"></PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataComboBoxColumn FieldName="CivilStatus" VisibleIndex="12">
                    <PropertiesComboBox>
                        <Items>
                            <dx:ListEditItem Value="0" Text="UNSPECIFIED" />
                            <dx:ListEditItem Value="1" Text="ANNULED" />
                            <dx:ListEditItem Value="2" Text="DIVORCED" />
                            <dx:ListEditItem Value="3" Text="MARRIED" />
                            <dx:ListEditItem Value="4" Text="SINGLE" />
                            <dx:ListEditItem Value="5" Text="WIDOWED" />
                        </Items>
                    </PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataTextColumn FieldName="Remarks" VisibleIndex="26"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="Profession" VisibleIndex="14"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="UpByUserId" VisibleIndex="15" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataDateColumn FieldName="UpByDate" VisibleIndex="16" Visible="false"></dx:GridViewDataDateColumn>
                <dx:GridViewDataDateColumn FieldName="DateCreated" VisibleIndex="17">
                    <EditFormSettings Visible="False" />
                </dx:GridViewDataDateColumn>
                <dx:GridViewDataTextColumn FieldName="OptimisticLockField" VisibleIndex="18" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="GCRecord" VisibleIndex="19" Visible="false"></dx:GridViewDataTextColumn>
            </Columns>




        </dx:ASPxGridView>

        <br />
        <h5>Address</h5>
        <dx:ASPxGridView Width="100%" runat="server" ID="gridAddress" ClientInstanceName="gridAddress" AutoGenerateColumns="False" DataSourceID="dsAddress" KeyFieldName="ProfileId">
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
                <dx:GridViewDataTextColumn Visible="false" FieldName="ProfileId" ReadOnly="True" VisibleIndex="0"></dx:GridViewDataTextColumn>
                <dx:GridViewDataComboBoxColumn FieldName="ForeignCountry" VisibleIndex="1">
                    <PropertiesComboBox DataSourceID="dsCountries" ValueField="Alpha3Code" TextField="Country"></PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataTextColumn FieldName="ForeignAddress" VisibleIndex="2"></dx:GridViewDataTextColumn>
                <dx:GridViewDataComboBoxColumn FieldName="PHRegion" VisibleIndex="3">
                    <PropertiesComboBox DataSourceID="dsRegion" ValueField="Id" TextField="Region"></PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataComboBoxColumn FieldName="PHProvince" VisibleIndex="4">
                    <PropertiesComboBox DataSourceID="dsProvince" ValueField="Id" TextField="Province"></PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataComboBoxColumn FieldName="PHCityMunicipality" VisibleIndex="5">
                    <PropertiesComboBox DataSourceID="dsCity" ValueField="Id" TextField="CityMunicipality"></PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataComboBoxColumn FieldName="PHBarangay" VisibleIndex="6">
                    <PropertiesComboBox DataSourceID="dsBarangay" ValueField="Id" TextField="Barangay"></PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataTextColumn FieldName="PHAddress" VisibleIndex="7"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn Visible="false" FieldName="UpByUserId" VisibleIndex="8"></dx:GridViewDataTextColumn>
                <dx:GridViewDataDateColumn Visible="false" FieldName="UpByDate" VisibleIndex="9"></dx:GridViewDataDateColumn>
                <dx:GridViewDataDateColumn Visible="false" FieldName="DateCreated" VisibleIndex="10"></dx:GridViewDataDateColumn>
                <dx:GridViewDataTextColumn Visible="false" FieldName="OptimisticLockField" VisibleIndex="11"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn Visible="false" FieldName="GCRecord" VisibleIndex="12"></dx:GridViewDataTextColumn>
            </Columns>



            <Styles>
                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                <SearchPanel CssClass="col l4 s12"></SearchPanel>
            </Styles>


        </dx:ASPxGridView>

        <br />
        <h5>Reporting Details</h5>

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
                <%--  <dx:GridViewDataHyperLinkColumn FieldName="Download" VisibleIndex="0">
                    <DataItemTemplate>
                        <div class="center center-block">
                            <a class=" blue-text centered center" rel="opener" target="_blank" href="download.aspx?reportId=<%# Eval("ID") %>&fileDb=bailfile&fileType=LEGAL_ORDER">Order</a>                            <a class=" blue-text centered center" rel="opener" target="_blank" href="download.aspx?reportId=<%# Eval("ID") %>&fileDb=bailfile&fileType=BRGY_CLEARANCE">Brgy</a>
                        </div>
                    </DataItemTemplate>
                </dx:GridViewDataHyperLinkColumn>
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
                <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="Remarks" VisibleIndex="11"></dx:GridViewDataTextColumn>--%>


                <dx:GridViewDataHyperLinkColumn FieldName="Download" VisibleIndex="0">
                    <DataItemTemplate>
                        <div class="center center-block">
                            <a class=" blue-text centered center" rel="opener" target="_blank" href="download.aspx?reportId=<%# Eval("ID") %>&fileDb=bailfile&fileType=LEGAL_ORDER">Order</a>                            <a class=" blue-text centered center" rel="opener" target="_blank" href="download.aspx?reportId=<%# Eval("ID") %>&fileDb=bailfile&fileType=BRGY_CLEARANCE">Brgy</a>
                        </div>
                    </DataItemTemplate>
                </dx:GridViewDataHyperLinkColumn>
                <dx:GridViewDataTextColumn Visible="false" FieldName="ID" ReadOnly="True" VisibleIndex="0"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn Visible="false" FieldName="PROFILE_ID" VisibleIndex="1"></dx:GridViewDataTextColumn>
                <dx:GridViewDataComboBoxColumn FieldName="LOC_CODE" Caption="Location" VisibleIndex="2">
                    <PropertiesComboBox DataSourceID="dsLocation" ValueField="LOCATION_CODE" TextField="LOCATION_NAME"></PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataTextColumn FieldName="STATUS" Caption="Status" VisibleIndex="3"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="DOCKET_NO" Caption="Docket #" VisibleIndex="4"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="RELEASED_SIGNBY" Caption="Signed By" VisibleIndex="5"></dx:GridViewDataTextColumn>
                <dx:GridViewDataDateColumn FieldName="RELEASED_SIGNDATE" Caption="Signed Date" VisibleIndex="6"></dx:GridViewDataDateColumn>
                <dx:GridViewDataDateColumn FieldName="RELEASED_DATE" Caption="Released Date" VisibleIndex="7"></dx:GridViewDataDateColumn>
                <dx:GridViewDataComboBoxColumn FieldName="REPORTING_SCHED" Caption="Schedule" VisibleIndex="5">
                    <PropertiesComboBox>
                        <Items>
                            <dx:ListEditItem Text="1ST MONDAY, 3RD MONDAY" Value="M1,M3" />
                            <dx:ListEditItem Text="2ND MONDAY, 4TH MONDAY" Value="M2,M4" />
                        </Items>
                    </PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataDateColumn FieldName="REPORTING_START" Caption="Start Reporting" VisibleIndex="9"></dx:GridViewDataDateColumn>
                <dx:GridViewDataTextColumn FieldName="CONTACT_PER_NAME" Caption="Contact Person" VisibleIndex="10"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="CONTACT_PER_RELATION" Caption="Relationship" VisibleIndex="11"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="CONTACT_PER_NO" Caption="Contact #" VisibleIndex="12"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="CONTACT_PER_EMAIL" Caption="Email" VisibleIndex="13"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="CONTACT_PER_ADDR" Caption="Address" VisibleIndex="14"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="Remarks" VisibleIndex="15"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="END_REASON" Caption="End Reason" VisibleIndex="16"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="END_REMARKS" Caption="End Remarks" VisibleIndex="17"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="END_BY" Caption="End By" VisibleIndex="18"></dx:GridViewDataTextColumn>
                <dx:GridViewDataDateColumn FieldName="END_DATE" Caption="End Date" VisibleIndex="19"></dx:GridViewDataDateColumn>


                <dx:GridViewDataDateColumn Visible="false" FieldName="MODIFIED" VisibleIndex="20"></dx:GridViewDataDateColumn>
                <dx:GridViewDataTextColumn Visible="false" FieldName="MODIFIED_BY" VisibleIndex="21"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn Visible="false" FieldName="CREATED_BY" VisibleIndex="22"></dx:GridViewDataTextColumn>
                <dx:GridViewDataDateColumn Visible="false" FieldName="CREATED" VisibleIndex="23"></dx:GridViewDataDateColumn>














            </Columns>

            <Styles>
                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                <SearchPanel CssClass="col l4 s12"></SearchPanel>
            </Styles>




        </dx:ASPxGridView>

        <br />
        <h5>Reporting History</h5>

        <dx:ASPxGridView Width="100%" runat="server" ID="gridReportHistory" ClientInstanceName="gridReportHistory" AutoGenerateColumns="False" DataSourceID="dsReportHistory" KeyFieldName="ID" OnHtmlDataCellPrepared="gridReportHistory_HtmlDataCellPrepared">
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
                <dx:GridViewDataTextColumn FieldName="ID" Visible="false" ReadOnly="True" VisibleIndex="0"></dx:GridViewDataTextColumn>
                <dx:GridViewDataDateColumn FieldName="REPORTING_SCHED" Caption="Schedule" VisibleIndex="0"></dx:GridViewDataDateColumn>
                <dx:GridViewDataTextColumn FieldName="REPORTING_ORDER" Caption="Report Order" VisibleIndex="0"></dx:GridViewDataTextColumn>
                <dx:GridViewDataDateColumn FieldName="REPORTING_DATE" Caption="Reported Date" VisibleIndex="1"></dx:GridViewDataDateColumn>
                <dx:GridViewDataTextColumn FieldName="REPORT_ID" Visible="false" VisibleIndex="1"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="PROFILE_ID" Visible="false" VisibleIndex="2"></dx:GridViewDataTextColumn>
                <dx:GridViewDataComboBoxColumn FieldName="LOC_CODE" Caption="Location" VisibleIndex="3">
                    <PropertiesComboBox DataSourceID="dsLocation" ValueField="LOCATION_CODE" TextField="LOCATION_NAME"></PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>



                <dx:GridViewDataTextColumn FieldName="REPORT_TO_USERID" Visible="false" VisibleIndex="7"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="REPORT_USERNAME" Caption="Reported To" VisibleIndex="8"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="Remarks" VisibleIndex="10"></dx:GridViewDataTextColumn>

            </Columns>


        </dx:ASPxGridView>

        <br />

        <hr />

        <br />

        <%if (CanReportToUser) %>
        <%{ %>

        <%if (IsReportingActive && HasNoSchedule == false) %>
        <%{ %>

        <%if (HasFingerprintMatched) %>
        <%{ %>
        <div id="divForm">

            <h5>Requirements</h5>

            <div class="row">
                <div class="col s12 m3">
                    <dx:ASPxBinaryImage Caption="Subject Fingerprint" runat="server" ID="imgFingerprint" Width="100%" Height="200">
                        <CaptionSettings Position="Top" />
                        <Border BorderStyle="Dashed" BorderWidth="1" />
                    </dx:ASPxBinaryImage>

                    <dx:ASPxTextBox runat="server" ClientVisible="false" ID="txtSubjectFingerprintBase64" ClientInstanceName="txtSubjectFingerprintBase64"></dx:ASPxTextBox>
                    <dx:ASPxTextBox runat="server" ClientVisible="false" ID="txtSubjectFingerprintTemplateBase64" ClientInstanceName="txtSubjectFingerprintTemplateBase64"></dx:ASPxTextBox>
                </div>
                <div class="col s12 m4">
                    <dx:ASPxSpinEdit runat="server" ID="spinFingerScore" Width="100%" Caption="Fingerprint Score" ClientReadOnly="true">
                        <SpinButtons ShowIncrementButtons="false"></SpinButtons>
                        <CaptionSettings Position="Top" />
                        <DisabledStyle ForeColor="Black"></DisabledStyle>
                        <ReadOnlyStyle ForeColor="Black"></ReadOnlyStyle>
                    </dx:ASPxSpinEdit>
                    <dx:ASPxTextBox runat="server" ID="txtFingerRemarks" Caption="Fingerprint Remarks" Width="100%" ClientReadOnly="true">
                        <CaptionSettings Position="Top" />
                        <DisabledStyle ForeColor="Black"></DisabledStyle>
                        <ReadOnlyStyle ForeColor="Black"></ReadOnlyStyle>
                    </dx:ASPxTextBox>
                </div>
            </div>

            <div class="row">
                <div class="col s12 m3">
                    <dx:ASPxBinaryImage Caption="Subject Photo" ImageSizeMode="FitProportional" ClientIDMode="Static" runat="server" ID="imgPhoto" ClientInstanceName="imgPhoto" Width="100%" Height="200">
                        <CaptionSettings Position="Top" />
                        <Border BorderStyle="Dashed" BorderWidth="1" />
                        <ClientSideEvents Click="function(s,e) { ShowCamera(); }" />
                    </dx:ASPxBinaryImage>

                    <dx:ASPxTextBox runat="server" ClientVisible="true" ID="txtSubjectPhotoBase64"  ClientReadOnly="true" ClientInstanceName="txtSubjectPhotoBase64" Width="100%">
                        <ValidationSettings Display="Dynamic">
                            <RequiredField IsRequired="true" ErrorText="Required" />
                        </ValidationSettings>
                    </dx:ASPxTextBox>

                </div>
            </div>






            <dx:ASPxButton runat="server" ClientVisible="false" UseSubmitBehavior="false" CssClass="blue" AutoPostBack="false" Text="Get Biometrics">
                <ClientSideEvents Click="function(s,e){ cbPanelGetCapturedData.PerformCallback(); }" />
            </dx:ASPxButton>



            <dx:ASPxCallbackPanel runat="server" ID="cbPanelGetCapturedData" ClientVisible="false"  ClientInstanceName="cbPanelGetCapturedData" OnCallback="cbPanelGetCapturedData_Callback">
                <PanelCollection>
                    <dx:PanelContent>
                        <div class="row">
                            <div class="col s12 m3">
                                <dx:ASPxBinaryImage Caption="Subject Signature" ClientVisible="false" runat="server" ID="imgSignature" Width="100%" Height="200">
                                    <CaptionSettings Position="Top" />
                                    <Border BorderStyle="Dashed" BorderWidth="1" />
                                </dx:ASPxBinaryImage>

                                <dx:ASPxTextBox runat="server" ClientVisible="false" ID="txtSubjectSignatureBase64"  ClientInstanceName="txtSubjectSignatureBase64"></dx:ASPxTextBox>
                            </div>
                        </div>


                        <div class="row">
                            <div class="col s12 m4">
                                <dx:ASPxSpinEdit runat="server" ID="spinPhotoScore" Width="100%" Caption="Photo Score" ClientReadOnly="true">
                                    <SpinButtons ShowIncrementButtons="false"></SpinButtons>
                                    <CaptionSettings Position="Top" />
                                    <DisabledStyle ForeColor="Black"></DisabledStyle>
                                    <ReadOnlyStyle ForeColor="Black"></ReadOnlyStyle>
                                </dx:ASPxSpinEdit>
                            </div>

                            <div class="col s12 m4">
                            </div>
                        </div>
                        <div class="row">
                            <div class="col s12 m4">
                                <dx:ASPxTextBox runat="server" ID="txtPhotoRemarks" Caption="Photo Remarks" Width="100%" ClientReadOnly="true">
                                    <CaptionSettings Position="Top" />
                                    <DisabledStyle ForeColor="Black"></DisabledStyle>
                                    <ReadOnlyStyle ForeColor="Black"></ReadOnlyStyle>
                                </dx:ASPxTextBox>
                            </div>

                        </div>

                        <br />
                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxCallbackPanel>





            <div class="row">
                <div class="col s12">
                    <dx:ASPxTextBox runat="server" ID="txtRemarks" Caption="Remarks" Width="100%">
                        <CaptionSettings Position="Top" />
                        <ValidationSettings Display="Dynamic">
                            <RequiredField IsRequired="true" ErrorText="Required" />
                        </ValidationSettings>
                    </dx:ASPxTextBox>
                </div>
            </div>



            <div runat="server" id="divBrgyClearance" visible="false">
                <h5>Barangay Clearance</h5>
                <dx:ASPxUploadControl runat="server" ID="uploadBrgy" ShowTextBox="false" UploadMode="Standard">

                    <ValidationSettings AllowedFileExtensions=".rtf, .pdf, .doc, .docx, .odt, .txt, .xls, .xlsx, .ods, .ppt, .pptx, .odp, .jpe, .jpeg, .jpg, .gif, .png"
                        MaxFileSize="4194304">
                    </ValidationSettings>
                    <ClientSideEvents TextChanged="function(s,e) { txtFileBrgy.SetText(s.GetText()); }" />
                </dx:ASPxUploadControl>
                <dx:ASPxTextBox runat="server" ClientInstanceName="txtFileBrgy" ReadOnly="true" Width="100%" Height="25">
                    <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                    <ValidationSettings Display="Dynamic">
                        <RequiredField IsRequired="false" ErrorText="Required Field" />
                    </ValidationSettings>
                </dx:ASPxTextBox>
            </div>


            <div runat="server" id="divLateReporting" visible="false"></div>

            <br />
            <br />
            <div class="row">
                <div class="col s12 ">
                    <dx:ASPxButton runat="server" ID="btnSubmit" ClientInstanceName="btnSubmit" Width="100%" UseSubmitBehavior="true" Text="REPORT NOW" OnClick="btnSubmit_Click1">
                    </dx:ASPxButton>
                </div>
            </div>
        </div>
        <%} %>
        <%else %>
        <%{ %>
        <div>
            <h4>You need to capture subject fingerprint to verify the reporting of the subject.
            </h4>
        </div>
        <%} %>

        <%} %>

        <%else %>
        <%{ %>
        <div>
            <h4>No Reporting Schedule
            </h4>
        </div>
        <%} %>




        <%} %>
        <%else %>
        <%{ %>
        <div>
            <h4>Access Denied. You are not a Reporting Officer.
            </h4>
        </div>
        <%} %>
    </div>





    <%} %>


    <dx:ASPxPopupControl runat="server" ID="popupLoading1" Width="250" ClientInstanceName="popupLoading1" ShowCloseButton="false" AutoUpdatePosition="true" PopupAction="None" PopupAlignCorrection="Auto" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" CloseAction="None" HeaderText="Loading. Please wait..." ShowHeader="false">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <h5 class="center-align ">Loading. Please wait... 
                    <dx:ASPxImage runat="server" ImageUrl="../assets/images/rolling.svg" Width="24px" Height="24px"></dx:ASPxImage>
                </h5>
            </dx:PopupControlContentControl>

        </ContentCollection>
    </dx:ASPxPopupControl>


    <script>

        const form = document.querySelector('form');

        form.addEventListener('submit', function (e) {

            var btn = e.submitter;


            if (btn.name.indexOf('btnSubmit') > 0) {
                if (!confirm('ARE YOU SURE YOU WANT TO SAVE AND CONFIRM THE REPORTING OF THE SUBJECT?')) {
                    e.preventDefault();
                    return;
                }

                popupLoading1.Show();
                // btnSubmit.SetEnabled(false);
            }




        });
    </script>


    <asp:SqlDataSource runat="server" ID="dsPhoto" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT * FROM "ProfilePhoto" WHERE ("ProfileId" = :Param)'>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="ProfileId" Name="ProfileId" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
    </asp:SqlDataSource>


    <asp:SqlDataSource runat="server" ID="dsCountries" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT "Alpha3Code", "Country" FROM "LkCountries" ORDER BY "Country"'></asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="dsRegion" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT "Id", "Region" FROM "LkPhRegion" ORDER BY "Region"'></asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="dsProvince" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT "Id", "Province" FROM "LkPhProvince" ORDER BY "Province"'></asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="dsCity" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT "Id", "CityMunicipality" FROM "LkPhCityMun" ORDER BY "CityMunicipality"'></asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="dsBarangay" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT "Id", "Barangay" FROM "LkPhBarangay" ORDER BY "Barangay"'></asp:SqlDataSource>


    <asp:SqlDataSource runat="server" ID="dsAddress" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT * FROM "ProfileAddress" WHERE ("ProfileId" = :ProfileId)'>

        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="ProfileId" Name="ProfileId" Type="String"></asp:QueryStringParameter>
        </SelectParameters>

    </asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="dsProfile" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT * FROM "Profile" WHERE "ProfileId" = :ProfileId'>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="ProfileId" Name="ProfileId" />
        </SelectParameters>

    </asp:SqlDataSource>


    <asp:SqlDataSource runat="server" ID="dsReporting" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT * FROM "INTEL_REPORTING"'></asp:SqlDataSource>



    <%--  --%>




    <asp:SqlDataSource runat="server" ID="dsCapturedData" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT * FROM "REPORTING_CAPTURED_DATA" WHERE (("PCNAME" = :param) AND ("IPADDRESS" = :param))'>
        <SelectParameters>
            <asp:SessionParameter SessionField="PCNAME" Name="PCNAME" Type="String"></asp:SessionParameter>
            <asp:SessionParameter SessionField="IPADDRESS" Name="IPADDRESS" Type="String"></asp:SessionParameter>

        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="dsReportHistory" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT "ID", "REPORT_ID", "PROFILE_ID", "LOC_CODE", "REPORTING_ORDER", "REPORTING_SCHED", "REPORTING_DATE", "REPORT_TO_USERID", "REPORT_USERNAME", "REMARKS" FROM "REPORTING_HISTORY" WHERE (("REPORT_ID" = :param) AND ("PROFILE_ID" = :param)) ORDER BY "REPORTING_SCHED" DESC'>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="ID" Name="REPORT_ID" Type="String"></asp:QueryStringParameter>
            <asp:QueryStringParameter QueryStringField="ProfileId" Name="PROFILE_ID" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
    </asp:SqlDataSource>



    <asp:SqlDataSource runat="server" ID="dsLocation" ConnectionString='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT LOCATION_CODE, LOCATION_NAME FROM LOCATION WHERE IS_REMOTE = :IS_REMOTE ORDER BY LOCATION_NAME'>
        <SelectParameters>
            <asp:Parameter Name="IS_REMOTE" DefaultValue="0" />
        </SelectParameters>

    </asp:SqlDataSource>

</asp:Content>
