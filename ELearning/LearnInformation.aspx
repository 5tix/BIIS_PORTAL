<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="LearnInformation.aspx.cs" Inherits="BIIS_PORTAL.ELearning.LearnInformation" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">

        function OnSectionClick(s, e) {
            if (e.buttonID == 'apply') {
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID', SectionApply);
            }
        }
        function SectionApply(values) {
            //alert(values);
            var r = confirm("Press OK to confirm");
            if (r == true) {
                batchcallbackpanel.PerformCallback(values);
                //batchcallback.PerformCallback(values);
            } else { }

        }
        function traningend() {

            trainingbatch.Refresh();
        }
        function batchendcallbackpanel() {

            var a = $("#successcallback").val();
            if (a == "1") {
                M.toast({ html: 'REQUEST COMPLETED', displayLength: 3000 });
            } else {
                M.toast({ html: 'REQUEST INVALID', displayLength: 3000 });
            }
        }
        $(document).ready(function () {
            $('.materialboxed').materialbox();
        });

        // Or with jQuery
    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <input type="hidden" runat='server' id="param1" value="" />
    <asp:HiddenField ID="hdfValue" runat="server" />
    <div class="container">
        <div class="row">
            <div class="col s12">
                <dx:ASPxPageControl ID="UserPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" TabPosition="Left" ActiveTabIndex="0" EnableHierarchyRecreation="True" Paddings-PaddingTop="33px">
                    <TabPages>
                        <dx:TabPage Text="Training Course">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxFormLayout runat="server" ID="traininginfo" CssClass="formLayout">
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="600" />
                                        <Items>
                                            <dx:LayoutGroup Caption="Training Information" ColCount="1" GroupBoxDecoration="HeadingLine" UseDefaultPaddings="false" Paddings-PaddingTop="10" GroupBoxStyle-Caption-Paddings-PaddingLeft="77%">
                                                <Paddings PaddingTop="10px"></Paddings>
                                                <GroupBoxStyle>
                                                    <Caption Font-Bold="true" Font-Size="14" />
                                                </GroupBoxStyle>
                                                <Items>
                                                    <dx:LayoutItem ShowCaption="False">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxRoundPanel ID="trainingcourse" ClientInstanceName="trainingcourse" runat="server" Width="100%" AllowCollapsingByHeaderClick="true" Font-Size="13" Font-Bold="true" ShowCollapseButton="true" ShowHeader="false" BackColor="GradientActiveCaption">
                                                                    <PanelCollection>
                                                                        <dx:PanelContent>
                                                                            <dx:ASPxFormLayout runat="server" ID="formLayout" CssClass="formLayout">
                                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="500" />
                                                                                <Items>
                                                                                    <dx:LayoutItem ShowCaption="False">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxLabel runat="server" ID="coursename" ClientInstanceName="coursename" Text="" Font-Bold="true" Font-Size="Larger"></dx:ASPxLabel>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem ShowCaption="False">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxLabel runat="server" ID="coursesched" ClientInstanceName="coursesched" Text="" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem ShowCaption="False">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxLabel runat="server" ID="coursevenue" ClientInstanceName="coursevenue" Text="ONLINE" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                </Items>
                                                                            </dx:ASPxFormLayout>
                                                                        </dx:PanelContent>
                                                                    </PanelCollection>
                                                                </dx:ASPxRoundPanel>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem ShowCaption="False">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxRoundPanel ID="trainingdesc" ClientInstanceName="trainingdesc" HeaderText="Training Description" runat="server" Width="100%" AllowCollapsingByHeaderClick="true" Font-Size="13" Font-Bold="true" ShowCollapseButton="true" Collapsed="true">
                                                                    <PanelCollection>
                                                                        <dx:PanelContent>
                                                                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout2" CssClass="formLayout">
                                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="500" />
                                                                                <Items>

                                                                                    <dx:LayoutItem ShowCaption="False">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>

                                                                                                <div class="card">


                                                                                                    <%--<span class="card-title">New in Build 1.2</span>--%>
                                                                                                    <asp:DataList ID="VideoDataList" Visible="true" runat="server" AutoGenerateColumns="false">
                                                                                                        <ItemTemplate>
                                                                                                            <div class="card-content">
                                                                                                                <video class="responsive-video" id="VideoPlayer" src='<%# Eval("Id", "HTTPHandler/LearnDescription.ashx?Id={0}") %>' controls="true"
                                                                                                                    width="100%" height="150%" loop="false" preload="metadata" />
                                                                                                                <%--<img class="responsive-img" id="VideoPlayer" src='<%# Eval("Id", "HTTPHandler/LearnDescription.ashx?Id={0}") %>' width="100%" height="150%"/>--%>
                                                                                                            </div>
                                                                                                        </ItemTemplate>
                                                                                                    </asp:DataList>
                                                                                                    <asp:DataList ID="ImageList" Visible="true" runat="server" AutoGenerateColumns="false">
                                                                                                        <ItemTemplate>
                                                                                                            <div class="card-content">

                                                                                                                <img class="materialboxed responsive-img" id="ImagePlayer" src='<%# Eval("Id", "HTTPHandler/LearnDescription.ashx?Id={0}") %>' width="100%" height="150%" />

                                                                                                            </div>
                                                                                                        </ItemTemplate>
                                                                                                    </asp:DataList>

                                                                                                    <div class="card-content">
                                                                                                        <%--<span class="card-title">New in Build 1.2</span>--%>
                                                                                                        <dx:ASPxLabel runat="server" ID="coursedesc" ClientInstanceName="coursedesc" Text="" Font-Bold="false" Font-Size="Medium">
                                                                                                        </dx:ASPxLabel>
                                                                                                    </div>
                                                                                                </div>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>


                                                                                </Items>
                                                                            </dx:ASPxFormLayout>
                                                                        </dx:PanelContent>
                                                                    </PanelCollection>
                                                                </dx:ASPxRoundPanel>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem ShowCaption="False">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxRoundPanel ID="trainingintruction" ClientInstanceName="trainingintruction" HeaderText="Training Instruction" runat="server" Width="100%" AllowCollapsingByHeaderClick="true" Font-Size="13" Font-Bold="true" ShowCollapseButton="true" Collapsed="true">
                                                                    <PanelCollection>
                                                                        <dx:PanelContent>
                                                                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout3" CssClass="formLayout">
                                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="500" />
                                                                                <Items>

                                                                                    <dx:LayoutItem ShowCaption="False">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <div class="card">

                                                                                                    <%--<span class="card-title">New in Build 1.2</span>--%>
                                                                                                    <asp:DataList ID="VideoInstruction" Visible="true" runat="server" AutoGenerateColumns="false">
                                                                                                        <ItemTemplate>
                                                                                                            <div class="card-content">
                                                                                                                <video class="responsive-video" id="VideoPlayer" src='<%# Eval("Id", "HTTPHandler/LearnInstruction.ashx?Id={0}") %>' controls="true"
                                                                                                                    width="100%" height="100%" loop="false" preload="metadata" />
                                                                                                                <%--<img class="responsive-img" id="VideoPlayer" src='<%# Eval("Id", "HTTPHandler/LearnDescription.ashx?Id={0}") %>' width="100%" height="150%"/>--%>
                                                                                                            </div>
                                                                                                        </ItemTemplate>
                                                                                                    </asp:DataList>
                                                                                                    <asp:DataList ID="ImageInstruction" Visible="true" runat="server" AutoGenerateColumns="false">
                                                                                                        <ItemTemplate>
                                                                                                            <div class="card-content">
                                                                                                                <img class="materialboxed responsive-img" id="ImagePlayer" src='<%# Eval("Id", "HTTPHandler/LearnInstruction.ashx?Id={0}") %>' width="100%" height="100%" />
                                                                                                            </div>
                                                                                                        </ItemTemplate>
                                                                                                    </asp:DataList>
                                                                                                    <div class="card-content">
                                                                                                        <dx:ASPxLabel runat="server" ID="courseins" ClientInstanceName="courseins" Text="" Font-Bold="false" Font-Size="Medium">
                                                                                                        </dx:ASPxLabel>

                                                                                                    </div>
                                                                                                </div>

                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                </Items>
                                                                            </dx:ASPxFormLayout>
                                                                        </dx:PanelContent>
                                                                    </PanelCollection>
                                                                </dx:ASPxRoundPanel>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem ShowCaption="False">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxRoundPanel ID="trainingeligibility" ClientInstanceName="trainingeligibility" HeaderText="Training Eligibility" runat="server" Width="100%" AllowCollapsingByHeaderClick="true" Font-Size="13" Font-Bold="true" ShowCollapseButton="true" Collapsed="true">
                                                                    <PanelCollection>
                                                                        <dx:PanelContent>
                                                                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout4" CssClass="formLayout">
                                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="500" />
                                                                                <Items>
                                                                                    <dx:LayoutItem ShowCaption="False">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxGridView ID="griddesignation" ClientInstanceName="griddesignation" runat="server" AutoGenerateColumns="False" DataSourceID="designationSQl" OnBeforePerformDataSelect="griddesignation_BeforePerformDataSelect">
                                                                                                    <SettingsPopup>
                                                                                                        <HeaderFilter Height="350" Width="250" />
                                                                                                    </SettingsPopup>

                                                                                                    <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />
                                                                                                    <Styles>
                                                                                                        <Header Font-Bold="true" HorizontalAlign="Left"></Header>
                                                                                                        <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                                                                        <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>

                                                                                                    </Styles>

                                                                                                    <Columns>
                                                                                                        <dx:GridViewDataTextColumn FieldName="PLANTILLA" Caption="-ELIGIBLE DESIGNATION" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                                                                    </Columns>

                                                                                                </dx:ASPxGridView>

                                                                                                <asp:SqlDataSource runat="server" ID="designationSQl" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand="SELECT PLANTILLA FROM COURSE_DESIGNATION WHERE (COURSE_ID = :COURSE_ID)">

                                                                                                    <SelectParameters>
                                                                                                        <asp:SessionParameter SessionField="COURSE_ID" Name="COURSE_ID"></asp:SessionParameter>
                                                                                                    </SelectParameters>
                                                                                                </asp:SqlDataSource>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem ShowCaption="False">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>

                                                                                                <dx:ASPxGridView ID="griddivcluster" ClientInstanceName="griddivcluster" runat="server" AutoGenerateColumns="False" DataSourceID="_learndivclusSQL" OnBeforePerformDataSelect="griddivcluster_BeforePerformDataSelect" Width="100%">
                                                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                                    <SettingsBehavior AllowEllipsisInText="true" />
                                                                                                    <SettingsPopup>
                                                                                                        <HeaderFilter Height="350" Width="250" />
                                                                                                    </SettingsPopup>

                                                                                                    <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />
                                                                                                    <Columns>
                                                                                                        <dx:GridViewDataTextColumn FieldName="COURSE_ID" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                                                                        <dx:GridViewDataTextColumn FieldName="DIV_CLUS_NAME" Caption="-ELIGIBLE DIVISITION CLUSTER" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                                                    </Columns>

                                                                                                    <Styles>
                                                                                                        <Header Font-Bold="true" HorizontalAlign="Left"></Header>
                                                                                                        <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                                                                        <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>

                                                                                                    </Styles>



                                                                                                </dx:ASPxGridView>
                                                                                                <asp:SqlDataSource runat="server" ID="_learndivclusSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand='SELECT "COURSE_ID", "DIV_CLUS_NAME" FROM "COURSE_DIV_CLUS" WHERE ("COURSE_ID" = :COURSE_ID)'>
                                                                                                    <SelectParameters>
                                                                                                        <asp:SessionParameter SessionField="COURSE_ID" Name="COURSE_ID" Type="String"></asp:SessionParameter>
                                                                                                    </SelectParameters>
                                                                                                </asp:SqlDataSource>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem ShowCaption="False">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxGridView ID="gridnature" Width="100%" ClientInstanceName="gridnature" runat="server" AutoGenerateColumns="False" DataSourceID="_learnNatureSQL" OnBeforePerformDataSelect="gridnature_BeforePerformDataSelect">
                                                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                                    <SettingsBehavior AllowEllipsisInText="true" />
                                                                                                    <SettingsPopup>
                                                                                                        <HeaderFilter Height="350" Width="250" />
                                                                                                    </SettingsPopup>

                                                                                                    <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />


                                                                                                    <Columns>
                                                                                                        <dx:GridViewDataTextColumn FieldName="COURSE_ID" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                                                                        <dx:GridViewDataTextColumn FieldName="NATURE_NAME" Caption="-ELIGIBLE NATURE OF APPOINTMENT" VisibleIndex="1">
                                                                                                        </dx:GridViewDataTextColumn>
                                                                                                    </Columns>

                                                                                                    <Styles>
                                                                                                        <Header Font-Bold="true" HorizontalAlign="Left"></Header>
                                                                                                        <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                                                                        <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>

                                                                                                    </Styles>



                                                                                                </dx:ASPxGridView>
                                                                                                <asp:SqlDataSource runat="server" ID="_learnNatureSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand='SELECT "COURSE_ID", "NATURE_NAME" FROM "COURSE_NATURE" WHERE ("COURSE_ID" = :COURSE_ID)'>
                                                                                                    <SelectParameters>
                                                                                                        <asp:SessionParameter SessionField="COURSE_ID" Name="COURSE_ID" Type="String"></asp:SessionParameter>
                                                                                                    </SelectParameters>
                                                                                                </asp:SqlDataSource>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                </Items>
                                                                            </dx:ASPxFormLayout>
                                                                        </dx:PanelContent>
                                                                    </PanelCollection>
                                                                </dx:ASPxRoundPanel>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem ShowCaption="False">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxRoundPanel ID="trainingrequisite" ClientInstanceName="trainingrequisite" HeaderText="Training Pre-Requesites" runat="server" Width="100%" AllowCollapsingByHeaderClick="true" Font-Size="13" Font-Bold="true" ShowCollapseButton="true" Collapsed="true">
                                                                    <PanelCollection>
                                                                        <dx:PanelContent>
                                                                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout5" CssClass="formLayout">
                                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="500" />
                                                                                <Items>
                                                                                    <dx:LayoutItem ShowCaption="False">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>

                                                                                                <dx:ASPxGridView Width="100%" ID="gridrequisite" ClientInstanceName="gridrequisite" runat="server" AutoGenerateColumns="False" DataSourceID="requiteSQl" OnBeforePerformDataSelect="gridrequisite_BeforePerformDataSelect">
                                                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                                    <SettingsBehavior AllowEllipsisInText="true" />
                                                                                                    <SettingsPopup>
                                                                                                        <HeaderFilter Height="350" Width="250" />
                                                                                                    </SettingsPopup>

                                                                                                    <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />
                                                                                                    <Styles>
                                                                                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                                                        <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                                                                        <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>

                                                                                                    </Styles>
                                                                                                    <Columns>

                                                                                                        <dx:GridViewDataTextColumn FieldName="COURSE_NAME" Caption="COURSE PRE-REQUISITE" VisibleIndex="1"></dx:GridViewDataTextColumn>

                                                                                                    </Columns>
                                                                                                </dx:ASPxGridView>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                </Items>
                                                                            </dx:ASPxFormLayout>

                                                                            <asp:SqlDataSource runat="server" ID="requiteSQl" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand="SELECT COURSE_REQUISITE.COURSE_NAME FROM COURSE_REQUISITE WHERE (COURSE_REQUISITE.COURSE_REQUISITE_ID = :COURSE_REQUISITE_ID)">
                                                                                <SelectParameters>
                                                                                    <asp:SessionParameter SessionField="COURSE_CARD_REQUISITE_ID" Name="COURSE_REQUISITE_ID"></asp:SessionParameter>

                                                                                </SelectParameters>
                                                                            </asp:SqlDataSource>
                                                                        </dx:PanelContent>
                                                                    </PanelCollection>
                                                                </dx:ASPxRoundPanel>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem ShowCaption="False">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxCallback ID="batchcallback" ClientInstanceName="batchcallback" runat="server" OnCallback="batchcallback_Callback">
                                                                    <ClientSideEvents EndCallback="traningend" />
                                                                </dx:ASPxCallback>

                                                                <dx:ASPxRoundPanel ID="trainingbatch" ClientInstanceName="trainingbatch" HeaderText="Training Batch Request" runat="server" Width="100%" AllowCollapsingByHeaderClick="true" Font-Size="13" Font-Bold="true" ShowCollapseButton="true" Collapsed="true">
                                                                    <PanelCollection>
                                                                        <dx:PanelContent>

                                                                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout6" CssClass="formLayout">
                                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="500" />
                                                                                <Items>
                                                                                    <dx:LayoutItem ShowCaption="False">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxCallbackPanel ID="batchcallbackpanel" ClientInstanceName="batchcallbackpanel" runat="server" OnCallback="batchcallbackpanel_Callback">
                                                                                                    <ClientSideEvents EndCallback="batchendcallbackpanel" />
                                                                                                    <PanelCollection>
                                                                                                        <dx:PanelContent>
                                                                                                            <asp:HiddenField ID="successcallback" ClientIDMode="Static" runat="server" />
                                                                                                            <dx:ASPxGridView Width="100%" ID="gridbatch" ClientInstanceName="gridbatch" runat="server" AutoGenerateColumns="False" DataSourceID="_learnbatchSQL" KeyFieldName="ID" OnBeforePerformDataSelect="gridbatch_BeforePerformDataSelect" OnHtmlDataCellPrepared="gridbatch_HtmlDataCellPrepared">
                                                                                                                <ClientSideEvents CustomButtonClick="OnSectionClick" />
                                                                                                                <SettingsPopup>
                                                                                                                    <HeaderFilter Height="350" Width="250" />
                                                                                                                </SettingsPopup>
                                                                                                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                                                <SettingsBehavior AllowEllipsisInText="true" />
                                                                                                                <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />
                                                                                                                <Columns>
                                                                                                                    <dx:GridViewDataTextColumn FieldName="ID" Visible="false" VisibleIndex="0">
                                                                                                                    </dx:GridViewDataTextColumn>
                                                                                                                    <dx:GridViewDataTextColumn FieldName="COURSEID" Visible="false" VisibleIndex="0">
                                                                                                                    </dx:GridViewDataTextColumn>
                                                                                                                    <dx:GridViewDataTextColumn FieldName="BATCHNUMBER" VisibleIndex="0">
                                                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                    </dx:GridViewDataTextColumn>
                                                                                                                    <dx:GridViewDataDateColumn FieldName="COURSE_DATE" Caption="Activity Date" VisibleIndex="1">
                                                                                                                        <PropertiesDateEdit DisplayFormatString="MMM dd, yyyy hh:mm t"></PropertiesDateEdit>
                                                                                                                    </dx:GridViewDataDateColumn>
                                                                                                                    <dx:GridViewDataDateColumn FieldName="COURSE_DATE_TO" Caption="Ending Date" VisibleIndex="2">
                                                                                                                        <PropertiesDateEdit DisplayFormatString="MMM dd, yyyy hh:mm tt"></PropertiesDateEdit>
                                                                                                                    </dx:GridViewDataDateColumn>
                                                                                                                    <dx:GridViewDataTextColumn FieldName="DURATION" Caption="Duration" VisibleIndex="3">
                                                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                    </dx:GridViewDataTextColumn>
                                                                                                                    <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="5">
                                                                                                                        <HeaderStyle HorizontalAlign="Center" />
                                                                                                                        <CustomButtons>
                                                                                                                            <dx:GridViewCommandColumnCustomButton ID="apply" Text="REQUEST" Visibility="AllDataRows">
                                                                                                                            </dx:GridViewCommandColumnCustomButton>
                                                                                                                        </CustomButtons>

                                                                                                                    </dx:GridViewCommandColumn>
                                                                                                                </Columns>

                                                                                                                <Styles>
                                                                                                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                                                                    <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                                                                                    <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>

                                                                                                                </Styles>
                                                                                                                <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" />
                                                                                                            </dx:ASPxGridView>
                                                                                                            <asp:SqlDataSource runat="server" ID="_learnbatchSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand="SELECT ID, COURSEID, BATCHNUMBER, COURSE_DATE, COURSE_DATE_TO, DURATION FROM COURSE_BATCH WHERE (COURSEID = :COURSEID) AND (COURSE_DATE > :DATETIME) ORDER BY BATCHNUMBER ASC">
                                                                                                                <SelectParameters>
                                                                                                                    <asp:SessionParameter SessionField="COURSEID" Name="COURSEID"></asp:SessionParameter>
                                                                                                                    <asp:SessionParameter SessionField="DATETIME" Name="DATETIME"></asp:SessionParameter>
                                                                                                                </SelectParameters>
                                                                                                            </asp:SqlDataSource>
                                                                                                        </dx:PanelContent>
                                                                                                    </PanelCollection>
                                                                                                </dx:ASPxCallbackPanel>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                </Items>
                                                                            </dx:ASPxFormLayout>


                                                                        </dx:PanelContent>
                                                                    </PanelCollection>
                                                                </dx:ASPxRoundPanel>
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
                        <dx:TabPage Text="Participants">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxFormLayout runat="server" ID="participants" CssClass="formLayout">
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="600" />
                                        <Items>
                                            <dx:LayoutGroup Caption="Training Participants" ColCount="1" GroupBoxDecoration="HeadingLine" UseDefaultPaddings="false" Paddings-PaddingTop="10" GroupBoxStyle-Caption-Paddings-PaddingLeft="77%">

                                                <GroupBoxStyle>
                                                    <Caption Font-Bold="true" Font-Size="14" />
                                                </GroupBoxStyle>
                                                <Items>
                                                    <dx:LayoutItem ShowCaption="False">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxRoundPanel ID="ASPxRoundPanel1" ClientInstanceName="trainingcourse" runat="server" Width="100%" AllowCollapsingByHeaderClick="true" Font-Size="13" Font-Bold="true" ShowCollapseButton="true" ShowHeader="false" BackColor="GradientActiveCaption">
                                                                    <PanelCollection>
                                                                        <dx:PanelContent>
                                                                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout1" CssClass="formLayout">
                                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="500" />
                                                                                <Items>
                                                                                    <dx:LayoutItem ShowCaption="False">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxLabel runat="server" ID="ASPxLabel1" ClientInstanceName="ASPxLabel1" Text="BORDER CONTROL OFFICER MODULE I (BCOM I)" Font-Bold="true" Font-Size="Larger"></dx:ASPxLabel>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem ShowCaption="False">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxLabel runat="server" ID="ASPxLabel2" ClientInstanceName="ASPxLabel2" Text="Mon, August 17, 2020 03:00 am" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem ShowCaption="False">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxLabel runat="server" ID="ASPxLabel3" ClientInstanceName="ASPxLabel3" Text="ONLINE" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                </Items>
                                                                            </dx:ASPxFormLayout>
                                                                        </dx:PanelContent>
                                                                    </PanelCollection>
                                                                </dx:ASPxRoundPanel>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                </Items>

                                                <Items>
                                                    <dx:LayoutItem ShowCaption="False">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>

                                                                <dx:ASPxGridView Width="100%" ID="mycourselist" ClientInstanceName="mycourselist" runat="server" AutoGenerateColumns="False" DataSourceID="participantsSQL" OnBeforePerformDataSelect="mycourselist_BeforePerformDataSelect">
                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                    <SettingsBehavior AllowEllipsisInText="true" />
                                                                    <SettingsPopup>
                                                                        <HeaderFilter Height="350" Width="250" />
                                                                    </SettingsPopup>

                                                                    <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />
                                                                    <Columns>
                                                                        <dx:GridViewDataTextColumn FieldName="TRAININGID" Caption="Training ID No." VisibleIndex="0" Width="20%" AdaptivePriority="1">
                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="EMP_ID" Caption="Employee ID No." VisibleIndex="1" AdaptivePriority="2">
                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="Fullname" VisibleIndex="2" AdaptivePriority="0"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="DESIGNATION" Caption="Designation" VisibleIndex="3" AdaptivePriority="3"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="CLUSTER_NAME" Caption="Present Office" VisibleIndex="3" AdaptivePriority="4   "></dx:GridViewDataTextColumn>
                                                                    </Columns>
                                                                    <Styles>
                                                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                        <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                                        <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>

                                                                    </Styles>
                                                                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                    </SettingsPager>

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
                                                                    <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" />


                                                                </dx:ASPxGridView>
                                                                <asp:SqlDataSource runat="server" ID="participantsSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand="SELECT LEARNING_EMP_COURSE.TRAININGID, LEARNING_EMP_COURSE.EMP_ID, LEARNING_EMP_COURSE.FULLNAME, LEARNING_EMP_COURSE.DESIGNATION, EMP_INFO.PRESENT_DIV_CLUSTER, DIVISION_CLUSTER.CLUSTER_NAME FROM LEARNING_EMP_COURSE, EMP_INFO, DIVISION_CLUSTER WHERE LEARNING_EMP_COURSE.EMP_ID = EMP_INFO.EMP_NO AND EMP_INFO.PRESENT_DIV_CLUSTER = DIVISION_CLUSTER.ID AND (LEARNING_EMP_COURSE.COURSE_ID = :COURSE_ID) AND (LEARNING_EMP_COURSE.ISDELETED = 0)">
                                                                    <SelectParameters>
                                                                        <asp:SessionParameter SessionField="COURSE_ID" Name="COURSE_ID"></asp:SessionParameter>
                                                                    </SelectParameters>
                                                                </asp:SqlDataSource>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%" Paddings-PaddingTop="15px">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <table>
                                                                    <tr>
                                                                        <td>
                                                                            <%--      <dx:ASPxButton ID="btnrequest" ClientInstanceName="btnrequest" runat="server" Text="SELF NOMINATE" Width="100px" AutoPostBack="false">
                                                                            </dx:ASPxButton>
                                                                            <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="btnrequest" runat="server" Text="PRINT" Width="100px" AutoPostBack="false">
                                                                            </dx:ASPxButton>--%>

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

                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>

                    </TabPages>
                </dx:ASPxPageControl>
            </div>
        </div>
    </div>
    <script type="text/javascript" src="/ELearning/js/materialize.min.js"></script>
</asp:Content>
