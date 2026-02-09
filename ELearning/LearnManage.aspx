<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="LearnManage.aspx.cs" Inherits="BIIS_PORTAL.BI_ELearning._ELearning" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">

    <script type="text/javascript">
        var CourseName = null;
        function OnCountryChanged(CourseSub) {

            if (CourseTopicSub.InCallback())
                CourseName = CourseSub.GetValue().toString();
            else
                CourseTopicSub.PerformCallback(CourseSub.GetValue().toString());

        }
        function OnCourseinfoChanged(_CourseInformationCombo) {
            _CourseDetailInformation.PerformCallback(_CourseInformationCombo.GetValue().toString());
        }
        var CourseNameSearch = null;
        function OnCourseNameChanged(CourseNameSearch) {

            if (_EmployeeListSearchName.InCallback())
                CourseNameSearch = _EmployeeListSearchName.GetValue().toString();
            else
                _ElearningGridEmployeeSearch.PerformCallback(_EmployeeListSearchName.GetValue().toString());

        }

        var CourseEmpChange = null
        function OnCourseChanged(CourseEmpChange) {

            if (_EmployeeListCourseName.InCallback())
                CourseEmpChange = _EmployeeListCourseName.GetValue().toString();
            else {
                _ElearningGridEmployeeAdd.PerformCallback(_EmployeeListCourseName.GetValue().toString());
                _batchCode.PerformCallback();
            }



        }


        function OnFileUploadComplete(s, e) {
            M.toast({ html: 'UPLOAD COMPLETE', displayLength: 3000 });
            $('#success_message_File').html("FileUpLoad Complete");
        }



        function OnSendMailGrid(s, e) {
            s.GetSelectedFieldValues("EMP_ID", GetSelectedFieldToSend);
        }
        function GetSelectedFieldToSend(values) {
            $("#okay").val(values);
            $("#SendMail").val(values);
        }
        function grid_SelectionChanged(s, e) {

            s.GetSelectedFieldValues("FULLNAME", GetSelectedFieldValuesCallback);

        }

        function GetSelectedFieldValuesCallback(values) {

            _EmpList.BeginUpdate();
            try {
                _EmpList.ClearItems();
                var employeelist = "";
                for (var i = 0; i < values.length; i++) {
                    _EmpList.AddItem(values[i]);

                    if (employeelist == "") {
                        employeelist = values[i];
                    } else {
                        employeelist = (employeelist + ":") + values[i];
                    }
                }

            } finally {
                _EmpList.EndUpdate();
                $("#HiddenField").val(employeelist);
                //alert($("#HiddenField").val());
            }
            document.getElementById("selCount").innerHTML = _ElearningGridEmployeeAdd.GetSelectedRowCount();
        }


        function _CourseRequestGridChange(s, e) {
            s.GetSelectedFieldValues("ID", _GetSelectedRequestCallback);
        }

        function _GetSelectedRequestCallback(values) {
            $("#HiddenFiledCourseApprove").val(values);
        }

        function OnUpdateCourseInformation(s, e) {
            txtcallback.PerformCallback();

        }

        function Ontxtendcallback(s, e) {

            if ($("#SuccessMessage").val() == "UPDATE") {

            }
            if ($("#SuccessMessage").val() == "UPDATESUCCESS") {
                M.toast({ html: 'INFORMATION UPDATED', outDuration: 50 });
            }
        }
        function OnCourseDetailsSubmit(s, e) {

            Course_Details_Callback.PerformCallback();
        }
        function CourseTopicOnClick(s, e) {
            Course_Topic_CallBackPanel.PerformCallback();


        }
        function OnTopicDesClick(s, e) {
            TopicDescription_CallbackPanel.PerformCallback();

        }
        function _EmployeeListOnAdd(s, e) {
            _EmployeeListCallBackPanel.PerformCallback();
        }

        function _CourseApproveOnClick(s, e) {
            _CourseRequestCallback.PerformCallback();
        }

        function _CourseRequestEndCallback(s, e) {
            if ($("#_CourseRequestHidden").val() == "1") {
                M.toast({ html: 'SELECT EMPLOYEE TO APPROVE', displayLength: 3000 });
                $("#_CourseRequestHidden").val() = "0";
            }
            if ($("#_CourseRequestHidden").val() == "2") {
                M.toast({ html: 'EMPLOYEE APPROVED', displayLength: 3000 });
                _CourseRequest.Refresh();
                $("#HiddenFiledCourseApprove").val() = "";
                $("#_CourseRequestHidden").val() = "0";
            }

        }

        function _EmployeeListEndCallBack(s, e) {

            _EmpList.EndUpdate();
            try {

                if ($("#EmployeeAddCourse").val() == "1") {
                    M.toast({ html: 'SELECT EMPLOYEE TO ADD', displayLength: 3000 });
                    _ElearningGridEmployeeAdd.Refresh();
                    $("#EmployeeAddCourse").val() = "0";
                }
                if ($("#EmployeeAddCourse").val() == "2") {
                    _EmpList.BeginUpdate();
                    M.toast({ html: 'EMPLOYEE ADDED', displayLength: 3000 });
                    _EmpList.ClearItems();
                    $("#HiddenField").val("");
                    _ElearningGridEmployeeAdd.Refresh();
                    $("#EmployeeAddCourse").val() = "0";
                }
                if ($("#EmployeeAddCourse").val() == "3") {
                    M.toast({ html: 'BATCH SCHEDULE NEEDED', displayLength: 3000 });
                    _ElearningGridEmployeeAdd.Refresh();
                    $("#EmployeeAddCourse").val() = "0";
                }

            } finally {

                _EmpList.EndUpdate();
            }


        }

        function CourseDetailsOnEndCallBack(s, e) {

            if ($("#Course_Details_HiddenField").val() == "1") {
                M.toast({ html: 'INFORMATION ADDED', displayLength: 3000 });
                _CourseInformationCombo.PerformCallback();
                CourseName.PerformCallback();
                _ELearningCourse.Refresh();
                $("#Course_Details_HiddenField").val() = "0";
            }
            if ($("#Course_Details_HiddenField").val() == "2") {
                $('#error_message').html("Course Name Already Exist");
                $("#Course_Details_HiddenField").val() = "0";
            }
            if ($("#Course_Details_HiddenField").val() == "3") {
                $('#error_message').html("Course Name Fields are required");
                $("#Course_Details_HiddenField").val() = "0";
            }

        }
        function Course_Topic_EndCallBack(s, e) {
            if ($("#Course_Topic_HiddenField").val() == "1") {
                $('#error_message1').html("Topic Name Fields are required");
                $("#Course_Topic_HiddenField").val() = "0";
            }
            if ($("#Course_Topic_HiddenField").val() == "2") {
                M.toast({ html: 'TOPIC ADDED', outDuration: 50 });
                _ELearningCourse.Refresh();
                CourseSub.PerformCallback();
                $("#Course_Topic_HiddenField").val() = "0";
            }
            if ($("#Course_Topic_HiddenField").val() == "3") {
                $('#error_message1').html("Topic Name Already Exist");
                $("#Course_Topic_HiddenField").val() = "0";
            }


        }
        function TopicDescriptionOnEndCallBack(s, e) {
            if ($("#TopicDescriptionHiddenField").val() == "1") {

                alert("Topic Required");

                $("#TopicDescriptionHiddenField").val() = "0";
            }
            if ($("#TopicDescriptionHiddenField").val() == "2") {
                $('#error_message2').html("Topic Description Required");
                $("#TopicDescriptionHiddenField").val() = "0";
            }
            if ($("#TopicDescriptionHiddenField").val() == "3") {
                M.toast({ html: 'TOPIC ADDED', outDuration: 50 });
                _ELearningCourse.Refresh();
                $("#TopicDescriptionHiddenField").val() = "0";
            }


        }
        function OnModalConfirmation() {

            if (confirm("PRESS OKAY TO CONFIRM DELETE")) {
                _RemoveEmployee.PerformCallback();
            } else {
            }
            //ConfirmationPopup.Show();
        }
        function RemoveEmployeeEndCallBack() {
            if ($("#okay").val() == "3") {
                M.toast({ html: 'Employee Removed', outDuration: 50 });
                _EmployeeListSearchName.SetText("");
                $("#okay").val() = "0";
            }
        }



        function OnSendMailCLick() {
            SendMailCallBack.PerformCallback();
        }

        function SendMailEndCallBack() {

            if ($("#SendMailValid").val() == "1") {
                M.toast({ html: 'Email Sent', outDuration: 50 });
                _EmployeeListSearchName.SetText("");
                $("#SendMailValid").val() = "0";
            }

        }
        function OnButtonClickPrint(s, e) {
            if (e.item.name == "CustomExport") {
                window.open('ReportLoad/SummaryPrint.aspx');
            }

        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <asp:HiddenField ID="okay" ClientIDMode="Static" runat="server" />
    <style type="text/css">
        .templateTable {
            border-collapse: collapse;
            width: 100%;
        }

            .templateTable td {
                border: solid 1px #C2D4DA;
                padding: 6px;
            }

                .templateTable td.value {
                    font-weight: bold;
                }

        .imageCell {
            width: 160px;
        }
    </style>
    <div class="1">
        <div class="row">
            <div class="col s12">
                <dx:ASPxPageControl ID="UserPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" TabPosition="Left" ActiveTabIndex="0" EnableHierarchyRecreation="True" Paddings-PaddingTop="33px">
                    <TabPages>
                        <dx:TabPage Text="Course Information">
                            <ContentCollection>
                                <dx:ContentControl>


                                    <dx:ASPxGridView ID="ELearningCourse" ClientInstanceName="_ELearningCourse" runat="server" AutoGenerateColumns="False" DataSourceID="_ELearning_Main" KeyFieldName="ID" OnRowUpdating="ELearningCourse_RowUpdating" OnCustomUnboundColumnData="ELearningCourse_CustomUnboundColumnData" OnInit="ELearningCourse_Init" OnStartRowEditing="ELearningCourse_StartRowEditing" OnCellEditorInitialize="ELearningCourse_CellEditorInitialize" OnInitNewRow="ELearningCourse_InitNewRow">
                                        <ClientSideEvents ToolbarItemClick="OnButtonClickPrint" />
                                        <SettingsDetail ShowDetailRow="True"></SettingsDetail>
                                        <SettingsSearchPanel CustomEditorID="txtSearchCourseList" Delay="1000" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCellsWindowLimit" HideDataCellsAtWindowInnerWidth="600" />
                                        <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <SettingsBehavior AllowEllipsisInText="true" />
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                            <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>

                                        </Styles>
                                        <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" />
                                        <Toolbars>
                                            <dx:GridViewToolbar   Visible="true">
                                                <Items>
                                                    <dx:GridViewToolbarItem>
                                                        <Template>
                                                            <dx:ASPxButtonEdit ID="txtSearchCourseList" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                            </dx:ASPxButtonEdit>
                                                        </Template>
                                                    </dx:GridViewToolbarItem>
                                                    <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                    <%-- <dx:GridViewToolbarItem Command="ExportToXlsx" BeginGroup="true" Text="Export To XLSX" DisplayMode="ImageWithText" />--%>
                                                    <dx:GridViewToolbarItem BeginGroup="false" Name="CustomExport" Text="Export To PDF" DisplayMode="ImageWithText">
                                                        <Image IconID="print_printviapdf_16x16office2013"></Image>
                                                    </dx:GridViewToolbarItem>

                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>

                                        <Columns>

                                            <dx:GridViewCommandColumn ShowEditButton="True" VisibleIndex="10" Width="10%" Caption="ACTION"></dx:GridViewCommandColumn>
                                            <dx:GridViewDataTextColumn FieldName="ID" Visible="false" VisibleIndex="1"></dx:GridViewDataTextColumn>

                                            <dx:GridViewDataHyperLinkColumn FieldName="COURSE_NAME" Caption="COURSE NAME" VisibleIndex="1" EditCellStyle-Paddings-PaddingBottom="10">
                                                <PropertiesHyperLinkEdit TextField="COURSE_NAME"
                                                    NavigateUrlFormatString="courseinformation.aspx?id={0}" Target="_blank">
                                                </PropertiesHyperLinkEdit>

                                            </dx:GridViewDataHyperLinkColumn>
                                            <dx:GridViewDataTextColumn FieldName="COURSE_DESC" Caption="COURSE DESCRIPTION" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="COURSE_CODE" Caption="COURSE CODE" VisibleIndex="3" Width="100px">
                                                <EditFormSettings Visible="false" />
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="INTERACTIVITY" Caption="INTERACTIVITY" VisibleIndex="4" Width="120px">
                                                <EditFormSettings Visible="false" />
                                            </dx:GridViewDataTextColumn>
                                        </Columns>
                                        <Templates>
                                            <DetailRow>
                                                <div style="padding: 3px 3px 2px 3px">
                                                    <dx:ASPxPageControl runat="server" ID="pageControl" Width="100%" EnableCallBacks="true">
                                                        <TabPages>
                                                            <dx:TabPage Text="Course Topics" Visible="true">
                                                                <ContentCollection>
                                                                    <dx:ContentControl runat="server">
                                                                        <dx:ASPxGridView ID="_ELearningCourseTopic" runat="server" AutoGenerateColumns="False" DataSourceID="_ElearningCouseTopicSQL" KeyFieldName="ID" OnBeforePerformDataSelect="_ELearningCourseTopic_BeforePerformDataSelect" OnRowUpdating="_ELearningCourseTopic_RowUpdating">
                                                                            <SettingsDetail ShowDetailRow="True"></SettingsDetail>

                                                                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                            </SettingsPager>
                                                                            <Columns>
                                                                                <dx:GridViewCommandColumn ShowEditButton="True" VisibleIndex="10" Width="10%" Caption="ACTION"></dx:GridViewCommandColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="ID" Visible="false" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="COURSE_ID" Visible="false" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="TOPIC_NAME" Caption="Topic Name" VisibleIndex="3">
                                                                                </dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="TOPIC_DESC" Caption="Topic Description" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="UPLOADER_NAME" Visible="false" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="UPLOADER_ID" Visible="false" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="UPLOAD_DATE" Visible="false" VisibleIndex="7"></dx:GridViewDataTextColumn>
                                                                            </Columns>
                                                                            <Templates>
                                                                                <DetailRow>
                                                                                    <dx:ASPxGridView ID="_ELearningTopicDesc" runat="server" AutoGenerateColumns="False" DataSourceID="_ElearningTopicDescSQL" OnBeforePerformDataSelect="_ELearningTopicDesc_BeforePerformDataSelect" KeyFieldName="ID" OnRowUpdating="_ELearningTopicDesc_RowUpdating">
                                                                                        <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                        </SettingsPager>
                                                                                        <Columns>
                                                                                            <dx:GridViewCommandColumn ShowEditButton="True" VisibleIndex="10" Width="10%" Caption="ACTION"></dx:GridViewCommandColumn>
                                                                                            <dx:GridViewDataTextColumn FieldName="ID" Visible="false" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                                            <dx:GridViewDataTextColumn FieldName="TOPIC_ID" Visible="false" VisibleIndex="2"></dx:GridViewDataTextColumn>


                                                                                            <dx:GridViewDataTextColumn FieldName="TOPIC_DESC" Caption="TOPIC NAME" VisibleIndex="1">
                                                                                            </dx:GridViewDataTextColumn>

                                                                                            <dx:GridViewDataTextColumn Visible="false" FieldName="FILE_ATTACHMENT" Caption="FILE_ATTACHMENT" VisibleIndex="2">
                                                                                                <EditFormSettings Visible="True" />
                                                                                                <EditItemTemplate>
                                                                                                    <dx:ASPxUploadControl ID="ASPxUploadControl1" runat="server" AutoStartUpload="true" UploadMode="Auto" AdvancedModeSettings-EnableMultiSelect="false" ShowProgressPanel="true"> 
                                                                                                        <ClientSideEvents FileUploadComplete="OnFileUploadComplete" />
                                                                                                        <AdvancedModeSettings EnableMultiSelect="false" EnableFileList="false" EnableDragAndDrop="True" />
                                                                                                        <ValidationSettings
                                                                                                            AllowedFileExtensions=".mp4, .pdf" NotAllowedFileExtensionErrorText="Please upload only PDF/MP4 file.">
                                                                                                        </ValidationSettings>
                                                                                                    </dx:ASPxUploadControl>
                                                                                                </EditItemTemplate>
                                                                                            </dx:GridViewDataTextColumn>
                                                                                            <dx:GridViewDataTextColumn FieldName="UPLOADER_NAME" Visible="false" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                                                                            <dx:GridViewDataTextColumn FieldName="UPLOADER_ID" Visible="false" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                                                                            <dx:GridViewDataTextColumn FieldName="UPLOAD_DATE" Caption="DATE UPLOADED" Visible="true" VisibleIndex="6">
                                                                                                <EditFormSettings Visible="false" />
                                                                                            </dx:GridViewDataTextColumn>
                                                                                        </Columns>

                                                                                    </dx:ASPxGridView>

                                                                                    <asp:SqlDataSource runat="server" ID="_ElearningTopicDescSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>'
                                                                                        UpdateCommand='UPDATE "LEARNING_SUB_TOPIC" SET "TOPIC_DESC" = :TOPIC_DESC WHERE "ID" = :ID'
                                                                                        SelectCommand='SELECT * FROM "LEARNING_SUB_TOPIC" WHERE ("TOPIC_ID" = :TOPIC_ID)'>
                                                                                        <SelectParameters>
                                                                                            <asp:SessionParameter SessionField="TOPIC_ID" Name="TOPIC_ID" Type="String"></asp:SessionParameter>
                                                                                        </SelectParameters>
                                                                                        <UpdateParameters>
                                                                                            <asp:Parameter Name="TOPIC_DESC" Type="String"></asp:Parameter>
                                                                                            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                                                                                        </UpdateParameters>
                                                                                    </asp:SqlDataSource>

                                                                                </DetailRow>
                                                                            </Templates>
                                                                        </dx:ASPxGridView>


                                                                        <asp:SqlDataSource runat="server" ID="_ElearningCouseTopicSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>'
                                                                            UpdateCommand='UPDATE "LEARNING_SUB" SET "TOPIC_NAME" = :TOPIC_NAME, "TOPIC_DESC" = :TOPIC_DESC WHERE "ID" = :ID'
                                                                            SelectCommand='SELECT * FROM "LEARNING_SUB" WHERE ("COURSE_ID" = :COURSE_ID) ORDER BY TOPIC_NAME ASC'>
                                                                            <SelectParameters>
                                                                                <asp:SessionParameter SessionField="COURSE_ID" Name="COURSE_ID" Type="String"></asp:SessionParameter>
                                                                            </SelectParameters>

                                                                            <UpdateParameters>
                                                                                <asp:Parameter Name="TOPIC_NAME" Type="String"></asp:Parameter>
                                                                                <asp:Parameter Name="TOPIC_DESC" Type="String"></asp:Parameter>
                                                                                <asp:Parameter Name="ID" Type="String"></asp:Parameter>

                                                                            </UpdateParameters>


                                                                        </asp:SqlDataSource>


                                                                    </dx:ContentControl>

                                                                </ContentCollection>

                                                            </dx:TabPage>

                                                            <dx:TabPage Text="Course Information" Visible="true">

                                                                <ContentCollection>
                                                                    <dx:ContentControl runat="server">
                                                                        <dx:ASPxGridView ID="_CardViewGrid" ClientInstanceName="_CardViewGrid" runat="server" AutoGenerateColumns="False" DataSourceID="_GridViewCardSQL" OnBeforePerformDataSelect="_CardViewGrid_BeforePerformDataSelect" Width="100%" EnableRowsCache="false">
                                                                            <Settings ShowColumnHeaders="false" GridLines="None" />
                                                                            <Columns>
                                                                                <dx:GridViewDataTextColumn FieldName="ID"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="COURSE_ID"></dx:GridViewDataTextColumn>

                                                                                <dx:GridViewDataTextColumn FieldName="SPEAKER"></dx:GridViewDataTextColumn>

                                                                                <dx:GridViewDataTextColumn FieldName="INFO"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="UPLOADER_NAME"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="UPLOADER_ID"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="UPLOAD_DATE"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="COURSE_NAME"></dx:GridViewDataTextColumn>
                                                                            </Columns>
                                                                            <SettingsPager PageSize="5" />
                                                                            <Templates>
                                                                                <DataRow>
                                                                                    <div style="padding: 5px">
                                                                                        <div class="col s12">
                                                                                            <div class="card">
                                                                                                <div class="card-content">
                                                                                                    <table class="templateTable" style="border: none">
                                                                                                        <tr>

                                                                                                            <td style="border: none; padding: 10px 10px">COURSE NAME
                                                                                                            </td>

                                                                                                            <td class="value" style="border: none; padding: 10px 10px">
                                                                                                                <dx:ASPxLabel ID="lblFirstName" runat="server" Text='<%# Eval("COURSE_NAME") %>' Font-Size="Larger" />
                                                                                                            </td>

                                                                                                        </tr>

                                                                                                        <tr>
                                                                                                            <td style="border: none; padding: 10px 10px">COURSE DATE
                                                                                                            </td>
                                                                                                            <td class="value" colspan="3" style="border: none; padding: 10px 10px">
                                                                                                                <%--<dx:ASPxLabel ID="lblTitle" runat="server" Text='<%# Eval("COURSE_DATE") %>' Font-Size="Larger" />--%>
                                                                                                            </td>
                                                                                                        </tr>

                                                                                                        <tr>
                                                                                                            <td style="border: none; padding: 10px 10px">SPEAKER
                                                                                                            </td>
                                                                                                            <td class="value" style="border: none; padding: 10px 10px">
                                                                                                                <dx:ASPxLabel ID="lblBirthDate" runat="server" Text='<%# Eval("SPEAKER") %>' Font-Size="Larger" />
                                                                                                            </td>
                                                                                                        </tr>

                                                                                                        <tr>
                                                                                                            <td style="border: none; padding: 10px 10px">INSTRUCTION:
                                                                                                            </td>
                                                                                                            <td colspan="4" style="vertical-align: top; border: none; padding: 10px 10px">
                                                                                                                <dx:ASPxLabel ID="lblNotes" runat="server" Text='<%# Eval("INFO") %>' Font-Size="Larger" />
                                                                                                            </td>

                                                                                                        </tr>


                                                                                                    </table>
                                                                                                </div>
                                                                                            </div>
                                                                                        </div>

                                                                                    </div>


                                                                                </DataRow>
                                                                            </Templates>
                                                                        </dx:ASPxGridView>
                                                                        <dx:ASPxGridView ID="_GridCardRequisite" ClientInstanceName="_GridCardRequisite" runat="server" AutoGenerateColumns="False" DataSourceID="_ElearningMainCardViewSQL" OnBeforePerformDataSelect="_GridCardRequisite_BeforePerformDataSelect">

                                                                            <Columns>

                                                                                <dx:GridViewDataTextColumn FieldName="COURSE_NAME" Caption="COURSE PRE-REQUISITE" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                                <%--<dx:GridViewDataTextColumn FieldName="COURSE_DATE" Caption="COURSE SCHEDULE" VisibleIndex="2"></dx:GridViewDataTextColumn>--%>
                                                                            </Columns>
                                                                        </dx:ASPxGridView>
                                                                        <asp:SqlDataSource runat="server" ID="_ElearningMainCardViewSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand="SELECT COURSE_REQUISITE.COURSE_NAME FROM COURSE_REQUISITE, COURSE_INFORMATION WHERE (COURSE_REQUISITE.COURSE_REQUISITE_ID = :COURSE_REQUISITE_ID) AND (COURSE_INFORMATION.COURSE_ID = COURSE_REQUISITE.COURSE_ID)">
                                                                            <SelectParameters>
                                                                                <asp:SessionParameter SessionField="COURSE_CARD_REQUISITE_ID" Name="COURSE_REQUISITE_ID"></asp:SessionParameter>
                                                                                <%-- <asp:SessionParameter SessionField="COURSE_CARD" Name="COURSE_ID"></asp:SessionParameter>--%>
                                                                            </SelectParameters>
                                                                        </asp:SqlDataSource>



                                                                        <asp:SqlDataSource runat="server" ID="_GridViewCardSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand="SELECT COURSE_INFORMATION.ID, COURSE_INFORMATION.COURSE_ID, COURSE_INFORMATION.SPEAKER,COURSE_INFORMATION.INFO, COURSE_INFORMATION.UPLOADER_NAME, COURSE_INFORMATION.UPLOADER_ID, COURSE_INFORMATION.UPLOAD_DATE, ELEARNING_MAIN.COURSE_NAME FROM COURSE_INFORMATION, ELEARNING_MAIN WHERE (COURSE_INFORMATION.COURSE_ID = :COURSE_ID) AND (ELEARNING_MAIN.ID = :COURSE_ID)">
                                                                            <SelectParameters>
                                                                                <asp:SessionParameter SessionField="CARDVIEW_ID" Name="COURSE_ID" Type="String"></asp:SessionParameter>
                                                                            </SelectParameters>
                                                                        </asp:SqlDataSource>

                                                                    </dx:ContentControl>
                                                                </ContentCollection>
                                                            </dx:TabPage>

                                                        </TabPages>
                                                    </dx:ASPxPageControl>
                                            </DetailRow>
                                        </Templates>
                                    </dx:ASPxGridView>

                                    <asp:SqlDataSource runat="server" ID="_ELearning_Main" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>'
                                        UpdateCommand='UPDATE "ELEARNING_MAIN" SET "COURSE_NAME" = :COURSE_NAME, "COURSE_DESC" = :COURSE_DESC WHERE "ID" = :ID'
                                        SelectCommand="SELECT ELEARNING_MAIN.COURSE_NAME, ELEARNING_MAIN.COURSE_DESC, ELEARNING_MAIN.COURSE_CODE, COURSE_INFORMATION.INTERACTIVITY, ELEARNING_MAIN.ID FROM COURSE_INFORMATION, ELEARNING_MAIN WHERE COURSE_INFORMATION.COURSE_ID = ELEARNING_MAIN.ID">
                                        <UpdateParameters>
                                            <asp:Parameter Name="COURSE_NAME" Type="String"></asp:Parameter>
                                            <asp:Parameter Name="COURSE_DESC" Type="String"></asp:Parameter>
                                            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                                        </UpdateParameters>
                                    </asp:SqlDataSource>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>


                        <dx:TabPage Text="Student Courses">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout5" CssClass="formLayout">
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="600" />
                                        <Items>
                                            <dx:LayoutGroup Caption="" ColCount="1" GroupBoxDecoration="none" UseDefaultPaddings="false" Paddings-PaddingTop="10">


                                                <Paddings PaddingTop="10px"></Paddings>


                                                <GroupBoxStyle>
                                                    <Caption Font-Bold="true" Font-Size="14" />
                                                </GroupBoxStyle>

                                                <Items>
                                                    <dx:LayoutItem Caption="" CaptionStyle-Font-Size="Medium">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>

                                                                <div class="row">
                                                                    <div class="col s12 l8 m12 xl4">

                                                                        <dx:ASPxCallbackPanel ID="_EmployeeListCallBackPanel" ClientInstanceName="_EmployeeListCallBackPanel" runat="server" OnCallback="_EmployeeListCallBackPanel_Callback">
                                                                            <ClientSideEvents EndCallback="_EmployeeListEndCallBack" />
                                                                            <PanelCollection>
                                                                                <dx:PanelContent>
                                                                                    <asp:HiddenField ID="EmployeeAddCourse" ClientIDMode="Static" runat="server" />
                                                                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout4" CssClass="formLayout">
                                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="600" />
                                                                                        <Items>
                                                                                            <dx:LayoutGroup Caption="" ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="false" Paddings-PaddingTop="10">


                                                                                                <Paddings PaddingTop="10px"></Paddings>


                                                                                                <GroupBoxStyle>
                                                                                                    <Caption Font-Bold="true" Font-Size="14" />
                                                                                                </GroupBoxStyle>
                                                                                                <Items>



                                                                                                    <dx:LayoutItem Caption="Course List" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top">
                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                <dx:ASPxComboBox ID="_EmployeeListCourseName" ClientInstanceName="_EmployeeListCourseName" runat="server" DataSourceID="_ELearningCourseName" TextField="COURSE_NAME" ValueField="COURSE_NAME" OnTextChanged="_EmployeeListCourseName_TextChanged">
                                                                                                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { OnCourseChanged(s); }" />
                                                                                                                </dx:ASPxComboBox>


                                                                                                                <asp:HiddenField ID="HiddenField" ClientIDMode="Static" runat="server" />

                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                        </LayoutItemNestedControlCollection>

                                                                                                        <Paddings PaddingBottom="10px"></Paddings>

                                                                                                        <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                                                                    </dx:LayoutItem>
                                                                                                    <dx:LayoutItem Caption="Batch Schedule" CaptionStyle-Font-Size="Medium" Paddings-PaddingBottom="10" CaptionSettings-Location="Top">
                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                <dx:ASPxComboBox ID="_batchCode" ClientInstanceName="_batchCode" EnableCallbackMode="true" runat="server" DataSourceID="_batchsql" TextField="BATCHNUMBER" ValueField="BATCHNUMBER" TextFormatString="{0}" OnCallback="_batchCode_Callback">
                                                                                                                    <Columns>
                                                                                                                        <dx:ListBoxColumn FieldName="BATCHNUMBER" Caption="BATCH NUMBER" Width="100px" />
                                                                                                                        <dx:ListBoxColumn FieldName="COURSE_DATE" Caption="START DATE" Width="200px">
                                                                                                                        </dx:ListBoxColumn>
                                                                                                                        <dx:ListBoxColumn FieldName="COURSE_DATE_TO" Caption="END DATE" Width="200px" />
                                                                                                                    </Columns>
                                                                                                                </dx:ASPxComboBox>
                                                                                                                <asp:SqlDataSource runat="server" ID="_batchsql" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand="SELECT BATCHNUMBER, COURSE_DATE, COURSE_DATE_TO FROM COURSE_BATCH WHERE (COURSEID = :COURSEID) AND (COURSE_DATE > :COURSE_DATE)">
                                                                                                                    <SelectParameters>
                                                                                                                        <asp:SessionParameter SessionField="BATCH_COURSE_ID" Name="COURSEID"></asp:SessionParameter>
                                                                                                                        <asp:SessionParameter SessionField="BATCH_COURSE_DATE" Name="COURSE_DATE"></asp:SessionParameter>
                                                                                                                    </SelectParameters>
                                                                                                                </asp:SqlDataSource>
                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                        <Paddings PaddingBottom="10px"></Paddings>
                                                                                                        <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                                                                    </dx:LayoutItem>
                                                                                                    <dx:LayoutItem Caption="Employee List" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top">
                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                            <dx:LayoutItemNestedControlContainer>

                                                                                                                <dx:ASPxListBox ID="_EmpList" ClientInstanceName="_EmpList" runat="server"></dx:ASPxListBox>
                                                                                                                <dx:ASPxLabel ID="HiddenValue" ClientInstanceName="HiddenValue" runat="server" Visible="false"></dx:ASPxLabel>
                                                                                                                Selected count: <span id="selCount" style="font-weight: bold">0</span>
                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                        </LayoutItemNestedControlCollection>

                                                                                                        <Paddings PaddingBottom="10px"></Paddings>

                                                                                                        <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                                                                    </dx:LayoutItem>
                                                                                                    <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                <table>
                                                                                                                    <tr>


                                                                                                                        <td>
                                                                                                                            <dx:ASPxButton ID="btnaddEmpToCourse" ClientInstanceName="btnaddEmpToCourse" runat="server" Text="ADD TO COURSE" Width="80" AutoPostBack="false" Image-IconID="iconbuilder_actions_add_svg_white_16x16">
                                                                                                                                <ClientSideEvents Click="_EmployeeListOnAdd" />
                                                                                                                            </dx:ASPxButton>
                                                                                                                        </td>
                                                                                                                    </tr>
                                                                                                                </table>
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
                                                                    <div class="col s12 l12 m12 xl8">

                                                                        <dx:ASPxGridView ID="_ElearningGridEmployeeAdd" ClientInstanceName="_ElearningGridEmployeeAdd" runat="server" AutoGenerateColumns="False" DataSourceID="_EmployeeInfoSQL" KeyFieldName="USER_ID" EnableCallbackAnimation="false">
                                                                            <SettingsPager Position="Bottom">
                                                                                <PageSizeItemSettings Items="10, 20, 50" />
                                                                            </SettingsPager>
                                                                            <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />
                                                                            <SettingsBehavior AllowEllipsisInText="false" />
                                                                            <Styles>
                                                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                                <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                                                <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>

                                                                            </Styles>
                                                                            <Toolbars>
                                                                                <dx:GridViewToolbar   Visible="true">
                                                                                    <Items>

                                                                                        <dx:GridViewToolbarItem>
                                                                                            <Template>
                                                                                                <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                </dx:ASPxButtonEdit>
                                                                                            </Template>

                                                                                        </dx:GridViewToolbarItem>
                                                                                        <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />


                                                                                    </Items>
                                                                                </dx:GridViewToolbar>
                                                                            </Toolbars>
                                                                            <Columns>
                                                                                <dx:GridViewCommandColumn ShowSelectCheckbox="True" Width="50px" Caption="SELECT"></dx:GridViewCommandColumn>
                                                                                <dx:GridViewDataColumn FieldName="FULLNAME" />
                                                                                <dx:GridViewDataColumn FieldName="EMP_NO" Caption="EMPLOYEE NUMBER" CellStyle-HorizontalAlign="Center"/>
                                                                                <dx:GridViewDataColumn FieldName="PLANTILLA" Caption="PLANTILLA" />
                                                                            </Columns>
                                                                            <ClientSideEvents SelectionChanged="grid_SelectionChanged" />
                                                                        </dx:ASPxGridView>
                                                                    </div>

                                                                </div>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>

                                                </Items>
                                            </dx:LayoutGroup>
                                        </Items>


                                    </dx:ASPxFormLayout>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>

                        <dx:TabPage Text="Student Information">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout6" CssClass="formLayout">
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="600" />
                                        <Items>
                                            <dx:LayoutGroup Caption="" ColCount="1" GroupBoxDecoration="Box" UseDefaultPaddings="false" Paddings-PaddingTop="10">


                                                <Paddings PaddingTop="10px"></Paddings>


                                                <GroupBoxStyle>
                                                    <Caption Font-Bold="true" Font-Size="14" />
                                                </GroupBoxStyle>

                                                <Items>
                                                    <dx:LayoutItem Caption="" CaptionStyle-Font-Size="Medium">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>

                                                                <div class="row">
                                                                    <div class="col s12 l8 m12 xl4">

                                                                        <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout7" CssClass="formLayout">
                                                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="600" />
                                                                            <Items>
                                                                                <dx:LayoutGroup Caption="" ColCount="1" GroupBoxDecoration="none" UseDefaultPaddings="false" Paddings-PaddingTop="10">


                                                                                    <Paddings PaddingTop="10px"></Paddings>


                                                                                    <GroupBoxStyle>
                                                                                        <Caption Font-Bold="true" Font-Size="14" />
                                                                                    </GroupBoxStyle>
                                                                                    <Items>



                                                                                        <dx:LayoutItem Caption="Course List" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top">
                                                                                            <LayoutItemNestedControlCollection>
                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                    <dx:ASPxComboBox ID="_EmployeeListSearchName" ClientInstanceName="_EmployeeListSearchName" runat="server" DataSourceID="_ELearningCourseName" TextField="COURSE_NAME" ValueField="COURSE_NAME" OnTextChanged="_EmployeeListSearchName_TextChanged">
                                                                                                        <ClientSideEvents SelectedIndexChanged="function(s, e) { OnCourseNameChanged(s); }" />
                                                                                                    </dx:ASPxComboBox>
                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                            </LayoutItemNestedControlCollection>

                                                                                            <Paddings PaddingBottom="10px"></Paddings>

                                                                                            <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                                                        </dx:LayoutItem>


                                                                                    </Items>


                                                                                </dx:LayoutGroup>


                                                                            </Items>

                                                                        </dx:ASPxFormLayout>


                                                                    </div>
                                                                    <div class="col s12 l12 m12 xl8">
                                                                        <dx:ASPxPageControl ID="ASPxPageControl6" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" TabPosition="top" ActiveTabIndex="0" EnableHierarchyRecreation="True" EnableTabScrolling="true">
                                                                            <TabPages>
                                                                                <dx:TabPage Text="Student Enrolled In Course">
                                                                                    <ContentCollection>
                                                                                        <dx:ContentControl>
                                                                                            <dx:ASPxCallbackPanel ID="SendMailCallBack" ClientInstanceName="SendMailCallBack" runat="server" OnCallback="SendMailCallBack_Callback">
                                                                                                <ClientSideEvents EndCallback="SendMailEndCallBack" />
                                                                                                <PanelCollection>
                                                                                                    <dx:PanelContent>
                                                                                                        <dx:ASPxCallbackPanel ID="_RemoveEmployee" ClientInstanceName="_RemoveEmployee" runat="server" OnCallback="_RemoveEmployee_Callback">
                                                                                                            <ClientSideEvents EndCallback="RemoveEmployeeEndCallBack" />
                                                                                                            <PanelCollection>
                                                                                                                <dx:PanelContent>

                                                                                                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout10" CssClass="formLayout">
                                                                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                                                                        <Items>
                                                                                                                            <dx:LayoutItem ShowCaption="False" Paddings-PaddingBottom="10">
                                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                                        <dx:ASPxGridView ID="_ElearningGridEmployeeSearch" ClientInstanceName="_ElearningGridEmployeeSearch" runat="server" AutoGenerateColumns="False" DataSourceID="_EmployeeSearch" KeyFieldName="ID" OnHtmlDataCellPrepared="_ElearningGridEmployeeSearch_HtmlDataCellPrepared">

                                                                                                                                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                                                                            </SettingsPager>
                                                                                                                                            <SettingsSearchPanel CustomEditorID="txtEmployeeSearch" Delay="1000" />
                                                                                                                                            <SettingsBehavior AllowEllipsisInText="false" />
                                                                                                                                            <Styles>
                                                                                                                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                                                                                                <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                                                                                                                <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>

                                                                                                                                            </Styles>
                                                                                                                                            <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" />
                                                                                                                                            <Toolbars>
                                                                                                                                                <dx:GridViewToolbar   Visible="true">
                                                                                                                                                    <Items>

                                                                                                                                                        <dx:GridViewToolbarItem>
                                                                                                                                                            <Template>
                                                                                                                                                                <dx:ASPxButtonEdit ID="txtEmployeeSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                                                                                </dx:ASPxButtonEdit>
                                                                                                                                                            </Template>

                                                                                                                                                        </dx:GridViewToolbarItem>
                                                                                                                                                        <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                                                                                        <dx:GridViewToolbarItem Command="ExportToXlsx" Text="Export To XLXS" DisplayMode="ImageWithText" />



                                                                                                                                                    </Items>
                                                                                                                                                </dx:GridViewToolbar>
                                                                                                                                            </Toolbars>
                                                                                                                                            <Columns>
                                                                                                                                                <dx:GridViewCommandColumn ShowSelectCheckbox="True" Width="50px" Caption="SELECT"></dx:GridViewCommandColumn>
                                                                                                                                                <dx:GridViewDataColumn FieldName="ID" Visible="false" />
                                                                                                                                                <dx:GridViewDataColumn FieldName="FULLNAME" />
                                                                                                                                                <dx:GridViewDataColumn FieldName="EMP_ID" Caption="Employee No" />
                                                                                                                                                <dx:GridViewDataColumn FieldName="STATUS" Caption="STATUS" />
                                                                                                                                            </Columns>
                                                                                                                                            <ClientSideEvents SelectionChanged="OnSendMailGrid" />

                                                                                                                                        </dx:ASPxGridView>
                                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                                            </dx:LayoutItem>
                                                                                                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                                        <table>
                                                                                                                                            <tr>
                                                                                                                                                <td>
                                                                                                                                                    <dx:ASPxButton ID="_EmployeeRemove" ClientInstanceName="_EmployeeRemove" runat="server" Text="REMOVE EMPLOYEES" Width="80" AutoPostBack="false" Image-IconID="iconbuilder_actions_removecircled_svg_white_16x16">
                                                                                                                                                        <ClientSideEvents Click="OnModalConfirmation" />
                                                                                                                                                    </dx:ASPxButton>
                                                                                                                                                    <asp:HiddenField ID="RemoveEmployeeHidden" ClientIDMode="Static" runat="server" />
                                                                                                                                                    <asp:HiddenField ID="SendMailValid" ClientIDMode="Static" runat="server" />
                                                                                                                                                    <dx:ASPxButton ID="_SendMassEmail" ClientInstanceName="_SendMassEmail" runat="server" Text="SEND EMAIL" Width="80" AutoPostBack="false" Image-IconID="outlookinspired_mailmerge_svg_white_16x16">
                                                                                                                                                        <ClientSideEvents Click="OnSendMailCLick" />
                                                                                                                                                    </dx:ASPxButton>
                                                                                                                                                    <asp:HiddenField ID="SendMail" ClientIDMode="Static" runat="server" />
                                                                                                                                                </td>
                                                                                                                                            </tr>
                                                                                                                                        </table>
                                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                                            </dx:LayoutItem>

                                                                                                                        </Items>
                                                                                                                    </dx:ASPxFormLayout>

                                                                                                                </dx:PanelContent>
                                                                                                            </PanelCollection>
                                                                                                        </dx:ASPxCallbackPanel>
                                                                                                    </dx:PanelContent>
                                                                                                </PanelCollection>
                                                                                            </dx:ASPxCallbackPanel>



                                                                                            <asp:SqlDataSource runat="server" ID="_EmployeeSearch" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>'></asp:SqlDataSource>


                                                                                        </dx:ContentControl>

                                                                                    </ContentCollection>
                                                                                </dx:TabPage>

                                                                                <dx:TabPage Text="Student Course Request">
                                                                                    <ContentCollection>
                                                                                        <dx:ContentControl>
                                                                                            <dx:ASPxCallbackPanel ID="_CourseRequestCallback" ClientInstanceName="_CourseRequestCallback" runat="server" OnCallback="_CourseRequestCallback_Callback">
                                                                                                <ClientSideEvents EndCallback="_CourseRequestEndCallback" />
                                                                                                <PanelCollection>
                                                                                                    <dx:PanelContent>

                                                                                                        <asp:HiddenField ID="_CourseRequestHidden" ClientIDMode="Static" runat="server" />
                                                                                                        <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout8" CssClass="formLayout">
                                                                                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                                                            <Items>

                                                                                                                <dx:LayoutItem ShowCaption="False" Paddings-PaddingBottom="10">
                                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                                            <dx:ASPxGridView ID="_CourseRequest" ClientInstanceName="_CourseRequest" runat="server" AutoGenerateColumns="False" DataSourceID="_CourseRequestSQL" KeyFieldName="ID" OnHtmlDataCellPrepared="_CourseRequest_HtmlDataCellPrepared" OnInit="_CourseRequest_Init">
                                                                                                                                <ClientSideEvents SelectionChanged="_CourseRequestGridChange" />
                                                                                                                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                                                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                                                                </SettingsPager>


                                                                                                                                <SettingsSearchPanel CustomEditorID="txtLearnSearch" Delay="1000" />
                                                                                                                                <SettingsBehavior AllowEllipsisInText="false" />
                                                                                                                                <Styles>
                                                                                                                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                                                                                    <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                                                                                                    <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>

                                                                                                                                </Styles>
                                                                                                                                <Toolbars>
                                                                                                                                    <dx:GridViewToolbar   Visible="true">
                                                                                                                                        <Items>

                                                                                                                                            <dx:GridViewToolbarItem>
                                                                                                                                                <Template>
                                                                                                                                                    <dx:ASPxButtonEdit ID="txtLearnSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                                                                    </dx:ASPxButtonEdit>
                                                                                                                                                </Template>



                                                                                                                                            </dx:GridViewToolbarItem>

                                                                                                                                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                                                                        </Items>
                                                                                                                                    </dx:GridViewToolbar>
                                                                                                                                </Toolbars>

                                                                                                                                <Columns>

                                                                                                                                    <dx:GridViewCommandColumn ShowSelectCheckbox="True" SelectAllCheckboxMode="None" VisibleIndex="0" Caption="SELECT "></dx:GridViewCommandColumn>
                                                                                                                                    <dx:GridViewDataTextColumn FieldName="ID" Visible="false" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                                                                                    <dx:GridViewDataTextColumn FieldName="COURSE_ID" Caption="COURSE NAME" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                                                                                                    <dx:GridViewDataTextColumn FieldName="EMP_ID" Caption="EMPLOYEE ID" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                                                                                                                    <dx:GridViewDataTextColumn FieldName="STATUS" VisibleIndex="7"></dx:GridViewDataTextColumn>
                                                                                                                                    <dx:GridViewDataTextColumn FieldName="UPLOADER_NAME" Caption="EMPLOYEE NAME" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                                                                                                                    <dx:GridViewDataTextColumn FieldName="UPLOADER_ID" Visible="false" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                                                                                                                    <dx:GridViewDataTextColumn FieldName="UPLOAD_DATE" Caption="REQUEST DATE" VisibleIndex="5"></dx:GridViewDataTextColumn>

                                                                                                                                </Columns>
                                                                                                                            </dx:ASPxGridView>
                                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                                    </LayoutItemNestedControlCollection>

                                                                                                                </dx:LayoutItem>

                                                                                                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                                            <table>
                                                                                                                                <tr>
                                                                                                                                    <td>
                                                                                                                                        <dx:ASPxButton ID="_CourseApprove" ClientInstanceName="_CourseApprove" runat="server" Text="APPROVE EMPLOYEES" Width="80" AutoPostBack="false" Image-IconID="outlookinspired_markcomplete_svg_white_16x16">
                                                                                                                                            <ClientSideEvents Click="_CourseApproveOnClick" />
                                                                                                                                        </dx:ASPxButton>
                                                                                                                                        <asp:HiddenField ID="HiddenFiledCourseApprove" ClientIDMode="Static" runat="server" />

                                                                                                                                    </td>
                                                                                                                                </tr>
                                                                                                                            </table>
                                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                                </dx:LayoutItem>

                                                                                                            </Items>
                                                                                                        </dx:ASPxFormLayout>

                                                                                                    </dx:PanelContent>
                                                                                                </PanelCollection>
                                                                                            </dx:ASPxCallbackPanel>


                                                                                        </dx:ContentControl>
                                                                                    </ContentCollection>
                                                                                </dx:TabPage>


                                                                            </TabPages>
                                                                        </dx:ASPxPageControl>
                                                                    </div>

                                                                </div>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>

                                                </Items>
                                            </dx:LayoutGroup>
                                        </Items>


                                    </dx:ASPxFormLayout>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>


                    </TabPages>

                    <ActiveTabStyle BackColor="#E2E2E2" Font-Bold="True"></ActiveTabStyle>
                </dx:ASPxPageControl>
            </div>
        </div>
    </div>
    <%-- POPUP CONFIRMATION MODAL --%>
    <dx:ASPxPopupControl ID="ConfirmationPopup" ClientInstanceName="ConfirmationPopup" runat="server"
        Width="320" Modal="True" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter"
        HeaderText="Confirmation" AllowDragging="True" PopupAnimationType="None" EnableViewState="False"
        AutoUpdatePosition="true" CloseAction="CloseButton">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <dx:ASPxPanel ID="Panel1" runat="server" DefaultButton="btOK">
                    <PanelCollection>
                        <dx:PanelContent runat="server">
                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout11" Width="100%" Height="100%">
                                <Items>
                                    <dx:LayoutItem Caption="Password" CaptionSettings-Location="Top" CaptionStyle-Font-Size="Larger">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxTextBox ID="tbPassword" runat="server" Width="100%" Password="True">
                                                </dx:ASPxTextBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>

                                    <dx:LayoutItem ShowCaption="False" Paddings-PaddingTop="19">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxButton ID="btOK" runat="server" Text="OK" Width="80px" AutoPostBack="False" Style="float: left; margin-right: 8px">
                                                </dx:ASPxButton>
                                                <dx:ASPxButton ID="btCancel" runat="server" Text="Cancel" Width="80px" AutoPostBack="False" Style="float: left; margin-right: 8px">
                                                    <ClientSideEvents Click="function(s,e){ ConfirmationPopup.Hide(); }" />
                                                </dx:ASPxButton>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                </Items>
                            </dx:ASPxFormLayout>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxPanel>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <asp:SqlDataSource runat="server" ID="_ELearningCourseName" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand='SELECT * FROM "ELEARNING_MAIN"'></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="_EmployeeInfoSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>'></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="_CourseRequestSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>'></asp:SqlDataSource>
    <script type="text/javascript" src="/ELearning/js/materialize.min.js"></script>
</asp:Content>
