<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="Manage-Records.aspx.cs" Inherits="BIIS_PORTAL.IntelDivision.Manage_Records" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">



           <%-- INTEL DIVISION BASIC USER

        - Manage Records
        - edit profile
        - profile reporting
        - release on bail form
        - view attendance all
        - download


        INTEL DIVISION - OUT ON BAIL BASIC USER

        - download
        - profile reporting
        - reporting list
        - view attenance


        INTEL DIVISION REPORTING OFFICER
	        >> BIOMETRIC IDENTIFICATION

        INTEL DIVISION REPORTING OFFICER - ALL OFFICE


        INTEL DIVISION STOP ON BAIL

        INTEL DIVISION TRANSFER ON BAIL LOCATION


        INTEL DIVISION
	        >> OUT ON BAIL
		        >> VIEW REPORTEES
		        >> VIEW ATTENDANCE (ALL)
		        >> VIEW ATTENDANCE


        >> MANAGE RECORDS
	        >> EDIT PROFILE
		        >> TRANSFER LOCATION (POPUP)
		        >> STOP REPORTING (POPUP)
		        >> RELEASE ON BAIL FORM	 (POPUP)

        >> PROFILE REPORTING
	        >> DOWNLOAD (POPUP)--%>






    <script>

        function GridviewRecords_ToolbarItemClick(s, e) {

            var btnName = e.item.name;

            if (btnName == 'btnViewProfile') {
                s.GetRowValues(s.GetFocusedRowIndex(), 'ProfileId', ViewProfileDetails);
            }
            else if (btnName == 'btnBioIdentify') {
                window.open('biometric-identification.aspx');
            }


        }

        function ViewProfileDetails(values) {
            window.open('Edit-Profile.aspx?ProfileId=' + values);
        }

    </script>


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">


    <div class="container">



        <h4>Manage Records
        </h4>


        <dx:ASPxGridView Width="100%" runat="server" ID="GridviewRecords" ClientInstanceName="GridviewRecords" AutoGenerateColumns="False" DataSourceID="dsRecords">
            <ClientSideEvents ToolbarItemClick="GridviewRecords_ToolbarItemClick" />
            <ClientSideEvents Init="function(s,e) { s.Refresh(); }" />
            <Toolbars>
                <dx:GridViewToolbar ItemAlign="Left">
                    <Items>

                        <dx:GridViewToolbarItem BeginGroup="true">
                            <Template>
                                <dx:ASPxButtonEdit ID="tbToolbarSearch" runat="server" NullText="Search Name" Height="100%">
                                    <Buttons>
                                        <dx:SpinButtonExtended Image-IconID="find_find_16x16gray" />
                                    </Buttons>
                                </dx:ASPxButtonEdit>

                            </Template>
                        </dx:GridViewToolbarItem>
                        <dx:GridViewToolbarItem BeginGroup="true" Name="btnBioIdentify" Text="Bio Identification"></dx:GridViewToolbarItem>
                    </Items>
                </dx:GridViewToolbar>
            </Toolbars>
            <SettingsEditing EditFormColumnCount="2"></SettingsEditing>
            <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
            <Images>
                <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
            </Images>
          
            <SettingsLoadingPanel ImagePosition="Top" />
            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
            <SettingsBehavior AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" />
            
            <Columns>
                <dx:GridViewDataHyperLinkColumn FieldName="REPORTING"
                    UnboundType="String"
                    UnboundExpression="'edit-profile.aspx?ProfileId=' + [ProfileId]"
                    VisibleIndex="0">
                    <EditFormSettings Visible="False" />
                    <PropertiesHyperLinkEdit Target="_blank" Text="VIEW PROFILE"></PropertiesHyperLinkEdit>
                </dx:GridViewDataHyperLinkColumn>
                <dx:GridViewDataTextColumn FieldName="ProfileId" VisibleIndex="0"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="FullName" VisibleIndex="0"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="Surname" VisibleIndex="0"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="GivenName" VisibleIndex="1"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="MiddleName" VisibleIndex="2"></dx:GridViewDataTextColumn>
                <dx:GridViewDataComboBoxColumn FieldName="Suffix" VisibleIndex="3">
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
                <dx:GridViewDataTextColumn FieldName="Alias" VisibleIndex="4"></dx:GridViewDataTextColumn>
                <dx:GridViewDataComboBoxColumn FieldName="Sex" VisibleIndex="5">
                    <PropertiesComboBox>
                        <Items>
                            <dx:ListEditItem Value="1" Text="MALE" />
                            <dx:ListEditItem Value="2" Text="FEMALE" />
                        </Items>
                    </PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataDateColumn FieldName="BirthDate" VisibleIndex="6"></dx:GridViewDataDateColumn>
                <dx:GridViewDataComboBoxColumn FieldName="CountryOfCitizenship" VisibleIndex="7">
                    <PropertiesComboBox DataSourceID="dsCountries" ValueField="Alpha3Code" TextField="Country"></PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataComboBoxColumn FieldName="CountryOfBirth" VisibleIndex="8">
                    <PropertiesComboBox DataSourceID="dsCountries" ValueField="Alpha3Code" TextField="Country"></PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataComboBoxColumn FieldName="CivilStatus" VisibleIndex="9">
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
                <dx:GridViewDataTextColumn FieldName="Remarks" VisibleIndex="10"></dx:GridViewDataTextColumn>
            </Columns>
            <SettingsEditing EditFormColumnCount="1"></SettingsEditing>
            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
            </SettingsPager>
            <%--<SettingsSearchPanel Visible="true" />
                <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />--%>
            <Styles>
                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                <SearchPanel CssClass="col l4 s12"></SearchPanel>
            </Styles>


        </dx:ASPxGridView>

    </div>


   <%-- <asp:SqlDataSource runat="server" ID="dsRecords" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT "ProfileId", "FullName", "Surname", "GivenName", "MiddleName", "Suffix", "Alias", "Sex", "BirthDate", "CountryOfCitizenship", "CountryOfBirth", "CivilStatus", "Remarks" FROM "Profile" Where "ProfileId" = 23041843 ORDER BY "FullName"'></asp:SqlDataSource>--%>

    <asp:SqlDataSource runat="server" ID="dsRecords" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT "ProfileId", "FullName", "Surname", "GivenName", "MiddleName", "Suffix", "Alias", "Sex", "BirthDate", "CountryOfCitizenship", "CountryOfBirth", "CivilStatus", "Remarks" FROM "Profile" ORDER BY "FullName"'></asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="dsCountries" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT "Alpha3Code", "Country" FROM "LkCountries" ORDER BY "Country"'></asp:SqlDataSource>

</asp:Content>
