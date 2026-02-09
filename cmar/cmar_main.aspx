<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="cmar_main.aspx.cs" Inherits="BIIS_PORTAL.cmar.cmar_main" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">

    <script type="text/javascript">

        function ToolbarClick(s, e) {
            switch (e.item.name) {
                case 'Print':
                    window.location.href = "ReportViewerCMAR.aspx?datePrint=" + deStart.GetDate();
                    break;

            }
        }
    </script>
    <link type="text/css" href="../Content/ComponentList/Styles.css" rel="Stylesheet" />
    <style type="text/css">
        .dxtcFixed {
            max-width: 800px;
        }

            .dxtcFixed td.dxdvItem {
                width: auto !important;
            }

        .centeredTab {
            margin: 0 auto;
            float: none;
        }
    </style>
    <script type="text/javascript">
        function UpdateInfo() {
            var daysTotal = deEnd.GetRangeDayCount();
            tbInfo.SetText(daysTotal !== -1 ? daysTotal + ' days' : '');
        }
        //function OnGridFocusedRowChanged() {
        //    // Query the server for the "EmployeeID" and "Notes" fields from the focused row
        //    // The values will be returned to the OnGetRowValues() function

        //    Grid.GetRowValues(grid.GetFocusedRowIndex(), 'USER_ID', OnGetRowValues);
        //    alert(Grid.GetRowValues(grid.GetFocusedRowIndex(), 'USER_ID', OnGetRowValues));
        //}
        //// Value array contains "EmployeeID" and "Notes" field values returned from the server
        //function OnGetRowValues(values) {
        //    //DetailImage.SetImageUrl("FocusedRow.aspx?Photo=" + values[0]);
        //    //DetailImage.SetVisible(true);
        //    //DetailNotes.SetText(values[1]);
        //    alert(values);
        //}
    </script>


</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <center>
        <h2>Consolidated Monthly Accomplishments Report</h2>
        <dx:ASPxLabel ID="EMP_PRESENT_DIV_CLUSTER" runat="server" Font-Bold="true" Height="75px" Font-Size="30px" ></dx:ASPxLabel>
        <dx:ASPxFormLayout ID="flDateRangePicker" runat="server" RequiredMarkDisplayMode="None" CssClass="center" autogeneratecolumns="False" UseDefaultPaddings="false">
            <SettingsItemCaptions Location="Top"></SettingsItemCaptions>
            <Items>
                <dx:LayoutGroup ColCount="3" GroupBoxDecoration="none" UseDefaultPaddings="false">
                    <Items>
                        <dx:LayoutItem Caption="Month Year">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server">
                                    <dx:ASPxDateEdit ID="deStart" ClientInstanceName="deStart" runat="server" PickerType="Months" >
                                        <ClientSideEvents DateChanged="UpdateInfo"></ClientSideEvents>
                                        <CalendarProperties>
                                            <FastNavProperties  InitialView="Years" MaxView="Years" DisplayMode="Inline" />
                                        </CalendarProperties>
                                        <ValidationSettings Display="Dynamic" SetFocusOnError="True" CausesValidation="True" ErrorDisplayMode="ImageWithTooltip">
                                            <RequiredField IsRequired="True" ErrorText="Start date is required"></RequiredField>
                                        </ValidationSettings>
                                    </dx:ASPxDateEdit>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutItem ShowCaption="False" Width="100%" HorizontalAlign="Right">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server">
                                    <dx:ASPxButton ID="btnSubmit" runat="server" Text="Generate" />
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                    </Items>
                </dx:LayoutGroup>
            </Items>
        </dx:ASPxFormLayout>
        <dx:ASPxGridView runat="server" ID="Grid" ClientInstanceName="Grid" Width="70%" OnToolbarItemClick="Grid_ToolbarItemClick" KeyFieldName="ID" DataSourceID="cmarDataSource">
            <ClientSideEvents ToolbarItemClick="ToolbarClick"   />
            <Toolbars>
                <dx:GridViewToolbar Name="toolbar">
                    <SettingsAdaptivity Enabled="true" EnableCollapseRootItemsToIcons="true" />
                    <Items>
                        <dx:GridViewToolbarItem Command="Custom" Name="Print" Text="Print" Image-IconID="actions_print_16x16devav"  />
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
            <Columns>
                <dx:GridViewDataTextColumn FieldName="DATE_CREATED" Caption="Date" Settings-AllowHeaderFilter="True"  HeaderStyle-HorizontalAlign="Center">
                    <PropertiesTextEdit DisplayFormatString="dd MMMM yyyy" />
                </dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="USER_ID" Caption="User ID" Settings-AllowCellMerge="True" Visible="false">
                    <PropertiesTextEdit ValidationSettings-RequiredField-IsRequired="true" />
                    </dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="Name Of The Employee" SortOrder="Ascending" Settings-AllowCellMerge="True" HeaderStyle-HorizontalAlign="Center">
                    <PropertiesTextEdit ValidationSettings-RequiredField-IsRequired="true" />
                </dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="PLANTILLA" Caption="Position/Designation" HeaderStyle-HorizontalAlign="Center">
                    <PropertiesTextEdit ValidationSettings-RequiredField-IsRequired="true" />
                </dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="EMP_NATURE_OF_APPOINTMENT" Caption="Nature of Appointment" HeaderStyle-HorizontalAlign="Center">
                    <PropertiesTextEdit ValidationSettings-RequiredField-IsRequired="true" />
                </dx:GridViewDataTextColumn>
                <dx:GridViewDataColumn FieldName="TASK" Caption="Accomplishment"  HeaderStyle-HorizontalAlign="Center" />
                <dx:GridViewDataColumn FieldName="QUANTITY" Caption="Actual Work" HeaderStyle-HorizontalAlign="Center" />
            </Columns>
            <SettingsPopup>
                <HeaderFilter Width="200px">
                    <SettingsAdaptivity Mode="OnWindowInnerWidth" />
                </HeaderFilter>
            </SettingsPopup>
            <FormatConditions>
                <dx:GridViewFormatConditionHighlight FieldName="VisitDate" Expression="[VisitDate] < LocalDateTimeToday()" Format="RedText" />
                <dx:GridViewFormatConditionHighlight FieldName="VisitDate" Expression="[VisitDate] > LocalDateTimeToday()" Format="GreenText" />
            </FormatConditions>
            <EditFormLayoutProperties ColCount="2">
                <Items>
                    <dx:GridViewColumnLayoutItem ColumnName="TASK" />
                    <dx:GridViewColumnLayoutItem ColumnName="QUANTITY" />
                    <dx:EditModeCommandLayoutItem />
                </Items>
            </EditFormLayoutProperties>
            <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
            <SettingsBehavior AllowFocusedRow="true" />
            <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="DataAware" />
            <ClientSideEvents FocusedRowChanged="function(s, e) { OnGridFocusedRowChanged(); }" />
        </dx:ASPxGridView>
    </center>

    <asp:SqlDataSource runat="server" ID="cmarDataSource" ConnectionString='<%$ ConnectionStrings:CMAR_SRC %>' ProviderName='<%$ ConnectionStrings:CMAR_SRC.ProviderName %>'
        SelectCommand="SELECT ID, USER_ID, FULLNAME, PLANTILLA, EMP_NATURE_OF_APPOINTMENT, TASK, QUANTITY, DATE_CREATED FROM BI_CMAR WHERE TO_CHAR(DATE_CREATED, 'MM/YYYY') = :DATE_INPUT AND STATUS = 'ACTIVE' AND EMP_PRESENT_DIV_CLUSTER = :EMP_PRESENT_DIV_CLUSTER"
        InsertCommand='INSERT INTO "BI_CMAR" 
        ("USER_ID","FULLNAME", "PLANTILLA", "DATE_CREATED", "TASK", "QUANTITY", "EMP_NATURE_OF_APPOINTMENT") 
         VALUES (:USER_ID, :FULLNAME, :PLANTILLA, SYSDATE, :TASK, :QUANTITY, :EMP_NATURE_OF_APPOINTMENT)'
        DeleteCommand="DELETE FROM BI_CMAR WHERE ID = :ID"
        UpdateCommand='UPDATE BI_CMAR SET TASK = :TASK, QUANTITY = :QUANTITY WHERE ID = :ID ' OnSelecting="cmarDataSource_Selecting" >

        <SelectParameters>
            <asp:Parameter Name="DATE_INPUT" Type="String" />

            <asp:Parameter Name="EMP_PRESENT_DIV_CLUSTER" Type="String" />

            
        </SelectParameters>

        <DeleteParameters>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
        </DeleteParameters>

        <%--  InsertCommand='INSERT INTO "BI_CMAR" 
        ("USER_ID","FULLNAME", "EMP_DESIGNATION", "DATE", "TASK", "QUANTITY", "EMP_NATURE_OF_APPOINTMENT") 
         VALUES (:USER_ID, :FULLNAME, :EMP_DESIGNATION, :DATE, :TASK, :QUANTITY, :EMP_NATURE_OF_APPOINTMENT)'--%>

        <InsertParameters>

            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>

            <asp:Parameter Name="FULLNAME" Type="String"></asp:Parameter>

            <asp:Parameter Name="PLANTILLA" Type="String"></asp:Parameter>

            <asp:Parameter Name="TASK" Type="String"></asp:Parameter>

            <asp:Parameter Name="QUANTITY" Type="Int32"></asp:Parameter>

            <asp:Parameter Name="EMP_NATURE_OF_APPOINTMENT" Type="String"></asp:Parameter>

        </InsertParameters>


        <UpdateParameters>

            <asp:Parameter Name="TASK" Type="String"></asp:Parameter>

            <asp:Parameter Name="QUANTITY" Type="Int32"></asp:Parameter>

        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>
