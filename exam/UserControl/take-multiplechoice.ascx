<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="take-multiplechoice.ascx.cs" Inherits="BIIS_PORTAL.exam.UserControl.take_multiplechoice" %>

<style>
    /*#ctl00_navTop, .page-footer {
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
    }*/

    .dxeBase_MaterialCompact {
        width: auto !important;
    }
</style>

<br />
<br />
<br />

<h4 style="color: #0091ea">
    <%= Group.GroupInfo.GROUP_NAME %> (<%= Group.GroupInfo.GROUP_TYPE %>)
</h4>
<h6 style="color: #0091ea">
    <%= Group.GroupInfo.GROUP_DESC %>
</h6>
<hr style="color: #0091ea" />

<dx:ASPxGridView ID="ASPxGridView1" ClientIDMode="AutoID" runat="server" Width="100%" KeyFieldName="ID" AutoGenerateColumns="False" OnHtmlRowPrepared="ASPxGridView1_HtmlRowPrepared">
    <ClientSideEvents CallbackError="function(s,e) { alert(e.message); e.handled = true; }" />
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
                <span class="section scrollspy" style="font-weight: 900" id='<%= "qnum" + Session["EXAM_Q_NUMBER"] %>'><%= Session["EXAM_Q_NUMBER"] %>.</span>
                &nbsp; &nbsp; <%# Eval("QUESTION_W") 
                %></h5>
            <br />
            <br />

            <dx:ASPxRadioButtonList runat="server" RepeatColumns="1" ClientIDMode="AutoID" RepeatDirection="Vertical" RepeatLayout="Table" Border-BorderStyle="None" ID="ASPxRadioButtonList1" ClientInstanceName="ASPxRadioButtonList1" OnInit="ASPxRadioButtonList1_Init">
                <ItemImage Height="300" Width="500" />
            </dx:ASPxRadioButtonList>

            <br />
            <br />
        </DataRow>
    </Templates>
</dx:ASPxGridView>



