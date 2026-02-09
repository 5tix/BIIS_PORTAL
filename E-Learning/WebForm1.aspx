<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="BIIS_PORTAL.E_Learning.WebForm1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <dx:ASPxGridView ID="ctrtrainingdocgrdview" ClientInstanceName="ctrtrainingdocgrdview" runat="server" AutoGenerateColumns="False" Width="100%" DataSourceID="TrainingDatasource" KeyFieldName="TRAINING_ID" SettingsDataSecurity-AllowDelete="true">
        <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" EnableRowHotTrack="true" AllowFocusedRow="true" />
        <Settings ColumnMinWidth="90" />
        <SettingsPopup>
            <HeaderFilter Height="350" Width="250" />
        </SettingsPopup>
        <SettingsDetail ShowDetailRow="true" AllowOnlyOneMasterRowExpanded="true" />
        <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />

        <Styles>
            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
            <SearchPanel CssClass="col l4 s12"></SearchPanel>
            <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
        </Styles>
        <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
        </SettingsPager>
        <Toolbars>
            <dx:GridViewToolbar Visible="true">
                <Items>
                    <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                </Items>
            </dx:GridViewToolbar>
        </Toolbars>
        <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="false" />
        <Columns>
            <dx:GridViewDataTextColumn FieldName="TRAINING_ID" Caption="TRAINING_ID" Visible="false">
                <CellStyle HorizontalAlign="Center"></CellStyle>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="TRAINING_NAME" Caption="TRAINING NAME" VisibleIndex="0">
                <CellStyle HorizontalAlign="Left"></CellStyle>
            </dx:GridViewDataTextColumn>
        </Columns>
        <Templates>
            <DetailRow>
                <dx:ASPxGridView ID="ctrtrainingdocgrdview2" ClientInstanceName="ctrtrainingdocgrdview2" runat="server" AutoGenerateColumns="False" Width="100%" OnBeforePerformDataSelect="ctrtrainingdocgrdview2_BeforePerformDataSelect" DataSourceID="TrainingAttachmentDatasource" KeyFieldName="ID"  SettingsDataSecurity-AllowDelete="true">
        <ClientSideEvents ToolbarItemClick="onComplianceClick"/>

        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" EnableRowHotTrack="true" AllowFocusedRow="true" />
        <SettingsDetail AllowOnlyOneMasterRowExpanded="true" />


        <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />

        <Styles>
            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
            <SearchPanel CssClass="col l4 s12"></SearchPanel>
            <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
        </Styles>
        <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="false" />
        <Columns>
            <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" Visible="false">
                <CellStyle HorizontalAlign="Center"></CellStyle>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="TRAINING_ID" Caption="TRAINING_ID" Visible="false">
                <CellStyle HorizontalAlign="Center"></CellStyle>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="ATTACHMENT_NAME" Caption="ATTACHMENT NAME" VisibleIndex="1">
                <CellStyle HorizontalAlign="Center"></CellStyle>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataDateColumn FieldName="DATE_ENCODED" Caption="DATE UPLOADED" VisibleIndex="2">
                <CellStyle HorizontalAlign="Center"></CellStyle>
                <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy hh:mm tt"></PropertiesDateEdit>
            </dx:GridViewDataDateColumn>
            <dx:GridViewCommandColumn Caption="FILE" VisibleIndex="3">
                <CustomButtons>
                    <dx:GridViewCommandColumnCustomButton ID="downloadTRNDocs" Text=" ">
                        <Image IconID="actions_export_16x16devav"></Image>
                    </dx:GridViewCommandColumnCustomButton>
                </CustomButtons>
            </dx:GridViewCommandColumn>
        </Columns>
    </dx:ASPxGridView>
            </DetailRow>
        </Templates>
    </dx:ASPxGridView>
    

      <asp:SqlDataSource runat="server" ID="TrainingDatasource" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM TRAINING_PARTICIPANTS trp FULL OUTER JOIN TRAININGS tra ON tra.TRAINING_ID = trp.TRAINING_ID WHERE ("USER_ID" = :USER_ID)'>
        <SelectParameters>
            <asp:Parameter   Name="USER_ID" Type="String" DefaultValue="5FCF3A4C8ED1417B87999D8C70975F25"></asp:Parameter>
        </SelectParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="TrainingAttachmentDatasource" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM TRAINING_ATTACHMENTS WHERE ("TRAINING_ID" = :TRAINING_ID) AND (IS_DELETED = 0)'>
        <SelectParameters>
            <asp:Parameter   Name="TRAINING_ID" Type="String" DefaultValue="221MAKND0"></asp:Parameter>
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>


  
