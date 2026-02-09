<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="manage-examinees.ascx.cs" Inherits="BIIS_PORTAL.exam.UserControl.manage_examinees" %>
<%@ Register Assembly="DevExpress.Xpo.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Xpo" TagPrefix="dx" %>


<div class="row">


    <div class="col m6 s12">
        <h3>Employees</h3>
        <dx:ASPxGridView ID="ASPxGridViewEmployees" DataSourceID="SqlDataSource1" ViewStateMode="Disabled" runat="server" Width="100%" ClientInstanceName="ASPxGridViewEmployees" KeyFieldName="USER_ID" AutoGenerateColumns="False">
            <ClientSideEvents CallbackError="function(s,e) { alert(e.message); e.handled = true; }" />
            <ClientSideEvents ToolbarItemClick="function(s,e) { ASPxGridViewExaminees.PerformCallback(); }" />
         
            <Images>
                <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
            </Images>
            <SettingsLoadingPanel ImagePosition="Top" />
            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" />
            <Settings ColumnMinWidth="90" />
            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
            </SettingsPager>
            <SettingsSearchPanel CustomEditorID="txtSearchASPxGridViewEmployees" />
            <Styles>
                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
            </Styles>
            <Columns>
                <dx:GridViewCommandColumn ShowSelectCheckbox="true" SelectAllCheckboxMode="Page"></dx:GridViewCommandColumn>
                <dx:GridViewDataTextColumn FieldName="USER_ID" Visible="false" Caption="Id"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="Name"></dx:GridViewDataTextColumn>
                <dx:GridViewDataComboBoxColumn FieldName="PLANTILLA" Caption="Plantilla">
                    <PropertiesComboBox DataSourceID="SqlDataSource2" ValueField="ID" TextField="PLANTILLA"></PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>
            </Columns>
            <Toolbars>
                <dx:GridViewToolbar>
                    <Items>
                        <dx:GridViewToolbarItem>
                            <Template>
                                <dx:ASPxButtonEdit ID="txtSearchASPxGridViewEmployees" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                            </Template>
                        </dx:GridViewToolbarItem>
                        <dx:GridViewToolbarItem Command="Custom" Text="Add Selected" BeginGroup="true" DisplayMode="ImageWithText" />
                    </Items>
                </dx:GridViewToolbar>
            </Toolbars>
        </dx:ASPxGridView>
    </div>

    <div class="col m6 s12">
        <h3>Examinees</h3>
        <dx:ASPxGridView ID="ASPxGridViewExaminees" DataSourceID="XpoDataSource1" runat="server" Width="100%" ClientInstanceName="ASPxGridViewExaminees" AutoGenerateColumns="False" SettingsBehavior-AllowSelectByRowClick="true" KeyFieldName="ID" OnRowDeleting="ASPxGridViewExaminees_RowDeleting" OnCustomCallback="ASPxGridViewExaminees_CustomCallback">
            <ClientSideEvents CallbackError="function(s,e) { alert(e.message); e.handled = true; }" />
         
            <Images>
                <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
            </Images>
            <SettingsLoadingPanel ImagePosition="Top" />
            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
            <Settings ColumnMinWidth="90" />
            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
            </SettingsPager>
            <SettingsSearchPanel CustomEditorID="txtSearchASPxGridViewExaminees" />

            <Columns>
                <dx:GridViewDataTextColumn FieldName="ID" Visible="false" ReadOnly="True" VisibleIndex="0"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="EXAM_ID!Key" Visible="false" VisibleIndex="1"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="EMP_ID" Visible="false" VisibleIndex="2"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="FULLNAME" VisibleIndex="3"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false" VisibleIndex="4"></dx:GridViewDataTextColumn>
                <dx:GridViewDataDateColumn FieldName="UP_BY_DATE" Visible="false" VisibleIndex="5"></dx:GridViewDataDateColumn>
                <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false" VisibleIndex="6"></dx:GridViewDataDateColumn>
            </Columns>

            <Toolbars>
                <dx:GridViewToolbar>
                    <Items>
                        <dx:GridViewToolbarItem>
                            <Template>
                                <dx:ASPxButtonEdit ID="txtSearchASPxGridViewExaminees" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                            </Template>
                        </dx:GridViewToolbarItem>
                        <dx:GridViewToolbarItem Command="Delete" Text="Remove" BeginGroup="true" DisplayMode="ImageWithText" />
                    </Items>
                </dx:GridViewToolbar>
            </Toolbars>

            <Styles>
                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
            </Styles>
            <Columns>
            </Columns>
        </dx:ASPxGridView>
    </div>








</div>


<dx:XpoDataSource ID="XpoDataSource1" DefaultSorting="FULLNAME" TypeName="BI_EXAM.Models.EXAM_EXAMINEE" runat="server" Criteria="EXAM_ID = ?param1">
</dx:XpoDataSource>



<asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT USER_ID, FULLNAME, PLANTILLA FROM EMP_INFO ORDER BY FULLNAME"></asp:SqlDataSource>

<asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT ID, PLANTILLA FROM LK_PLANTILLA ORDER BY PLANTILLA"></asp:SqlDataSource>
