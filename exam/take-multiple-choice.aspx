<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="take-multiple-choice.aspx.cs" Inherits="BIIS_PORTAL.exam.take_multiple_choice" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style>
        #ctl00_navTop, .page-footer {
            display: none;
        }

        body {
            background: transparent;
        }

        .dxgvTable_MaterialCompact {
            border: none !important;
            box-shadow: none !important;
        }

        .dxgvPagerBottomPanel_MaterialCompact {
            border: none !important;
            box-shadow: none !important;
        }

        .dxeBase_MaterialCompact {
            width: auto !important;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <h6>
        <%= GroupActual.GROUP_ID.GROUP_DESC %>
    </h6>

    <dx:ASPxGridView ID="ASPxGridView1" runat="server" Width="100%" ClientInstanceName="ASPxGridView1" KeyFieldName="ID" AutoGenerateColumns="False" OnHtmlRowPrepared="ASPxGridView1_HtmlRowPrepared">
        <ClientSideEvents CallbackError="function(s,e) { alert(e.message); e.handled = true; }" />
        <%--  <ClientSideEvents EndCallback="function(s,e) { ASPxCallbackPanel1.PerformCallback();  }" />
        <ClientSideEvents Init="function(s,e) { ASPxCallbackPanel1.PerformCallback(); } " />--%>
        <Images>
            <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
        </Images>
        <SettingsLoadingPanel ImagePosition="Top" />
        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="false" AllowFocusedRow="false" />
        <Settings ColumnMinWidth="90" ShowGroupPanel="false" ShowColumnHeaders="false" />
        <SettingsDataSecurity AllowDelete="false" AllowEdit="false" AllowInsert="false" />
        <SettingsPager Position="Bottom" AlwaysShowPager="true" Visible="true" Mode="ShowPager" PageSize="1">
            <PageSizeItemSettings Position="Right" Visible="false" ShowAllItem="false"></PageSizeItemSettings>
        </SettingsPager>

        <Templates>
            <DataRow>
                <h7><%# Eval("QUESTION_DESC") %></h7>
                <br />

                <dx:ASPxBinaryImage runat="server" ID="biQuestionImage" Width="500" Height="500" Border-BorderStyle="Dashed" Border-BorderWidth="1" Value='<%# Eval("QUESTION_IMAGE") %>'></dx:ASPxBinaryImage>

                <br />
                <br />
                <h4><%# Eval("QUESTION_W") %></h4>

                <br />
                <br />

                <dx:ASPxRadioButtonList runat="server" RepeatColumns="1" RepeatDirection="Vertical" RepeatLayout="Table" Border-BorderStyle="None" ID="ASPxRadioButtonList1" ClientInstanceName="ASPxRadioButtonList1">
                    <ItemImage Height="300" Width="500" />

                    <ClientSideEvents SelectedIndexChanged="function(s,e) { SubmitAnswer(); }" />

                </dx:ASPxRadioButtonList>
            </DataRow>
            <PagerBar>
                <br />
                <br />
                <br />
                <br />
                <div class="row">
                    <div class="col s4 m4">
                        <dx:ASPxButton runat="server" ID="ASPxButton1" Width="100%" Text="Prev"
                            AutoPostBack="false" UseSubmitBehavior="false">
                            <ClientSideEvents Click="function(s, e) { Previous(); }" />
                            <ClientSideEvents Init="function(s,e) { InitPrevious(s,e); }" />
                        </dx:ASPxButton>
                    </div>
                </div>
                <div class="row">
                    <div class="col s4 m4">
                        <span style="white-space: nowrap; font-weight: 800; color: #0091ea; font-size: x-large"><%# Container.Grid.PageIndex + 1 %> of <%# Container.Grid.PageCount %>
                        </span>
                    </div>
                </div>
                <div class="row">
                    <div class="col s4 m4">
                        <%if (ASPxGridView1.PageCount == (ASPxGridView1.PageIndex + 1)) %>
                        <%{ %>
                        <dx:ASPxButton runat="server" ID="ASPxButton3" Width="100%" Text="Submit" AutoPostBack="false" UseSubmitBehavior="false">
                            <ClientSideEvents Click="function(s,e) { SubmitNow(); }" />
                            <ClientSideEvents Init="function(s,e) { InitSubmit(s,e); }" />
                        </dx:ASPxButton>
                        <%} %>
                        <%else %>
                        <%{ %>
                        <dx:ASPxButton runat="server" ID="ASPxButton2" Width="100%" Text="Next" AutoPostBack="false" UseSubmitBehavior="false">
                            <ClientSideEvents Click="function(s,e) { Next(); }" />
                        </dx:ASPxButton>
                        <%} %>
                    </div>
                </div>
                <dx:ASPxLabel runat="server" ClientVisible="false" ClientInstanceName="lblPagePageIndex" Text="<%# Container.Grid.PageIndex + 1 %>"></dx:ASPxLabel>
                <dx:ASPxLabel runat="server" ClientVisible="false" ClientInstanceName="lblPagePageCount" Text="<%# Container.Grid.PageCount %>"></dx:ASPxLabel>

            </PagerBar>
        </Templates>
    </dx:ASPxGridView>

    <dx:ASPxCallback ID="ASPxCallbackSubmitAnswer" ClientInstanceName="ASPxCallbackSubmitAnswer" OnCallback="ASPxCallbackSubmitAnswer_Callback" runat="server"></dx:ASPxCallback>

    <script>
        function Previous() {


            var pageIndex = lblPagePageIndex.GetText();
            if (pageIndex == 1) {
                SetParentTab(-1);
            } else {

            } ASPxGridView1.PrevPage();
        }

        function Next() {

            var pageIndex = lblPagePageIndex.GetText();
            var pageCount = lblPagePageCount.GetText();

            if (pageIndex == pageCount) {
                SetParentTab(1);
            } else {
                ASPxGridView1.NextPage()
            }
        }



        function IsParentLastTab() {
            return window.parent.IsLastTab();
        }

        function IsParentFirstTab() {
            return window.parent.IsFirstTab();
        }

        function SetParentTab(i) {
            window.parent.SelectTabPage(i);
        }

        function SubmitNow() {
            if (!IsParentLastTab()) {
                Next();
            } else {
                window.parent.SubmitExamination();
            }
        }

        function InitSubmit(s, e) {
            if (!IsParentLastTab())
                s.SetText('Next');
        }

        function InitPrevious(s, e) {

        }


        function SubmitAnswer() {
            var item = ASPxRadioButtonList1.GetSelectedItem();
            if (item == null)
                return;
            ASPxCallbackSubmitAnswer.PerformCallback(item.value);
        }

    </script>




</asp:Content>
