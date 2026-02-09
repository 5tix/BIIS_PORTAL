<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="cmar_client.aspx.cs" Inherits="BIIS_PORTAL.cmar.cmar_client" %>
<asp:Content ID="Content" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    
    <script type="text/javascript">

        function ToolbarClick(s, e) {
            switch (e.item.name) {
                case 'Print':
                    window.location.href = "ReportViewerCMAR.aspx";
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
    </script>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
   <center>
        <h1>Monthly Accomplishment Report</h1>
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
                                            <FastNavProperties  InitialView="Years" MaxView="Years" DisplayMode="Popup"   />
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

        <dx:ASPxGridView runat="server" ID="Grid" ClientInstanceName="Grid" Width="70%" OnToolbarItemClick="Grid_ToolbarItemClick" OnRowInserting="Grid_RowInserting" OnRowDeleting="Grid_RowDeleting" OnRowUpdating="Grid_RowUpdating" DataSourceID="cmarDataSource" KeyFieldName="ID">
            <ClientSideEvents ToolbarItemClick="ToolbarClick"   />
            <Toolbars>
                <dx:GridViewToolbar Name="toolbar">
                    <SettingsAdaptivity Enabled="true" EnableCollapseRootItemsToIcons="true" />
                    <Items>
                        <dx:GridViewToolbarItem Command="New" Name="New" />
                        <%--<dx:GridViewToolbarItem Command="Edit" />--%>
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
                <dx:GridViewDataTextColumn FieldName="DATE_CREATED" Caption="Date" SortOrder="Descending" Settings-AllowHeaderFilter="True" HeaderStyle-HorizontalAlign="Center">
                    <PropertiesTextEdit DisplayFormatString="dd MMMM yyyy" />
                </dx:GridViewDataTextColumn>

                <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="Name of the Employee" HeaderStyle-HorizontalAlign="Center">
                    <PropertiesTextEdit ValidationSettings-RequiredField-IsRequired="true" />
                </dx:GridViewDataTextColumn>

                <dx:GridViewDataTextColumn FieldName="PLANTILLA" Caption="Position/Designation" HeaderStyle-HorizontalAlign="Center">
                    <PropertiesTextEdit ValidationSettings-RequiredField-IsRequired="true" />
                </dx:GridViewDataTextColumn>

                <dx:GridViewDataComboBoxColumn FieldName="TASK_TYPE" Caption="Type of Task" HeaderStyle-HorizontalAlign="Center" PropertiesComboBox-ValidationSettings-RequiredField-IsRequired="true">
                    <PropertiesComboBox Width="350px" DataSourceID="TaskTypesSrc"  ValueField="TASK_TYPES" TextField="TASK_TYPES">
                    </PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>

                <dx:GridViewDataMemoColumn FieldName="TASK" Caption="Accomplishment" PropertiesMemoEdit-Height="100px" HeaderStyle-HorizontalAlign="Center" PropertiesMemoEdit-ValidationSettings-RequiredField-IsRequired="true" />
                
                <dx:GridViewDataSpinEditColumn  FieldName="QUANTITY" Caption="Actual Work"  PropertiesSpinEdit-Width="100px" PropertiesSpinEdit-ValidationSettings-RequiredField-IsRequired="true" PropertiesSpinEdit-MinValue="1" PropertiesSpinEdit-MaxValue="999" HeaderStyle-HorizontalAlign="Center"/>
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

                    <dx:GridViewColumnLayoutItem ColumnName="QUANTITY"/>

                    <dx:GridViewColumnLayoutItem ColumnName="TASK_TYPE"/>

                    <dx:EditModeCommandLayoutItem />
                </Items>
            </EditFormLayoutProperties>
            <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
            <SettingsBehavior AllowFocusedRow="true" />
            <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="DataAware" />
            <ClientSideEvents FocusedRowChanged="function(s, e) { OnGridFocusedRowChanged(); }" />
        </dx:ASPxGridView>
    </center>

    <asp:SqlDataSource runat="server" ID="TaskTypesSrc" ConnectionString='<%$ ConnectionStrings:CMAR_SRC %>' ProviderName='<%$ ConnectionStrings:CMAR_SRC.ProviderName %>'
        SelectCommand="SELECT * FROM BI_CMAR_TYPES WHERE STATUS ='ACTIVE'" > </asp:SqlDataSource>


    <asp:SqlDataSource runat="server" ID="cmarDataSource" ConnectionString='<%$ ConnectionStrings:CMAR_SRC %>' ProviderName='<%$ ConnectionStrings:CMAR_SRC.ProviderName %>'
        SelectCommand="SELECT ID, FULLNAME, PLANTILLA, EMP_NATURE_OF_APPOINTMENT, TASK, TASK_TYPE, QUANTITY, DATE_CREATED FROM BI_CMAR WHERE TO_CHAR(DATE_CREATED, 'MM/YYYY') = :DATE_INPUT AND USER_ID = :USER_ID AND STATUS = 'ACTIVE'"
        InsertCommand='INSERT INTO "BI_CMAR" 
        ("USER_ID","FULLNAME", "PLANTILLA", "DATE_CREATED", "TASK", "QUANTITY", "EMP_NATURE_OF_APPOINTMENT", "EMP_PRESENT_DIV_CLUSTER", "STATUS", "TASK_TYPE") 
        VALUES (:USER_ID, UPPER(:FULLNAME), :PLANTILLA, SYSDATE, :TASK, :QUANTITY, :EMP_NATURE_OF_APPOINTMENT, :EMP_PRESENT_DIV_CLUSTER, :STATUS, :TASK_TYPE )'
        DeleteCommand="UPDATE BI_CMAR SET STATUS = 'ARCHIVED' WHERE ID = :ID"
        UpdateCommand='UPDATE BI_CMAR SET TASK = :TASK, TASK_TYPE = :TASK_TYPE, QUANTITY = :QUANTITY WHERE ID = :ID ' OnSelecting="cmarDataSource_Selecting" >

        <SelectParameters>

            <asp:Parameter Name="DATE_INPUT" Type="String" />

            <asp:Parameter Name="USER_ID" Type="String" />

        </SelectParameters>

        <DeleteParameters>

            <asp:Parameter Name="ID" Type="String"></asp:Parameter>

        </DeleteParameters>

        <InsertParameters>

            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>

            <asp:Parameter Name="FULLNAME" Type="String"  ></asp:Parameter>

            <asp:Parameter Name="PLANTILLA" Type="String"></asp:Parameter>

            <asp:Parameter Name="TASK" Type="String"></asp:Parameter>

            <asp:Parameter Name="QUANTITY" Type="Int32"></asp:Parameter>

            <asp:Parameter Name="EMP_NATURE_OF_APPOINTMENT" Type="String"></asp:Parameter>

            <asp:Parameter Name="EMP_PRESENT_DIV_CLUSTER" Type="String" ></asp:Parameter>

            <asp:Parameter Name="STATUS" Type="String" DefaultValue="ACTIVE"></asp:Parameter>

            <asp:Parameter Name="TASK_TYPE" Type="String" ></asp:Parameter>

        </InsertParameters>


        <UpdateParameters>

            <asp:Parameter Name="TASK_TYPE" Type="String"></asp:Parameter>

            <asp:Parameter Name="TASK" Type="String"></asp:Parameter>

            <asp:Parameter Name="QUANTITY" Type="Int32"></asp:Parameter>

        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>
