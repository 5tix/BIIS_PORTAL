<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="TrainingList.aspx.cs" Inherits="BIIS_PORTAL.ELearning.TrainingList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function OnViewClick(s, e) {
            s.GetRowValues(s.GetFocusedRowIndex(), 'ID', RowKeyValue);
        }
        function RowKeyValue(values) {
            window.open('learninformation.aspx?id=' + values + '');
        }
        function onHelpClick() {
            userTodoListpopup.Show();
        }


    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="container">
        <div class="row">
            <div class="col s12">
                <dx:ASPxGridView ID="courselist" ClientInstanceName="courselist" runat="server" AutoGenerateColumns="False" DataSourceID="mycourselistSQL" OnHtmlDataCellPrepared="courselist_HtmlDataCellPrepared" KeyFieldName="ID" Width="100%">
                    <ClientSideEvents CustomButtonClick="OnViewClick" />
                    <SettingsLoadingPanel ImagePosition="Top" />
                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />

                    <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />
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
                    <Columns>
                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="COURSE_CODE" Caption="COURSE CODE" VisibleIndex="0">
                            <CellStyle HorizontalAlign="Center"></CellStyle>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="COURSE_NAME" Caption="TITLE" VisibleIndex="1"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="VENUE" Caption="VENUE" VisibleIndex="2">
                            <CellStyle HorizontalAlign="Center"></CellStyle>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="5">
                            <HeaderStyle HorizontalAlign="Center" />
                            <CustomButtons>
                                <dx:GridViewCommandColumnCustomButton ID="gridviewinfo" Text="VIEW" Visibility="AllDataRows">
                                </dx:GridViewCommandColumnCustomButton>
                            </CustomButtons>
                        </dx:GridViewCommandColumn>
                    </Columns>

                </dx:ASPxGridView>
                <asp:SqlDataSource runat="server" ID="mycourselistSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand="SELECT ELEARNING_MAIN.ID,ELEARNING_MAIN.COURSE_CODE, ELEARNING_MAIN.COURSE_NAME, COURSE_INFORMATION.VENUE FROM ELEARNING_MAIN, COURSE_INFORMATION WHERE ELEARNING_MAIN.ID = COURSE_INFORMATION.COURSE_ID"></asp:SqlDataSource>
            </div>
        </div>
    </div>
    <dx:ASPxHint ID="hintTop" runat="server" TargetSelector=".top" Position="Top" Content="Help!" />
    <div class="fixed-action-btn top">
        <a class="btn-floating btn-medium light blue">
            <i class="large material-icons" onclick="onHelpClick();">?</i>
        </a>
    </div>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet" />
    <script type="text/javascript" src="/ELearning/js/materialize.min.js"></script>

    <dx:ASPxPopupControl ID="userTodoListpopup" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="true"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="userTodoListpopup"
        HeaderText="ELearning User Manual" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" LoadContentViaCallback="OnFirstShow">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" MaxWidth="700px" />
        <ContentCollection>
            <dx:PopupControlContentControl>
                <div class="reponsive" style="width: 100%">
                    <asp:Literal ID="ltEmbed" runat="server" />
                </div>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>
</asp:Content>
