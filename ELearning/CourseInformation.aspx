<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="CourseInformation.aspx.cs" Inherits="BIIS_PORTAL.ELearning.CourseInformation" %>

<%@ Register Assembly="DevExpress.XtraReports.v23.2.Web.WebForms, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraReports.Web" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        var CourseName = null;
        function OnTopicListChange(_TopicList) {
            if (_SubTopicList.InCallback())
                CourseName = _TopicList.GetValue().toString();
            else
                _SubTopicList.PerformCallback(_TopicList.GetValue().toString());

        }

        function OnTopicDescListChange(_SubTopicList) {
            _CourseTopicCallBack.PerformCallback(_SubTopicList.GetValue().toString());
        }

        function onModalClick() {
            if (_TopicList.GetSelectedIndex() < 0) {

            } else {

                if (_SubTopicList.GetSelectedIndex() < (_SubTopicList.GetItemCount() - 1)) {
                    _SubTopicList.SetSelectedIndex(_SubTopicList.GetSelectedIndex() + 1);
                    _CourseTopicCallBack.PerformCallback(_SubTopicList.GetValue().toString());
                }

            }
        }
        function onBottonPrevClick() {

            if (_SubTopicList.GetSelectedIndex() > 0) {
                _SubTopicList.SetSelectedIndex(_SubTopicList.GetSelectedIndex() - 1);
                _CourseTopicCallBack.PerformCallback(_SubTopicList.GetValue().toString());
            }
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

    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <div class="1">
        <div class="row">
            <div class="col s12 l12 m12 xl12">
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout3" CssClass="formLayout">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="600" />
                    <Items>
                        <dx:LayoutItem ShowCaption="False" Width="100%">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                    <dx:ASPxLabel ID="_WEBTITLE" runat="server" Text="ASPxLabel" Font-Bold="true" Font-Size="35"></dx:ASPxLabel>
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
                                                                                            <video class="responsive-video" id="VideoPlayer" controls="controls" src='<%# Eval("Id", "HTTPHandler/File.ashx?Id={0}") %>'
                                                                                                width="100%" height="150%" autoplay="autoplay"/>
                                                                                        </ItemTemplate>
                                                                                    </asp:DataList>

                                                                                    <%-- <div class="row col s12 l12 m12" style="overflow: scroll; height: auto; max-height:500px; width: auto ;max-width:inherit">
                                                    <uc:PdfViewer ID="viewer" runat="server" />
                                                </div>--%>
                                                                                    <%--    <div>
                                                    <asp:Literal ID="ltEmbed" runat="server" />
                                                </div>--%>
                                                                                    <div class="row">
                                                                                        <div class="col s12 l12 m12 xl12">
                                                                                            <asp:Literal ID="ltEmbed" runat="server" />
                                                                                        </div>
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
                                                            </dx:LayoutItem>

                                                            <dx:LayoutItem ShowCaption="False" Paddings-PaddingBottom="10">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>


                                                                        <dx:ASPxGridView ID="_StudentList" ClientInstanceName="_StudentList" runat="server" DataSourceID="_StudentCourseList" AutoGenerateColumns="False" OnBeforePerformDataSelect="_StudentList_BeforePerformDataSelect" OnHtmlDataCellPrepared="_StudentList_HtmlDataCellPrepared" Width="100%">
                                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                            <SettingsLoadingPanel Mode="Disabled" />
                                                                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                            </SettingsPager>
                                                                             <SettingsBehavior AllowEllipsisInText="true" />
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
                                                                                                <div style="overflow: auto; max-height: 200px">
                                                                                                    <dx:ASPxCallbackPanel ID="commentRefresh" ClientInstanceName="commentRefresh" runat="server" OnCallback="commentRefresh_Callback">
                                                                                                        <SettingsLoadingPanel Enabled="false" />
                                                                                                        <PanelCollection>
                                                                                                            <dx:PanelContent>
                                                                                                                <asp:DataList ID="CommentList" Visible="true" runat="server" AutoGenerateColumns="false" ItemStyle-Wrap="true">
                                                                                                                    <ItemTemplate>
                                                                                                                        <div style="padding: 0px;">
                                                                                                                            <div class="col s12">
                                                                                                                                <div class="card">

                                                                                                                                    <table class="templateTable" style="border: none;width:100%">

                                                                                                                                        <tr>
                                                                                                                                            <td style="border: none; padding: 5px 5px"><%# Eval("UPLOADER_NAME") %>
                                                                                                                                            </td>
                                                                                                                                        </tr>
                                                                                                                                        <tr>
                                                                                                                                            <td style="border: none; padding: 5px 40px; font-weight: normal"><%# Eval("COURSE_COMMENT") %>
                                                                                                                                            </td>

                                                                                                                                        </tr>
                                                                                                                                         <tr style="text-align:right">
                                                                                                                                            <td style="border: none; padding: 5px 5px; text-align:right"><%# Eval("UPLOAD_TIME")%>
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

                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>

            </div>
        </div>
    </div>
        <dx:ASPxTimer ID="ASPxTimer1" runat="server" Interval="6000">
        <ClientSideEvents Tick="StillOnline" />
    </dx:ASPxTimer>
    <asp:SqlDataSource runat="server" ID="_StudentCourseList" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand='SELECT * FROM "LEARNING_EMP_COURSE" WHERE ("COURSE_ID" = :COURSE_ID) AND ISDELETED = 0 ORDER BY ISONLINE DESC'>
        <SelectParameters>
            <asp:SessionParameter SessionField="COURSE_ID" Name="COURSE_ID" Type="String"></asp:SessionParameter>
        </SelectParameters>
    </asp:SqlDataSource>
        <dx:ASPxLoadingPanel ID="ASPxLoadingPanel" runat="server" ClientInstanceName="ASPxLoadingPanel" Modal="false" Width="10%" LoadingDivStyle-Opacity="50" ImagePosition="Top" Image-Url="../assets/images/rolling.svg" Text="Buffering....">
        
    </dx:ASPxLoadingPanel>


</asp:Content>
