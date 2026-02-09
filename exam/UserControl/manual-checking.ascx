<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="manual-checking.ascx.cs" Inherits="BIIS_PORTAL.exam.UserControl.manual_checking" %>
<%@ Register Assembly="DevExpress.Xpo.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Xpo" TagPrefix="dx" %>


<div class="row">

    <div class="col m4 s12">
        <h4>Questions</h4>
        <dx:ASPxGridView ID="ASPxGridViewEssayQuestions" runat="server" Width="100%" ClientInstanceName="ASPxGridViewEssayQuestions" AutoGenerateColumns="False" SettingsBehavior-AllowSelectByRowClick="true" KeyFieldName="ID">
            <ClientSideEvents CallbackError="function(s,e) { alert(e.message); e.handled = true; }" />
            <ClientSideEvents SelectionChanged="function(s,e){ ASPxGridViewExamActualAnswerEssay.Refresh(); }" />
            <Images>
                <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
            </Images>
            <SettingsLoadingPanel ImagePosition="Top" />
            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
            <Columns>
                <dx:GridViewDataTextColumn FieldName="QUESTION_W" VisibleIndex="4"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="POINTS" VisibleIndex="4"></dx:GridViewDataTextColumn>
            </Columns>

            <Settings ColumnMinWidth="90" />
            <SettingsPager AlwaysShowPager="true" Mode="ShowAllRecords" />
            <Styles>
                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
            </Styles>

        </dx:ASPxGridView>
    </div>



    <div class="col m8 s12">
        <h4>Examinees Answers</h4>
        <dx:ASPxGridView ID="ASPxGridViewExamActualAnswerEssay" runat="server" Width="100%" ClientInstanceName="ASPxGridViewExamActualAnswerEssay" AutoGenerateColumns="False" SettingsBehavior-AllowSelectByRowClick="true" KeyFieldName="ID" PreviewFieldName="ANSWERED" OnCellEditorInitialize="ASPxGridViewExamActualAnswerEssay_CellEditorInitialize" OnRowUpdating="ASPxGridViewExamActualAnswerEssay_RowUpdating">
            <ClientSideEvents CallbackError="function(s,e) { alert(e.message); e.handled = true; }" />

            <Images>
                <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
            </Images>
            <SettingsLoadingPanel ImagePosition="Top" />
            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" />

            <SettingsEditing Mode="Batch">
                <BatchEditSettings />
            </SettingsEditing>
            <Settings ShowPreview="true" />
            <Columns>

                <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>

                <dx:GridViewDataComboBoxColumn FieldName="EMP_ID" Visible="true" EditFormSettings-Visible="False" VisibleIndex="3">
                  <PropertiesComboBox DataSourceID="XpoDataSource2" ValueField="EMP_ID" TextField="FULLNAME"></PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>
                
                <dx:GridViewDataSpinEditColumn FieldName="POINTS_GAINED" VisibleIndex="7" />
            </Columns>

            <Settings ColumnMinWidth="90" />
            <SettingsPager AlwaysShowPager="true" Mode="ShowAllRecords">
            </SettingsPager>
            <Styles>
                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
            </Styles>
            <Templates>
                <PreviewRow>
                    <h5>Answer</h5>
                    <dx:ASPxLabel runat="server" ReadOnly="true" Height="25" ClientIDMode="AutoID" ID="memoANsweredsa" Value='<%# Container.Text %>'></dx:ASPxLabel>
                </PreviewRow>
            </Templates>

        </dx:ASPxGridView>
    </div>
</div>

<dx:XpoDataSource runat="server" ID="XpoDataSource1" TypeName="BI_EXAM.Models.EXAM_ACTUAL_ANS"></dx:XpoDataSource>

<dx:XpoDataSource runat="server" ID="XpoDataSource2" TypeName="BI_EXAM.Models.EXAM_EXAMINEE" >
   
</dx:XpoDataSource>
