<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="my-examination.aspx.cs" Inherits="BIIS_PORTAL.exam.my_examination" %>

<%@ Register Assembly="DevExpress.Xpo.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Xpo" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style>
        a.dxbButton_MaterialCompact{
            color: #FFF!important;
            border: 1px;
            background: #26a69a;
            padding: 0 5px 0 5px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">


    <script>

        function ASPxGridView1_CustomButtonClick(s, e) {


            if (e.buttonID == 'btnTakeExam') {
                if (s.InCallback())
                    return;
                s.GetRowValues(e.visibleIndex, 'ID', ASPxGridView1_Callback);
                return;
            }
            else if (e.buttonID == 'btnViewResult') {
                s.GetRowValues(e.visibleIndex, 'ID', ASPxGridView1_Callback_ViewResult);
            }


        }

        function ASPxGridView1_Callback_ViewResult(values) {
            if (values.length < 1)
                return;

            window.open('view-exam-result.aspx?examId=' + values, '_Self');
        }

        function ASPxGridView1_Callback(values) {

            if (values.length < 1)
                return;

            window.open('take-examination.aspx?examId=' + values, '_Self');

        }

    </script>
    <div class="container">
        <div class="row">
            <div class="col s12">
                <dx:ASPxPageControl runat="server" ID="AspxPageControl1" ClientInstanceName="AspxPageControl1" Width="100%" >
                    <ClientSideEvents ActiveTabChanged="function(s,e) { AspxPageControl1_ActiveTabChanged(s,e);  }" />

                    <TabPages>
                        <dx:TabPage Text="My Examination">
                            <ContentCollection>
                                <dx:ContentControl>

                                    <dx:ASPxGridView ID="ASPxGridView1" runat="server" Width="100%" ClientInstanceName="ASPxGridView1" DataSourceID="XpoDataSource1" AutoGenerateColumns="False" KeyFieldName="ID" OnCustomButtonInitialize="ASPxGridView1_CustomButtonInitialize" >
                                        <ClientSideEvents CallbackError="function(s,e) { alert(e.message); e.handled = true; }" />
                                        <ClientSideEvents CustomButtonClick="ASPxGridView1_CustomButtonClick" />
                                        <Images>
                                            <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                        </Images>
                                        <SettingsLoadingPanel ImagePosition="Top" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="false" />
                                        <Settings ShowHeaderFilterButton="true" ColumnMinWidth="90" />
                                        
                                        <SettingsDataSecurity AllowDelete="false" AllowEdit="false" AllowInsert="false" />
                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <SettingsSearchPanel CustomEditorID="txtSearch" />
                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="ID" Visible="false" ReadOnly="True" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                             <dx:GridViewDataComboBoxColumn FieldName="COURSE_ID!Key" VisibleIndex="1">
                                                <PropertiesComboBox DataSourceID="XpoDataSource2" ValueField="ID" TextField="COURSE_NAME"></PropertiesComboBox>
                                            </dx:GridViewDataComboBoxColumn>
                                            <dx:GridViewDataTextColumn FieldName="EXAM_NAME" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="EXAM_DESC" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn Visible="false" FieldName="EXAM_DATE" VisibleIndex="3"></dx:GridViewDataDateColumn>
                                          <%--  <dx:GridViewDataTextColumn FieldName="STATUS" VisibleIndex="4"></dx:GridViewDataTextColumn>--%>
                                            <dx:GridViewDataDateColumn FieldName="SCHED_TIME_START" VisibleIndex="4">
                                                <PropertiesDateEdit DisplayFormatString="dd MMM, yyyy hh:mm tt"></PropertiesDateEdit>
                                            </dx:GridViewDataDateColumn>
                                            <dx:GridViewDataDateColumn FieldName="SCHED_TIME_END" VisibleIndex="5">
                                                <PropertiesDateEdit DisplayFormatString="dd MMM, yyyy hh:mm tt"></PropertiesDateEdit>
                                            </dx:GridViewDataDateColumn>
                                            <dx:GridViewDataDateColumn FieldName="TIME_REMAINING" Visible="false"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="EXAM_LOCATION" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ADMINISTERED_BY" VisibleIndex="7"></dx:GridViewDataTextColumn>
                                            <dx:GridViewCommandColumn Caption="Action">
                                                
                                                <CustomButtons>
                                                    <dx:GridViewCommandColumnCustomButton ID="btnTakeExam" Text="Take Exam" Styles-Style-CssClass="waves-effect waves-light btn" />
                                                    <dx:GridViewCommandColumnCustomButton ID="btnViewResult" Text="Result" Styles-Style-CssClass="waves-effect waves-light btn" />
                                                </CustomButtons>
                                            </dx:GridViewCommandColumn>
                                        </Columns>
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                        </Styles>
                                        <Toolbars>
                                            <dx:GridViewToolbar  Visible="true">
                                                <Items>
                                                    <dx:GridViewToolbarItem>
                                                        <Template>
                                                            <dx:ASPxButtonEdit ID="txtSearch" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                        </Template>
                                                    </dx:GridViewToolbarItem>
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>
                                    </dx:ASPxGridView>


                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <%--  <dx:TabPage Text="Answer" ClientVisible="false">
                <ContentCollection>
                    <dx:ContentControl>

                        <dx:ASPxSplitter ID="ASPxSplitter1" runat="server" Width="100%" Height="800" ClientInstanceName="ASPxSplitter1" BackColor="Transparent">
                            <Panes>
                                <dx:SplitterPane AutoWidth="true" AutoHeight="false" Name="SplitterPane1" ContentUrl="about:blank" ScrollBars="Auto">
                                    <PaneStyle Border-BorderWidth="0" BackColor="Transparent"></PaneStyle>
                                </dx:SplitterPane>
                            </Panes>
                        </dx:ASPxSplitter>

                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>--%>
                    </TabPages>
                </dx:ASPxPageControl>

            </div>
        </div>
    </div>


    <%--  --%>

    <dx:XpoDataSource runat="server" DefaultSorting="EXAM_DATE DESC" TypeName="BI_EXAM.Models.EXAM_EXAMINATION" ID="XpoDataSource1" Criteria="[EXAMINEEs] [[EMP_ID] = ?param1]">
        <CriteriaParameters>
            <asp:SessionParameter Name="param1" Type="String" SessionField="USER_ID" />
        </CriteriaParameters>
    </dx:XpoDataSource>

      <dx:XpoDataSource runat="server"  TypeName="BI_EXAM.Models.EXAM_COURSE" ID="XpoDataSource2">
      
    </dx:XpoDataSource>


</asp:Content>
