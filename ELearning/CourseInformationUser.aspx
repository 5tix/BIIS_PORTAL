<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="CourseInformationUser.aspx.cs" Inherits="BIIS_PORTAL.ELearning.CourseinformationUser" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        var CourseName = null;
        function OnTopicListChange(_TopicList) {
            if (_SubTopicList.InCallback()) {
                CourseName = _TopicList.GetValue().toString();
                alert("0");
            }

            else {
                _SubTopicList.PerformCallback(_TopicList.GetValue().toString());
            }
            if ((_SubTopicList.GetItemCount() == 0) && (_TopicList.GetSelectedIndex() == (_TopicList.GetItemCount() - 1))) {
                $("#modalSubmit").val("1");
                txtnext.SetText('Submit');
                return;
            }
        }
        function OnTopicDescListChange(_SubTopicList) {
            $("#itemCount").val(_SubTopicList.GetItemCount());
            $("#itemCountIndex").val(_SubTopicList.GetSelectedIndex());
            _CourseTopicCallBack.PerformCallback(_SubTopicList.GetValue().toString());
            if ((_SubTopicList.GetSelectedIndex() == (_SubTopicList.GetItemCount() - 1)) && (_TopicList.GetSelectedIndex() == (_TopicList.GetItemCount() - 1))) {
                //alert(_SubTopicList.GetItemCount());
                $("#modalSubmit").val("1");
                txtnext.SetText('Submit');
                return;
            }
            else {
                $("#modalSubmit").val("0");
                txtnext.SetText('NEXT');
            }
        }


        function onModalClick() {
            if (_TopicList.GetSelectedIndex() < 0) {

            } else {
                if ($("#modalSubmit").val() == "1") {
                    _FeedBackModal.Show();
                }
                if (_SubTopicList.GetSelectedIndex() < (_SubTopicList.GetItemCount() - 1)) {
                    _SubTopicList.SetSelectedIndex(_SubTopicList.GetSelectedIndex() + 1);
                    _CourseTopicCallBack.PerformCallback(_SubTopicList.GetValue().toString());
                }
                else if (_SubTopicList.GetSelectedIndex() == (_SubTopicList.GetItemCount() - 1)) {

                    $("#modalSubmit").val("1");
                    txtnext.SetText('Submit');

                }
            }
        }

        function onBottonPrevClick() {

            if (_SubTopicList.GetSelectedIndex() > 0) {
                _SubTopicList.SetSelectedIndex(_SubTopicList.GetSelectedIndex() - 1);
                _CourseTopicCallBack.PerformCallback(_SubTopicList.GetValue().toString());
                $("#modalSubmit").val("0");
                txtnext.SetText('NEXT');
            }
        }
        function Modalclear() {
            _QuestionCallBack.PerformCallback();
            $('#txtanswer').val('');
            $('#txtanswer2').val('');
            $('#_email').val('');
            _suggestion.SetText('');
            $('#_suggestion').val('');

        }
        //MODAL JAVA SCRIPT
        function OnSubmitClick() {
            var TestVar = document.getElementById('_email').value;

            if (TestVar == "") {
                alert("Email is Required");
            } else {

                _FeedBackModal.PerformCallback();
            }


        }

        function ModalEndCallBack() {


            OnSubmitModal.Show();



        }
        function ResultOnpopUp() {

            ResultCallback.PerformCallback();
        }

        function OnCompleteClick() {

            $('#txtanswer').val('');
            $('#txtanswer2').val('');
            OnSubmitModal.Hide();
            _FeedBackModal.Hide();

        }
        function onButtonClick(s, e) {

            var indexTab = (feedbackpagecontrol.GetActiveTab()).index;
            var tabName = (feedbackpagecontrol.GetActiveTab()).name;
            if (ASPxClientEdit.ValidateGroup(tabName))
                feedbackpagecontrol.SetActiveTab(feedbackpagecontrol.GetTab(indexTab + 1));
        }

        function isEndedCallBack() {
            alert("SHIT");

        }

        function onPopupClose() {

            close();
        }
        function StillOnline() {
            _StudentList.Refresh();
            commentRefresh.PerformCallback();
        }

        function onCommentClick() {
            commentCallback.PerformCallback();
        }
        function LoadingPanelCallback() {
            ASPxLoadingPanel.Show();
        }
        function LoadingPanelEnd() {
            ASPxLoadingPanel.Hide();
        }

        window.addEventListener('onbeforeunload', function (e) {
            isOnlineStatus.PerformCallback();
            //e.preventDefault();
            //e.returnValue = '';
        });
        $(window).on('unload', function () {

            isOnlineStatus.PerformCallback();

        });

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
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
    <dx:ASPxCallback ID="isOnlineStatus" ClientInstanceName="isOnlineStatus" runat="server" OnCallback="isOnlineStatus_Callback">
    </dx:ASPxCallback>
    <asp:HiddenField ID="asnwer1" ClientIDMode="Static" runat="server" />
    <asp:HiddenField ID="asnwer2" ClientIDMode="Static" runat="server" />
    <asp:HiddenField ID="modalComplete" ClientIDMode="Static" runat="server" />
    <asp:HiddenField ID="modalSubmit" ClientIDMode="Static" runat="server" />
    <asp:HiddenField ID="sqlcount" ClientIDMode="Static" runat="server" />
    <dx:ASPxHiddenField ID="hiddenpassword" ClientInstanceName="hiddenpassword" runat="server"></dx:ASPxHiddenField>
    <dx:ASPxCallback ID="isEndedCallback" ClientInstanceName="isEndedCallback" runat="server" OnCallback="isEndedCallback_Callback">
        <ClientSideEvents EndCallback="isEndedCallBack" />
    </dx:ASPxCallback>

    <div class="1">
        <div class="row">
            <div class="col s12 l12 m12 xl12">

                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout3" CssClass="formLayout">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="600" />
                    <Items>

                        <dx:LayoutItem ShowCaption="False" Width="100%">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">

                                    <asp:HiddenField ID="itemCount" ClientIDMode="Static" runat="server" />
                                    <asp:HiddenField ID="itemCountIndex" ClientIDMode="Static" runat="server" />
                                    <dx:ASPxLabel ID="_WEBTITLE" runat="server" Text="" Font-Bold="true" Font-Size="35"></dx:ASPxLabel>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutGroup Caption="" ColCount="1" GroupBoxDecoration="HeadingLine" UseDefaultPaddings="false" Paddings-PaddingTop="10">
                            <Paddings PaddingTop="10px"></Paddings>
                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="14" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem Caption="" CaptionStyle-Font-Size="Medium" Paddings-PaddingBottom="10">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <div class="row">
                                                <div class="col s12 l8 m12 xl8">
                                                    <dx:ASPxFormLayout ID="formLayout" runat="server" AlignItemCaptionsInAllGroups="True" UseDefaultPaddings="false">
                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="500" />
                                                        <Items>
                                                            <dx:LayoutItem Caption="Select Module" CaptionStyle-Font-Size="Medium" Width="33%">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">

                                                                        <dx:ASPxComboBox ID="_TopicList" ClientInstanceName="_TopicList" runat="server" DataSourceID="CourseListSQL" TextField="TOPIC_NAME" ValueField="TOPIC_NAME">
                                                                            <ClientSideEvents SelectedIndexChanged="function(s, e) { OnTopicListChange(s); }" />
                                                                        </dx:ASPxComboBox>

                                                                        <asp:SqlDataSource runat="server" ID="CourseListSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>'></asp:SqlDataSource>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>

                                                                <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem Caption="Select Topic" CaptionStyle-Font-Size="Medium" Width="33%" Paddings-PaddingBottom="10">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                                                        <dx:ASPxComboBox ID="_SubTopicList" ClientInstanceName="_SubTopicList" runat="server" EnableCallbackMode="true" OnCallback="_SubTopicList_Callback" DataSourceID="_SubTopicListSQL" TextField="TOPIC_DESC" ValueField="TOPIC_DESC">
                                                                            <ClientSideEvents SelectedIndexChanged="function(s, e) { OnTopicDescListChange(s); }" />

                                                                        </dx:ASPxComboBox>

                                                                        <asp:SqlDataSource runat="server" ID="_SubTopicListSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>'></asp:SqlDataSource>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>

                                                                <Paddings PaddingBottom="10px"></Paddings>

                                                                <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem ShowCaption="False" Width="10%">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">

                                                                        <dx:ASPxButton ID="txtprev" ClientInstanceName="txtprev" runat="server" Text="Prev" AutoPostBack="false" Height="53px">
                                                                            <ClientSideEvents Click="onBottonPrevClick" />
                                                                        </dx:ASPxButton>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem ShowCaption="False" Width="10%">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                                                        <dx:ASPxButton ID="txtnext" ClientInstanceName="txtnext" runat="server" Text="Next" AutoPostBack="false" Height="53px">
                                                                            <ClientSideEvents Click="onModalClick" />
                                                                        </dx:ASPxButton>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                        </Items>

                                                        <Items>
                                                            <dx:LayoutItem ShowCaption="False" Width="100%">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                                                        <dx:ASPxCallbackPanel ID="_CourseTopicCallBack" ClientInstanceName="_CourseTopicCallBack" runat="server" OnCallback="_CourseTopicCallBack_Callback" EnableCallbackAnimation="true">
                                                                            <Images>
                                                                                <LoadingPanel Height="50px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                            </Images>
                                                                            <SettingsLoadingPanel ImagePosition="Top" Enabled="false" />
                                                                            <ClientSideEvents BeginCallback="LoadingPanelCallback" EndCallback="LoadingPanelEnd" />
                                                                            <PanelCollection>
                                                                                <dx:PanelContent>
                                                                                    <asp:DataList ID="VideoDataList" Visible="true" runat="server" AutoGenerateColumns="false">
                                                                                        <ItemTemplate>
                                                                                            <video class="responsive-video" id="VideoPlayer" src='<%# Eval("Id", "HTTPHandler/File.ashx?Id={0}") %>'
                                                                                                width="100%" height="150%" preload="metadata" autoplay="autoplay" controls="controls" />
                                                                                        </ItemTemplate>
                                                                                    </asp:DataList>

                                                                                    <%-- <div class="row col s12 l12 m12" style="overflow: scroll; height: auto; max-height:500px; width: auto ;max-width:inherit">
                                                    <uc:PdfViewer ID="viewer" runat="server" />
                                                </div>--%>
                                                                                    <%--    <div>
                                                    <asp:Literal ID="ltEmbed" runat="server" />
                                                </div>--%>

                                                                                    <div class="col s12 l12 m12 xl8" style="width: 100%">
                                                                                        <asp:Literal ID="ltEmbed" runat="server" />
                                                                                    </div>
                                                                                    <asp:DataList ID="FileDataList" Visible="true" runat="server" AutoGenerateColumns="false">

                                                                                        <ItemTemplate>
                                                                                            <%--   <dx:ASPxWebDocumentViewer ID="FileDocumentList" ClientInstanceName="FileDocumentList" runat="server">
                                                        </dx:ASPxWebDocumentViewer>--%>
                                                                                            <%-- <asp:Literal ID="ltEmbed" ClientIDMode="AutoID" runat="server" />--%>
                                                                                        </ItemTemplate>
                                                                                    </asp:DataList>
                                                                                </dx:PanelContent>
                                                                            </PanelCollection>
                                                                        </dx:ASPxCallbackPanel>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                        </Items>
                                                    </dx:ASPxFormLayout>
                                                </div>
                                                <div class="col s12 l4 m12 xl4">

                                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout1" CssClass="formLayout">
                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="500" />
                                                        <Items>

                                                            <dx:LayoutItem Caption="ENROLLED STUDENTS" CaptionStyle-Font-Size="X-Large" Paddings-PaddingBottom="10">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>

                                                                <Paddings PaddingBottom="10px"></Paddings>

                                                                <CaptionStyle Font-Size="X-Large"></CaptionStyle>
                                                            </dx:LayoutItem>

                                                            <dx:LayoutItem ShowCaption="False" Paddings-PaddingBottom="10">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxGridView ID="_StudentList" ClientInstanceName="_StudentList" runat="server" DataSourceID="_StudentCourseList" AutoGenerateColumns="False" OnBeforePerformDataSelect="_StudentList_BeforePerformDataSelect" OnHtmlDataCellPrepared="_StudentList_HtmlDataCellPrepared" Width="100%">
                                                                            <SettingsLoadingPanel Mode="Disabled" />
                                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                            <SettingsBehavior AllowEllipsisInText="true" />
                                                                            <SettingsPopup>
                                                                                <HeaderFilter MinHeight="140px"></HeaderFilter>
                                                                            </SettingsPopup>
                                                                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                            </SettingsPager>
                                                                            <Columns>
                                                                                <dx:GridViewDataTextColumn FieldName="EMP_ID" Caption="EMPLOYEE NO" VisibleIndex="0" Visible="true" AdaptivePriority="2"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="FULLNAME" VisibleIndex="1" AdaptivePriority="0"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="ISONLINE" Caption="STATUS" VisibleIndex="3" AdaptivePriority="1">
                                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                </dx:GridViewDataTextColumn>
                                                                            </Columns>
                                                                            <Styles>
                                                                                <Header Font-Bold="false" HorizontalAlign="Center"></Header>
                                                                                <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                                                <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>

                                                                            </Styles>
                                                                        </dx:ASPxGridView>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>

                                                                <Paddings PaddingBottom="10px"></Paddings>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem ShowCaption="False" Paddings-PaddingBottom="10">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxCallbackPanel ID="commentCallback" ClientInstanceName="commentCallback" runat="server" Width="100%" OnCallback="commentCallback_Callback" Height="300px" FixedPositionOverlap="true">
                                                                            <SettingsLoadingPanel Enabled="false" />
                                                                            <PanelCollection>
                                                                                <dx:PanelContent>
                                                                                    <dx:ASPxRoundPanel ID="trainingcommnets" ClientInstanceName="trainingcommnets" HeaderText="Training Comment Section" runat="server" Width="100%" AllowCollapsingByHeaderClick="true" Font-Size="13" Font-Bold="true" ShowCollapseButton="true" Collapsed="true">
                                                                                        <PanelCollection>
                                                                                            <dx:PanelContent>
                                                                                                <dx:ASPxMemo ID="commentMemo" ClientInstanceName="commentMemo" runat="server" Width="100%" Height="100px">
                                                                                                </dx:ASPxMemo>
                                                                                                <table>
                                                                                                    <tr>
                                                                                                        <td style="padding-top: 10px">
                                                                                                            <dx:ASPxButton ID="commentTxt" ClientInstanceName="Comment" Text="Comment" runat="server" Width="80" AutoPostBack="false" Image-IconID="outlookinspired_markcomplete_svg_white_16x16">
                                                                                                                <ClientSideEvents Click="onCommentClick" />
                                                                                                            </dx:ASPxButton>
                                                                                                        </td>
                                                                                                    </tr>
                                                                                                </table>
                                                                                                <div style="overflow: auto; max-height: 200px; width: 100%; overflow-x: auto">
                                                                                                    <dx:ASPxCallbackPanel ID="commentRefresh" ClientInstanceName="commentRefresh" runat="server" OnCallback="commentRefresh_Callback">
                                                                                                        <SettingsLoadingPanel Enabled="false" />
                                                                                                        <PanelCollection>
                                                                                                            <dx:PanelContent>
                                                                                                                <asp:DataList ID="CommentList" Visible="true" runat="server" AutoGenerateColumns="false" ItemStyle-Wrap="true">
                                                                                                                    <ItemTemplate>
                                                                                                                        <div style="padding: 0px;">
                                                                                                                            <div class="col s12">
                                                                                                                                <div class="card">

                                                                                                                                    <table class="templateTable" style="border: none; width: 100%">

                                                                                                                                        <tr>
                                                                                                                                            <td style="border: none; padding: 5px 5px"><%# Eval("UPLOADER_NAME") %>
                                                                                                                                            </td>

                                                                                                                                        </tr>
                                                                                                                                        <tr>
                                                                                                                                            <td style="border: none; padding: 5px 40px; font-weight: normal"><%# Eval("COURSE_COMMENT") %>
                                                                                                                                            </td>

                                                                                                                                        </tr>
                                                                                                                                        <tr style="text-align: right">
                                                                                                                                            <td style="border: none; padding: 5px 5px; text-align: right"><%# Eval("UPLOAD_TIME")%>
                                                                                                                                            </td>
                                                                                                                                        </tr>


                                                                                                                                    </table>
                                                                                                                                </div>
                                                                                                                            </div>
                                                                                                                        </div>

                                                                                                                        </div>
                                                                                                                    </ItemTemplate>
                                                                                                                </asp:DataList>
                                                                                                            </dx:PanelContent>
                                                                                                        </PanelCollection>
                                                                                                    </dx:ASPxCallbackPanel>

                                                                                                </div>

                                                                                            </dx:PanelContent>
                                                                                        </PanelCollection>
                                                                                    </dx:ASPxRoundPanel>
                                                                                </dx:PanelContent>
                                                                            </PanelCollection>
                                                                        </dx:ASPxCallbackPanel>

                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>

                                                                <Paddings PaddingBottom="10px"></Paddings>
                                                            </dx:LayoutItem>
                                                        </Items>

                                                    </dx:ASPxFormLayout>

                                                </div>
                                            </div>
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
        </div>
        <%--     POP UP MODAL--%>
    </div>
    <div class="1">
        <div class="row">
            <div class="col s12 l12 m12 xl12">

                <dx:ASPxPopupControl ID="_FeedBackModal" ClientInstanceName="_FeedBackModal" runat="server" CloseAction="CloseButton" PopupVerticalAlign="WindowCenter" Modal="true" PopupHorizontalAlign="WindowCenter" HeaderText="FeedBack Form" AllowDragging="true">
                    <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" MaxWidth="700px" />
                    <ClientSideEvents PopUp="Modalclear" EndCallback="ModalEndCallBack" />
                    <ContentCollection>
                        <dx:PopupControlContentControl runat="server">

                            <dx:ASPxCallbackPanel ID="_QuestionCallBack" ClientInstanceName="_QuestionCallBack" runat="server" OnCallback="_QuestionCallBack_Callback">
                                <PanelCollection>
                                    <dx:PanelContent>
                                        <dx:ASPxPageControl ID="feedbackpagecontrol" ClientInstanceName="feedbackpagecontrol" runat="server" TabAlign="Justify" ActiveTabIndex="0" EnableTabScrolling="true" Width="100%" ShowTabs="false">
                                            <TabPages>
                                                <dx:TabPage Text="Feed Back" Name="Tabfeed">
                                                    <ContentCollection>
                                                        <dx:ContentControl>
                                                            <dx:ASPxFormLayout ID="ASPxFormLayout2" runat="server" Width="100%" Height="100%">
                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="500" />
                                                                <Items>

                                                                    <dx:LayoutGroup Caption="Please eveluate the course by filling up this form: This is Required to Finish The Course" ColCount="2" GroupBoxDecoration="HeadingLine" UseDefaultPaddings="false" Paddings-PaddingTop="10">


                                                                        <Paddings PaddingTop="10px"></Paddings>


                                                                        <GroupBoxStyle>
                                                                            <Caption Font-Bold="true" Font-Size="14" />
                                                                        </GroupBoxStyle>
                                                                        <Items>

                                                                            <dx:LayoutItem CaptionStyle-Font-Size="Medium" CaptionStyle-ForeColor="#000000" ShowCaption="False">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                                                                        <dx:ASPxLabel runat="server" Text="The Topic For webinar is usefull in my line of work" Font-Size="12"></dx:ASPxLabel>
                                                                                        <dx:ASPxRadioButtonList runat="server" ClientInstanceName="_rateBotton" ID="r1" Font-Size="medium" ValidationSettings-RequiredField-IsRequired="true">
                                                                                            <ValidationSettings SetFocusOnError="true" ValidationGroup="Tabfeed">
                                                                                                <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                            </ValidationSettings>
                                                                                            <Items>
                                                                                                <dx:ListEditItem Text="Strongy Agree" Value="5"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Agree" Value="4"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Neutral" Value="3"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Disagree" Value="2"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Strongly Disagress" Value="1"></dx:ListEditItem>
                                                                                            </Items>

                                                                                            <Border BorderStyle="None"></Border>

                                                                                        </dx:ASPxRadioButtonList>


                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem ShowCaption="False">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                                                                        <dx:ASPxLabel runat="server" Text="The webinar helped me bridge the gap between 'what i do not know' and what i should know" Font-Size="12"></dx:ASPxLabel>
                                                                                        <dx:ASPxRadioButtonList ID="r2" ClientInstanceName="_rateBotton1" runat="server" Border-BorderStyle="None" RepeatLayout="Table" Font-Size="medium">
                                                                                            <ValidationSettings SetFocusOnError="true" ValidationGroup="Tabfeed">
                                                                                                <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                            </ValidationSettings>
                                                                                            <Items>
                                                                                                <dx:ListEditItem Text="Strongy Agree" Value="5"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Agree" Value="4"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Neutral" Value="3"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Disagree" Value="2"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Strongly Disagress" Value="1"></dx:ListEditItem>
                                                                                            </Items>
                                                                                        </dx:ASPxRadioButtonList>

                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>



                                                                        </Items>
                                                                    </dx:LayoutGroup>
                                                                    <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                                                        <LayoutItemNestedControlCollection>
                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                <table>
                                                                                    <tr>
                                                                                        <td>
                                                                                            <dx:ASPxButton ID="tblnext" ClientInstanceName="tblnext" runat="server" Text="NEXT" Width="100px" AutoPostBack="false" Image-IconID="iconbuilder_actions_send_svg_white_16x16" ValidationGroup="Tabfeed">
                                                                                                <ClientSideEvents Click="onButtonClick" />
                                                                                            </dx:ASPxButton>
                                                                                            <dx:ASPxValidationSummary ID="validSummaryPersonal" runat="server" ValidationGroup="Tabfeed">
                                                                                            </dx:ASPxValidationSummary>

                                                                                        </td>
                                                                                    </tr>
                                                                                </table>
                                                                            </dx:LayoutItemNestedControlContainer>
                                                                        </LayoutItemNestedControlCollection>
                                                                    </dx:LayoutItem>

                                                                </Items>
                                                            </dx:ASPxFormLayout>
                                                        </dx:ContentControl>
                                                    </ContentCollection>
                                                </dx:TabPage>
                                                <dx:TabPage Text="" Name="Tabfeed">
                                                    <ContentCollection>
                                                        <dx:ContentControl>
                                                            <dx:ASPxFormLayout ID="ASPxFormLayout5" runat="server" Width="100%" Height="100%">
                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="500" />
                                                                <Items>

                                                                    <dx:LayoutGroup Caption="Please eveluate the course by filling up this form: This is Required to Finish The Course" ColCount="2" GroupBoxDecoration="HeadingLine" UseDefaultPaddings="false" Paddings-PaddingTop="10">


                                                                        <Paddings PaddingTop="10px"></Paddings>


                                                                        <GroupBoxStyle>
                                                                            <Caption Font-Bold="true" Font-Size="14" />
                                                                        </GroupBoxStyle>
                                                                        <Items>

                                                                            <dx:LayoutItem CaptionStyle-Font-Size="Medium" CaptionStyle-ForeColor="#000000" ShowCaption="False">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                                                                        <dx:ASPxLabel runat="server" Text="The duration of the webinar was" Font-Size="12"></dx:ASPxLabel>
                                                                                        <dx:ASPxRadioButtonList runat="server" ClientInstanceName="_rateBotton" ID="r3" Font-Size="medium">
                                                                                            <ValidationSettings SetFocusOnError="true" ValidationGroup="Tabfeed">
                                                                                                <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                            </ValidationSettings>
                                                                                            <Items>
                                                                                                <dx:ListEditItem Text="Too Short" Value="1"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Appropriate for the topic" Value="2"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Too Long" Value="3"></dx:ListEditItem>

                                                                                            </Items>

                                                                                            <Border BorderStyle="None"></Border>
                                                                                        </dx:ASPxRadioButtonList>


                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem ShowCaption="False">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                                                                        <dx:ASPxLabel runat="server" Text="The presenter was prepared and well-organized" Font-Size="12"></dx:ASPxLabel>
                                                                                        <dx:ASPxRadioButtonList ID="r4" ClientInstanceName="_rateBotton" runat="server" Border-BorderStyle="None" RepeatLayout="Table" Font-Size="medium">
                                                                                            <ValidationSettings SetFocusOnError="true" ValidationGroup="Tabfeed">
                                                                                                <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                            </ValidationSettings>
                                                                                            <Items>
                                                                                                <dx:ListEditItem Text="Strongy Agree" Value="5"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Agree" Value="4"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Neutral" Value="3"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Disagree" Value="2"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Strongly Disagress" Value="1"></dx:ListEditItem>
                                                                                            </Items>
                                                                                        </dx:ASPxRadioButtonList>

                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>



                                                                        </Items>
                                                                    </dx:LayoutGroup>
                                                                    <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                                                        <LayoutItemNestedControlCollection>
                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                <table>
                                                                                    <tr>
                                                                                        <td>
                                                                                            <dx:ASPxButton ID="tblnext3" ClientInstanceName="tblnext" runat="server" Text="NEXT" Width="100px" AutoPostBack="false" Image-IconID="iconbuilder_actions_send_svg_white_16x16" ValidationGroup="Tabfeed">
                                                                                                <ClientSideEvents Click="onButtonClick" />
                                                                                            </dx:ASPxButton>
                                                                                            <dx:ASPxValidationSummary ID="AutoValidateSummary" runat="server" ValidationGroup="Tabfeed">
                                                                                            </dx:ASPxValidationSummary>

                                                                                        </td>
                                                                                    </tr>
                                                                                </table>
                                                                            </dx:LayoutItemNestedControlContainer>
                                                                        </LayoutItemNestedControlCollection>
                                                                    </dx:LayoutItem>

                                                                </Items>
                                                            </dx:ASPxFormLayout>
                                                        </dx:ContentControl>
                                                    </ContentCollection>
                                                </dx:TabPage>
                                                <dx:TabPage Text="" Name="Tabfeed">
                                                    <ContentCollection>
                                                        <dx:ContentControl>
                                                            <dx:ASPxFormLayout ID="ASPxFormLayout6" runat="server" Width="100%" Height="100%">
                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="500" />
                                                                <Items>

                                                                    <dx:LayoutGroup Caption="Please eveluate the course by filling up this form: This is Required to Finish The Course" ColCount="2" GroupBoxDecoration="HeadingLine" UseDefaultPaddings="false" Paddings-PaddingTop="10">


                                                                        <Paddings PaddingTop="10px"></Paddings>


                                                                        <GroupBoxStyle>
                                                                            <Caption Font-Bold="true" Font-Size="14" />
                                                                        </GroupBoxStyle>
                                                                        <Items>

                                                                            <dx:LayoutItem CaptionStyle-Font-Size="Medium" CaptionStyle-ForeColor="#000000" ShowCaption="False">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                                                                        <dx:ASPxLabel runat="server" Text="The presenter was knowledgeable about the course material" Font-Size="12"></dx:ASPxLabel>
                                                                                        <dx:ASPxRadioButtonList runat="server" ClientInstanceName="_rateBotton" ID="r5" Font-Size="medium">
                                                                                            <ValidationSettings SetFocusOnError="true" ValidationGroup="Tabfeed">
                                                                                                <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                            </ValidationSettings>
                                                                                            <Items>
                                                                                                <dx:ListEditItem Text="Strongy Agree" Value="5"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Agree" Value="4"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Neutral" Value="3"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Disagree" Value="2"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Strongly Disagress" Value="1"></dx:ListEditItem>
                                                                                            </Items>

                                                                                            <Border BorderStyle="None"></Border>
                                                                                        </dx:ASPxRadioButtonList>


                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem ShowCaption="False">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                                                                        <dx:ASPxLabel runat="server" Text="The visual aids used were effective for learning" Font-Size="12"></dx:ASPxLabel>
                                                                                        <dx:ASPxRadioButtonList ID="r6" ClientInstanceName="_rateBotton" runat="server" Border-BorderStyle="None" RepeatLayout="Table" Font-Size="medium">
                                                                                            <ValidationSettings SetFocusOnError="true" ValidationGroup="Tabfeed">
                                                                                                <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                            </ValidationSettings>
                                                                                            <Items>
                                                                                                <dx:ListEditItem Text="Strongy Agree" Value="5"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Agree" Value="4"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Neutral" Value="3"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Disagree" Value="2"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Strongly Disagress" Value="1"></dx:ListEditItem>
                                                                                            </Items>
                                                                                        </dx:ASPxRadioButtonList>

                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>



                                                                        </Items>
                                                                    </dx:LayoutGroup>
                                                                    <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                                                        <LayoutItemNestedControlCollection>
                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                <table>
                                                                                    <tr>
                                                                                        <td>
                                                                                            <dx:ASPxButton ID="tblnext2" ClientInstanceName="tblnext" runat="server" Text="NEXT" Width="100px" AutoPostBack="false" Image-IconID="iconbuilder_actions_send_svg_white_16x16" ValidationGroup="Tabfeed">
                                                                                                <ClientSideEvents Click="onButtonClick" />
                                                                                            </dx:ASPxButton>
                                                                                            <dx:ASPxValidationSummary ID="Validate3" runat="server" ValidationGroup="Tabfeed">
                                                                                            </dx:ASPxValidationSummary>

                                                                                        </td>
                                                                                    </tr>
                                                                                </table>
                                                                            </dx:LayoutItemNestedControlContainer>
                                                                        </LayoutItemNestedControlCollection>
                                                                    </dx:LayoutItem>
                                                                </Items>
                                                            </dx:ASPxFormLayout>
                                                        </dx:ContentControl>
                                                    </ContentCollection>
                                                </dx:TabPage>
                                                <dx:TabPage Text="" Name="Tabfeed">
                                                    <ContentCollection>
                                                        <dx:ContentControl>
                                                            <dx:ASPxFormLayout ID="ASPxFormLayout7" runat="server" Width="100%" Height="100%">
                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="500" />
                                                                <Items>

                                                                    <dx:LayoutGroup Caption="Please eveluate the course by filling up this form: This is Required to Finish The Course" ColCount="2" GroupBoxDecoration="HeadingLine" UseDefaultPaddings="false" Paddings-PaddingTop="10">


                                                                        <Paddings PaddingTop="10px"></Paddings>


                                                                        <GroupBoxStyle>
                                                                            <Caption Font-Bold="true" Font-Size="14" />
                                                                        </GroupBoxStyle>
                                                                        <Items>

                                                                            <dx:LayoutItem CaptionStyle-Font-Size="Medium" CaptionStyle-ForeColor="#000000" ShowCaption="False">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                                                                        <dx:ASPxLabel runat="server" Text="The training faceilitators were responsive in addressing concerns on the webinar" Font-Size="12"></dx:ASPxLabel>
                                                                                        <dx:ASPxRadioButtonList runat="server" ClientInstanceName="_rateBotton" ID="r7" Font-Size="medium">
                                                                                            <ValidationSettings SetFocusOnError="true" ValidationGroup="Tabfeed">
                                                                                                <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                            </ValidationSettings>
                                                                                            <Items>
                                                                                                <dx:ListEditItem Text="Strongy Agree" Value="5"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Agree" Value="4"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Neutral" Value="3"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Disagree" Value="2"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Strongly Disagress" Value="1"></dx:ListEditItem>
                                                                                            </Items>

                                                                                            <Border BorderStyle="None"></Border>
                                                                                        </dx:ASPxRadioButtonList>


                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem ShowCaption="False">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                                                                        <dx:ASPxLabel runat="server" Text="Overall, I am satistified with the training presentation" Font-Size="12"></dx:ASPxLabel>
                                                                                        <dx:ASPxRadioButtonList ID="r8" ClientInstanceName="_rateBotton" runat="server" Border-BorderStyle="None" RepeatLayout="Table" Font-Size="medium">
                                                                                            <ValidationSettings SetFocusOnError="true" ValidationGroup="Tabfeed">
                                                                                                <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                            </ValidationSettings>
                                                                                            <Items>
                                                                                                <dx:ListEditItem Text="Strongy Agree" Value="5"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Agree" Value="4"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Neutral" Value="3"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Disagree" Value="2"></dx:ListEditItem>
                                                                                                <dx:ListEditItem Text="Strongly Disagress" Value="1"></dx:ListEditItem>
                                                                                            </Items>
                                                                                        </dx:ASPxRadioButtonList>

                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>



                                                                        </Items>
                                                                    </dx:LayoutGroup>
                                                                    <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                                                        <LayoutItemNestedControlCollection>
                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                <table>
                                                                                    <tr>
                                                                                        <td>
                                                                                            <dx:ASPxButton ID="tblnext1" ClientInstanceName="tblnext" runat="server" Text="NEXT" Width="100px" AutoPostBack="false" Image-IconID="iconbuilder_actions_send_svg_white_16x16" ValidationGroup="Tabfeed">
                                                                                                <ClientSideEvents Click="onButtonClick" />
                                                                                            </dx:ASPxButton>
                                                                                            <dx:ASPxValidationSummary ID="Validate4" runat="server" ValidationGroup="Tabfeed">
                                                                                            </dx:ASPxValidationSummary>
                                                                                        </td>
                                                                                    </tr>
                                                                                </table>
                                                                            </dx:LayoutItemNestedControlContainer>
                                                                        </LayoutItemNestedControlCollection>
                                                                    </dx:LayoutItem>
                                                                </Items>
                                                            </dx:ASPxFormLayout>
                                                        </dx:ContentControl>
                                                    </ContentCollection>
                                                </dx:TabPage>
                                                <dx:TabPage Text="Information" Name="Tabfeed">
                                                    <ContentCollection>
                                                        <dx:ContentControl>

                                                            <dx:ASPxFormLayout ID="_ModalLayout" runat="server" Width="100%" Height="100%">
                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="500" />
                                                                <Items>

                                                                    <dx:LayoutGroup Caption="Please eveluate the course by filling up this form: This is Required to Finish The Course" ColCount="2" GroupBoxDecoration="HeadingLine" UseDefaultPaddings="false" Paddings-PaddingTop="10">


                                                                        <Paddings PaddingTop="10px"></Paddings>


                                                                        <GroupBoxStyle>
                                                                            <Caption Font-Bold="true" Font-Size="14" />
                                                                        </GroupBoxStyle>
                                                                        <Items>


                                                                            <dx:LayoutItem Caption="Email" CaptionStyle-Font-Size="Medium" Width="50%" CaptionStyle-ForeColor="#000000" CaptionSettings-Location="Top">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                                                                        <asp:TextBox ID="_email" ClientIDMode="Static" runat="server" ValidationGroup="Tabfeed">
                                                                                        </asp:TextBox>

                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem Caption="Comments or Suggestion" CaptionStyle-Font-Size="Medium" Width="100%" CaptionStyle-ForeColor="#000000" CaptionSettings-Location="Top">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                                                                        <dx:ASPxMemo ID="_suggestion" ClientInstanceName="_suggestion" ClientIDMode="Static" runat="server" Height="100px">
                                                                                            <ValidationSettings SetFocusOnError="true" ValidationGroup="Tabfeed">
                                                                                                <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                            </ValidationSettings>
                                                                                        </dx:ASPxMemo>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>

                                                                            <dx:LayoutItem ShowCaption="False" Width="10%" Paddings-PaddingTop="10px">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                                                                        <dx:ASPxButton ID="txtSubmit" ClientInstanceName="txtSubmit" runat="server" Text="Submit" AutoPostBack="false" Image-IconID="arrows_doubleprev_svg_white_16x16" ValidationGroup="Tabfeed">
                                                                                            <ClientSideEvents Click="OnSubmitClick" />
                                                                                        </dx:ASPxButton>
                                                                                        <dx:ASPxValidationSummary ID="validate5" runat="server" ValidationGroup="Tabfeed">
                                                                                        </dx:ASPxValidationSummary>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem ShowCaption="False" Width="10%" Paddings-PaddingTop="10px">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                                                                        <dx:ASPxButton ID="txtCancel" ClientInstanceName="txtCancel" runat="server" Text="Cancel" AutoPostBack="false" Image-IconID="arrows_doublenext_svg_white_16x16">
                                                                                            <ClientSideEvents Click="function(s, e) { _FeedBackModal.Hide(); }" />
                                                                                        </dx:ASPxButton>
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
                                        </dx:ASPxPageControl>

                                    </dx:PanelContent>
                                </PanelCollection>
                            </dx:ASPxCallbackPanel>
                        </dx:PopupControlContentControl>
                    </ContentCollection>
                </dx:ASPxPopupControl>
            </div>
            <dx:ASPxPopupControl ClientInstanceName="OnSubmitModal" Width="150px"
                MaxWidth="200px" MinWidth="150px" ID="OnSubmitModal"
                ShowFooter="True" Height="100%" FooterText="" HeaderText="FeedBack Result"
                runat="server" EnableViewState="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" Modal="true" AllowDragging="true" AllowResize="true">
                <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" />
                <ClientSideEvents PopUp="ResultOnpopUp" />
                <ContentCollection>
                    <dx:PopupControlContentControl runat="server">
                        <dx:ASPxCallbackPanel ID="ResultCallback" ClientInstanceName="ResultCallback" runat="server" OnCallback="ResultCallback_Callback">
                            <PanelCollection>
                                <dx:PanelContent>

                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout4" CssClass="formLayout" ColumnCount="1">
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="400" />
                                        <Items>
                                  
                                            <dx:LayoutItem ShowCaption="False" Paddings-PaddingTop="10px">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                                        <dx:ASPxLabel ID="resultlbl" runat="server" Font-Bold="true" Font-Size="X-Large"></dx:ASPxLabel>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>

                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Left" Width="100%">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <table>
                                                            <tr>
                                                                <td style="padding-right: 10px; padding-top: 10px">

                                                                       <dx:ASPxButton ID="txtComplete" ClientInstanceName="txtComplete" runat="server" Text="COMPLETE" AutoPostBack="false">
                                                            <ClientSideEvents Click="OnCompleteClick" />
                                                        </dx:ASPxButton>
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
                    </dx:PopupControlContentControl>
                </ContentCollection>
            </dx:ASPxPopupControl>
        </div>
    </div>

    <asp:SqlDataSource runat="server" ID="_StudentCourseList" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand='SELECT * FROM "LEARNING_EMP_COURSE" WHERE ("COURSE_ID" = :COURSE_ID) AND ISDELETED = 0 ORDER BY ISONLINE DESC'>

        <SelectParameters>
            <asp:SessionParameter SessionField="COURSE_ID" Name="COURSE_ID" Type="String"></asp:SessionParameter>
        </SelectParameters>

    </asp:SqlDataSource>
    <dx:ASPxPopupControl ID="datendedPop" runat="server" Width="320" CloseAction="CloseButton" CloseOnEscape="true" Modal="True"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="datendedPop"
        HeaderText="ALREADY ENDED" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
        <ClientSideEvents CloseButtonClick="onPopupClose" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout ID="ASPxFormLayout8" runat="server" Width="100%" Height="100%">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="500" />
                    <Items>

                        <dx:LayoutGroup Caption="Activity Already Ended" ColCount="2" GroupBoxDecoration="HeadingLine" UseDefaultPaddings="false" Paddings-PaddingTop="10">


                            <Paddings PaddingTop="10px"></Paddings>


                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="14" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" Width="10%" Paddings-PaddingTop="10px">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                            <dx:ASPxButton ID="ASPxButton2" ClientInstanceName="txtCancel" runat="server" Text="CLOSE" AutoPostBack="false" Image-IconID="arrows_doublenext_svg_white_16x16">
                                                <ClientSideEvents Click="function(s, e) { close();}"></ClientSideEvents>
                                            </dx:ASPxButton>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>

                    </Items>
                </dx:ASPxFormLayout>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>
    <dx:ASPxTimer ID="ASPxTimer1" runat="server" Interval="6000">
        <ClientSideEvents Tick="StillOnline" />
    </dx:ASPxTimer>

    <dx:ASPxLoadingPanel ID="ASPxLoadingPanel" runat="server" ClientInstanceName="ASPxLoadingPanel" Modal="false" Width="10%" LoadingDivStyle-Opacity="50" ImagePosition="Top" Image-Url="../assets/images/rolling.svg" Text="Buffering....">
    </dx:ASPxLoadingPanel>


</asp:Content>
