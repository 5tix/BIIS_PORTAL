<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="registration.aspx.cs" Inherits="BIIS_PORTAL.Expats.registration" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">

    <script src="~/assets/js/signalr/dist/browser/signalr.js"></script>


    <script>

        function opencamera() {
            window.open('camera.html', 'null', 'width = 900, height = 520, toolbar = no, scrollbars = no, location = no, resizable = yes');
        }

        function CapturePhoto(img) {

            document.getElementById("photo").setAttribute("src", img);

        }

        function Verify() {
            ASPxClientEditor.ValidateEditorsInContainer();
        }

    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">


    <div class="container">

        <h4>Expanded Program for Alien Typing System</h4>

        <dx:ASPxPageControl runat="server" ClientInstanceName="pagecontrol" Width="100%">
            <TabPages>
                <dx:TabPage Name="tab1" Text="Initial">
                    <ContentCollection>
                        <dx:ContentControl>

                            <dx:ASPxButton runat="server" AutoPostBack="false" CausesValidation="false" UseSubmitBehavior="false" Text="Camera">
                                <ClientSideEvents Click="opencamera" />
                            </dx:ASPxButton>

                            <div class="row">
                                <div class="col m4 s12">
                                </div>
                                <div class="col m4 s12">
                                </div>
                                <div class="col m4 s12">
                                </div>
                            </div>


                            <img id="photo" height="300" alt="The screen capture will appear in this box." />

                            <h5>Basic Information</h5>
                            <hr />
                            <div class="row">
                                <div class="col m4 s12">
                                    <dx:ASPxTextBox runat="server" ID="txtLastName" Caption="Last Name" Width="100%">
                                        <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                                        <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                                        <ValidationSettings Display="Dynamic">
                                            <RequiredField IsRequired="true" ErrorText="Required Field" />
                                        </ValidationSettings>
                                    </dx:ASPxTextBox>
                                </div>
                                <div class="col m4 s12">
                                    <dx:ASPxTextBox runat="server" ID="txtFirstName" Caption="First Name" Width="100%">
                                        <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                                        <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                                        <ValidationSettings Display="Dynamic">
                                            <RequiredField IsRequired="true" ErrorText="Required Field" />
                                        </ValidationSettings>
                                    </dx:ASPxTextBox>
                                </div>
                                <div class="col m4 s12">
                                    <dx:ASPxTextBox runat="server" ID="txtMiddleName" Caption="Middle Name" Width="100%">
                                        <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                                        <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                                        <ValidationSettings Display="Dynamic">
                                            <RequiredField IsRequired="true" ErrorText="Required Field" />
                                        </ValidationSettings>
                                    </dx:ASPxTextBox>
                                </div>
                                <div class="col m4 s12">
                                    <dx:ASPxDateEdit runat="server" ID="dateDob" Caption="Birth Date" Width="100%">
                                        <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                                        <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                                        <ValidationSettings Display="Dynamic">
                                            <RequiredField IsRequired="true" ErrorText="Required Field" />
                                        </ValidationSettings>
                                    </dx:ASPxDateEdit>
                                </div>
                                <div class="col m4 s12">
                                    <dx:ASPxComboBox runat="server" ID="cboSex" Caption="Sex" Width="100%">
                                        <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                                        <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                                        <ValidationSettings Display="Dynamic">
                                            <RequiredField IsRequired="true" ErrorText="Required Field" />
                                        </ValidationSettings>
                                        <Items>
                                            <dx:ListEditItem Text="FEMALE" Value="FEMALE" />
                                            <dx:ListEditItem Text="MALE" Value="MALE" />
                                        </Items>
                                    </dx:ASPxComboBox>
                                </div>
                                <div class="col m4 s12">
                                    <dx:ASPxTextBox runat="server" ID="txtSuffix" Caption="Suffix" Width="100%">
                                        <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                                        <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                                        <ValidationSettings Display="Dynamic">
                                            <RequiredField IsRequired="true" ErrorText="Required Field" />
                                        </ValidationSettings>
                                    </dx:ASPxTextBox>
                                </div>

                                <div class="col m4 s12">

                                    <dx:ASPxComboBox runat="server" ID="cboCitz" Caption="Citizenship" Width="100%" DataSourceID="dsCitizenship" ValueField="Alpha3Code" TextField="Country">
                                        <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                                        <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                                        <ValidationSettings Display="Dynamic">
                                            <RequiredField IsRequired="true" ErrorText="Required Field" />
                                        </ValidationSettings>

                                    </dx:ASPxComboBox>
                                </div>

                                <div class="col m4 s12">
                                    <dx:ASPxComboBox runat="server" ID="cboCivilStatus" Caption="Civil Status" Width="100%">
                                        <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                                        <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                                        <ValidationSettings Display="Dynamic">
                                            <RequiredField IsRequired="true" ErrorText="Required Field" />
                                        </ValidationSettings>
                                        <Items>

                                            <dx:ListEditItem Text="ANNULLED" Value="ANNULLED" />
                                            <dx:ListEditItem Text="DIVORCED" Value="DIVORCED" />
                                            <dx:ListEditItem Text="MARRIED" Value="MARRIED" />
                                            <dx:ListEditItem Text="SEPARATED" Value="SEPARATED" />
                                            <dx:ListEditItem Text="SINGLE" Value="SINGLE" />
                                            <dx:ListEditItem Text="WIDOWED" Value="WIDOWED" />
                                        </Items>
                                    </dx:ASPxComboBox>

                                </div>
                            </div>




                            <h5>Philippine Address</h5>
                            <hr />
                            <div class="row">
                                <div class="col m4 s12">
                                    <dx:ASPxComboBox runat="server" ID="cboCity" Caption="City" Width="100%" DataSourceID="dsCitizenship" ValueField="Alpha3Code" TextField="Country">
                                        <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                                        <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                                        <ValidationSettings Display="Dynamic">
                                            <RequiredField IsRequired="true" ErrorText="Required Field" />
                                        </ValidationSettings>

                                    </dx:ASPxComboBox>
                                </div>
                                <div class="col m4 s12">
                                    <dx:ASPxComboBox runat="server" ID="cboBrgy" Caption="Barangay" Width="100%" DataSourceID="dsCitizenship" ValueField="Alpha3Code" TextField="Country">
                                        <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                                        <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                                        <ValidationSettings Display="Dynamic">
                                            <RequiredField IsRequired="true" ErrorText="Required Field" />
                                        </ValidationSettings>

                                    </dx:ASPxComboBox>
                                </div>
                                <div class="col m12 s12">
                                    <dx:ASPxTextBox runat="server" ID="txtAddress" Caption="Address" Width="100%">
                                        <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                                        <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                                        <ValidationSettings Display="Dynamic">
                                            <RequiredField IsRequired="true" ErrorText="Required Field" />
                                        </ValidationSettings>
                                    </dx:ASPxTextBox>
                                </div>
                            </div>

                            <h5>Passport Details</h5>
                            <hr />
                            <div class="row">
                                <div class="col m4 s12">
                                    <dx:ASPxTextBox runat="server" ID="txtPassportNumber" Caption="PassportNumber" Width="100%">
                                        <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                                        <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                                        <ValidationSettings Display="Dynamic">
                                            <RequiredField IsRequired="true" ErrorText="Required Field" />
                                        </ValidationSettings>
                                    </dx:ASPxTextBox>
                                </div>
                                <div class="col m4 s12">
                                    <dx:ASPxComboBox runat="server" ID="cboIssuedAt" Caption="Issued At" Width="100%" DataSourceID="dsCitizenship" ValueField="Alpha3Code" TextField="Country">
                                        <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                                        <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                                        <ValidationSettings Display="Dynamic">
                                            <RequiredField IsRequired="true" ErrorText="Required Field" />
                                        </ValidationSettings>

                                    </dx:ASPxComboBox>
                                </div>
                                <div class="col m4 s12">
                                    <dx:ASPxDateEdit runat="server" ID="dateExpiry" Caption="Expiry" Width="100%">
                                        <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                                        <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                                        <ValidationSettings Display="Dynamic">
                                            <RequiredField IsRequired="true" ErrorText="Required Field" />
                                        </ValidationSettings>
                                    </dx:ASPxDateEdit>
                                </div>
                            </div>



                            <div class="row">
                                <dx:ASPxButton runat="server" AutoPostBack="false" CausesValidation="false" UseSubmitBehavior="false" Text="Verify" Width="100%">
                                    <ClientSideEvents />
                                </dx:ASPxButton>
                            </div>

                        </dx:ContentControl>
                    </ContentCollection>
                </dx:TabPage>
            </TabPages>
        </dx:ASPxPageControl>




    </div>


    <asp:SqlDataSource runat="server" ID="dsCitizenship" ConnectionString='<%$ ConnectionStrings:CONN_EXPATS %>' ProviderName='<%$ ConnectionStrings:CONN_EXPATS.ProviderName %>' SelectCommand='SELECT "Alpha3Code", UPPER("Country") as Country FROM "LkCountries" ORDER BY "Country"'></asp:SqlDataSource>

</asp:Content>
