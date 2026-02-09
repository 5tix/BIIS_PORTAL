<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="Release-on-bail-form.aspx.cs" Inherits="BIIS_PORTAL.IntelDivision.Release_on_bail_form" %>






<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">




    <script>



        function CloseMe() {
            close();
        }

        function Today(s) {
            s.SetDate(new Date());
        }

        function MinDateNow(s) {
            s.SetMinDate(new Date());
        }


        function SuccessSubmit() {
            alert('Subject is successfully released on bail');
            window.opener.ReloadData();
            close();
        }



    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <div id="divExistingReporting" visible="false" runat="server" class="container">
        <br />
        <br />
        <br />

        <h4>Subject has existing reporting, stop the reporting first before you can create a new one.</h4>
        <label class="btn btn-block green" onclick=" window.close();">CLOSE</label>
    </div>

    <div id="div1" runat="server" class="container">

        <h4>Released on bail</h4>
        <br />



        <dx:ASPxFormLayout runat="server" ID="formPhoto" DataSourceID="dsPhoto">
            <Styles>
                <LayoutItem>
                    <Caption Font-Bold="true" Font-Size="13"></Caption>
                    <NestedControl Font-Bold="true" Font-Size="13"></NestedControl>
                </LayoutItem>
            </Styles>
            <Items>
                <dx:LayoutItem FieldName="Photo">
                    <LayoutItemNestedControlCollection>
                        <dx:LayoutItemNestedControlContainer>
                            <dx:ASPxBinaryImage ID="biPhoto" runat="server" Width="100%" Height="200"></dx:ASPxBinaryImage>
                        </dx:LayoutItemNestedControlContainer>
                    </LayoutItemNestedControlCollection>
                </dx:LayoutItem>
            </Items>
        </dx:ASPxFormLayout>


        <dx:ASPxGridView Width="100%" runat="server" ID="gridProfile" ClientInstanceName="gridProfile" AutoGenerateColumns="False" DataSourceID="dsProfile" KeyFieldName="ProfileId">

            <Images>
                <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
            </Images>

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

            <Styles>
                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                <SearchPanel CssClass="col l4 s12"></SearchPanel>
            </Styles>


        </dx:ASPxGridView>

        <br />

        <dx:ASPxGridView Width="100%" runat="server" ID="gridAddress" ClientInstanceName="gridAddress" AutoGenerateColumns="False" DataSourceID="dsAddress" KeyFieldName="ProfileId">

            <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
            <Images>
                <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
            </Images>

            <SettingsLoadingPanel ImagePosition="Top" />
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

        <div class="row">
            <div class="col s12">
            </div>
        </div>

        <div class="row">
            <div class="col s12 m6">
                <dx:ASPxTextBox runat="server" ID="txtDocketNumber" Caption="Docket Number" Width="100%">
                    <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                    <ValidationSettings Display="Dynamic">
                        <RequiredField IsRequired="true" ErrorText="Required Field" />
                    </ValidationSettings>
                </dx:ASPxTextBox>
            </div>
            <div class="col s12 m6">
                <dx:ASPxComboBox runat="server" ID="cboLocation" Caption="Reporting Office" Width="100%" DataSourceID="dsLocation" ValueField="LOCATION_CODE" TextField="LOCATION_NAME">
                    <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                    
                    <ValidationSettings Display="Dynamic">
                        <RequiredField IsRequired="true" ErrorText="Required Field" />
                    </ValidationSettings>
                </dx:ASPxComboBox>
            </div>
        </div>

        <hr />
        Release Order Information
        <br />

        <div class="row">
            <div class="col s12 m6">
                <dx:ASPxTextBox runat="server" ID="txtSignedBy" Width="100%" Caption="Signed By" Text="NORMAN G. TANSINGCO">
                    <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                    <ValidationSettings Display="Dynamic">
                        <RequiredField IsRequired="true" ErrorText="Required Field" />
                    </ValidationSettings>
                </dx:ASPxTextBox>
            </div>
            <div class="col s12 m6">
                <dx:ASPxDateEdit runat="server" ID="dateSignedDate" Width="100%" MinDate="" Caption="Signed Date">
                    <ClientSideEvents Init="function(s,e){ Today(s) }" />
                    <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                    <ValidationSettings Display="Dynamic">
                        <RequiredField IsRequired="true" ErrorText="Required Field" />
                    </ValidationSettings>
                </dx:ASPxDateEdit>
            </div>
        </div>

        <hr />
        Reporting Information
        <br />

        <div class="row">
            <div class="col s12 m6">
                <dx:ASPxDateEdit runat="server" ID="dateReleasedDate" Width="100%" Caption="Released Date">
                    <ClientSideEvents Init="function(s,e){ Today(s) }" />
                    <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                    <ValidationSettings Display="Dynamic">
                        <RequiredField IsRequired="true" ErrorText="Required Field" />
                    </ValidationSettings>
                </dx:ASPxDateEdit>
            </div>

        </div>

        <div class="row">
            <div class="col s12 m6">
                <dx:ASPxDateEdit runat="server" ID="dateReportingStart" Width="100%" Caption="Reporting Start">
                    <ClientSideEvents Init="function(s,e){ Today(s); MinDateNow(s); }" />
                    <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                    <ValidationSettings Display="Dynamic">
                        <RequiredField IsRequired="true" ErrorText="Required Field" />
                    </ValidationSettings>
                </dx:ASPxDateEdit>
            </div>
            <div class="col s12 m6">
                <dx:ASPxComboBox runat="server" ID="cboReportingDate" Width="100%" Caption="Reporting Schedule">
                    <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                    <ValidationSettings Display="Dynamic">
                        <RequiredField IsRequired="true" ErrorText="Required Field" />
                    </ValidationSettings>
                    <Items>
                        <dx:ListEditItem Text="1ST MONDAY, 3RD MONDAY" Value="M1,M3" />
                        <dx:ListEditItem Text="2ND MONDAY, 4TH MONDAY" Value="M2,M4" />
                    </Items>
                </dx:ASPxComboBox>
            </div>
        </div>



        <div class="row">
            <div class="col s12">
                <dx:ASPxMemo runat="server" ID="txtRemarks" Width="100%" Height="59" Caption="Remarks">
                    <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                    <ValidationSettings Display="Dynamic">
                        <RequiredField IsRequired="true" ErrorText="Required Field" />
                    </ValidationSettings>
                </dx:ASPxMemo>
            </div>
        </div>


        <hr />
        Contact Person Information
        <br />
        <div class="row">

            <div class="col s12 m6">
                <dx:ASPxTextBox runat="server" ID="txtContactName" Width="100%" Caption="Name">
                    <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                    <ValidationSettings Display="Dynamic">
                        <RequiredField IsRequired="true" ErrorText="Required Field" />
                    </ValidationSettings>
                </dx:ASPxTextBox>
            </div>

            <div class="col s12 m6">
                <dx:ASPxTextBox runat="server" ID="txtContactRelation" Width="100%" Caption="Relationship">
                    <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                    <ValidationSettings Display="Dynamic">
                        <RequiredField IsRequired="true" ErrorText="Required Field" />
                    </ValidationSettings>
                </dx:ASPxTextBox>
            </div>

        </div>

        <div class="row">
            <div class="col s12">
                <dx:ASPxTextBox runat="server" ID="txtContactAddress" Width="100%" Caption="Address">
                    <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                    <ValidationSettings Display="Dynamic">
                        <RequiredField IsRequired="true" ErrorText="Required Field" />
                    </ValidationSettings>
                </dx:ASPxTextBox>
            </div>
        </div>


        <div class="row">

            <div class="col s12 m6">
                <dx:ASPxTextBox runat="server" ID="txtContactNumber" Width="100%" Caption="Contact #">
                    <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                    <ValidationSettings Display="Dynamic">
                        <RequiredField IsRequired="true" ErrorText="Required Field" />
                    </ValidationSettings>
                </dx:ASPxTextBox>
            </div>

            <div class="col s12 m6">
                <dx:ASPxTextBox runat="server" ID="txtContactEmail" Width="100%" Caption="Email">
                    <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                    <ValidationSettings Display="Dynamic">
                        <RequiredField IsRequired="true" ErrorText="Required Field" />
                    </ValidationSettings>
                </dx:ASPxTextBox>
            </div>

        </div>




        <hr />

        Documents
        <br />
        <div class="row">
            <div class="col s12 m6">
                Release Order from Legal
                <dx:ASPxUploadControl runat="server" ID="uploadLegalOrder" ShowTextBox="false" UploadMode="Standard">

                    <ValidationSettings AllowedFileExtensions=".rtf, .pdf, .doc, .docx, .odt, .txt, .xls, .xlsx, .ods, .ppt, .pptx, .odp, .jpe, .jpeg, .jpg, .gif, .png"
                        MaxFileSize="4194304">
                    </ValidationSettings>
                    <ClientSideEvents TextChanged="function(s,e) { txtLegalOrderValidate.SetText(s.GetText()); }" />
                </dx:ASPxUploadControl>
                <dx:ASPxTextBox runat="server" ClientInstanceName="txtLegalOrderValidate" ReadOnly="true" Width="100%" Height="25">
                    <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                    <ValidationSettings Display="Dynamic">
                        <RequiredField IsRequired="true" ErrorText="Required Field" />
                    </ValidationSettings>
                </dx:ASPxTextBox>
            </div>
            <div class="col s12 m6">
                Barangay Clearance
                <dx:ASPxUploadControl runat="server" ID="uploadBarangayClearance" ShowTextBox="false" UploadMode="Standard">

                    <ValidationSettings AllowedFileExtensions=".rtf, .pdf, .doc, .docx, .odt, .txt, .xls, .xlsx, .ods, .ppt, .pptx, .odp, .jpe, .jpeg, .jpg, .gif, .png"
                        MaxFileSize="4194304">
                    </ValidationSettings>
                    <ClientSideEvents TextChanged="function(s,e) { txtBarangayClearanceValidate.SetText(s.GetText()); }" />
                </dx:ASPxUploadControl>

                <dx:ASPxTextBox runat="server" ClientInstanceName="txtBarangayClearanceValidate" ReadOnly="true" Width="100%" Height="25">
                    <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                    <ValidationSettings Display="Dynamic">
                        <RequiredField IsRequired="false" ErrorText="Required Field" />
                    </ValidationSettings>
                </dx:ASPxTextBox>
            </div>
        </div>




        <dx:ASPxButton runat="server" ClientInstanceName="btnSubmit" Width="100%" UseSubmitBehavior="true" Text="Submit">
        </dx:ASPxButton>



    </div>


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

            popupLoading1.Show();
            btnSubmit.SetEnabled(false);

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


     <asp:SqlDataSource runat="server" ID="dsLocation" ConnectionString='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT LOCATION_CODE, LOCATION_NAME FROM LOCATION WHERE IS_REMOTE = :IS_REMOTE ORDER BY LOCATION_NAME'>
        <SelectParameters>
            <asp:Parameter Name="IS_REMOTE" DefaultValue="0" />
        </SelectParameters>

    </asp:SqlDataSource>








</asp:Content>
