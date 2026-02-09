<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="view-reporting-list.aspx.cs" Inherits="BIIS_PORTAL.IntelDivision.view_reporting_list" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">


    <script>




        function ReloadData() {
            // this will refresh the grid
            GridviewRecords.Refresh();
        }


    </script>


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <div class="container">




        <h5>Office: <%=  Session["USER_LOC_NAME"]  %> ( <%= Session["USER_LOC_CODE"] %> )</h5>
        <h5>User: <%= Session["FULLNAME"] %></h5>
        <br />
        <h5>Reportees</h5>

        <dx:ASPxGridView Width="100%" runat="server" ID="GridviewRecords" ClientInstanceName="GridviewRecords" AutoGenerateColumns="False" DataSourceID="dsRecords">
            <ClientSideEvents Init="function(s,e){ s.Refresh(); }" />

            <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
            <Images>
                <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
            </Images>

            <SettingsLoadingPanel ImagePosition="Top" />
            <Columns>
                <dx:GridViewDataTextColumn Visible="false" FieldName="ID" VisibleIndex="8"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn Visible="false" FieldName="PROFILE_ID" VisibleIndex="9"></dx:GridViewDataTextColumn>

                <dx:GridViewDataHyperLinkColumn FieldName="ACTION" VisibleIndex="0">
                    <DataItemTemplate>
                        <a class=" blue-text" rel="opener" target="_blank" href="profile-reporting.aspx?ID=<%# Eval("ID") %>&ProfileId=<%# Eval("PROFILE_ID") %>">View Report</a>
                    </DataItemTemplate>
                </dx:GridViewDataHyperLinkColumn>

                <dx:GridViewDataTextColumn FieldName="Surname" VisibleIndex="0"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="GivenName" VisibleIndex="1"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="MiddleName" VisibleIndex="2"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="Alias" VisibleIndex="3"></dx:GridViewDataTextColumn>
                <dx:GridViewDataComboBoxColumn FieldName="Sex" VisibleIndex="4">
                    <PropertiesComboBox>
                        <Items>
                            <dx:ListEditItem Value="1" Text="MALE" />
                            <dx:ListEditItem Value="2" Text="FEMALE" />
                        </Items>
                    </PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataDateColumn FieldName="BirthDate" VisibleIndex="5"></dx:GridViewDataDateColumn>
                <dx:GridViewDataTextColumn FieldName="CountryOfCitizenship" VisibleIndex="6"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="CountryOfBirth" VisibleIndex="7"></dx:GridViewDataTextColumn>

                <dx:GridViewDataTextColumn FieldName="LOC_CODE" VisibleIndex="10"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="STATUS" VisibleIndex="11"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="DOCKET_NO" VisibleIndex="12"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="RELEASED_SIGNBY" VisibleIndex="13"></dx:GridViewDataTextColumn>
                <dx:GridViewDataDateColumn FieldName="RELEASED_SIGNDATE" VisibleIndex="14"></dx:GridViewDataDateColumn>
                <dx:GridViewDataDateColumn FieldName="RELEASED_DATE" VisibleIndex="15"></dx:GridViewDataDateColumn>
                <dx:GridViewDataTextColumn FieldName="REPORTING_SCHED" VisibleIndex="16"></dx:GridViewDataTextColumn>
                <dx:GridViewDataDateColumn FieldName="REPORTING_START" VisibleIndex="17"></dx:GridViewDataDateColumn>
                <dx:GridViewDataTextColumn FieldName="CONTACT_PER_NAME" VisibleIndex="18"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="CONTACT_PER_RELATION" VisibleIndex="19"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="CONTACT_PER_NO" VisibleIndex="20"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="CONTACT_PER_EMAIL" VisibleIndex="21"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="CONTACT_PER_ADDR" VisibleIndex="22"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="REMARKS" VisibleIndex="23"></dx:GridViewDataTextColumn>
            </Columns>

            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
            <SettingsPager Position="Top" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
            </SettingsPager>

            <Styles>
                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                <SearchPanel CssClass="col l4 s12"></SearchPanel>
            </Styles>

            <%--   <Columns>
            <dx:GridViewDataHyperLinkColumn FieldName="ACTION" VisibleIndex="0">
                <DataItemTemplate>
                    <div class="center center-block">
                        <a class=" blue-text centered center" rel="opener" target="_blank" href="edit-profile.aspx?ProfileId=<%# Eval("ProfileId") %>">View Profile</a>
                    </div>

                </DataItemTemplate>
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
        </Columns>--%>
        </dx:ASPxGridView>

    </div>

    <asp:SqlDataSource runat="server" ID="dsRecords" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT "Profile"."Surname", "Profile"."GivenName", "Profile"."MiddleName", "Profile"."Alias", "Profile"."Sex", "Profile"."BirthDate", "Profile"."CountryOfCitizenship", "Profile"."CountryOfBirth", INTEL_REPORTING.ID, INTEL_REPORTING.PROFILE_ID, INTEL_REPORTING.LOC_CODE, INTEL_REPORTING.STATUS, INTEL_REPORTING.DOCKET_NO, INTEL_REPORTING.RELEASED_SIGNBY, INTEL_REPORTING.RELEASED_SIGNDATE, INTEL_REPORTING.RELEASED_DATE, INTEL_REPORTING.REPORTING_SCHED, INTEL_REPORTING.REPORTING_START, INTEL_REPORTING.CONTACT_PER_NAME, INTEL_REPORTING.CONTACT_PER_RELATION, INTEL_REPORTING.CONTACT_PER_NO, INTEL_REPORTING.CONTACT_PER_EMAIL, INTEL_REPORTING.CONTACT_PER_ADDR, INTEL_REPORTING.REMARKS FROM "Profile" INNER JOIN INTEL_REPORTING ON "Profile"."ProfileId" = INTEL_REPORTING.PROFILE_ID WHERE INTEL_REPORTING.STATUS = :STATUS AND INTEL_REPORTING.LOC_CODE = :LOC_CODE'>

        <SelectParameters>
            <asp:Parameter Name="STATUS" DefaultValue="ACTIVE" />
            <asp:SessionParameter SessionField="USER_LOC_CODE" Name="LOC_CODE" />
        </SelectParameters>

    </asp:SqlDataSource>


</asp:Content>
