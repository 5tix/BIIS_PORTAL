<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="cmarTypeMaintenance.aspx.cs" Inherits="BIIS_PORTAL.cmar.cmarTypeMaintenance" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">

        function ToolbarClick(s, e) {
           
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server" >
        <center>
            <h1>CMAR Task Types Maintenance</h1>
            <dx:ASPxGridView runat="server" ID="Grid" ClientInstanceName="Grid" Width="70%" KeyFieldName="ID" DataSourceID="TypeMaintenance">
                <ClientSideEvents ToolbarItemClick="ToolbarClick"/>
                <Toolbars>
                    <dx:GridViewToolbar Name="toolbar">
                        <SettingsAdaptivity Enabled="true" EnableCollapseRootItemsToIcons="true" />
                        <Items>
                        <dx:GridViewToolbarItem Command="New" />
                        <dx:GridViewToolbarItem Command="Edit" />
                        <dx:GridViewToolbarItem Command="Delete" />
                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" AdaptivePriority="2" />
                            <dx:GridViewToolbarItem Alignment="Right" Name="toolbarItemSearch">
                                <Template>
                                    <dx:ASPxButtonEdit ID="tbToolbarSearch" runat="server" NullText="Search..." Height="100%">
                                        <Buttons>
                                            <dx:SpinButtonExtended />
                                        </Buttons>
                                    </dx:ASPxButtonEdit>
                                </Template>
                            </dx:GridViewToolbarItem>
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>
                <SettingsCommandButton>
                    <UpdateButton Text="Save" />
                </SettingsCommandButton>
                <Columns>
                    <dx:GridViewDataTextColumn FieldName="TASK_TYPES" Caption="TASK TYPES" HeaderStyle-HorizontalAlign="Center" Width="500px">
                        <PropertiesTextEdit ValidationSettings-RequiredField-IsRequired="true" />
                    </dx:GridViewDataTextColumn>

                    <dx:GridViewDataComboBoxColumn FieldName="STATUS" Caption="STATUS" PropertiesComboBox-NullText="ACTIVE">
                    <PropertiesComboBox Width="100px" ValidationSettings-RequiredField-IsRequired="true">
                        <Items>
                            <dx:ListEditItem Value="ACTIVE" />
                            <dx:ListEditItem Value="ARCHIVED" />
                        </Items>
                    </PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>
                </Columns>
                <EditFormLayoutProperties ColCount="2">
                    <Items>
                        <dx:GridViewColumnLayoutItem ColumnName="TASK TYPES" />
                        <dx:GridViewColumnLayoutItem ColumnName="STATUS" />
                        <dx:EditModeCommandLayoutItem />
                    </Items>
                </EditFormLayoutProperties>
                <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
                <SettingsBehavior AllowFocusedRow="true" />
                <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="DataAware" />
                <ClientSideEvents FocusedRowChanged="function(s, e) { OnGridFocusedRowChanged(); }" />
            </dx:ASPxGridView>
        </center>

    <asp:SqlDataSource runat="server" ID="TypeMaintenance" ConnectionString='<%$ ConnectionStrings:CMAR_SRC %>' ProviderName='<%$ ConnectionStrings:CMAR_SRC.ProviderName %>'
        SelectCommand='SELECT ID, TASK_TYPES, STATUS FROM BI_CMAR_TYPES'
        InsertCommand='INSERT INTO "BI_CMAR_TYPES" 
        ("TASK_TYPES", "STATUS") 
        VALUES (:TASK_TYPES, :STATUS)'
        DeleteCommand="UPDATE BI_CMAR_TYPES SET STATUS = 'ARCHIVED' WHERE ID = :ID"
        UpdateCommand='UPDATE BI_CMAR_TYPES SET TASK_TYPES = :TASK_TYPES, STATUS = :STATUS WHERE ID = :ID ' >


        <DeleteParameters>

            <asp:Parameter Name="ID" Type="String"></asp:Parameter>

        </DeleteParameters>

        <InsertParameters>

            <asp:Parameter Name="TASK_TYPES" Type="String"></asp:Parameter>

            <asp:Parameter Name="STATUS" Type="String" DefaultValue="ACTIVE"></asp:Parameter>

        </InsertParameters>

        <UpdateParameters>

            <asp:Parameter Name="ID" Type="String"></asp:Parameter>

            <asp:Parameter Name="TASK_TYPES" Type="String"></asp:Parameter>

            <asp:Parameter Name="STATUS" Type="String"></asp:Parameter>

        </UpdateParameters>
    </asp:SqlDataSource>

</asp:Content>
