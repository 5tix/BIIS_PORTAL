<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="accomp_rep.aspx.cs" Inherits="BIIS_PORTAL.Scram.accomp_rep" %>

<%@ Register TagPrefix="pdfviewerTag" TagName="PdfViewer" Src="~/ASCX/PdfViewer.ascx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <link href="css/style.css" rel="stylesheet" />
    <link rel="stylesheet" href="<%= ResolveUrl("~/assets/sweetalert2/sweetalert2.min.css") %>" />
    <style>
        .dNone {
            display: none;
        }

        .marginTop {
            margin-top: 50px;
        }

        .detailTabHeader {
            margin-top: 20px;
            margin-bottom: 20px;
        }

        .backLink {
            float: left;
            color: #D0D0D0;
            margin-left: 20px;
        }

        .submitCaptions {
            font-size: 20px !important;
            font-weight: bold;
        }
    </style>
    <script type="text/javascript">
        function DateCheck() {
            var StartDate = document.getElementById('cr_startday').value;
            var EndDate = document.getElementById('cr_endday').value;
            var eDate = new Date(EndDate);
            var sDate = new Date(StartDate);
            if (StartDate != '' && StartDate != '' && sDate > eDate) {
                alert("Please ensure that the End Date is greater than or equal to the Start Date.");
            }
        };

        $(document).ready(function () {
            $("#cr_endday").next().on("dp.change", function (ev) { DateCheck(); })
        });

        function onFirst_NameValidation(s, e) {
            var name = e.value;
            if (name == null)
                return;
            if (name.length < 2)
                e.isValid = false;
        };

        function onLast_NameValidation(s, e) {
            var  name = e.value;
            if (name == null)
                return;
            if (name.length < 2)
                e.isValid = false;
        };

        //function onFirst_NameValidation(s, e) {
        //    var name = e.value;
        //    if (name == null)
        //        return;
        //    if (name.length < 2)
        //        e.isValid = false;
        //};

    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div>
        <h2 style="color: black; text-align: center; font: bold">Accomplishment Report</h2>
        <asp:HiddenField ID="hiddenAppId" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="hiddenPdfId" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HiddenField1" runat="server" ClientIDMode="Static" />
    </div>
    <%--Loading Panel--%>
    <%-- TABLE DETAILS --%>
    <panelcollection>
        <dx:PanelContent>
            <div class="container1" style="margin: 0px 50px;">
                <dx:ASPxGridView ID="grid" runat="server" DataSourceID="sqlPopDets" KeyFieldName="USER_ID" AutoGenerateColumns="False" Width="100%" ShowTabs="false" >
                    
                    <Paddings Padding="10" />
                    <SettingsLoadingPanel ImagePosition="Top" Mode="ShowOnStatusBar" />
                    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                    <SettingsBehavior AllowDragDrop="false" AllowFocusedRow="true" EnableRowHotTrack="true" />
                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10" ShowEmptyDataRows="false"></SettingsPager>
                    <SettingsSearchPanel CustomEditorID="txtSearch" />
                    <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
                    <Styles>
                        <Header Font-Bold="true" Border-BorderStyle="Solid"></Header>
                        <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                        <FocusedRow ForeColor="white"></FocusedRow>
                    </Styles>
                    <%--Print Option--%>
                    <Toolbars>
                        <dx:GridViewToolbar Visible="true">
                            <Items>
                                <dx:GridViewToolbarItem>
                                    <Template>
                                        <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search " Width="300px"></dx:ASPxButtonEdit>
                                    </Template>
                                </dx:GridViewToolbarItem>
                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                <dx:GridViewToolbarItem Command="ExportToXls" />
                                <dx:GridViewToolbarItem Command="ExportToPdf" />
                            </Items>
                        </dx:GridViewToolbar>
                    </Toolbars>
                    <Columns>
                        <%--Add New--%>
                        <dx:GridViewCommandColumn ShowNewButtonInHeader="true" ShowEditButton="true" showDeleteButton="true" VisibleIndex="0" />
                        <%--Column--%>
                        <dx:GridViewDataTextColumn Caption="First Name" FieldName="FIRST_NAME" VisibleIndex="1">
                            <EditFormSettings VisibleIndex="0" />
                            <PropertiesTextEdit ValidationSettings-RequiredField-IsRequired="true" ValidationSettings-SetFocusOnError="true" ValidationSettings-CausesValidation="true" ValidationSettings-ValidateOnLeave="true" />
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn Caption="Last Name" FieldName="LAST_NAME" VisibleIndex="1">
                            <EditFormSettings VisibleIndex="1" />
                            <PropertiesTextEdit ValidationSettings-RequiredField-IsRequired="true" ValidationSettings-SetFocusOnError="true" MaskSettings-ErrorText="Last name is required" ValidationSettings-CausesValidation="true" ValidationSettings-ValidateOnLeave="true" />
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataComboBoxColumn Caption="Status" FieldName="STATUS" VisibleIndex="1">
                            <PropertiesComboBox DropDownStyle="DropDownList" ValidationSettings-RequiredField-IsRequired="true" ValidationSettings-SetFocusOnError="true" ValidationSettings-ValidateOnLeave="true">
                                <Items>
                                    <dx:ListEditItem Value="1" Text="Not Started"/>
                                    <dx:ListEditItem Value="2" Text="In Progress"/>
                                    <dx:ListEditItem Value="3" Text="Completed"/>
                                </Items>
                            </PropertiesComboBox>
                        </dx:GridViewDataComboBoxColumn>
                        <dx:GridViewDataProgressBarColumn Caption="Progress" FieldName="PROGRESS" VisibleIndex="2"/>
                        <dx:GridViewDataTextColumn Caption="Task" FieldName="TASK" VisibleIndex="2">
                            <EditFormSettings VisibleIndex="1" />
                            <PropertiesTextEdit ValidationSettings-RequiredField-IsRequired="true" ValidationSettings-SetFocusOnError="true" ValidationSettings-CausesValidation="true" ValidationSettings-ValidateOnLeave="true" />
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataMemoColumn Caption="Remarks" FieldName="REMARKS" Visible="True">
                            <EditFormSettings Visible="True" VisibleIndex="3" />
                        </dx:GridViewDataMemoColumn>
                        <dx:GridViewDataColumn Caption="Date From" FieldName="DATE_FROM" VisibleIndex="1">
                            <EditFormSettings VisibleIndex="2"/>
                        </dx:GridViewDataColumn>
                        <dx:GridViewDataColumn Caption="Date To" FieldName="DATE_TO" VisibleIndex="1">
                            <EditFormSettings VisibleIndex="2" />
                        </dx:GridViewDataColumn>
                    </Columns>
                    <%--Printing option--%>
                    <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" />
                    <Styles>
                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                    </Styles>
                    <%--Column Filter Option--%>
                    <Settings ShowFooter="true" ShowHeaderFilterButton="true" />
                    <%--Pop-up Form--%>
                    <SettingsEditing EditFormColumnCount="2" Mode="PopupEditForm"/>
                    <EditFormLayoutProperties>
                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="768" />
                    </EditFormLayoutProperties>
                    <SettingsPopup>
                        <EditForm Width="730" HorizontalAlign="WindowCenter" VerticalAlign="WindowCenter">
                            <SettingsAdaptivity Mode="OnWindowInnerWidth" SwitchAtWindowInnerWidth="768" />
                        </EditForm>
                    </SettingsPopup>
                    <SettingsPager Mode="ShowAllRecords" />
                </dx:ASPxGridView>
                <%--Datasource--%>
                <asp:SqlDataSource runat="server" ID="sqlPopDets" ConnectionString='<%$ connectionstrings:AR2TEST %>' ProviderName='<%$ connectionstrings:AR2TEST.ProviderName %>'
                    SelectCommand="SELECT * FROM EMPLOYEE_ISDS WHERE DELETED_AT IS NULL"
                    InsertCommand="INSERT INTO EMPLOYEE_ISDS (FIRST_NAME, LAST_NAME, DATE_FROM, DATE_TO, REMARKS, STATUS, TASK, PROGRESS) VALUES (:FIRST_NAME, :LAST_NAME, :DATE_FROM, :DATE_TO, :REMARKS, :STATUS, :TASK, :PROGRESS)"
                    UpdateCommand="UPDATE EMPLOYEE_ISDS SET FIRST_NAME = :FIRST_NAME, LAST_NAME = :LAST_NAME, DATE_FROM = :DATE_FROM, DATE_TO = :DATE_TO, REMARKS = :REMARKS, STATUS = :STATUS, TASK = :TASK, PROGRESS = :PROGRESS WHERE USER_ID = :USER_ID"
                    DeleteCommand="UPDATE EMPLOYEE_ISDS SET DELETED_AT = SYSDATE WHERE USER_ID = :USER_ID">
                    <InsertParameters>
                        <asp:Parameter Name="FIRST_NAME" Type="String"></asp:Parameter>
                        <asp:Parameter Name="LAST_NAME" Type="String"></asp:Parameter>
                        <asp:Parameter Name="DATE_FROM" Type="DateTime"></asp:Parameter>
                        <asp:Parameter Name="DATE_TO" Type="DateTime"></asp:Parameter>
                        <asp:Parameter Name="REMARKS" Type="String"></asp:Parameter>
                        <asp:Parameter Name="STATUS" Type="String"></asp:Parameter>
                        <asp:Parameter Name="TASK" Type="String"></asp:Parameter>
                        <asp:Parameter Name="PROGRESS" Type="String"></asp:Parameter>
                    </InsertParameters>
                    <UpdateParameters>
                        <asp:Parameter Name="FIRST_NAME" Type="String"></asp:Parameter>
                        <asp:Parameter Name="LAST_NAME" Type="String"></asp:Parameter>
                        <asp:Parameter Name="DATE_FROM" Type="DateTime"></asp:Parameter>
                        <asp:Parameter Name="DATE_TO" Type="DateTime"></asp:Parameter>
                        <asp:Parameter Name="REMARKS" Type="String"></asp:Parameter>
                        <asp:Parameter Name="STATUS" Type="String"></asp:Parameter>
                        <asp:Parameter Name="TASK" Type="String"></asp:Parameter>
                        <asp:Parameter Name="PROGRESS" Type="String"></asp:Parameter>
                    </UpdateParameters>
                    <%--<DeleteParameters>
                        <asp:Parameter Name="DELETED AT" Type="String"></asp:Parameter>--%>
                        <%--<asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>--%>
                    <%--</DeleteParameters>--%>
                </asp:SqlDataSource>
            </div>
        </dx:PanelContent>
    </panelcollection>
</asp:Content>

