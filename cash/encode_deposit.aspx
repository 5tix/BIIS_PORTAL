<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="encode_deposit.aspx.cs" Inherits="BIIS_PORTAL.cash.encode_deposite" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <div class="row">
        <div class="col s12">
            <dx:ASPxGridView runat="server" Settings-GridLines="Horizontal" ID="grid_depencoded" KeyFieldName="DEP_ID" DataSourceID="SQL_cashdep" Width="100%" ClientInstanceName="grid_depencoded" OnRowInserting="grid_depencoded_RowInserting" OnRowUpdating="grid_depencoded_RowUpdating">
                  <ClientSideEvents CustomButtonClick="function(s,e) { ASPxGridView1_CustomButtonClick(s,e)  }" />
                <Images>
                    <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                </Images>
                <EditFormLayoutProperties>
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                    <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                </EditFormLayoutProperties>
                <SettingsLoadingPanel ImagePosition="Top" />
                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                <Settings ColumnMinWidth="90" />
                <SettingsCommandButton>
                    <CancelButton Text=" Cancel">
                        <Styles>
                            <Style CssClass="fa fa-times orange-text pull-right"></Style>
                        </Styles>
                    </CancelButton>
                    <UpdateButton Text=" Save">
                        <Styles>
                            <Style CssClass="fa fa-save pull-right"></Style>
                        </Styles>
                    </UpdateButton>
                </SettingsCommandButton>
                <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                <SettingsEditing EditFormColumnCount="4"></SettingsEditing>
                <SettingsPager Position="Bottom" AlwaysShowPager="true" PageSize="5" Mode="ShowPager">
                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                </SettingsPager>
                <SettingsSearchPanel CustomEditorID="filelocation_search" />
                <Toolbars>
                    <dx:GridViewToolbar Visible="true">
                        <Items>
                            <dx:GridViewToolbarItem>
                                <Template>
                                    <dx:ASPxButtonEdit ID="filelocation_search" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                </Template>
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem Command="New" BeginGroup="true" DisplayMode="ImageWithText" />
                            <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>
                <Columns>
                    <dx:GridViewDataTextColumn FieldName="USER_FULLNAME" Caption="USER FULLNAME">
                        <EditFormSettings Visible="False" />
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="DEP_ID" Caption="DEPOSITE ID">
                        <EditFormSettings Visible="False" />
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="OFFICE_ID" Visible="false" Caption="OFFICE ID">
                        <EditFormSettings Visible="False" />
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="OFFICE_NAME" Caption="OFFICE NAME">
                        <EditFormSettings VisibleIndex="0" />
                        <PropertiesComboBox DataSourceID="SQL_OFFICE_NAME" ValueField="CLUSTER_NAME" TextField="CLUSTER_NAME" ValueType="System.String" TextFormatString="{0}">
                            <Columns>
                                <dx:ListBoxColumn FieldName="CLUSTER_NAME" Caption="OFFICE NAME" />
                            </Columns>
                        </PropertiesComboBox>
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataDateColumn FieldName="COLLECTION_DATE" Caption="COLLECTION DATE">
                        <PropertiesDateEdit DisplayFormatString="dd MMM yyyy" AllowMouseWheel="false" NullText="DD/MM/YYYY">
                        </PropertiesDateEdit>
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="DEP_AMOUNT" Caption="DEPOSITE AMOUNT">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="DEP_CODE" Caption="DEPOSITE CODE">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="DEP_DATE" Caption="DAPOSITE DATE">
                        <PropertiesDateEdit DisplayFormatString="dd MMM yyyy" AllowMouseWheel="false" NullText="DD/MM/YYYY">
                        </PropertiesDateEdit>
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="USER_ID" Caption="USER ID">
                        <EditFormSettings Visible="False" />
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="DATE_ENCODE" Caption="DATE ENCODE">
                        <EditFormSettings Visible="False" />
                        <PropertiesDateEdit DisplayFormatString="dd MMM yyyy" AllowMouseWheel="false" NullText="DD/MM/YYYY">
                        </PropertiesDateEdit>
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="REMARKS">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataBinaryImageColumn FieldName="SCAN_DEP" Caption="ATTACHMENT" Visible="true">
                        <EditFormSettings  />
                        <PropertiesBinaryImage ImageHeight="80" ImageWidth="200" >
                            <EditingSettings Enabled="true">
                                 <ButtonPanelSettings Visibility="OnMouseOver" />
                                <UploadSettings UploadMode="Standard" TempFileExpirationTime="120">
                                                <UploadValidationSettings MaxFileSize="4194304" MaxFileCount="1"></UploadValidationSettings>
                                            </UploadSettings>
                            </EditingSettings>
                        </PropertiesBinaryImage>
                    </dx:GridViewDataBinaryImageColumn>
                </Columns>
                <Styles>
                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                    <Footer Font-Bold="true" Font-Names="Tahoma" Font-Size="Large"></Footer>
                </Styles>
            </dx:ASPxGridView>
        </div>
    </div>

    <asp:SqlDataSource runat="server" ID="SQL_cashdep" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT  * FROM CASH_DEPOSITE WHERE USER_ID = :USER_ID' InsertCommand="INSERT INTO CASH_DEPOSITE (USER_FULLNAME, OFFICE_ID, OFFICE_NAME,COLLECTION_DATE, DEP_AMOUNT, DEP_CODE, DEP_DATE, USER_ID, DATE_ENCODE, REMARKS, SCAN_DEP) VALUES (:USER_FULLNAME, :OFFICE_ID, :OFFICE_NAME, :COLLECTION_DATE, :DEP_AMOUNT, :DEP_CODE, :DEP_DATE, :USER_ID, :DATE_ENCODE, :REMARKS, :SCAN_DEP )" UpdateCommand="UPDATE CASH_DEPOSITE SET DEP_AMOUNT = :DEP_AMOUNT, DEP_CODE = :DEP_CODE, REMARKS = :REMARKS, COLLECTION_DATE = :COLLECTION_DATE , SCAN_DEP = :SCAN_DEP , DEP_DATE = :DEP_DATE, DATE_ENCODE = :DATE_ENCODE, OFFICE_NAME = :OFFICE_NAME WHERE DEP_ID = :DEP_ID">
        <SelectParameters>
            <asp:SessionParameter SessionField="USER_ID" Name="USER_ID" DefaultValue="123" />
        </SelectParameters>
        <InsertParameters>
            <asp:Parameter Name="USER_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="OFFICE_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="OFFICE_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="COLLECTION_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DEP_AMOUNT" Type="String"></asp:Parameter>
            <asp:Parameter Name="DEP_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="DEP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_ENCODE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="REMARKS" Type="String"></asp:Parameter>
            <asp:Parameter Name="SCAN_DEP" DbType="Binary"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="DEP_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="DEP_AMOUNT" Type="String"></asp:Parameter>
            <asp:Parameter Name="DEP_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="REMARKS" Type="String"></asp:Parameter>
            <asp:Parameter Name="COLLECTION_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="SCAN_DEP" DbType="Binary"></asp:Parameter>
            <asp:Parameter Name="DEP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATE_ENCODE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="OFFICE_NAME" Type="String"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="SQL_OFFICE_NAME" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT CLUSTER_NAME FROM DIVISION_CLUSTER WHERE ID = (SELECT PRESENT_DIV_CLUSTER FROM EMP_INFO WHERE USER_ID = :USER_ID)'>
        <SelectParameters>
            <asp:SessionParameter SessionField="USER_ID" Name="USER_ID" DefaultValue="123" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
