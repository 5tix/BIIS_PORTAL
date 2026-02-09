<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="records.aspx.cs" Inherits="BIIS_PORTAL.arp.records" %>

<%@ Register Assembly="DevExpress.Xpo.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Xpo" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
            <dx:ASPxGridView ID="ASPxGridView1" Width="100%" ClientInstanceName="gridview1" runat="server" DataSourceID="SqlDataSource1" AutoGenerateColumns="False" KeyFieldName="PersonId">
                <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager">
                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                </SettingsPager>
                <SettingsSearchPanel Visible="false" CustomEditorID="btnSearch" />
                <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
                <SettingsBehavior AllowFocusedRow="true" />
                <ClientSideEvents CustomButtonClick="function(s,e){ gridview1_CustomButtonClick(s,e); }" />
                <Toolbars>
                    <dx:GridViewToolbar Name="toolbar1"  >
                        <Items>
                            <dx:GridViewToolbarItem>
                                <Template>
                                    <dx:ASPxButtonEdit runat="server" ID="btnSearch" NullText="Search Here"></dx:ASPxButtonEdit>
                                </Template>
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem Command="Custom" BeginGroup="true" Text="Print Certificate"></dx:GridViewToolbarItem>
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>
                <Columns>
                    <dx:GridViewCommandColumn SelectAllCheckboxMode="Page" ShowSelectCheckbox="true"></dx:GridViewCommandColumn>
                    <dx:GridViewDataTextColumn FieldName="PersonId" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="Assn"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="FamilyName"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="FirstName"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="DateOfBirth"></dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="Sex" ReadOnly="True"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="Nationality"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="PassportNumber"></dx:GridViewDataTextColumn>
                    <dx:GridViewCommandColumn Caption=" ">
                        <CustomButtons>
                            <dx:GridViewCommandColumnCustomButton ID="btnDetails" Text="Details">
                            </dx:GridViewCommandColumnCustomButton>
                        </CustomButtons>
                    </dx:GridViewCommandColumn>
                </Columns>
            </dx:ASPxGridView>
        </div>
        <dx:ASPxCallbackPanel ID="cbpanelDetails" CssClass="col s12" ClientVisible="false" SettingsLoadingPanel-ShowImage="true" ClientInstanceName="cbpanelDetails" OnCallback="cbpanelDetails_Callback" runat="server">
            <PanelCollection>
                <dx:PanelContent>
                    <br />
                    <div class="col s12">
                        <dx:ASPxButton runat="server" AutoPostBack="false" Text="Back">
                            <ClientSideEvents Click="function(s,e){ gridview1.SetVisible(true); cbpanelDetails.SetVisible(false); cbpanelDetails.PerformCallback(); }" />
                        </dx:ASPxButton>
                    </div>
                    <dx:ASPxFormLayout ID="ASPxFormLayout1" Width="100%" runat="server" OnDataBound="ASPxFormLayout1_DataBound" DataSourceID="SqlDataSource2">
                        <SettingsItemCaptions Location="Top" />
                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                        <Items>
                            <dx:LayoutItem Visible="false" FieldName="PersonId">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer runat="server">
                                        <dx:ASPxLabel runat="server" ID="txt"></dx:ASPxLabel>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutGroup Caption="Application" ColCount="2">
                                <Items>
                                    <dx:LayoutItem FieldName="Assn">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" ClientInstanceName="lblSSRN" Width="100%" ID="lblSSRN"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem FieldName="VisaType">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="100%" ID="hf"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem FieldName="DateOfArrival">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" ID="ljkl"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem FieldName="AdmissionStatus">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="100%" ID="hfg35"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem FieldName="RegistrationNumber">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="100%" ID="hfg543"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem FieldName="TypeOfBusinessInThePhilippines">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="100%" ID="ASPxFgdfkjhormLayout1_E7"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem FieldName="Status">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Number="0" ID="ASPxFormLayout1_E8"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem FieldName="LocationCode">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="100%" ID="sfds54"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem FieldName="IsRegistered">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Number="0" ID="cxz"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem FieldName="BiOffice">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="100%" ID="cxzzcb"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem FieldName="DateCreated">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" ID="aadf"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                </Items>
                            </dx:LayoutGroup>
                            <dx:LayoutGroup Caption="Personal Info" ColCount="2">
                                <Items>
                                    <dx:LayoutItem Width="100%" Caption="Biometrics">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxBinaryImage runat="server" ShowLoadingImage="true" ID="biFace" Border-BorderWidth="1" Border-BorderStyle="Solid" Width="140px" Height="180">
                                                </dx:ASPxBinaryImage>
                                                <dx:ASPxBinaryImage runat="server" ID="biThumbLeft" Border-BorderWidth="1" Border-BorderStyle="Solid" Width="140px" Height="180">
                                                </dx:ASPxBinaryImage>
                                                <dx:ASPxBinaryImage runat="server" ID="biThumbRight" Border-BorderWidth="1" Border-BorderStyle="Solid" Width="140px" Height="180">
                                                </dx:ASPxBinaryImage>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem FieldName="FirstName">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="100%" ID="hfg"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem FieldName="FamilyName">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="100%" ID="cvxx"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem FieldName="MiddleName">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="100%" ID="kjhkh"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem FieldName="NickName">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="100%" ID="oui"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem FieldName="DateOfBirth">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" ID="qtyr"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem FieldName="Gender">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Number="0" ID="mbn"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem FieldName="MaritalStatus">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Number="0" ID="ASPxFormLayout1_E19"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem FieldName="Nationality">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="100%" ID="mbnmbn"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem FieldName="PassportNumber">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="100%" ID="bvjhgjg"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                </Items>
                            </dx:LayoutGroup>
                        </Items>
                    </dx:ASPxFormLayout>
                </dx:PanelContent>
            </PanelCollection>
        </dx:ASPxCallbackPanel>
    </div>
    <script>
        function gridview1_CustomButtonClick(s, e) {
            var i = e.visibleIndex;
            var btnId = e.buttonID;
            if (btnId == 'btnDetails') {
                s.GetRowValues(i, 'PersonId', OnGetRowValues);
            }
        }
        function OnGetRowValues(values) {

            cbpanelDetails.PerformCallback(values);
            gridview1.SetVisible(false);
            cbpanelDetails.SetVisible(true);
        }
    </script>
    <asp:SqlDataSource ID="SqlDataSource2" runat="server" SelectCommand="SELECT [Application].[PersonId], [Application].[Assn], [Application].[VisaType], [Application].[DateOfArrival], [Application].[AdmissionStatus], [Application].[RegistrationNumber], [Application].[TypeOfBusinessInThePhilippines], [Application].[Status], [Application].[LocationCode], [Application].[IsRegistered], [Application].[BiOffice], [Application].[DateCreated], [Name].[FirstName], [Name].[FamilyName], [Name].[MiddleName], [Name].[NickName], [Personal].[DateOfBirth], [Personal].[Gender], [Personal].[MaritalStatus], [Personal].[Nationality], [Personal].[PassportNumber] FROM [Application] INNER JOIN [Personal] ON [Application].[PersonId] = [Personal].[PersonId] INNER JOIN [Name] ON [Application].[PersonId] = [Name].[Id] WHERE [Application].[PersonId] = @ID" ConnectionString='<%$ ConnectionStrings:ARPConnectionString %>'>
        <SelectParameters>
            <asp:Parameter Name="ID" />
        </SelectParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString='<%$ ConnectionStrings:ARPConnectionString %>' SelectCommand="SELECT Application.PersonId, Application.Assn, Name.FamilyName, Name.FirstName, Personal.DateOfBirth, (case when Personal.Gender =  77 then 'MALE' else 'FEMALE' END) as Sex, Personal.Nationality, Personal.PassportNumber
FROM Application INNER JOIN Personal ON Application.PersonId = Personal.PersonId INNER JOIN Name ON Application.PersonId = Name.Id"></asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSourceIMG" DataSourceMode="DataReader" runat="server" ConnectionString='<%$ ConnectionStrings:ARPConnectionString %>' ProviderName='<%$ ConnectionStrings:ARPConnectionString.ProviderName %>' SelectCommand="sp_GetImageFromFile" SelectCommandType="StoredProcedure">
        <SelectParameters>
            <asp:Parameter Name="SSRN_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="IMAGE_TYPE" Type="Int32"></asp:Parameter>
        </SelectParameters>
    </asp:SqlDataSource>
    <%--<add name="ARPConnectionString" connectionString="Data Source=ELSHADDAI-PC;Initial Catalog=ARP;User ID=kiki;Password=1"
      providerName="System.Data.SqlClient" />--%>
</asp:Content>
