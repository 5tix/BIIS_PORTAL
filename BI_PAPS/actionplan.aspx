<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="actionplan.aspx.cs" Inherits="BIIS_PORTAL.BI_PAPS.actionplan" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">

    <script type="text/javascript">
        function changeStat(s, e) {

            var status = s.GetText("STATUS");


            if (status == "DELAYED" || status == "CANCELLED") {

                ActionGrid1.GetEditor("ROOT_CAUSE_ANALYSIS").SetVisible(true);
                //  ActionGrid1.GetEditor("ROOT_CAUSE_ANALYSIS").SetEnabled(true);


                ActionGrid1.GetEditor("CORRECTIVE_ACTION").SetVisible(true);
                // ActionGrid1.GetEditor("CORRECTIVE_ACTION").SetEnabled(true);



            }

            else {

                ActionGrid1.GetEditor("ROOT_CAUSE_ANALYSIS").SetVisible(false);
                // ActionGrid1.GetEditor("ROOT_CAUSE_ANALYSIS").SetEnabled(false);

                ActionGrid1.GetEditor("CORRECTIVE_ACTION").SetVisible(false);
                // ActionGrid1.GetEditor("CORRECTIVE_ACTION").SetEnabled(false);

            }
        }



        function tabchange(s, e) {

            var filterstatus = "";
            if (tcstatus.GetActiveTab().name != "s01") {
                if (tcstatus.GetActiveTab().name == "s02") {

                   

                    filterstatus = "[STATUS] == 'ACCOMPLISHED'";

                } else if (tcstatus.GetActiveTab().name == "s03") {
                    filterstatus = "[STATUS] == 'ONGOING'";
                 
                } else if (tcstatus.GetActiveTab().name == "s04") {
                    filterstatus = "[STATUS] == 'DELAYED'";
                    
                    //} else if (tcstatus.GetActiveTab().name == "s05") {
                    //    filterstatus = "[STATUS] == 'FOR IMPLEMENTATION'";
                } else if (tcstatus.GetActiveTab().name == "s06") {
                    filterstatus = "[STATUS] == 'CANCELLED'";
                  
                }
            }
            ActionGrid1.ApplyFilter(filterstatus);

        } 


    </script>

    <style type="text/css">
   /*   body {
            
            display: flex;
            min-height: 100vh;
            flex-direction: column;
            background-image: url(../assets/images/logo-opa.png);
            background-size:800px;
            background-position-x:top;
            background-position-y:left;
            background-color: #E5E5E5;
            background-repeat: no-repeat;
            background-attachment: fixed;
        }*/

      /*  body {
            
            display: flex;
            min-height: 100vh;
            flex-direction: column;
            background-color: #fcfcfc;
            background-image: url(../assets/images/bi-logo.png) !important;
            background-repeat: no-repeat;
            background-attachment: fixed;
            background-position-x: right;
            background-position-y: center;
            
        }*/
        body {
            background-image: unset !important;
        }

       .lblPageTitleHead {
            text-align:left !important;
            position:relative;
            top:26px;
           left:22px;
         

        }
        .imglogo {
            height:100px;
            width:100px;
            float:left;
/*            position:relative;
            left: 600px;*/
          /*  text-underline-position: under;*/
             
     
            
            

        }

         .img {

            /* background-image: url(../assets/images/bi-logo.png) !important;*/

            position:absolute;
            height:650px;
            width:650px;
            opacity:0.2;
            background-repeat:no-repeat;
            right:100px;
            top:90px;
            z-index:-1000;
            

           
            
         }  

        .dxmLite_MaterialCompact .dxctToolbar_MaterialCompact.dxm-main.dxmtb {
            background-color: transparent !important;
        }

        
 
      
   
        
    </style>


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    

    <div class="container1" style="margin: 0px 150px;">
        <div class="row">
            <div class="col s12">
               <%-- <center>--%>
                    <div class="row">
                        <img src="../assets/images/bi-logo.png" class="img"/>
                       <%--<img src="../assets/images/ppd-logo.png" class="imglogo"/>--%>

                    <h2 class="lblPageTitleHead"><b>ACTION PLAN</b></h2>
                    <center>
                        </div>
                     
                        <%--Form Layout--%>
                        <div class="col s6">
                            <dx:ASPxFormLayout runat="server" DataSourceID="SqlDataSourcePAPS" Width="100%">

                                <Styles>
                                    <LayoutItem>
                                        <Caption Font-Bold="true" Font-Size="Large" ForeColor="Black">
                                        </Caption>
                                       
                                        
                                    </LayoutItem>

                                </Styles>

                                <Items>
                                    <dx:LayoutItem FieldName="PRIORITY_PLANS_AND_PROGRAMS" Caption="Priority PAPs" CaptionSettings-VerticalAlign="Middle" ColSpan="1">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="200%" Font-Size="Large" Font-Bold="true"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>

                                    <dx:LayoutItem FieldName="ID" ColSpan="1" CaptionSettings-VerticalAlign="Middle" ClientVisible="false">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="170px" Font-Size="Large"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>

                                    <dx:LayoutItem FieldName="DOJ_STRAT_MATRIX" ColSpan="1" Caption="DOJ Strategy Matrix" CaptionSettings-VerticalAlign="Middle">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="200%" Font-Size="Large" Font-Bold="true"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>

                                    <dx:LayoutItem FieldName="BI_QUAL_OBJ" ColSpan="1" Caption="BI Quality Objective" CaptionSettings-VerticalAlign="Middle">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="200%" Font-Size="Large" Font-Bold="true"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>

                                    <dx:LayoutItem FieldName="KEY_FOCUS" ColSpan="1" Caption="Key Focus Area" CaptionSettings-VerticalAlign="Middle">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="200%" Font-Size="Large" Font-Bold="true"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>

                                    <dx:LayoutItem FieldName="OFFICE_PRIMARILY_RESPONSIBLE" ColSpan="1" Caption="Office Primarily Responsible" CaptionSettings-VerticalAlign="Middle">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="200%" Font-Size="Large" Font-Bold="true"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>

                                      <dx:LayoutItem FieldName="BUDGET" ColSpan="1" Caption="Estimate Budget" CaptionSettings-VerticalAlign="Middle" >
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="200%" Font-Size="Large" Font-Bold="true"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>

                                    <dx:LayoutItem FieldName="TIME_START" ColSpan="1" Caption="Date Start" CaptionSettings-VerticalAlign="Middle">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Font-Size="Large" Font-Bold="true"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>

                                    <dx:LayoutItem FieldName="TIME_END" ColSpan="1" Caption="Date End" CaptionSettings-VerticalAlign="Middle">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Font-Size="Large" Font-Bold="true"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>

                                    <dx:LayoutItem FieldName="CLASSIFICATION" ColSpan="1" Caption="Classification" CaptionSettings-VerticalAlign="Middle">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="200%" Font-Size="Large" Font-Bold="true"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>

                                    <dx:LayoutItem FieldName="STATUS_PAPS" ColSpan="1" Caption="Status" CaptionSettings-VerticalAlign="Middle">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="200%" Font-Size="Large" Font-Bold="true"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>

                                    <dx:LayoutItem FieldName="DESCRIPTION" ColSpan="1" Caption="Description" CaptionSettings-VerticalAlign="Middle">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="200%" Font-Size="Large" Font-Bold="true"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>

                                    <dx:LayoutItem FieldName="UP_BY_USERID" ColSpan="1" ClientVisible="false" CaptionSettings-VerticalAlign="Middle">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="200%" Font-Size="Large"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>

                                    <dx:LayoutItem FieldName="UP_BY_FULLNAME" ColSpan="1" ClientVisible="false" CaptionSettings-VerticalAlign="Middle">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="200%" Font-Size="Large"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>

                                    <dx:LayoutItem FieldName="UP_BY_DATE" ColSpan="1" ClientVisible="false" CaptionSettings-VerticalAlign="Middle">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxDateEdit runat="server" Font-Size="Large"></dx:ASPxDateEdit>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>

                                    <dx:LayoutItem FieldName="DATE_CREATED" ColSpan="1" ClientVisible="false" CaptionSettings-VerticalAlign="Middle">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxDateEdit runat="server" Font-Size="Large"></dx:ASPxDateEdit>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>

                                    <dx:LayoutItem FieldName="CQ_SEARCH" ColSpan="1" ClientVisible="false" CaptionSettings-VerticalAlign="Middle">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="200%" Font-Size="Large"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                </Items>

                            </dx:ASPxFormLayout>
                        </div>




                        <div class="row">
                            <div class="col s12">

                                <dx:ASPxTabControl runat="server" ID="tcstatus" ClientInstanceName="tcstatus" Font-Size="X-Large" TabStyle-Font-Bold="true" Width="100%">
                                    <ClientSideEvents ActiveTabChanged="tabchange" />
                                    <Tabs>
                                        <dx:Tab Name="s01" Text="All">
                                            <TabStyle ForeColor="#000000"></TabStyle>
                                        </dx:Tab>
                                        <dx:Tab Name="s02" Text="Accomplished">
                                            <TabStyle ForeColor="#019801"></TabStyle>
                                        </dx:Tab>
                                        <dx:Tab Name="s03" Text="Ongoing">
                                            <TabStyle ForeColor="#F9C851"></TabStyle>
                                        </dx:Tab>
                                        <dx:Tab Name="s04" Text="Delayed">
                                            <TabStyle ForeColor="#CC0000"></TabStyle>
                                        </dx:Tab>
                                        <%-- <dx:Tab Name="s05" Text="For Implementation ALL=#aaaaaa, acc=#019801, ongoing=#F9C851, delayed=#CC0000, cancelled=#aaaaaa, search=&#xf002">
                                            <TabStyle ForeColor="#000000"></TabStyle>
                                        </dx:Tab>--%>
                                        <dx:Tab Name="s06" Text="Cancelled">
                                            <TabStyle ForeColor="#aaaaaa"></TabStyle>
                                        </dx:Tab>
                                    </Tabs>
                                </dx:ASPxTabControl>

                                <%--GridView--%>
                                <dx:ASPxGridView ID="ActionGrid1" ClientInstanceName="ActionGrid1" DataSourceID="SqlDataSource1" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" OnRowInserting="ActionGrid1_RowInserting" OnRowUpdating="ActionGrid1_RowUpdating" OnHtmlDataCellPrepared="ColoredStatus_HtmlDataCellPrepared" OnCustomSummaryCalculate="ActionGrid1_CustomSummaryCalculate" OnBeforeGetCallbackResult="ActionGrid1_BeforeGetCallbackResult">
                                    <SettingsSearchPanel CustomEditorID="txtSearch" />
                                    <Styles>

                                        <SearchPanel CssClass="col l4 s12"></SearchPanel>

                                    </Styles>

                                    <Toolbars>
                                        <dx:GridViewToolbar Visible="true">
                                            <Items>
                                                <dx:GridViewToolbarItem >
                                                    <Template>

                                                        <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>

                                                    </Template>
                                                </dx:GridViewToolbarItem>

                                                <dx:GridViewToolbarItem Command="New" BeginGroup="true" Name="CreateNewActionplan" Text="New Action Plan">
                                                    <Image IconID="actions_addfile_16x16office2013"></Image>


                                                </dx:GridViewToolbarItem>

                                                <dx:GridViewToolbarItem BeginGroup="true" Command="ExportToXlsx" />

                                                 <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" Text="Refresh" Image-IconID="xaf_action_refresh_svg_gray_16x16" />  

                                            </Items>
                                        </dx:GridViewToolbar>

                                    </Toolbars>


                                    <SettingsSearchPanel Visible="true" />
                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                    <Settings ColumnMinWidth="90" />
                                    <SettingsCommandButton>
                                        <CancelButton Text=" Cancel">
                                            <Styles>
                                                <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                            </Styles>
                                        </CancelButton>
                                        <DeleteButton Text="&#xf014;">
                                            <Styles>
                                                <Style CssClass="red-text" Font-Size="Large"></Style>
                                            </Styles>
                                        </DeleteButton>
                                        <EditButton Text="&#xf044;">
                                            <Styles>
                                                <Style Font-Size="Large" ForeColor="#507DC1"></Style>
                                            </Styles>
                                        </EditButton>
                                        <NewButton Text=" ">
                                            <Styles>
                                                <Style CssClass="fa fa-2x fa-plus-square"></Style>

                                            </Styles>
                                        </NewButton>
                                        <UpdateButton Text=" Save">
                                            <Styles>
                                                <Style CssClass="fa fa-save pull-right"></Style>
                                            </Styles>
                                        </UpdateButton>
                                    </SettingsCommandButton>

                                    <%--  <SettingsPopup>
                                <HeaderFilter Height="350" Width="250" />
                            </SettingsPopup>--%>

                                    <%-- <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" CellStyle-BackColor="Pink"/>--%>

                                    <Columns>
                                       
                                        <dx:GridViewDataColumn FieldName="ID" ShowInCustomizationForm="True" Caption="ID" VisibleIndex="0" Visible="false">
                                            <EditFormSettings VisibleIndex="0" ColumnSpan="50" />
                                        </dx:GridViewDataColumn>

                                        <dx:GridViewDataColumn FieldName="ACTION_STEPS" ShowInCustomizationForm="True" Caption="Action Steps" SortOrder="Ascending" VisibleIndex="1" >
                                            <EditFormSettings VisibleIndex="1" ColumnSpan="200" />
                                        </dx:GridViewDataColumn>

                                        <dx:GridViewDataColumn FieldName="TARGET_OUTPUT" ShowInCustomizationForm="True" Caption="Target Output" VisibleIndex="2" >
                                            <EditFormSettings VisibleIndex="2" ColumnSpan="200" />
                                        </dx:GridViewDataColumn>

                                        <dx:GridViewDataColumn FieldName="OFFICE_PRIMARILY_RESPONSIBLE" ShowInCustomizationForm="True" Caption="Office Primarily Responsible" VisibleIndex="3" >
                                            <EditFormSettings VisibleIndex="3" ColumnSpan="200" />
                                        </dx:GridViewDataColumn>

                                        <dx:GridViewDataDateColumn FieldName="DEADLINE" ShowInCustomizationForm="True" Caption="Timeline" PropertiesDateEdit-DisplayFormatString="dd MMMM yyyy" VisibleIndex="4" >
                                            <EditFormSettings VisibleIndex="4" ColumnSpan="4" />
                                        </dx:GridViewDataDateColumn>

                                        <%--<dx:GridViewDataSpinEditColumn FieldName="PERCENTAGE" ShowInCustomizationForm="True" Caption="Percentage" VisibleIndex="5" PropertiesSpinEdit-MinValue="0" PropertiesSpinEdit-MaxValue="100" PropertiesSpinEdit-NumberFormat="Percent" PropertiesSpinEdit-ValidationSettings-RegularExpression-ValidationExpression="0|100" PropertiesSpinEdit-ValidationSettings-RegularExpression-ErrorText="You must input 0 or 100 Value Only" >
                                            <EditFormSettings VisibleIndex="5" ColumnSpan="4" />
                                            <PropertiesSpinEdit Width="100%">
                                                <ValidationSettings Display="Dynamic"></ValidationSettings>
                                            </PropertiesSpinEdit>
                                        </dx:GridViewDataSpinEditColumn>--%>

                                       <dx:GridViewDataComboBoxColumn FieldName="PERCENTAGE" Caption="Percentage" VisibleIndex="5">
                                               <PropertiesComboBox AllowNull="false" DropDownStyle="DropDown" >
                                                <Items>
                                                    <dx:ListEditItem Text="0%" Value="0" />
                                                    <dx:ListEditItem Text="100%" Value="100" />
                                                </Items>
                                            </PropertiesComboBox>
                                            <EditFormSettings VisibleIndex="5" ColumnSpan="4" Visible="False" />
                                        </dx:GridViewDataComboBoxColumn>

                                        <dx:GridViewDataComboBoxColumn FieldName="STATUS" UnboundType="String" Caption="Status" VisibleIndex="6" >

                                            <%--   <PropertiesComboBox DataSourceID="DropDownTbl" IncrementalFilteringMode="StartsWith" 
                                        TextField="STATUS" ValueField="STATUS" ValueType="System.String" DropDownStyle="DropDownList">
                                             <ClientSideEvents SelectedIndexChanged="changeStat" />
                                        <ClearButton DisplayMode="OnHover" />
                                    </PropertiesComboBox>--%>

                                            <PropertiesComboBox AllowNull="false">
                                                <ClientSideEvents SelectedIndexChanged="changeStat" />

                                                <Items>
                                                    <dx:ListEditItem Text="ACCOMPLISHED" Value="ACCOMPLISHED" />
                                                    <dx:ListEditItem Text="ONGOING" Value="ONGOING"/>
                                                    <%--<dx:ListEditItem Text="FOR IMPLEMENTATION" Value="FOR IMPLEMENTATION" ColumnSpan="200" />--%>
                                                    <dx:ListEditItem Text="DELAYED" Value="DELAYED" />
                                                    <dx:ListEditItem Text="CANCELLED" Value="CANCELLED" />
                                                </Items>
                                            </PropertiesComboBox>
                                            <EditFormSettings VisibleIndex="6" ColumnSpan="100" />

                                        </dx:GridViewDataComboBoxColumn>

                                        <dx:GridViewDataMemoColumn FieldName="ROOT_CAUSE_ANALYSIS" ShowInCustomizationForm="True" PropertiesMemoEdit-Height="100" Caption="Root Cause Analysis" VisibleIndex="7">
                                            <EditFormSettings VisibleIndex="7" ColumnSpan="200" Caption="Root Cause Analysis (5 Whys)" />
                                        </dx:GridViewDataMemoColumn>

                                        <dx:GridViewDataMemoColumn FieldName="CORRECTIVE_ACTION" ShowInCustomizationForm="True" PropertiesMemoEdit-Height="100" Caption="Corrective Action" VisibleIndex="8">
                                            <EditFormSettings VisibleIndex="8" ColumnSpan="2000" />
                                        </dx:GridViewDataMemoColumn>

                                        <dx:GridViewDataColumn FieldName="UP_BY_USERID" ShowInCustomizationForm="True" Caption="Updated by USERID" Visible="false" VisibleIndex="9">
                                            <EditFormSettings VisibleIndex="9" ColumnSpan="50" Visible="False" />
                                        </dx:GridViewDataColumn>

                                        <dx:GridViewDataColumn FieldName="UP_BY_FULLNAME" ShowInCustomizationForm="True" Caption="Updated by" Visible="false" VisibleIndex="10">
                                            <EditFormSettings VisibleIndex="10" ColumnSpan="500" Visible="False" />
                                        </dx:GridViewDataColumn>

                                        <dx:GridViewDataDateColumn FieldName="UP_BY_DATE" ShowInCustomizationForm="True" Caption="Date Updated" Visible="false" VisibleIndex="11">
                                            <EditFormSettings VisibleIndex="11" ColumnSpan="4" Visible="False" />
                                        </dx:GridViewDataDateColumn>

                                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" ShowInCustomizationForm="True" Caption="Date Created" PropertiesDateEdit-DisplayFormatString="dd MMMM yyyy" VisibleIndex="12">
                                            <EditFormSettings VisibleIndex="12" ColumnSpan="4" Visible="False" />
                                        </dx:GridViewDataDateColumn>

                                        <dx:GridViewDataDateColumn FieldName="CREATED_BY_ID" ShowInCustomizationForm="True" Caption="Created by ID" Visible="false" VisibleIndex="13">
                                            <EditFormSettings VisibleIndex="13" ColumnSpan="4" Visible="false" />
                                        </dx:GridViewDataDateColumn>

                                        <dx:GridViewDataDateColumn FieldName="CREATED_BY_FULLNAME" ShowInCustomizationForm="True" Caption="Created by" VisibleIndex="14" >
                                            <EditFormSettings VisibleIndex="14" ColumnSpan="4" Visible="false" />
                                        </dx:GridViewDataDateColumn>

                                        <dx:GridViewDataColumn FieldName="CQ_SEARCH" ShowInCustomizationForm="True" Caption="CQ Search" Visible="false" VisibleIndex="15">
                                            <EditFormSettings VisibleIndex="15" ColumnSpan="2000" Visible="false" />
                                        </dx:GridViewDataColumn>

                                        <dx:GridViewDataColumn FieldName="PAPSYEAR_ID" ShowInCustomizationForm="True" Caption="PAPS ID" Visible="false" VisibleIndex="16">
                                            <EditFormSettings VisibleIndex="16" ColumnSpan="2000" Visible="false" />
                                        </dx:GridViewDataColumn>

                                        <dx:GridViewDataColumn FieldName="IS_DELETED" ShowInCustomizationForm="True" Caption="Retrieve Value" VisibleIndex="17" Visible="false">
                                            <EditFormSettings VisibleIndex="17" ColumnSpan="2000" Visible="false" />
                                        </dx:GridViewDataColumn>

                                         <dx:GridViewCommandColumn ShowNewButtonInHeader="false" ShowEditButton="true" Caption="Modify" VisibleIndex="18" />
                                        <dx:GridViewCommandColumn ShowDeleteButton="true" Caption="Delete" VisibleIndex="19" />

                                    </Columns>

                                    <%--AVERAGE--%>

                                    <Settings ShowFooter="true" />
                                    <TotalSummary>
                                      <%--  <dx:ASPxSummaryItem FieldName="ACTION_STEPS" SummaryType="Count" Visible="false" />--%>
                                        <dx:ASPxSummaryItem FieldName="PERCENTAGE" SummaryType="Average" DisplayFormat="Total Average: {0:N}%" />
                                        
                                    </TotalSummary>

                                    <%-- COLORED STATUS  - DELAYED - ONGOING - ACCOMPLISHED--%>
                                    <FormatConditions>

                                        <dx:GridViewFormatConditionHighlight FieldName="STATUS" Expression="[STATUS] = 'DELAYED'" Format="LightRedFillWithDarkRedText" />
                                        <dx:GridViewFormatConditionHighlight FieldName="STATUS" Expression="[STATUS] = 'ONGOING'" Format="YellowFillWithDarkYellowText" />
                                        <dx:GridViewFormatConditionHighlight FieldName="STATUS" Expression="[STATUS] = 'ACCOMPLISHED'" Format="GreenFillWithDarkGreenText" />
                                    </FormatConditions>

                                    <%--EXPORT TO EXCEL FILE--%>
                                    <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" />

                                    <%--POPUP EDIT FORM --%>
                                    <SettingsEditing EditFormColumnCount="3" Mode="PopupEditForm" />


                                    <EditFormLayoutProperties AlignItemCaptionsInAllGroups="true">


                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="768" />

                                    </EditFormLayoutProperties>

                                    <SettingsPopup EditForm-HorizontalAlign="WindowCenter" EditForm-VerticalAlign="WindowCenter">
                                        <EditForm Width="800">

                                            <SettingsAdaptivity Mode="OnWindowInnerWidth" SwitchAtWindowInnerWidth="768" />

                                        </EditForm>


                                    </SettingsPopup>
                                    <%--   <SettingsPager Mode="ShowAllRecords" />--%>

                                    <%--HOVER IN GRIDVIEW--%>
                                    <Styles>
                                        <Header Font-Bold="false" HorizontalAlign="Left" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
                                        <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                                        <FocusedRow BackColor="#F5F5F5" ForeColor="Black"></FocusedRow>
                                    </Styles>

                                    <%--PAGER--%>
                                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                    </SettingsPager>


                                </dx:ASPxGridView>
                  </div>
               </div>
            </div>
        </div>
    </div>

    <%--ACTIONPLAN connection string / RETRIEVING DATA AND SELECT AVG(PERCENTAGE) FROM ACTIONPLAN WHERE PAPSYEAR_ID = :PAPSYEAR_ID --%>

    <asp:SqlDataSource runat="server" ID="SqlDataSource1" ConnectionString='<%$ ConnectionStrings:BI_PAPS %>' ProviderName='<%$ ConnectionStrings:BI_PAPS.ProviderName %>'
        SelectCommand="SELECT * FROM PAPS_ACTIONPLAN WHERE PAPSYEAR_ID = :PAPSYEAR_ID AND IS_DELETED = '0'"
        InsertCommand='INSERT INTO "PAPS_ACTIONPLAN" 
        ("ID", "ACTION_STEPS", "TARGET_OUTPUT", "OFFICE_PRIMARILY_RESPONSIBLE", "DEADLINE", "PERCENTAGE", "STATUS", "ROOT_CAUSE_ANALYSIS", "CORRECTIVE_ACTION", "DATE_CREATED", 
         "CREATED_BY_ID", "CREATED_BY_FULLNAME", "CQ_SEARCH", "PAPSYEAR_ID") 
         VALUES (:ID, :ACTION_STEPS, :TARGET_OUTPUT, :OFFICE_PRIMARILY_RESPONSIBLE, :DEADLINE, :PERCENTAGE, :STATUS, :ROOT_CAUSE_ANALYSIS, :CORRECTIVE_ACTION, :DATE_CREATED, :CREATED_BY_ID, :CREATED_BY_FULLNAME, :CQ_SEARCH, :PAPSYEAR_ID)'
        DeleteCommand="UPDATE PAPS_ACTIONPLAN SET IS_DELETED = '1' WHERE ID = :ID"
        UpdateCommand='UPDATE PAPS_ACTIONPLAN SET ACTION_STEPS = :ACTION_STEPS, TARGET_OUTPUT = :TARGET_OUTPUT, OFFICE_PRIMARILY_RESPONSIBLE = :OFFICE_PRIMARILY_RESPONSIBLE,
        DEADLINE = :DEADLINE, PERCENTAGE = :PERCENTAGE, STATUS = :STATUS, ROOT_CAUSE_ANALYSIS = :ROOT_CAUSE_ANALYSIS, CORRECTIVE_ACTION = :CORRECTIVE_ACTION, UP_BY_USERID = :UP_BY_USERID,
        UP_BY_FULLNAME = :UP_BY_FULLNAME, UP_BY_DATE = :UP_BY_DATE, CQ_SEARCH = :CQ_SEARCH, PAPSYEAR_ID = :PAPSYEAR_ID WHERE (ID = :ID)'>

        <SelectParameters>
            <asp:QueryStringParameter Name="PAPSYEAR_ID" QueryStringField="papsId" />
        </SelectParameters>

        <DeleteParameters>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
        </DeleteParameters>

        <InsertParameters>

            <asp:Parameter Name="ID" Type="String"></asp:Parameter>

            <asp:Parameter Name="ACTION_STEPS" Type="String"></asp:Parameter>

            <asp:Parameter Name="TARGET_OUTPUT" Type="String"></asp:Parameter>

            <asp:Parameter Name="OFFICE_PRIMARILY_RESPONSIBLE" Type="String"></asp:Parameter>

            <asp:Parameter Name="DEADLINE" Type="DateTime"></asp:Parameter>

            <asp:Parameter Name="PERCENTAGE" Type="Decimal"></asp:Parameter>

            <asp:Parameter Name="STATUS" Type="String"></asp:Parameter>

            <asp:Parameter Name="ROOT_CAUSE_ANALYSIS" Type="String"></asp:Parameter>

            <asp:Parameter Name="CORRECTIVE_ACTION" Type="String"></asp:Parameter>

            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>

            <asp:Parameter Name="CREATED_BY_ID" Type="String"></asp:Parameter>

            <asp:Parameter Name="CREATED_BY_FULLNAME" Type="String"></asp:Parameter>

            <asp:Parameter Name="CQ_SEARCH" Type="String"></asp:Parameter>

            <asp:Parameter Name="PAPSYEAR_ID" Type="String"></asp:Parameter>






            <%--  <asp:SessionParameter Name="PAPSYEAR_ID" SessionField="sessionPAPSID" />--%>
        </InsertParameters>



        <UpdateParameters>

            <asp:Parameter Name="ID" Type="String"></asp:Parameter>

            <asp:Parameter Name="ACTION_STEPS" Type="String"></asp:Parameter>

            <asp:Parameter Name="TARGET_OUTPUT" Type="String"></asp:Parameter>

            <asp:Parameter Name="OFFICE_PRIMARILY_RESPONSIBLE" Type="String"></asp:Parameter>

            <asp:Parameter Name="DEADLINE" Type="DateTime"></asp:Parameter>

            <asp:Parameter Name="PERCENTAGE" Type="Decimal"></asp:Parameter>

            <asp:Parameter Name="STATUS" Type="String"></asp:Parameter>

            <asp:Parameter Name="ROOT_CAUSE_ANALYSIS" Type="String"></asp:Parameter>

            <asp:Parameter Name="CORRECTIVE_ACTION" Type="String"></asp:Parameter>

            <asp:Parameter Name="UP_BY_USERID" Type="String"></asp:Parameter>

            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>

            <asp:Parameter Name="UP_BY_DATE" Type="DateTime"></asp:Parameter>

            <asp:Parameter Name="CQ_SEARCH" Type="String"></asp:Parameter>

            <asp:Parameter Name="PAPSYEAR_ID" Type="String"></asp:Parameter>





            <%--       <asp:SessionParameter Name="PAPSYEAR_ID" SessionField="sessionPAPSID" TO_CHAR(PAPS_PLANS_PROG.BUDGET, '{0:C}') AS BUDGET EX_NUMBER_FORMAT(PAPS_PLANS_PROG.BUDGET) AS BUDGET/>--%>
        </UpdateParameters>
    </asp:SqlDataSource>



    <%--Form Layout plans prog connection string --%>

    <asp:SqlDataSource runat="server" ID="SqlDataSourcePAPS" ConnectionString='<%$ ConnectionStrings:BI_PAPS %>' ProviderName='<%$ ConnectionStrings:BI_PAPS.ProviderName %>'
        SelectCommand="SELECT PAPS_PLANS_PROG.PRIORITY_PLANS_AND_PROGRAMS, PAPS_PLANS_PROG.ID, PAPS_PLANS_PROG.DOJ_STRAT_MATRIX, PAPS_PLANS_PROG.BI_QUAL_OBJ, PAPS_PLANS_PROG.KEY_FOCUS, PAPS_PLANS_PROG.OFFICE_PRIMARILY_RESPONSIBLE, EX_NUMBER_FORMAT(PAPS_PLANS_PROG.BUDGET) AS BUDGET, 
        TO_CHAR(PAPS_PLANS_PROG.TIME_START, 'dd Month YYYY') AS TIME_START, TO_CHAR(PAPS_PLANS_PROG.TIME_END, 'dd Month YYYY') AS TIME_END, PAPS_PLANS_PROG.CLASSIFICATION, PAPS_PLANS_PROG.STATUS_PAPS, PAPS_PLANS_PROG.DESCRIPTION FROM PAPS_PLANS_PROG WHERE  ID =:ID  ">

        <SelectParameters>
            <asp:QueryStringParameter Name="ID" QueryStringField="papsId" />
        </SelectParameters>
    </asp:SqlDataSource>

    <%--DropDownTbl connection string

    <asp:SqlDataSource ID="DropDownTbl" runat="server" ConnectionString='<%$ ConnectionStrings:ConnectionString1 %>' ProviderName='<%$ ConnectionStrings:ConnectionString1.ProviderName %>'
        SelectCommand='SELECT * FROM "DropDownTbl"'></asp:SqlDataSource>--%>

   <%-- ACTION PLAN LOGS--%>
       <asp:SqlDataSource ID="ACTION_PLAN_LOGS" runat="server" ConnectionString='<%$ ConnectionStrings:BI_PAPS %>' ProviderName='<%$ ConnectionStrings:BI_PAPS.ProviderName %>'
          InsertCommand='INSERT INTO "PAPS_ACTION_PLAN_LOGS" 
                            (USER_ID, FULLNAME, ACTION, DATE_CREATED) 
                            VALUES (:USER_ID, :FULLNAME, :ACTION, :DATE_CREATED)'>

               <InsertParameters>

  


            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>

            <asp:Parameter Name="FULLNAME" Type="String"></asp:Parameter>

            <asp:Parameter Name="ACTION" Type="String"></asp:Parameter>

            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>



        </InsertParameters>

      </asp:SqlDataSource>
</asp:Content>
