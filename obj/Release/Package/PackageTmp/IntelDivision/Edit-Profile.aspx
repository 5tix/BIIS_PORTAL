<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="Edit-Profile.aspx.cs" Inherits="BIIS_PORTAL.IntelDivision.Edit_Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">



    <script>


        function gridIntelCase_onSelectedRegionChanged(s, e) {
            isResetRequired = true;
            var val = s.GetValue() + ';ArrestedPHProvince';



            gridIntelCase.GetEditor("ArrestedPHProvince").PerformCallback(val);

            //
            gridIntelCase.GetEditor("ArrestedPHCityMun").PerformCallback(';ArrestedPHCityMun');
            gridIntelCase.GetEditor("ArrestedPHBrgy").PerformCallback(';ArrestedPHBrgy');
        }

        function gridIntelCase_onSelectedProvinceChanged(s, e) {
            isResetRequired = true;
            var val = s.GetValue() + ';ArrestedPHCityMun';



            gridIntelCase.GetEditor("ArrestedPHCityMun").PerformCallback(val);

            //
            gridIntelCase.GetEditor("ArrestedPHBrgy").PerformCallback(';ArrestedPHBrgy');
        }

        function gridIntelCase_onSelectedCityChanged(s, e) {
            isResetRequired = true;
            var val = s.GetValue() + ';ArrestedPHBrgy';




            gridIntelCase.GetEditor("ArrestedPHBrgy").PerformCallback(val);
        }



        function gridTurnOver_onSelectedRegionChanged(s, e) {
            isResetRequired = true;
            var val = s.GetValue() + ';ArrestedPHProvince';



            gridTurnOver.GetEditor("ArrestedPHProvince").PerformCallback(val);

            //
            gridTurnOver.GetEditor("ArrestedPHCityMun").PerformCallback(';ArrestedPHCityMun');
            gridTurnOver.GetEditor("ArrestedPHBrgy").PerformCallback(';ArrestedPHBrgy');
        }

        function gridTurnOver_onSelectedProvinceChanged(s, e) {
            isResetRequired = true;
            var val = s.GetValue() + ';ArrestedPHCityMun';




            gridTurnOver.GetEditor("ArrestedPHCityMun").PerformCallback(val);

            //
            gridTurnOver.GetEditor("ArrestedPHBrgy").PerformCallback(';ArrestedPHBrgy');
        }

        function gridTurnOver_onSelectedCityChanged(s, e) {
            isResetRequired = true;
            var val = s.GetValue() + ';ArrestedPHBrgy';
            gridTurnOver.GetEditor("ArrestedPHBrgy").PerformCallback(val);
        }

        function gridIntelReporting_CustomButtonClick(s, e) {

            var btnId = e.buttonID;
           
            if (btnId == "btnReportingTransfer") {
                e.processOnServer = false;
                var l = document.getElementById('linkTransfer' + e.visibleIndex);
                l.click();
                linkStop
            }
            else if (btnId == "btnReportingStop") {
                e.processOnServer = false;
                var l = document.getElementById('linkStop' + e.visibleIndex);
                l.click();
            }
        }



        function ReloadData() {
            // this will refresh the grid
            gridIntelReporting.Refresh();
        }

    </script>


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">


    <div class="container">





        <h4>Profile Details</h4>

        <div class="row">
            <div class="col m12">
            </div>
        </div>

        <div class="row">

            <div class="col m12">
                <h5>Profile Information</h5>

                <dx:ASPxPageControl runat="server" Width="100%" TabPosition="Left">
                    <TabPages>
                        <dx:TabPage Text="Profile">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxGridView Width="100%" runat="server" ID="gridProfile" ClientInstanceName="gridProfile" AutoGenerateColumns="False" DataSourceID="dsProfile" KeyFieldName="ProfileId">
                                        <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
                                        <Images>
                                            <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
                                        </Images>
                                        <SettingsLoadingPanel ImagePosition="Top" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                        <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" />
                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                        </Styles>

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
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="Address">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxGridView Width="100%" runat="server" ID="gridAddress" ClientInstanceName="gridAddress" AutoGenerateColumns="False" DataSourceID="dsAddress" KeyFieldName="ProfileId">
                                        <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
                                        <Images>
                                            <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
                                        </Images>
                                        <SettingsLoadingPanel ImagePosition="Top" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                        <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" />
                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                        </Styles>


                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="ProfileId" ReadOnly="True" VisibleIndex="0"></dx:GridViewDataTextColumn>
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
                                    </dx:ASPxGridView>
                                </dx:ContentControl>
                            </ContentCollection>

                        </dx:TabPage>
                        <dx:TabPage Text="Contact Person">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxGridView Width="100%" runat="server" ID="gridContactPerson" ClientInstanceName="gridContactPerson" AutoGenerateColumns="False" DataSourceID="dsContactPerson" KeyFieldName="Id">
                                        <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
                                        <Images>
                                            <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
                                        </Images>
                                        <SettingsLoadingPanel ImagePosition="Top" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                        <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" />
                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                        </Styles>


                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="Id" ReadOnly="True" VisibleIndex="0" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ProfileId" VisibleIndex="1" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="GivenName" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="Surname" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="Middlename" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ContactNumber" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="Email" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="Address" VisibleIndex="7"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="Relationship" VisibleIndex="8"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="UpByUserId" VisibleIndex="9" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="UpByDate" VisibleIndex="10" Visible="false"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataDateColumn FieldName="DateCreated" VisibleIndex="11" Visible="false"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="OptimisticLockField" VisibleIndex="12" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="GCRecord" VisibleIndex="13" Visible="false"></dx:GridViewDataTextColumn>
                                        </Columns>

                                    </dx:ASPxGridView>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="Fingerprints">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxGridView Width="100%" runat="server" ID="gridFingerprints" ClientInstanceName="gridFingerprints" AutoGenerateColumns="False" DataSourceID="dsFingerprints" KeyFieldName="ProfileId">
                                        <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
                                        <Images>
                                            <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
                                        </Images>
                                        <SettingsLoadingPanel ImagePosition="Top" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                        <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" />
                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                        </Styles>

                                        <Columns>
                                            <dx:GridViewDataBinaryImageColumn FieldName="F1">
                                                <PropertiesBinaryImage ImageHeight="50" ImageWidth="50" EnableServerResize="true"></PropertiesBinaryImage>
                                            </dx:GridViewDataBinaryImageColumn>
                                            <dx:GridViewDataBinaryImageColumn FieldName="F2">
                                                <PropertiesBinaryImage ImageHeight="50" ImageWidth="50" EnableServerResize="true"></PropertiesBinaryImage>
                                            </dx:GridViewDataBinaryImageColumn>
                                            <dx:GridViewDataBinaryImageColumn FieldName="F3">
                                                <PropertiesBinaryImage ImageHeight="50" ImageWidth="50" EnableServerResize="true"></PropertiesBinaryImage>
                                            </dx:GridViewDataBinaryImageColumn>
                                            <dx:GridViewDataBinaryImageColumn FieldName="F4">
                                                <PropertiesBinaryImage ImageHeight="50" ImageWidth="50" EnableServerResize="true"></PropertiesBinaryImage>
                                            </dx:GridViewDataBinaryImageColumn>
                                            <dx:GridViewDataBinaryImageColumn FieldName="F5">
                                                <PropertiesBinaryImage ImageHeight="50" ImageWidth="50" EnableServerResize="true"></PropertiesBinaryImage>
                                            </dx:GridViewDataBinaryImageColumn>
                                            <dx:GridViewDataBinaryImageColumn FieldName="F6">
                                                <PropertiesBinaryImage ImageHeight="50" ImageWidth="50" EnableServerResize="true"></PropertiesBinaryImage>
                                            </dx:GridViewDataBinaryImageColumn>
                                            <dx:GridViewDataBinaryImageColumn FieldName="F7">
                                                <PropertiesBinaryImage ImageHeight="50" ImageWidth="50" EnableServerResize="true"></PropertiesBinaryImage>
                                            </dx:GridViewDataBinaryImageColumn>
                                            <dx:GridViewDataBinaryImageColumn FieldName="F8">
                                                <PropertiesBinaryImage ImageHeight="50" ImageWidth="50" EnableServerResize="true"></PropertiesBinaryImage>
                                            </dx:GridViewDataBinaryImageColumn>
                                            <dx:GridViewDataBinaryImageColumn FieldName="F9">
                                                <PropertiesBinaryImage ImageHeight="50" ImageWidth="50" EnableServerResize="true"></PropertiesBinaryImage>
                                            </dx:GridViewDataBinaryImageColumn>
                                            <dx:GridViewDataBinaryImageColumn FieldName="F10">
                                                <PropertiesBinaryImage ImageHeight="50" ImageWidth="50" EnableServerResize="true"></PropertiesBinaryImage>
                                            </dx:GridViewDataBinaryImageColumn>
                                        </Columns>

                                    </dx:ASPxGridView>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="Mugshot">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxGridView Width="100%" runat="server" ID="gridMugshot" ClientInstanceName="gridMugshot" AutoGenerateColumns="False" DataSourceID="dsMugshot" KeyFieldName="Id">
                                        <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
                                        <Images>
                                            <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
                                        </Images>
                                        <SettingsLoadingPanel ImagePosition="Top" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                        <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" />
                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                        </Styles>

                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="Id" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataBinaryImageColumn FieldName="FrontShot">
                                                <PropertiesBinaryImage ImageHeight="250" ImageWidth="250" EnableServerResize="true"></PropertiesBinaryImage>
                                            </dx:GridViewDataBinaryImageColumn>
                                            <dx:GridViewDataBinaryImageColumn FieldName="LeftShot">
                                                <PropertiesBinaryImage ImageHeight="250" ImageWidth="250" EnableServerResize="true"></PropertiesBinaryImage>
                                            </dx:GridViewDataBinaryImageColumn>
                                            <dx:GridViewDataBinaryImageColumn FieldName="RightShot">
                                                <PropertiesBinaryImage ImageHeight="250" ImageWidth="250" EnableServerResize="true"></PropertiesBinaryImage>
                                            </dx:GridViewDataBinaryImageColumn>

                                        </Columns>

                                    </dx:ASPxGridView>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="Other Info">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxGridView Width="100%" runat="server" ID="gridOtherInfo" ClientInstanceName="gridOtherInfo" AutoGenerateColumns="False" DataSourceID="dsOtherInfo" KeyFieldName="ProfileId">
                                        <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
                                        <Images>
                                            <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
                                        </Images>
                                        <SettingsLoadingPanel ImagePosition="Top" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                        <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" />
                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                        </Styles>

                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="ProfileId" ReadOnly="True" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="Weight" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="Height" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="HairColor" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="EyeColor" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="Race" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="LanguageSpoken" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="Complexion" VisibleIndex="7"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="BodyBuild" VisibleIndex="8"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="BodyMarks" VisibleIndex="9"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="Others" VisibleIndex="10"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="UpByUserId" VisibleIndex="11" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="UpByDate" VisibleIndex="12" Visible="false"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataDateColumn FieldName="DateCreated" VisibleIndex="13" Visible="false"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="OptimisticLockField" VisibleIndex="14" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="GCRecord" VisibleIndex="15" Visible="false"></dx:GridViewDataTextColumn>
                                        </Columns>
                                    </dx:ASPxGridView>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="Passport">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxGridView Width="100%" runat="server" ID="gridPassport" ClientInstanceName="gridPassport" AutoGenerateColumns="False" DataSourceID="dsPassport" KeyFieldName="Id">
                                        <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
                                        <Images>
                                            <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
                                        </Images>
                                        <SettingsLoadingPanel ImagePosition="Top" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                        <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" />
                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                        </Styles>

                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="Id" Visible="false" ReadOnly="True" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ProfileId" Visible="false" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="PassportNumber" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="IssuedAt" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="ExpiredDate" VisibleIndex="4"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="GivenName" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="Surname" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="MiddleName" VisibleIndex="7"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="Suffix" VisibleIndex="8"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="Sex" VisibleIndex="9"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="BirthDate" VisibleIndex="10"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="CountryOfCitizenship" VisibleIndex="11"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataBinaryImageColumn FieldName="RfidImage">
                                                <PropertiesBinaryImage ImageHeight="250" ImageWidth="250" EnableServerResize="true"></PropertiesBinaryImage>
                                            </dx:GridViewDataBinaryImageColumn>
                                            <dx:GridViewDataBinaryImageColumn FieldName="BioPage">
                                                <PropertiesBinaryImage ImageHeight="250" ImageWidth="250" EnableServerResize="true"></PropertiesBinaryImage>
                                            </dx:GridViewDataBinaryImageColumn>
                                            <dx:GridViewDataTextColumn FieldName="UpByUserId" Visible="false" VisibleIndex="12"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="UpByDate" Visible="false" VisibleIndex="13"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataDateColumn FieldName="DateCreated" Visible="false" VisibleIndex="14"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="OptimisticLockField" Visible="false" VisibleIndex="15"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="GCRecord" Visible="false" VisibleIndex="16"></dx:GridViewDataTextColumn>
                                        </Columns>


                                    </dx:ASPxGridView>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="Photo">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxGridView Width="100%" runat="server" ID="gridPhoto" ClientInstanceName="gridPhoto" AutoGenerateColumns="False" DataSourceID="dsPhoto" KeyFieldName="ProfileId">
                                        <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
                                        <Images>
                                            <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
                                        </Images>
                                        <SettingsLoadingPanel ImagePosition="Top" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                        <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" />
                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                        </Styles>

                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="ProfileId" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataBinaryImageColumn FieldName="Photo">
                                                <PropertiesBinaryImage ImageHeight="250" ImageWidth="250" EnableServerResize="true"></PropertiesBinaryImage>
                                            </dx:GridViewDataBinaryImageColumn>
                                        </Columns>

                                    </dx:ASPxGridView>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="Signature">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxGridView Width="100%" runat="server" ID="gridSignature" ClientInstanceName="gridSignature" AutoGenerateColumns="False" DataSourceID="dsSignature" KeyFieldName="ProfileId">
                                        <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
                                        <Images>
                                            <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
                                        </Images>
                                        <SettingsLoadingPanel ImagePosition="Top" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                        <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" />
                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                        </Styles>

                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="ProfileId" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataBinaryImageColumn FieldName="Signature">
                                                <PropertiesBinaryImage ImageHeight="250" ImageWidth="250" EnableServerResize="true"></PropertiesBinaryImage>
                                            </dx:GridViewDataBinaryImageColumn>
                                        </Columns>

                                    </dx:ASPxGridView>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                    </TabPages>
                </dx:ASPxPageControl>

            </div>

        </div>


        <div class="row">
            <div class="col m12">
                <h5>Intel Case</h5>

                <dx:ASPxPageControl runat="server" Width="100%" TabPosition="Left">
                    <TabPages>

                        <dx:TabPage Text="Reporting">
                            <ContentCollection>
                                <dx:ContentControl>


                                    <%if (CanReleaseOnBail) %>

                                    <%{ %>
                                    <a class="btn blue" rel="opener" target="_blank" href="outonbail/release-on-bail-form.aspx?ProfileId=<%= Request.QueryString["ProfileId"] %>">RELEASE ON BAIL</a>


                                    <%} %>



                                    <dx:ASPxGridView Width="100%" runat="server" ID="gridIntelReporting" ClientInstanceName="gridIntelReporting" AutoGenerateColumns="False" OnRowInserting="gridIntelReporting_RowInserting" OnRowUpdating="gridIntelReporting_RowUpdating" DataSourceID="dsIntelReporting" KeyFieldName="ID" OnCustomButtonInitialize="gridIntelReporting_CustomButtonInitialize">

                                        <ClientSideEvents CustomButtonClick="gridIntelReporting_CustomButtonClick" />
                                        <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
                                        <Images>
                                            <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
                                        </Images>
                                        <SettingsLoadingPanel ImagePosition="Top" />

                                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                        <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" />
                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                        </Styles>

                                        <Columns>

                                            <dx:GridViewDataHyperLinkColumn FieldName="VIEW" VisibleIndex="0">
                                                <DataItemTemplate>
                                                    <div class="center">
                                                        <a class=" blue-text fa fa-folder-open " rel="opener" target="_blank" href="outonbail/profile-reporting.aspx?ID=<%# Eval("ID") %>&ProfileId=<%# Eval("PROFILE_ID") %>"></a>
                                                    </div>

                                                      <a id="linkTransfer<%# Container.VisibleIndex %>" hidden="hidden" rel="opener" target="_blank" href="outonbail/transfer-location.aspx?ID=<%# Eval("ID") %>&ProfileId=<%# Eval("PROFILE_ID") %>">TTTTT</a>

                                                      <a id="linkStop<%# Container.VisibleIndex %>" hidden="hidden" rel="opener" target="_blank" href="outonbail/stop-reporting.aspx?ID=<%# Eval("ID") %>&ProfileId=<%# Eval("PROFILE_ID") %>"></a>

                                                </DataItemTemplate>
                                            </dx:GridViewDataHyperLinkColumn>

                                            <dx:GridViewCommandColumn VisibleIndex="0" Caption="Action" >
                                                
                                                <CustomButtons>
                                                    <dx:GridViewCommandColumnCustomButton ID="btnReportingTransfer" Text="&nbsp;"   Styles-Style-CssClass="fa fa-exchange">
                                                        
                                                    </dx:GridViewCommandColumnCustomButton>

                                                     <dx:GridViewCommandColumnCustomButton ID="btnReportingStop" Text="&nbsp;"  Styles-Style-CssClass="red-text fa fa-stop"></dx:GridViewCommandColumnCustomButton>

                                                </CustomButtons>
                                            </dx:GridViewCommandColumn>
                                            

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










                                    </dx:ASPxGridView>


                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>

                        <dx:TabPage Text="Intel Case">
                            <ContentCollection>
                                <dx:ContentControl>

                                    <dx:ASPxGridView Width="100%" runat="server" ID="gridIntelCase" ClientInstanceName="gridIntelCase" AutoGenerateColumns="False" DataSourceID="dsIntelCase" KeyFieldName="Id" OnRowInserting="gridIntelCase_RowInserting" Settings-ShowHeaderFilterButton="true" OnRowUpdating="gridIntelCase_RowUpdating" OnCellEditorInitialize="gridIntelCase_CellEditorInitialize">

                                        <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
                                        <Images>
                                            <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
                                        </Images>
                                        <SettingsLoadingPanel ImagePosition="Top" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                        <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" />
                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                        </Styles>


                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="Id" ReadOnly="True" VisibleIndex="0" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ProfileId" VisibleIndex="1" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ISRN" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="CaseName" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="CaseOfficer" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="CaseStatus" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="ArrestedDate" VisibleIndex="6"></dx:GridViewDataDateColumn>

                                            <dx:GridViewDataComboBoxColumn FieldName="ArrestedPHRegion" VisibleIndex="7">
                                                <PropertiesComboBox DataSourceID="dsRegion" ValueField="Id" TextField="Region">
                                                    <ClientSideEvents SelectedIndexChanged="gridIntelCase_onSelectedRegionChanged" />
                                                </PropertiesComboBox>
                                            </dx:GridViewDataComboBoxColumn>

                                            <dx:GridViewDataComboBoxColumn FieldName="ArrestedPHProvince" VisibleIndex="8">
                                                <PropertiesComboBox DataSourceID="dsProvince" ValueField="Id" TextField="Province">
                                                    <ClientSideEvents SelectedIndexChanged="gridIntelCase_onSelectedProvinceChanged" />
                                                </PropertiesComboBox>
                                            </dx:GridViewDataComboBoxColumn>

                                            <dx:GridViewDataComboBoxColumn FieldName="ArrestedPHCityMun" VisibleIndex="9">
                                                <PropertiesComboBox DataSourceID="dsCity" ValueField="Id" TextField="CityMunicipality">
                                                    <ClientSideEvents SelectedIndexChanged="gridIntelCase_onSelectedCityChanged" />
                                                </PropertiesComboBox>
                                            </dx:GridViewDataComboBoxColumn>

                                            <dx:GridViewDataComboBoxColumn FieldName="ArrestedPHBrgy" VisibleIndex="10">
                                                <PropertiesComboBox DataSourceID="dsBarangay" ValueField="Id" TextField="Barangay">
                                                </PropertiesComboBox>
                                            </dx:GridViewDataComboBoxColumn>


                                            <dx:GridViewDataTextColumn FieldName="ArrestedAddress" VisibleIndex="11"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="TypeOfBail" VisibleIndex="12"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ReportingDate" VisibleIndex="13"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="CaseDesc" VisibleIndex="14"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="Remarks" VisibleIndex="15"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="UpByUserId" VisibleIndex="16" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="UpByDate" VisibleIndex="17" Visible="false"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataDateColumn FieldName="DateCreated" VisibleIndex="18" Visible="false"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="OptimisticLockField" VisibleIndex="19" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="GCRecord" Visible="false"></dx:GridViewDataTextColumn>
                                        </Columns>


                                    </dx:ASPxGridView>

                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>

                        <dx:TabPage Text="Turnover">
                            <ContentCollection>
                                <dx:ContentControl>

                                    <dx:ASPxGridView Width="100%" runat="server" ID="gridTurnOver" ClientInstanceName="gridTurnOver" AutoGenerateColumns="False" DataSourceID="dsTurnover" KeyFieldName="Id" OnRowInserting="gridTurnOver_RowInserting" OnRowUpdating="gridTurnOver_RowUpdating" OnCellEditorInitialize="gridTurnOver_CellEditorInitialize">
                                        <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
                                        <Images>
                                            <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
                                        </Images>
                                        <SettingsLoadingPanel ImagePosition="Top" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                        <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" />
                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                        </Styles>

                                        <Columns>
                                            <dx:GridViewDataTextColumn Visible="false" FieldName="Id" ReadOnly="True" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn Visible="false" FieldName="ProfileId" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ISRN" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="TurnOverRefId" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="TurnOverAgency" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="TurnOverKeyPersonnel" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="TurnOverDate" VisibleIndex="6"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="TurnOverReceivedBy" VisibleIndex="7"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="CaseName" VisibleIndex="8"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="CaseStatus" VisibleIndex="9"></dx:GridViewDataTextColumn>


                                            <dx:GridViewDataDateColumn FieldName="ArrestedDate" VisibleIndex="10"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataComboBoxColumn FieldName="ArrestedPHRegion" VisibleIndex="11">
                                                <PropertiesComboBox DataSourceID="dsRegion" ValueField="Id" TextField="Region">
                                                    <ClientSideEvents SelectedIndexChanged="gridTurnOver_onSelectedRegionChanged" />
                                                </PropertiesComboBox>
                                            </dx:GridViewDataComboBoxColumn>

                                            <dx:GridViewDataComboBoxColumn FieldName="ArrestedPHProvince" VisibleIndex="12">
                                                <PropertiesComboBox DataSourceID="dsProvince" ValueField="Id" TextField="Province">
                                                    <ClientSideEvents SelectedIndexChanged="gridTurnOver_onSelectedProvinceChanged" />
                                                </PropertiesComboBox>
                                            </dx:GridViewDataComboBoxColumn>

                                            <dx:GridViewDataComboBoxColumn FieldName="ArrestedPHCityMun" VisibleIndex="13">
                                                <PropertiesComboBox DataSourceID="dsCity" ValueField="Id" TextField="CityMunicipality">
                                                    <ClientSideEvents SelectedIndexChanged="gridTurnOver_onSelectedCityChanged" />
                                                </PropertiesComboBox>
                                            </dx:GridViewDataComboBoxColumn>

                                            <dx:GridViewDataComboBoxColumn FieldName="ArrestedPHBrgy" VisibleIndex="14">
                                                <PropertiesComboBox DataSourceID="dsBarangay" ValueField="Id" TextField="Barangay">
                                                </PropertiesComboBox>
                                            </dx:GridViewDataComboBoxColumn>

                                            <dx:GridViewDataTextColumn FieldName="ArrestedAddress" VisibleIndex="15"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="TypeOfBail" VisibleIndex="16"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ReportingDate" VisibleIndex="17"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="CaseDesc" VisibleIndex="18"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="Remarks" VisibleIndex="19"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn Visible="false" FieldName="UpByUserId" VisibleIndex="20"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn Visible="false" FieldName="UpByDate" VisibleIndex="21"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataDateColumn Visible="false" FieldName="DateCreated" VisibleIndex="22"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn Visible="false" FieldName="OptimisticLockField" VisibleIndex="23"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn Visible="false" FieldName="GCRecord" VisibleIndex="24"></dx:GridViewDataTextColumn>
                                        </Columns>



                                    </dx:ASPxGridView>

                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>

                        <dx:TabPage Text="Deportation">
                            <ContentCollection>
                                <dx:ContentControl>


                                    <dx:ASPxGridView Width="100%" runat="server" ID="gridDeportation" ClientInstanceName="gridDeportation" AutoGenerateColumns="False" DataSourceID="dsDeportation" KeyFieldName="Id" OnRowInserting="gridDeportation_RowInserting" OnRowUpdating="gridDeportation_RowUpdating">
                                        <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
                                        <Images>
                                            <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
                                        </Images>
                                        <SettingsLoadingPanel ImagePosition="Top" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                        <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" />
                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                        </Styles>

                                        <Columns>
                                            <dx:GridViewDataTextColumn Visible="false" FieldName="Id" ReadOnly="True" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn Visible="false" FieldName="ProfileId" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ISRN" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ReferenceId" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="Violation" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="DeportationType" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="DeportationDate" VisibleIndex="6"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="Remarks" VisibleIndex="7"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn Visible="false" FieldName="UpByUserId" VisibleIndex="8"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn Visible="false" FieldName="UpByDate" VisibleIndex="9"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataDateColumn Visible="false" FieldName="DateCreated" VisibleIndex="10"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn Visible="false" FieldName="OptimisticLockField" VisibleIndex="11"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn Visible="false" FieldName="GCRecord" VisibleIndex="12"></dx:GridViewDataTextColumn>
                                        </Columns>



                                    </dx:ASPxGridView>

                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>

                        <dx:TabPage Text="Indigency">
                            <ContentCollection>
                                <dx:ContentControl>

                                    <dx:ASPxGridView Width="100%" runat="server" ID="gridIndigency" ClientInstanceName="gridIndigency" AutoGenerateColumns="False" DataSourceID="dsIndigency" OnRowInserting="gridIndigency_RowInserting" OnRowUpdating="gridIndigency_RowUpdating" KeyFieldName="Id">
                                        <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
                                        <Images>
                                            <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
                                        </Images>
                                        <SettingsLoadingPanel ImagePosition="Top" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                        <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" />
                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                        </Styles>

                                        <Columns>
                                            <dx:GridViewDataTextColumn Visible="false" FieldName="Id" ReadOnly="True" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn Visible="false" FieldName="ProfileId" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ISRN" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ReferenceId" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="DateFiled" VisibleIndex="4"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="Remarks" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn Visible="false" FieldName="UpByUserId" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn Visible="false" FieldName="UpByDate" VisibleIndex="7"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataDateColumn Visible="false" FieldName="DateCreated" VisibleIndex="8"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn Visible="false" FieldName="OptimisticLockField" VisibleIndex="9"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn Visible="false" FieldName="GCRecord" VisibleIndex="10"></dx:GridViewDataTextColumn>
                                        </Columns>



                                    </dx:ASPxGridView>

                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>

                    </TabPages>
                </dx:ASPxPageControl>
            </div>
        </div>


    </div>

    <asp:SqlDataSource runat="server" ID="dsCountries" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT "Alpha3Code", "Country" FROM "LkCountries" ORDER BY "Country"'></asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="dsRegion" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT "Id", "Region" FROM "LkPhRegion" ORDER BY "Region"'></asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="dsProvince" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT "Id", "Province" FROM "LkPhProvince" ORDER BY "Province"'></asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="dsCity" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT "Id", "CityMunicipality" FROM "LkPhCityMun" ORDER BY "CityMunicipality"'></asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="dsBarangay" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT "Id", "Barangay" FROM "LkPhBarangay" ORDER BY "Barangay"'></asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="dsProfile1" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT * FROM "Profile" WHERE "ProfileId" = :ProfileId  '>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="ProfileId" Name="ProfileId" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="dsProfile" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' DeleteCommand='DELETE FROM "Profile" WHERE "ProfileId" = :Param' InsertCommand='INSERT INTO "Profile" ("ProfileId", "FullName", "FullName1", "GivenName", "Surname", "MiddleName", "Suffix", "Alias", "Sex", "BirthDate", "CountryOfCitizenship", "CountryOfBirth", "CivilStatus", "Remarks", "Profession", "UpByUserId", "UpByDate", "DateCreated", "OptimisticLockField", "GCRecord") VALUES (:Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param)' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT * FROM "Profile" WHERE "ProfileId" = :ProfileId' UpdateCommand='UPDATE "Profile" SET "FullName" = :Param, "FullName1" = :Param, "GivenName" = :Param, "Surname" = :Param, "MiddleName" = :Param, "Suffix" = :Param, "Alias" = :Param, "Sex" = :Param, "BirthDate" = :Param, "CountryOfCitizenship" = :Param, "CountryOfBirth" = :Param, "CivilStatus" = :Param, "Remarks" = :Param, "Profession" = :Param, "UpByUserId" = :Param, "UpByDate" = :Param, "DateCreated" = :Param, "OptimisticLockField" = :Param, "GCRecord" = :Param WHERE "ProfileId" = :Param'>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="ProfileId" Name="ProfileId" />
        </SelectParameters>
        <DeleteParameters>
            <asp:Parameter Name="ProfileId" Type="String"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="ProfileId" Type="String"></asp:Parameter>
            <asp:Parameter Name="FullName" Type="String"></asp:Parameter>
            <asp:Parameter Name="FullName1" Type="String"></asp:Parameter>
            <asp:Parameter Name="GivenName" Type="String"></asp:Parameter>
            <asp:Parameter Name="Surname" Type="String"></asp:Parameter>
            <asp:Parameter Name="MiddleName" Type="String"></asp:Parameter>
            <asp:Parameter Name="Suffix" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="Alias" Type="String"></asp:Parameter>
            <asp:Parameter Name="Sex" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="BirthDate" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="CountryOfCitizenship" Type="String"></asp:Parameter>
            <asp:Parameter Name="CountryOfBirth" Type="String"></asp:Parameter>
            <asp:Parameter Name="CivilStatus" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="Remarks" Type="String"></asp:Parameter>
            <asp:Parameter Name="Profession" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByUserId" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByDate" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DateCreated" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="OptimisticLockField" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="GCRecord" Type="Decimal"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="FullName" Type="String"></asp:Parameter>
            <asp:Parameter Name="FullName1" Type="String"></asp:Parameter>
            <asp:Parameter Name="GivenName" Type="String"></asp:Parameter>
            <asp:Parameter Name="Surname" Type="String"></asp:Parameter>
            <asp:Parameter Name="MiddleName" Type="String"></asp:Parameter>
            <asp:Parameter Name="Suffix" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="Alias" Type="String"></asp:Parameter>
            <asp:Parameter Name="Sex" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="BirthDate" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="CountryOfCitizenship" Type="String"></asp:Parameter>
            <asp:Parameter Name="CountryOfBirth" Type="String"></asp:Parameter>
            <asp:Parameter Name="CivilStatus" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="Remarks" Type="String"></asp:Parameter>
            <asp:Parameter Name="Profession" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByUserId" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByDate" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DateCreated" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="OptimisticLockField" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="GCRecord" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="ProfileId" Type="String"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="dsAddress" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' DeleteCommand='DELETE FROM "ProfileAddress" WHERE "ProfileId" = :Param' InsertCommand='INSERT INTO "ProfileAddress" ("ProfileId", "ForeignCountry", "ForeignAddress", "PHRegion", "PHProvince", "PHCityMunicipality", "PHBarangay", "PHAddress", "UpByUserId", "UpByDate", "DateCreated", "OptimisticLockField", "GCRecord") VALUES (:Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param)' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT * FROM "ProfileAddress" WHERE ("ProfileId" = :ProfileId)' UpdateCommand='UPDATE "ProfileAddress" SET "ForeignCountry" = :Param, "ForeignAddress" = :Param, "PHRegion" = :Param, "PHProvince" = :Param, "PHCityMunicipality" = :Param, "PHBarangay" = :Param, "PHAddress" = :Param, "UpByUserId" = :Param, "UpByDate" = :Param, "DateCreated" = :Param, "OptimisticLockField" = :Param, "GCRecord" = :Param WHERE "ProfileId" = :Param'>
        <DeleteParameters>
            <asp:Parameter Name="ProfileId" Type="String"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="ProfileId" Type="String"></asp:Parameter>
            <asp:Parameter Name="ForeignCountry" Type="String"></asp:Parameter>
            <asp:Parameter Name="ForeignAddress" Type="String"></asp:Parameter>
            <asp:Parameter Name="PHRegion" Type="String"></asp:Parameter>
            <asp:Parameter Name="PHProvince" Type="String"></asp:Parameter>
            <asp:Parameter Name="PHCityMunicipality" Type="String"></asp:Parameter>
            <asp:Parameter Name="PHBarangay" Type="String"></asp:Parameter>
            <asp:Parameter Name="PHAddress" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByUserId" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByDate" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DateCreated" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="OptimisticLockField" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="GCRecord" Type="Decimal"></asp:Parameter>
        </InsertParameters>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="ProfileId" Name="ProfileId" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="ForeignCountry" Type="String"></asp:Parameter>
            <asp:Parameter Name="ForeignAddress" Type="String"></asp:Parameter>
            <asp:Parameter Name="PHRegion" Type="String"></asp:Parameter>
            <asp:Parameter Name="PHProvince" Type="String"></asp:Parameter>
            <asp:Parameter Name="PHCityMunicipality" Type="String"></asp:Parameter>
            <asp:Parameter Name="PHBarangay" Type="String"></asp:Parameter>
            <asp:Parameter Name="PHAddress" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByUserId" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByDate" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DateCreated" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="OptimisticLockField" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="GCRecord" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="ProfileId" Type="String"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="dsContactPerson" runat="server" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' DeleteCommand='DELETE FROM "ProfileContactPerson" WHERE "Id" = :Param' InsertCommand='INSERT INTO "ProfileContactPerson" ("Id", "ProfileId", "GivenName", "Surname", "Middlename", "ContactNumber", "Email", "Address", "Relationship", "UpByUserId", "UpByDate", "DateCreated", "OptimisticLockField", "GCRecord") VALUES (:Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param)' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT * FROM "ProfileContactPerson" WHERE ("ProfileId" = :Param)' UpdateCommand='UPDATE "ProfileContactPerson" SET "ProfileId" = :Param, "GivenName" = :Param, "Surname" = :Param, "Middlename" = :Param, "ContactNumber" = :Param, "Email" = :Param, "Address" = :Param, "Relationship" = :Param, "UpByUserId" = :Param, "UpByDate" = :Param, "DateCreated" = :Param, "OptimisticLockField" = :Param, "GCRecord" = :Param WHERE "Id" = :Param'>
        <DeleteParameters>
            <asp:Parameter Name="Id" Type="String"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="Id" Type="String"></asp:Parameter>
            <asp:Parameter Name="ProfileId" Type="String"></asp:Parameter>
            <asp:Parameter Name="GivenName" Type="String"></asp:Parameter>
            <asp:Parameter Name="Surname" Type="String"></asp:Parameter>
            <asp:Parameter Name="Middlename" Type="String"></asp:Parameter>
            <asp:Parameter Name="ContactNumber" Type="String"></asp:Parameter>
            <asp:Parameter Name="Email" Type="String"></asp:Parameter>
            <asp:Parameter Name="Address" Type="String"></asp:Parameter>
            <asp:Parameter Name="Relationship" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByUserId" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByDate" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DateCreated" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="OptimisticLockField" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="GCRecord" Type="Decimal"></asp:Parameter>
        </InsertParameters>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="ProfileId" Name="ProfileId" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="ProfileId" Type="String"></asp:Parameter>
            <asp:Parameter Name="GivenName" Type="String"></asp:Parameter>
            <asp:Parameter Name="Surname" Type="String"></asp:Parameter>
            <asp:Parameter Name="Middlename" Type="String"></asp:Parameter>
            <asp:Parameter Name="ContactNumber" Type="String"></asp:Parameter>
            <asp:Parameter Name="Email" Type="String"></asp:Parameter>
            <asp:Parameter Name="Address" Type="String"></asp:Parameter>
            <asp:Parameter Name="Relationship" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByUserId" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByDate" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DateCreated" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="OptimisticLockField" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="GCRecord" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="Id" Type="String"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="dsOtherInfo" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' DeleteCommand='DELETE FROM "ProfileOtherInfo" WHERE "ProfileId" = :Param' InsertCommand='INSERT INTO "ProfileOtherInfo" ("ProfileId", "Weight", "Height", "HairColor", "EyeColor", "Race", "LanguageSpoken", "Complexion", "BodyBuild", "BodyMarks", "Others", "UpByUserId", "UpByDate", "DateCreated", "OptimisticLockField", "GCRecord") VALUES (:Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param, :Param)' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT * FROM "ProfileOtherInfo" WHERE ("ProfileId" = :Param)' UpdateCommand='UPDATE "ProfileOtherInfo" SET "Weight" = :Param, "Height" = :Param, "HairColor" = :Param, "EyeColor" = :Param, "Race" = :Param, "LanguageSpoken" = :Param, "Complexion" = :Param, "BodyBuild" = :Param, "BodyMarks" = :Param, "Others" = :Param, "UpByUserId" = :Param, "UpByDate" = :Param, "DateCreated" = :Param, "OptimisticLockField" = :Param, "GCRecord" = :Param WHERE "ProfileId" = :Param'>
        <DeleteParameters>
            <asp:Parameter Name="ProfileId" Type="String"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="ProfileId" Type="String"></asp:Parameter>
            <asp:Parameter Name="Weight" Type="Single"></asp:Parameter>
            <asp:Parameter Name="Height" Type="Single"></asp:Parameter>
            <asp:Parameter Name="HairColor" Type="String"></asp:Parameter>
            <asp:Parameter Name="EyeColor" Type="String"></asp:Parameter>
            <asp:Parameter Name="Race" Type="String"></asp:Parameter>
            <asp:Parameter Name="LanguageSpoken" Type="String"></asp:Parameter>
            <asp:Parameter Name="Complexion" Type="String"></asp:Parameter>
            <asp:Parameter Name="BodyBuild" Type="String"></asp:Parameter>
            <asp:Parameter Name="BodyMarks" Type="String"></asp:Parameter>
            <asp:Parameter Name="Others" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByUserId" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByDate" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DateCreated" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="OptimisticLockField" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="GCRecord" Type="Decimal"></asp:Parameter>
        </InsertParameters>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="ProfileId" Name="ProfileId" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="Weight" Type="Single"></asp:Parameter>
            <asp:Parameter Name="Height" Type="Single"></asp:Parameter>
            <asp:Parameter Name="HairColor" Type="String"></asp:Parameter>
            <asp:Parameter Name="EyeColor" Type="String"></asp:Parameter>
            <asp:Parameter Name="Race" Type="String"></asp:Parameter>
            <asp:Parameter Name="LanguageSpoken" Type="String"></asp:Parameter>
            <asp:Parameter Name="Complexion" Type="String"></asp:Parameter>
            <asp:Parameter Name="BodyBuild" Type="String"></asp:Parameter>
            <asp:Parameter Name="BodyMarks" Type="String"></asp:Parameter>
            <asp:Parameter Name="Others" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByUserId" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByDate" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DateCreated" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="OptimisticLockField" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="GCRecord" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="ProfileId" Type="String"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>





    <asp:SqlDataSource runat="server" ID="dsFingerprints" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT * FROM "ProfileFingerprint" WHERE ("ProfileId" = :Param)'>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="ProfileId" Name="ProfileId" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="dsMugshot" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT * FROM "ProfileMugShot" WHERE ("ProfileId" = :Param)'>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="ProfileId" Name="ProfileId" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="dsPassport" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT * FROM "ProfilePassport" WHERE ("ProfileId" = :Param)'>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="ProfileId" Name="ProfileId" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="dsPhoto" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT * FROM "ProfilePhoto" WHERE ("ProfileId" = :Param)'>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="ProfileId" Name="ProfileId" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="dsSignature" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT * FROM "ProfileSignature" WHERE ("ProfileId" = :Param)'>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="ProfileId" Name="ProfileId" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
    </asp:SqlDataSource>


    <asp:SqlDataSource runat="server" ID="dsIntelCase" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>'
        DeleteCommand='DELETE FROM "CaseIntel" WHERE "Id" = :param'
        InsertCommand='INSERT INTO "CaseIntel" ("Id", "ProfileId", "ISRN", "CaseName", "CaseOfficer", "CaseStatus", "ArrestedDate", "ArrestedPHRegion", "ArrestedPHProvince", "ArrestedPHCityMun", "ArrestedPHBrgy", "ArrestedAddress", "TypeOfBail", "ReportingDate", "CaseDesc", "Remarks", "UpByUserId", "UpByDate", "DateCreated", "OptimisticLockField", "GCRecord") VALUES (:param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param)'
        ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>'
        SelectCommand='SELECT * FROM "CaseIntel" WHERE ("ProfileId" = :param)'
        UpdateCommand='UPDATE "CaseIntel" SET "ProfileId" = :param, "ISRN" = :param, "CaseName" = :param, "CaseOfficer" = :param, "CaseStatus" = :param, "ArrestedDate" = :param, "ArrestedPHRegion" = :param, "ArrestedPHProvince" = :param, "ArrestedPHCityMun" = :param, "ArrestedPHBrgy" = :param, "ArrestedAddress" = :param, "TypeOfBail" = :param, "ReportingDate" = :param, "CaseDesc" = :param, "Remarks" = :param, "UpByUserId" = :param, "UpByDate" = :param, "DateCreated" = :param, "OptimisticLockField" = :param, "GCRecord" = :param WHERE "Id" = :param'>
        <DeleteParameters>
            <asp:Parameter Name="Id" Type="String"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="Id" Type="String"></asp:Parameter>
            <asp:Parameter Name="ProfileId" Type="String"></asp:Parameter>
            <asp:Parameter Name="ISRN" Type="string"></asp:Parameter>
            <asp:Parameter Name="CaseName" Type="String"></asp:Parameter>
            <asp:Parameter Name="CaseOfficer" Type="String"></asp:Parameter>
            <asp:Parameter Name="CaseStatus" Type="String"></asp:Parameter>
            <asp:Parameter Name="ArrestedDate" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="ArrestedPHRegion" Type="String"></asp:Parameter>
            <asp:Parameter Name="ArrestedPHProvince" Type="String"></asp:Parameter>
            <asp:Parameter Name="ArrestedPHCityMun" Type="String"></asp:Parameter>
            <asp:Parameter Name="ArrestedPHBrgy" Type="String"></asp:Parameter>
            <asp:Parameter Name="ArrestedAddress" Type="String"></asp:Parameter>
            <asp:Parameter Name="TypeOfBail" Type="String"></asp:Parameter>
            <asp:Parameter Name="ReportingDate" Type="String"></asp:Parameter>
            <asp:Parameter Name="CaseDesc" Type="String"></asp:Parameter>
            <asp:Parameter Name="Remarks" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByUserId" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByDate" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DateCreated" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="OptimisticLockField" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="GCRecord" Type="Decimal"></asp:Parameter>
        </InsertParameters>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="ProfileId" Name="ProfileId" Type="String"></asp:QueryStringParameter>

        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="ProfileId" Type="String"></asp:Parameter>
            <asp:Parameter Name="ISRN" Type="string"></asp:Parameter>
            <asp:Parameter Name="CaseName" Type="string"></asp:Parameter>
            <asp:Parameter Name="CaseOfficer" Type="String"></asp:Parameter>
            <asp:Parameter Name="CaseStatus" Type="String"></asp:Parameter>
            <asp:Parameter Name="ArrestedDate" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="ArrestedPHRegion" Type="String"></asp:Parameter>
            <asp:Parameter Name="ArrestedPHProvince" Type="String"></asp:Parameter>
            <asp:Parameter Name="ArrestedPHCityMun" Type="String"></asp:Parameter>
            <asp:Parameter Name="ArrestedPHBrgy" Type="String"></asp:Parameter>
            <asp:Parameter Name="ArrestedAddress" Type="String"></asp:Parameter>
            <asp:Parameter Name="TypeOfBail" Type="String"></asp:Parameter>
            <asp:Parameter Name="ReportingDate" Type="String"></asp:Parameter>
            <asp:Parameter Name="CaseDesc" Type="String"></asp:Parameter>
            <asp:Parameter Name="Remarks" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByUserId" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByDate" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DateCreated" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="OptimisticLockField" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="GCRecord" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="Id" Type="String"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>


    <asp:SqlDataSource runat="server" ID="dsTurnover" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' DeleteCommand='DELETE FROM "CaseTurnOver" WHERE "Id" = :param' InsertCommand='INSERT INTO "CaseTurnOver" ("Id", "ProfileId", "ISRN", "TurnOverRefId", "TurnOverAgency", "TurnOverKeyPersonnel", "TurnOverDate", "TurnOverReceivedBy", "CaseName", "CaseStatus", "ArrestedDate", "ArrestedPHRegion", "ArrestedPHProvince", "ArrestedPHCityMun", "ArrestedPHBrgy", "ArrestedAddress", "TypeOfBail", "ReportingDate", "CaseDesc", "Remarks", "UpByUserId", "UpByDate", "DateCreated", "OptimisticLockField", "GCRecord") VALUES (:param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param)' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT * FROM "CaseTurnOver" WHERE ("ProfileId" = :param)' UpdateCommand='UPDATE "CaseTurnOver" SET "ProfileId" = :param, "ISRN" = :param, "TurnOverRefId" = :param, "TurnOverAgency" = :param, "TurnOverKeyPersonnel" = :param, "TurnOverDate" = :param, "TurnOverReceivedBy" = :param, "CaseName" = :param, "CaseStatus" = :param, "ArrestedDate" = :param, "ArrestedPHRegion" = :param, "ArrestedPHProvince" = :param, "ArrestedPHCityMun" = :param, "ArrestedPHBrgy" = :param, "ArrestedAddress" = :param, "TypeOfBail" = :param, "ReportingDate" = :param, "CaseDesc" = :param, "Remarks" = :param, "UpByUserId" = :param, "UpByDate" = :param, "DateCreated" = :param, "OptimisticLockField" = :param, "GCRecord" = :param WHERE "Id" = :param'>
        <DeleteParameters>
            <asp:Parameter Name="Id" Type="String"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="Id" Type="String"></asp:Parameter>
            <asp:Parameter Name="ProfileId" Type="String"></asp:Parameter>
            <asp:Parameter Name="ISRN" Type="String"></asp:Parameter>
            <asp:Parameter Name="TurnOverRefId" Type="String"></asp:Parameter>
            <asp:Parameter Name="TurnOverAgency" Type="String"></asp:Parameter>
            <asp:Parameter Name="TurnOverKeyPersonnel" Type="String"></asp:Parameter>
            <asp:Parameter Name="TurnOverDate" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="TurnOverReceivedBy" Type="String"></asp:Parameter>
            <asp:Parameter Name="CaseName" Type="String"></asp:Parameter>
            <asp:Parameter Name="CaseStatus" Type="String"></asp:Parameter>
            <asp:Parameter Name="ArrestedDate" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="ArrestedPHRegion" Type="String"></asp:Parameter>
            <asp:Parameter Name="ArrestedPHProvince" Type="String"></asp:Parameter>
            <asp:Parameter Name="ArrestedPHCityMun" Type="String"></asp:Parameter>
            <asp:Parameter Name="ArrestedPHBrgy" Type="String"></asp:Parameter>
            <asp:Parameter Name="ArrestedAddress" Type="String"></asp:Parameter>
            <asp:Parameter Name="TypeOfBail" Type="String"></asp:Parameter>
            <asp:Parameter Name="ReportingDate" Type="String"></asp:Parameter>
            <asp:Parameter Name="CaseDesc" Type="String"></asp:Parameter>
            <asp:Parameter Name="Remarks" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByUserId" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByDate" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DateCreated" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="OptimisticLockField" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="GCRecord" Type="Decimal"></asp:Parameter>
        </InsertParameters>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="ProfileId" Name="ProfileId" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="ProfileId" Type="String"></asp:Parameter>
            <asp:Parameter Name="ISRN" Type="String"></asp:Parameter>
            <asp:Parameter Name="TurnOverRefId" Type="String"></asp:Parameter>
            <asp:Parameter Name="TurnOverAgency" Type="String"></asp:Parameter>
            <asp:Parameter Name="TurnOverKeyPersonnel" Type="String"></asp:Parameter>
            <asp:Parameter Name="TurnOverDate" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="TurnOverReceivedBy" Type="String"></asp:Parameter>
            <asp:Parameter Name="CaseName" Type="String"></asp:Parameter>
            <asp:Parameter Name="CaseStatus" Type="String"></asp:Parameter>
            <asp:Parameter Name="ArrestedDate" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="ArrestedPHRegion" Type="String"></asp:Parameter>
            <asp:Parameter Name="ArrestedPHProvince" Type="String"></asp:Parameter>
            <asp:Parameter Name="ArrestedPHCityMun" Type="String"></asp:Parameter>
            <asp:Parameter Name="ArrestedPHBrgy" Type="String"></asp:Parameter>
            <asp:Parameter Name="ArrestedAddress" Type="String"></asp:Parameter>
            <asp:Parameter Name="TypeOfBail" Type="String"></asp:Parameter>
            <asp:Parameter Name="ReportingDate" Type="String"></asp:Parameter>
            <asp:Parameter Name="CaseDesc" Type="String"></asp:Parameter>
            <asp:Parameter Name="Remarks" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByUserId" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByDate" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DateCreated" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="OptimisticLockField" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="GCRecord" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="Id" Type="String"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>


    <asp:SqlDataSource runat="server" ID="dsDeportation" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' DeleteCommand='DELETE FROM "CaseDeportation" WHERE "Id" = :param' InsertCommand='INSERT INTO "CaseDeportation" ("Id", "ProfileId", "ISRN", "ReferenceId", "Violation", "DeportationType", "DeportationDate", "Remarks", "UpByUserId", "UpByDate", "DateCreated", "OptimisticLockField", "GCRecord") VALUES (:param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param)' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT * FROM "CaseDeportation" WHERE ("ProfileId" = :param)' UpdateCommand='UPDATE "CaseDeportation" SET "ProfileId" = :param, "ISRN" = :param, "ReferenceId" = :param, "Violation" = :param, "DeportationType" = :param, "DeportationDate" = :param, "Remarks" = :param, "UpByUserId" = :param, "UpByDate" = :param, "DateCreated" = :param, "OptimisticLockField" = :param, "GCRecord" = :param WHERE "Id" = :param'>
        <DeleteParameters>
            <asp:Parameter Name="Id" Type="String"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="Id" Type="String"></asp:Parameter>
            <asp:Parameter Name="ProfileId" Type="String"></asp:Parameter>
            <asp:Parameter Name="ISRN" Type="String"></asp:Parameter>
            <asp:Parameter Name="ReferenceId" Type="String"></asp:Parameter>
            <asp:Parameter Name="Violation" Type="String"></asp:Parameter>
            <asp:Parameter Name="DeportationType" Type="String"></asp:Parameter>
            <asp:Parameter Name="DeportationDate" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="Remarks" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByUserId" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByDate" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DateCreated" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="OptimisticLockField" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="GCRecord" Type="Decimal"></asp:Parameter>
        </InsertParameters>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="ProfileId" Name="ProfileId" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="ProfileId" Type="String"></asp:Parameter>
            <asp:Parameter Name="ISRN" Type="String"></asp:Parameter>
            <asp:Parameter Name="ReferenceId" Type="String"></asp:Parameter>
            <asp:Parameter Name="Violation" Type="String"></asp:Parameter>
            <asp:Parameter Name="DeportationType" Type="String"></asp:Parameter>
            <asp:Parameter Name="DeportationDate" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="Remarks" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByUserId" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByDate" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DateCreated" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="OptimisticLockField" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="GCRecord" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="Id" Type="String"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="dsIndigency" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' DeleteCommand='DELETE FROM "CaseIndigency" WHERE "Id" = :param' InsertCommand='INSERT INTO "CaseIndigency" ("Id", "ProfileId", "ISRN", "ReferenceId", "DateFiled", "Remarks", "UpByUserId", "UpByDate", "DateCreated", "OptimisticLockField", "GCRecord") VALUES (:param, :param, :param, :param, :param, :param, :param, :param, :param, :param, :param)' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT * FROM "CaseIndigency" WHERE ("ProfileId" = :param)' UpdateCommand='UPDATE "CaseIndigency" SET "ProfileId" = :param, "ISRN" = :param, "ReferenceId" = :param, "DateFiled" = :param, "Remarks" = :param, "UpByUserId" = :param, "UpByDate" = :param, "DateCreated" = :param, "OptimisticLockField" = :param, "GCRecord" = :param WHERE "Id" = :param'>
        <DeleteParameters>
            <asp:Parameter Name="Id" Type="String"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="Id" Type="String"></asp:Parameter>
            <asp:Parameter Name="ProfileId" Type="String"></asp:Parameter>
            <asp:Parameter Name="ISRN" Type="String"></asp:Parameter>
            <asp:Parameter Name="ReferenceId" Type="String"></asp:Parameter>
            <asp:Parameter Name="DateFiled" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="Remarks" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByUserId" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByDate" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DateCreated" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="OptimisticLockField" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="GCRecord" Type="Decimal"></asp:Parameter>
        </InsertParameters>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="ProfileId" Name="ProfileId" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="ProfileId" Type="String"></asp:Parameter>
            <asp:Parameter Name="ISRN" Type="String"></asp:Parameter>
            <asp:Parameter Name="ReferenceId" Type="String"></asp:Parameter>
            <asp:Parameter Name="DateFiled" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="Remarks" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByUserId" Type="String"></asp:Parameter>
            <asp:Parameter Name="UpByDate" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DateCreated" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="OptimisticLockField" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="GCRecord" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="Id" Type="String"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="dsIntelReporting" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand='SELECT * FROM "INTEL_REPORTING" WHERE ("PROFILE_ID" = :PROFILE_ID) ORDER BY "CREATED" DESC'>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="ProfileId" Name="PROFILE_ID" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="dsLocation" ConnectionString='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT LOCATION_CODE, LOCATION_NAME FROM LOCATION WHERE IS_REMOTE = :IS_REMOTE ORDER BY LOCATION_NAME'>
        <SelectParameters>
            <asp:Parameter Name="IS_REMOTE" DefaultValue="0" />
        </SelectParameters>
    </asp:SqlDataSource>


    <asp:SqlDataSource runat="server" ID="dsSql" ConnectionString='<%$ ConnectionStrings:CONN_INTEL_DIV %>' ProviderName='<%$ ConnectionStrings:CONN_INTEL_DIV.ProviderName %>' SelectCommand=""></asp:SqlDataSource>

</asp:Content>
