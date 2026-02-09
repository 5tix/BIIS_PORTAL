<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="vaccination-records.aspx.cs" Inherits="BIIS_PORTAL.medical.vaccine_records" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function OnRbDBClick(s, e) {
            s.StartEditRow(e.visibleIndex);
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <br />
    <div class="container1" style="padding:10px;">
        <div class="row">
            <div class="col s12 m6 l2">

                <asp:SqlDataSource ID="SqlDataSourceUser" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' 
                    SelectCommand="SELECT a.USER_ID, a.FULLNAME FROM EMP_INFO a ORDER BY FULLNAME"></asp:SqlDataSource>

                <dx:ASPxComboBox Width="100%" runat="server" ID="cmbEmp" DataSourceID="SqlDataSourceUser" TextField="FULLNAME" ValueField="USER_ID" AutoPostBack="true" OnValueChanged="cmbEmp_ValueChanged" OnSelectedIndexChanged="cmbEmp_SelectedIndexChanged"></dx:ASPxComboBox>

            </div>
        </div>
        <div class="row">
            <div class="col s12 m12 l6">
                <h5 style="color: black; text-align: left">Health Declaration</h5>

                <asp:SqlDataSource runat="server" ID="sqldtHealthDec" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' 
                    SelectCommand="SELECT DISTINCT BY_DATE AS DECLARATION_DATE FROM HEALTH_DECLARATION WHERE USER_ID = :USER_ID ORDER BY DECLARATION_DATE DESC">
                    <SelectParameters>
                        <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
                    </SelectParameters>
                </asp:SqlDataSource>

                <asp:SqlDataSource runat="server" ID="sqldtHealthDeclarationDetails" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' 
                    SelectCommand="SELECT * FROM HEALTH_DECLARATION WHERE USER_ID = :USER_ID AND TRUNC(BY_DATE, 'DDD') = TRUNC(TO_DATE(:BY_DATE, 'MMDDYYYY'),'DDD') ">
                    <SelectParameters>
                        <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
                        <asp:Parameter Name="BY_DATE" Type="String"></asp:Parameter>
                    </SelectParameters>
                </asp:SqlDataSource>

                <dx:ASPxGridView ID="gridHealthDeclaration" runat="server" ClientInstanceName="gridHealthDeclaration" AutoGenerateColumns="False" DataSourceID="sqldtHealthDec" KeyFieldName="DECLARATION_DATE">
                    <%--<ClientSideEvents CustomButtonClick="onViewCLick" />--%>
                    <SettingsDetail ShowDetailRow="True"></SettingsDetail>
                    <Images>
                        <LoadingPanel Height="120px" Width="50%" Url="../assets/images/rolling.svg"></LoadingPanel>
                    </Images>
                    <SettingsLoadingPanel ImagePosition="Top" />
                    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                    <%--<ClientSideEvents CustomButtonClick="DownloadOnClick" />--%>
                    <SettingsBehavior AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AutoExpandAllGroups="true" />
                    
                    <%--<SettingsEditing EditFormColumnCount="2" Mode="Batch"></SettingsEditing>--%>
                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                    </SettingsPager>
                    <SettingsPopup>
                        <HeaderFilter Height="350" Width="250" />
                    </SettingsPopup>
                    <SettingsSearchPanel CustomEditorID="txtSearch" Delay="99999" />
                    <Styles>
                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                        <SearchPanel CssClass="col l4 s12"></SearchPanel>
                        <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                    </Styles>
                    <%--<Toolbars>
                        <dx:GridViewToolbar Visible="false">
                            <Items>
                                <dx:GridViewToolbarItem>
                                    <Template>
                                        <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                    </Template>
                                </dx:GridViewToolbarItem>
                            </Items>
                        </dx:GridViewToolbar>
                    </Toolbars>--%>
                    <Columns>
                        <dx:GridViewDataDateColumn FieldName="DECLARATION_DATE" Caption="HEALTH DECLARATION DATE" PropertiesDateEdit-DisplayFormatString="MMMM dd, yyyy" VisibleIndex="1" Visible="true"></dx:GridViewDataDateColumn>
                    </Columns>
                    <Templates>
                        <DetailRow>
                            <div style="padding: 3px 3px 2px 3px">

                                <dx:ASPxGridView ID="gridHealthDeclarationDetails" runat="server" AutoGenerateColumns="False" DataSourceID="sqldtHealthDeclarationDetails" OnBeforePerformDataSelect="gridHealthDeclarationDetails_BeforePerformDataSelect">
                                    <SettingsPager Position="Bottom" AlwaysShowPager="false" Mode="ShowAllRecords" PageSize="10">
                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                    </SettingsPager>
                                    <Columns>
                                        <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" VisibleIndex="0" Visible="false"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="QUESTION" Caption="QUESTIONS" VisibleIndex="1" Visible="true" CellStyle-Wrap="True"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="QUESTIONANSWER" Caption="ANSWERS" VisibleIndex="2" Visible="true"></dx:GridViewDataTextColumn>
                                    </Columns>

                                </dx:ASPxGridView>

                            </div>
                        </DetailRow>
                    </Templates>
                </dx:ASPxGridView>

            </div>
            <div class="col s12 m12 l6">
                <h5 style="color: black; text-align: left">Vaccination Record</h5>

                <dx:ASPxGridView ID="gridVaccRec" ClientInstanceName="gridVaccRec" runat="server" AutoGenerateColumns="False" DataSourceID="sqldtVaccRec" KeyFieldName="ID" OnRowInserting="gridVaccRec_RowInserting" OnRowUpdating="gridVaccRec_RowUpdating">
                    <Images>
                        <LoadingPanel Height="120px" Width="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                    </Images>
                    <EditFormLayoutProperties>
                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                        <SettingsItemCaptions VerticalAlign="Middle" />
                    </EditFormLayoutProperties>
                    <ClientSideEvents RowDblClick="OnRbDBClick" />
                    <SettingsLoadingPanel ImagePosition="Top" />
                    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                    <SettingsBehavior AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AutoExpandAllGroups="true" />
                    <SettingsCommandButton>
                        <CancelButton Text=" Cancel">
                            <Styles>
                                <Style CssClass="fa fa-times orange-text pull-right"></Style>
                            </Styles>
                        </CancelButton>
                        <DeleteButton Text="&#xf00d;">
                            <Styles>
                                <Style CssClass="red-text" Font-Size="Large"></Style>
                            </Styles>
                        </DeleteButton>
                        <EditButton Text="&#xf040;">
                            <Styles>
                                <Style Font-Size="Large"></Style>
                            </Styles>
                        </EditButton>
                        <NewButton Text=" ">
                            <Styles>
                                <Style CssClass="fa fa-2x fa-plus-square"></Style>
                            </Styles>
                        </NewButton>
                        <UpdateButton Text=" Save">
                            <Styles>
                                <Style CssClass="fa fa-save pull-right"></Style>
                            </Styles>
                        </UpdateButton>
                    </SettingsCommandButton>
                    <SettingsEditing EditFormColumnCount="2"></SettingsEditing>
                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="15">
                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                    </SettingsPager>
                    <SettingsPopup>
                        <HeaderFilter Height="350" Width="250" />
                    </SettingsPopup>
                    <SettingsSearchPanel CustomEditorID="txtSearch" Delay="99999" />
                    <Styles>
                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                        <SearchPanel CssClass="col l4 s12"></SearchPanel>
                        <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                    </Styles>
                    <Toolbars>
                        <dx:GridViewToolbar Visible="true">
                            <Items>
                                <%--<dx:GridViewToolbarItem>
                                    <Template>
                                        <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                    </Template>
                                </dx:GridViewToolbarItem>--%>
                                <dx:GridViewToolbarItem Command="New" Text="Add Vaccination Record" BeginGroup="true" DisplayMode="ImageWithText" />
                            </Items>
                        </dx:GridViewToolbar>
                    </Toolbars>
                    <Columns>
                            <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                            
                            <dx:GridViewDataDateColumn FieldName="GIVEN_DATE" Caption="VACCINATION DATE" PropertiesDateEdit-DisplayFormatString="MMMM dd, yyyy" VisibleIndex="1">
                                <PropertiesDateEdit>
                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" RequiredField-IsRequired="true" RegularExpression-ErrorText="Required"></ValidationSettings>
                                </PropertiesDateEdit>
                            </dx:GridViewDataDateColumn>

                            <dx:GridViewDataTextColumn FieldName="GIVEN_BY" VisibleIndex="2" Caption="GIVEN BY">
                                <PropertiesTextEdit>
                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" RequiredField-IsRequired="true" RegularExpression-ErrorText="Required"></ValidationSettings>
                                </PropertiesTextEdit>
                            </dx:GridViewDataTextColumn>

                            <dx:GridViewDataTextColumn FieldName="LOT_NO" VisibleIndex="3" Caption="LOT NO">
                                <PropertiesTextEdit>
                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" RequiredField-IsRequired="true" RegularExpression-ErrorText="Required"></ValidationSettings>
                                </PropertiesTextEdit>
                            </dx:GridViewDataTextColumn>

                            <dx:GridViewDataDateColumn FieldName="EXPIRY_DATE" Caption="EXPIRY DATE" PropertiesDateEdit-DisplayFormatString="MMMM dd, yyyy" VisibleIndex="4">
                                <PropertiesDateEdit>
                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" RequiredField-IsRequired="true" RegularExpression-ErrorText="Required"></ValidationSettings>
                                </PropertiesDateEdit>
                            </dx:GridViewDataDateColumn>

                            <dx:GridViewDataComboBoxColumn FieldName="BRAND" Caption="BRAND" VisibleIndex="5">
                                <PropertiesComboBox AllowNull="false">
                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                        <RequiredField IsRequired="True" />
                                    </ValidationSettings>
                                    <Items>
                                        <dx:ListEditItem Text="SINOVAC" Value="SINOVAC" />
                                        <dx:ListEditItem Text="ASTRAZENICA" Value="ASTRAZENICA" />
                                    </Items>
                                </PropertiesComboBox>
                            </dx:GridViewDataComboBoxColumn>

                            <dx:GridViewDataComboBoxColumn FieldName="DOSE_COUNT" Caption="DOSE COUNT" VisibleIndex="6">
                                <PropertiesComboBox AllowNull="false">
                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                        <RequiredField IsRequired="True" />
                                    </ValidationSettings>
                                    <Items>
                                        <dx:ListEditItem Text="1st Dose" Value="1st Dose" />
                                        <dx:ListEditItem Text="2nd Dose" Value="2nd Dose" />
                                    </Items>
                                </PropertiesComboBox>
                            </dx:GridViewDataComboBoxColumn>

                        </Columns>
                    
                </dx:ASPxGridView>

                <asp:SqlDataSource runat="server" ID="sqldtVaccRec" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' 
                    SelectCommand='SELECT * FROM VACCINATION_RECORDS WHERE USER_ID = :USER_ID ORDER BY CREATED_BY_DATE DESC' 
                    InsertCommand='INSERT INTO VACCINATION_RECORDS (ID, USER_ID, GIVEN_DATE, GIVEN_BY, LOT_NO, EXPIRY_DATE, BRAND, DOSE_COUNT, CREATED_BY_ID, CREATED_BY_DATE) VALUES (:ID, :USER_ID, :GIVEN_DATE, :GIVEN_BY, :LOT_NO, :EXPIRY_DATE, :BRAND, :DOSE_COUNT, :CREATED_BY_ID, :CREATED_BY_DATE)' 
                    UpdateCommand='UPDATE VACCINATION_RECORDS SET GIVEN_DATE = :GIVEN_DATE, GIVEN_BY = :GIVEN_BY, LOT_NO = :LOT_NO, EXPIRY_DATE = :EXPIRY_DATE, BRAND = :BRAND, DOSE_COUNT = :DOSE_COUNT, UP_BY_ID = :UP_BY_ID, UP_BY_DATE = :UP_BY_DATE  WHERE "ID" = :ID'>
                    <SelectParameters>
                        <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
                    </SelectParameters>
                    <InsertParameters>
                        <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                        <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
                        <asp:Parameter Name="GIVEN_DATE" Type="DateTime"></asp:Parameter>
                        <asp:Parameter Name="GIVEN_BY" Type="String"></asp:Parameter>
                        <asp:Parameter Name="LOT_NO" Type="String"></asp:Parameter>
                        <asp:Parameter Name="EXPIRY_DATE" Type="DateTime"></asp:Parameter>
                        <asp:Parameter Name="BRAND" Type="String"></asp:Parameter>
                        <asp:Parameter Name="DOSE_COUNT" Type="String"></asp:Parameter>
                        <asp:Parameter Name="CREATED_BY_ID" Type="String"></asp:Parameter>
                        <asp:Parameter Name="CREATED_BY_DATE" Type="DateTime"></asp:Parameter>
                    </InsertParameters>
                    <UpdateParameters>
                        <asp:Parameter Name="GIVEN_DATE" Type="DateTime"></asp:Parameter>
                        <asp:Parameter Name="GIVEN_BY" Type="String"></asp:Parameter>
                        <asp:Parameter Name="LOT_NO" Type="String"></asp:Parameter>
                        <asp:Parameter Name="EXPIRY_DATE" Type="DateTime"></asp:Parameter>
                        <asp:Parameter Name="BRAND" Type="String"></asp:Parameter>
                        <asp:Parameter Name="DOSE_COUNT" Type="String"></asp:Parameter>
                        <asp:Parameter Name="UP_BY_ID" Type="String"></asp:Parameter>
                        <asp:Parameter Name="UP_BY_DATE" Type="DateTime"></asp:Parameter>
                        <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                    </UpdateParameters>
                </asp:SqlDataSource>

            </div>
        </div>
    </div>

</asp:Content>
