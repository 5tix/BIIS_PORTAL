<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="take-exact.ascx.cs" Inherits="BIIS_PORTAL.exam.UserControl.take_exact" %>

<%--<style>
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
</style>--%>

<br />
<br />

<h4 style="color: #0091ea">
    <%=Group.GroupInfo.GROUP_NAME %> (<%= Group.GroupInfo.GROUP_TYPE %>)
</h4>
<h6 style="color: #0091ea">
    <%= Group.GroupInfo.GROUP_DESC %>
</h6>
<hr style="color: #0091ea" />

<dx:ASPxGridView ID="ASPxGridView1" ClientIDMode="AutoID" runat="server" Width="100%" KeyFieldName="ID" AutoGenerateColumns="False" OnHtmlRowPrepared="ASPxGridView1_HtmlRowPrepared">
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
    <SettingsPager Position="Bottom" AlwaysShowPager="true" Visible="true" Mode="ShowAllRecords" PageSize="1">
        <PageSizeItemSettings Position="Right" Visible="false" ShowAllItem="false"></PageSizeItemSettings>
    </SettingsPager>

    <Templates>
        <DataRow>
            <br />
            <br />
            <h7><%# Eval("QUESTION_DESC") %></h7>
            <br />
            <br />
            <dx:ASPxBinaryImage runat="server" ID="biQuestionImage" ClientIDMode="AutoID" Width="500" Height="500" Border-BorderStyle="Dashed" Border-BorderWidth="1" Value='<%# Eval("QUESTION_IMAGE") %>'></dx:ASPxBinaryImage>

            <br />
            <br />

            <%Session["EXAM_Q_NUMBER"] = (int.Parse(Session["EXAM_Q_NUMBER"].ToString()) + 1); %>
            <h5>
                <span class="section scrollspy" id='<%= "qnum" + Session["EXAM_Q_NUMBER"] %>'><%= Session["EXAM_Q_NUMBER"] %>.</span>
                &nbsp; &nbsp; <%# Eval("QUESTION_W") 
                %></h5>

            <br />
            <br />


            <dx:ASPxTextBox ID="txtExactAnswer" ClientIDMode="AutoID" runat="server" Width="50%" OnInit="txtExactAnswer_Init">
            </dx:ASPxTextBox>

             <br />
            <br />

        </DataRow>
        <%--<PagerBar>
            <br />
            <br />
            <br />
            <br />
            <div class="row">
                <div class="col s4 m4">
                    <dx:ASPxButton runat="server" ID="btnPrevious" ClientIDMode="AutoID" Width="100%" Text="Prev"
                        AutoPostBack="false" UseSubmitBehavior="false" OnInit="btnPrevious_Init">
                    </dx:ASPxButton>

                </div>
                <div class="col s4 m4" style="text-align: center;">
                    <span style="white-space: nowrap; font-weight: 800; color: #0091ea; font-size: x-large"><%# Container.Grid.PageIndex + 1 %> of <%# Container.Grid.PageCount %>
                    </span>
                </div>
                <div class="col s4 m4">
                    <dx:ASPxButton runat="server" ID="btnNext" ClientIDMode="AutoID" Width="100%" Text="NEXT" AutoPostBack="false" UseSubmitBehavior="false" OnInit="btnNext_Init">
                    </dx:ASPxButton>
                </div>
            </div>


            <dx:ASPxLabel runat="server" ClientVisible="false" ClientIDMode="AutoID" ClientInstanceName="lblPagePageIndex" Text="<%# Container.Grid.PageIndex + 1 %>"></dx:ASPxLabel>
            <dx:ASPxLabel runat="server" ClientVisible="false" ClientIDMode="AutoID" ClientInstanceName="lblPagePageCount" Text="<%# Container.Grid.PageCount %>"></dx:ASPxLabel>


        </PagerBar>--%>
    </Templates>
</dx:ASPxGridView>
