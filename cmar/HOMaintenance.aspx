<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="HOMaintenance.aspx.cs" Inherits="BIIS_PORTAL.cmar.HOMaintenance" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">

        function ToolbarClick(s, e) {

        }

        function GridOnEndCallback(s, e) {
            if (s.cpMessage) {
                alert(s.cpMessage);
                s.cpMessage = null;
                Grid.Refresh();
                return;
            }
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <center>
        <h1>Office Head Maintenance</h1>
        <dx:ASPxGridView runat="server" ID="Grid" ClientInstanceName="Grid" Width="70%" KeyFieldName="ID" DataSourceID="HO_Maintenance" OnRowUpdating="Grid_RowUpdating" OnRowInserting="Grid_RowInserting" 
            OnCellEditorInitialize="Grid_CellEditorInitialize">
            <ClientSideEvents ToolbarItemClick="ToolbarClick" EndCallback="GridOnEndCallback" />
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

                <dx:GridViewDataTextColumn FieldName="USER_ID" Visible="false" HeaderStyle-HorizontalAlign="Center">
                </dx:GridViewDataTextColumn>

                <dx:GridViewDataComboBoxColumn FieldName="OFFICE_ID" Visible="false" HeaderStyle-HorizontalAlign="Center">
                </dx:GridViewDataComboBoxColumn>

                <dx:GridViewDataTextColumn FieldName="TITLE" Caption="TITLE" HeaderStyle-HorizontalAlign="Center">
                </dx:GridViewDataTextColumn>

                <dx:GridViewDataComboBoxColumn FieldName="FULLNAME" Caption="FULL NAME" HeaderStyle-HorizontalAlign="Center">
                    <PropertiesComboBox DataSourceID="UserIDSource" ValueField="EMP_DETAILS" TextField="FULLNAME" ValidationSettings-RequiredField-IsRequired="true">
                    </PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>

                <dx:GridViewDataTextColumn FieldName="HEAD_DESIGNATION" Caption="DESIGNATION" HeaderStyle-HorizontalAlign="Center">
                    <PropertiesTextEdit ValidationSettings-RequiredField-IsRequired="true" />
                </dx:GridViewDataTextColumn>

                <dx:GridViewDataComboBoxColumn FieldName="CLUSTER_NAME" Caption="OFFICE NAME" HeaderStyle-HorizontalAlign="Center">
                    <PropertiesComboBox DataSourceID="OfficeNameIDSource" ValueField="OFC_DETAILS" TextField="CLUSTER_NAME"></PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>

                <dx:GridViewDataTextColumn FieldName="STATUS" HeaderStyle-HorizontalAlign="Center">
                </dx:GridViewDataTextColumn>

            </Columns>
            <EditFormLayoutProperties ColCount="2">
                <Items>
                    <dx:GridViewColumnLayoutItem ColumnName="TITLE" Width="452px" />
                    <dx:GridViewColumnLayoutItem ColumnName="FULLNAME" Caption="FULL NAME" Width="500px" />
                    <dx:GridViewColumnLayoutItem ColumnName="CLUSTER_NAME" Caption="OFFICE NAME" Width="452px" />
                    <dx:GridViewColumnLayoutItem ColumnName="HEAD_DESIGNATION" Caption="DESIGNATION" Width="452px" />
                    <dx:EditModeCommandLayoutItem />
                </Items>
            </EditFormLayoutProperties>
            <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
            <SettingsBehavior AllowFocusedRow="true" />
            <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="DataAware" />
            <%--<ClientSideEvents FocusedRowChanged="function(s, e) { OnGridFocusedRowChanged(); }" />--%>
        </dx:ASPxGridView>
    </center>

       <asp:SqlDataSource runat="server" ID="UserIDSource" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>'
        SelectCommand="SELECT A.USER_ID, A.FULLNAME, A.USER_ID || '-' || A.FULLNAME AS EMP_DETAILS FROM EMP_INFO A"></asp:SqlDataSource>

       <asp:SqlDataSource runat="server" ID="OfficeNameIDSource" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>'
        SelectCommand="SELECT A.ID, A.CLUSTER_NAME, A.ID || '-' || A.CLUSTER_NAME AS OFC_DETAILS FROM DIVISION_CLUSTER A"></asp:SqlDataSource>


       <asp:SqlDataSource runat="server" ID="HO_Maintenance" ConnectionString='<%$ ConnectionStrings:CMAR_SRC %>' ProviderName='<%$ ConnectionStrings:CMAR_SRC.ProviderName %>'
        SelectCommand='SELECT * FROM "OFFICE_HEAD"'
        InsertCommand='INSERT INTO "OFFICE_HEAD" 
        ("OFFICE_ID", "USER_ID","FULLNAME", "TITLE", "HEAD_DESIGNATION", "CLUSTER_NAME", "STATUS")
        VALUES (:OFFICE_ID, :USER_ID, :FULLNAME, :TITLE, :HEAD_DESIGNATION, :CLUSTER_NAME, :STATUS)'
        DeleteCommand="UPDATE OFFICE_HEAD SET STATUS = 'ARCHIVED' WHERE ID = :ID"
        UpdateCommand='UPDATE OFFICE_HEAD SET TITLE = :TITLE, USER_ID = :USER_ID, FULLNAME = :FULLNAME, HEAD_DESIGNATION = :HEAD_DESIGNATION WHERE ID = :ID'>


        <DeleteParameters>

            <asp:Parameter Name="ID" Type="String"></asp:Parameter>

        </DeleteParameters>

        <InsertParameters>

            <asp:Parameter Name="OFFICE_ID" Type="String"></asp:Parameter>

            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>

            <asp:Parameter Name="FULLNAME" Type="String"></asp:Parameter>

            <asp:Parameter Name="TITLE" Type="String"></asp:Parameter>

            <asp:Parameter Name="HEAD_DESIGNATION" Type="String"></asp:Parameter>

            <asp:Parameter Name="CLUSTER_NAME" Type="String"></asp:Parameter>

            <asp:Parameter Name="STATUS" Type="String" DefaultValue="ACTIVE"></asp:Parameter>



        </InsertParameters>

        <UpdateParameters>
            <asp:Parameter Name="TITLE" Type="String"></asp:Parameter>

            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>

            <asp:Parameter Name="FULLNAME" Type="String"></asp:Parameter>

            <asp:Parameter Name="HEAD_DESIGNATION" Type="String"></asp:Parameter>

        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>
