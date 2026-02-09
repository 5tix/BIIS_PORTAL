<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="plans-prog.aspx.cs" Inherits="BIIS_PORTAL.BI_PAPS.plans_prog" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">

  
    <script type="text/javascript">
        function cbcClick() {
            MainGrid.GetRowValues(MainGrid.GetFocusedRowIndex(), 'ID', OnGetRowValues);
        }
        function OnGetRowValues(values) {
            //alert(values[1]);
            //$("#hfID").val();
            //$("#hfName").val(values[1]);
            //$("#hfDoJ").val(values[2]);
            //alert(values[1]);
            //window.open("ACTIONPLAN.aspx?papsId=" + values[0] + "&PapsYearId=" + values[1], "_blank");

            window.open("actionplan.aspx?papsId=" + values, "_blank");


            //cbgetvalues.PerformCallback();
        }


        function tabchange(s, e) {

            var filterstatus = "";
            if (tcstatus.GetActiveTab().name != "s01") {
                if (tcstatus.GetActiveTab().name == "s02") {

                    filterstatus = "[STATUS_PAPS] == 'ACCOMPLISHED'";

                } else if (tcstatus.GetActiveTab().name == "s03") {
                    filterstatus = "[STATUS_PAPS] == 'ONGOING'";
                } else if (tcstatus.GetActiveTab().name == "s04") {
                    filterstatus = "[STATUS_PAPS] == 'DELAYED'";
                    //} else if (tcstatus.GetActiveTab().name == "s05") {
                    //    filterstatus = "[STATUS] == 'FOR IMPLEMENTATION'";
                } else if (tcstatus.GetActiveTab().name == "s06") {
                    filterstatus = "[STATUS_PAPS] == 'CANCELLED'";
                }
            }
            MainGrid.ApplyFilter(filterstatus);

        }

        function RefreshClick(s, e) {
            if (e.item.name == "refresh") {
                window.location.reload();
            }

        }


    </script>


  <style type="text/css">
      /*body {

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

     /* body {

      
     
        display: flex;
        min-height: 100vh;
    flex-direction: column;
    background-color: #fcfcfc;
    background-image: url(../images/ppd-logo.png);
    background-repeat: no-repeat;
    background-attachment: fixed;
    background-position-x: right;
    background-position-y: 90%;
      }*/

     body {
            background-image: unset !important;
        }

       .lblPageTitleHead {
            text-align:left !important;
            position:relative;
            top:45px;
            left:10px;
         

        }
        .imglogo {
            height:150px;
            width:150px;
            float:left;
           
          /*  position:relative;
            left: 600px;*/
          /*  text-underline-position: under;*/
             
     
            
            

        }
      .lblPercRate {
      text-align:right;
      }

      /*.img {

             background-image: url(../assets/images/bi-logo.png) !important;

            position:absolute;
            height:250px;
            width:250px;
            opacity:0.2;
            background-repeat:no-repeat;
            right:385px;
            top:90px;
            z-index:-1000;
           
            
         }  */

        .dxmLite_MaterialCompact .dxctToolbar_MaterialCompact.dxm-main.dxmtb {
            background-color: transparent !important;
        }

        
 
   
        
    </style>

   


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">


    <%-- Hidden field Session--%>
    <%--<asp:HiddenField ID="hfID" ClientIDMode="Static" runat="server" />
    <asp:HiddenField ID="hfName" runat="server" ClientIDMode="Static" />
    <asp:HiddenField ID="hfDoJ" runat="server" ClientIDMode="Static" />--%>
    <dx:ASPxCallback runat="server" ID="cbgetvalues" ClientInstanceName="cbgetvalues" OnCallback="cbgetvalues_Callback">
        <ClientSideEvents EndCallback='function(){ window.open("actionplan.aspx?papsId=", "_blank") }' />
    </dx:ASPxCallback>
    
      <div class="container1" style="margin: 0px 150px;">
        <div class="row">
            <div class="col s12">
               <%-- <center>--%>
                    <div class="row">
                        <img src="../assets/images/bi-logo.png" class="imglogo"/>
                       <%--<img src="../assets/images/ppd-logo.png" class="imglogo"/>--%>

                    <h2 class="lblPageTitleHead"><b>PROGRAMS/ ACTIVITIES/ PROJECTS (PAPs)</b></h2>
                    
                        </div>
                            <%--FILTER STATUS_PAPS ACCOMPLISHED, ONGOING, DELAYED, CANCELLED PROGRAMS/ ACTIVITIES/ PROJECTS (PAPs)--%>
                        <div class="row">
                            <div class="col s12">
                                <div class="lblPercRate">
                                <dx:ASPxLabel ID="lblCompRate" runat="server" Text="Completion Rate: " ClientInstanceName="lblCompRate" Font-Size="X-Large" Font-Bold="true" ForeColor="Green"></dx:ASPxLabel>
                                 <dx:ASPxLabel ID="lblPercRate" runat="server" Text="Completion Rate: " ClientInstanceName="lblPercRate" Font-Size="X-Large" Font-Bold="true" ForeColor="Black"></dx:ASPxLabel>
                                    </div>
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
                               

                        <%-- GridView--%>
                        <dx:ASPxGridView ID="MainGrid"  ClientInstanceName="MainGrid" DataSourceID="SqlDataSource1" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" OnDataBinding="MainGrid_DataBinding" OnRowInserting="MainGrid_RowInserting" OnRowUpdating="MainGrid_RowUpdating" OnHtmlDataCellPrepared="ColoredStatusPAPs_HtmlDataCellPrepared" OnBeforeGetCallbackResult="MainGrid_BeforeGetCallbackResult">
                              <Styles>  
                                 <Header HorizontalAlign="Center" /> 
                            </Styles>
                            <ClientSideEvents CustomButtonClick="cbcClick" />
                            <SettingsSearchPanel CustomEditorID="txtSearch" />

                           
                            <%--  <Styles>

                                  <SearchPanel CssClass="col l4 s12"></SearchPanel>
                            </Styles>--%>
                            <Toolbars>
                                <dx:GridViewToolbar Visible="true">
                                    <Items>
                                        <dx:GridViewToolbarItem>
                                            <Template>
                                                <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                            </Template>
                                        </dx:GridViewToolbarItem>

                                        <dx:GridViewToolbarItem Command="New" BeginGroup="true" Name="CreateNewPlansProg" Text="New PAPs">
                                            <Image IconID="actions_addfile_16x16office2013"></Image>

                                        </dx:GridViewToolbarItem>

                                        <dx:GridViewToolbarItem BeginGroup="true" Command="ExportToXls" />

                                        <dx:GridViewToolbarItem Command="Custom" BeginGroup="true" Name="refresh" Text="Refresh" Image-IconID="xaf_action_refresh_svg_gray_16x16"  />  

                                    </Items>

                                </dx:GridViewToolbar>

                            </Toolbars>

                                <%--Refresh button--%>
                              <ClientSideEvents ToolbarItemClick="RefreshClick" />

                            <%--    <SettingsSearchPanel Visible="true" /> --%>


                            <%-- <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Transaction....." />--%>
                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" EnableRowHotTrack="true" AllowFocusedRow="true" />

                            <Settings ColumnMinWidth="90" />
                            <SettingsCommandButton>
                                <CancelButton Text=" Cancel">
                                    <Styles>
                                        <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                    </Styles>
                                </CancelButton>
                                <DeleteButton Text="&#xf187; Archive" Styles-FocusRectStyle-Font-Size="Large">
                                    <Styles>
                                        <Style ForeColor="#507DC1"></Style>
                                    </Styles>
                                </DeleteButton>
                                <EditButton Text="&#xf044; Modify" Styles-FocusRectStyle-Font-Size="Large" >
                                    <Styles>
                                        <Style ForeColor="#507DC1"></Style>
                                    </Styles>
                                </EditButton>
                                <NewButton Text=" ">
                                    <Styles>
                                        <Style CssClass="fa fa-2x fa-plus-square" HorizontalAlign="Center"></Style>
                                    </Styles>
                                </NewButton>
                                <UpdateButton Text=" Save">
                                    <Styles>
                                        <Style CssClass="fa fa-save pull-right"></Style>
                                    </Styles>
                                </UpdateButton>
                                


                            </SettingsCommandButton>
                            
                            <SettingsPopup>
                                <HeaderFilter Height="350" Width="250" />
                            </SettingsPopup>

                            

                            <%-- <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />--%>
                            <Columns>

                                <dx:GridViewDataColumn FieldName="ID" ShowInCustomizationForm="True" Caption="ID" VisibleIndex="0" Visible="false">
                                    <EditFormSettings VisibleIndex="0" ColumnSpan="50" />
                                </dx:GridViewDataColumn>
                                <dx:GridViewDataColumn FieldName="PRIORITY_PLANS_AND_PROGRAMS" ShowInCustomizationForm="True" Caption="Priority PAPs" SortOrder="Ascending" VisibleIndex="1">
                                    <EditFormSettings VisibleIndex="1" ColumnSpan="500" />
                                </dx:GridViewDataColumn>

                                <dx:GridViewDataComboBoxColumn FieldName="DOJ_STRAT_MATRIX" ShowInCustomizationForm="True" Caption="DOJ Strategy Matrix" VisibleIndex="2" >
                                    
                                     <PropertiesComboBox AllowNull="false" Style-Wrap="True" >
                                        <Items>
                                            <dx:ListEditItem Text="1. Good governance, A.Streamline frontline processes consistent with the Anti-Red Tape Act and in line with the President's directives" Value="1. Good governance, A.Streamline frontline processes consistent with the Anti-Red Tape Act and in line with the President's directives" />
                                            <dx:ListEditItem Text="1. Good governance, B. Develop and implement automated/online processes that will streamline processes and make services for the public more accessible and efficient" Value="1. Good governance, B. Develop and implement automated/online processes that will streamline processes and make services for the public more accessible and efficient" />
                                            <dx:ListEditItem Text="1. Good governance, C. Establish and implement quality management systems towards ISO certification and efficient/streamlined processes" Value="1. Good governance, C. Establish and implement quality management systems towards ISO certification and efficient/streamlined processes" />
                                            <dx:ListEditItem Text="1. Good governance, D. Rationalize core and support processes, and document into systems and procedures manuals" Value="1. Good governance, D. Rationalize core and support processes, and document into systems and procedures manuals" />
                                            <dx:ListEditItem Text="1. Good governance, E. Establish/enhance public assistance and complaint desks in all offices nationwide with frontline services" Value="1. Good governance, E. Establish/enhance public assistance and complaint desks in all offices nationwide with frontline services" />
                                            <dx:ListEditItem Text="1. Good governance, F. Develop and implement public/client feedback mechanisms that will measure client satisfaction and facilitate submission/action on complaints for improper services and corruption" Value="1. Good governance, F. Develop and implement public/client feedback mechanisms that will measure client satisfaction and facilitate submission/action on complaints for improper services and corruption" />
                                            <dx:ListEditItem Text="1. Good governance, H. Ensure transparency and freedom of information (FOI) in terms of inclusive and efficient access to public information" Value="1. Good governance, H. Ensure transparency and freedom of information (FOI) in terms of inclusive and efficient access to public information" />
                                            <dx:ListEditItem Text="1. Good governance, I. Engage stakeholders particularly in the development/ implementation/evaluation of policies and programs, as applicable" Value="1. Good governance, I. Engage stakeholders particularly in the development/ implementation/evaluation of policies and programs, as applicable" />
                                            <dx:ListEditItem Text="1. Good governance, J. Improve human resource management including competency mapping and development programs, harmonized staffing structure, addressing compensation disparities, and managing performance" Value="1. Good governance, J. Improve human resource management including competency mapping and development programs, harmonized staffing structure, addressing compensation disparities, and managing performance" />
                                            <dx:ListEditItem Text="1. Good governance, K. Raise the efficiency of financial and physical resource management towards optimal utilization and less dependency on local government resources" Value="1. Good governance, K. Raise the efficiency of financial and physical resource management towards optimal utilization and less dependency on local government resources" />
                                            <dx:ListEditItem Text="3. Strengthen law enforcement, F. Strengthen immigration enforcement and support enactment of new Philippine Immigration Act for effective border control and regulation of foreigners, and help ensure territorial integrity and prevent entry of foreign terrorists" Value="3. Strengthen law enforcement, F. Strengthen immigration enforcement and support enactment of new Philippine Immigration Act for effective border control and regulation of foreigners, and help ensure territorial integrity and prevent entry of foreign terrorists" />
                                            <dx:ListEditItem Text="5. Increase access to justice by the poor, vulnerable, victims of injustice, and persons with special needs, B. Establish gender-sensitive, child-friendly and accessible service facilities and procedures including frontline services, public assistance desks and amenity/ infrastructure provisions" Value="5. Increase access to justice by the poor, vulnerable, victims of injustice, and persons with special needs, B. Establish gender-sensitive, child-friendly and accessible service facilities and procedures including frontline services, public assistance desks and amenity/ infrastructure provisions" />
                                            <dx:ListEditItem Text="7. Address fragmentation of the justice system through sector coordination and data sharing and harmonization, A. Support and sustain participation in the Justice Sector Coordinating Council (JSCC) as the adopted mechanism for inter-agency dialogue and coordinated implementation of reforms in the justice system" Value="7. Address fragmentation of the justice system through sector coordination and data sharing and harmonization, A. Support and sustain participation in the Justice Sector Coordinating Council (JSCC) as the adopted mechanism for inter-agency dialogue and coordinated implementation of reforms in the justice system" />
                                        </Items>
                                    </PropertiesComboBox>
                                    <EditFormSettings VisibleIndex="2" ColumnSpan="500" />
                                </dx:GridViewDataComboBoxColumn>

                                <dx:GridViewDataComboBoxColumn FieldName="BI_QUAL_OBJ" ShowInCustomizationForm="True" AllowTextTruncationInAdaptiveMode="true" Caption="BI Quality Objective" VisibleIndex="3">
                                    <PropertiesComboBox AllowNull="false">
                                       
                                        <Items>
                                            <dx:ListEditItem Text="The management commits to develop, implement, and continually improve the effectiveness of systems and processes through sound policy making and effective implementation of management strategies such as automation and modernization" Value="The management commits to develop, implement, and continually improve the effectiveness of systems and processes through sound policy making and effective implementation of management strategies such as automation and modernization" />
                                            <dx:ListEditItem Text="Securing the borders through systematic immigration control" Value="Securing the borders through systematic immigration control" />
                                            <dx:ListEditItem Text="Provide excellent immigration service in compliance with applicable laws, rules and regulations" Value="Provide excellent immigration service in compliance with applicable laws, rules and regulations" />
                                            <dx:ListEditItem Text="Providing adequate general administrative and support services to operations" Value="Providing adequate general administrative and support services to operations" />
                                            <dx:ListEditItem Text="Ensuring personnel welfare and competency through strategic Human Resource and Capacity Building Programs" Value="Ensuring personnel welfare and competency through strategic Human Resource and Capacity Building Programs" />
                                            <dx:ListEditItem Text="Adopting current trends of technology and streamlining of processes as far as practicable" Value="Adopting current trends of technology and streamlining of processes as far as practicable" />
                                            <dx:ListEditItem Text="Strengthening cooperation with other government agencies, immigration counterparts, and stakeholders" Value="Strengthening cooperation with other government agencies, immigration counterparts, and stakeholders" />
                                        </Items>
                                    </PropertiesComboBox>
                                    <EditFormSettings VisibleIndex="3" ColumnSpan="500" />
                                </dx:GridViewDataComboBoxColumn>

                                <dx:GridViewDataComboBoxColumn FieldName="KEY_FOCUS" ShowInCustomizationForm="True" Caption="Key Focus Area" VisibleIndex="4">
                                    <PropertiesComboBox AllowNull="false">
                                        <Items>
                                            <dx:ListEditItem Text="Anti-Corruption" Value="Anti-Corruption" />
                                            <dx:ListEditItem Text="Modernization" Value="Modernization" />
                                            <dx:ListEditItem Text="National Security" Value="National Security" />
                                            <dx:ListEditItem Text="Personnel Empowerment" Value="Personnel Empowerment" />
                                            <dx:ListEditItem Text="Rightsizing" Value="Rightsizing" />
                                        </Items>
                                    </PropertiesComboBox>
                                    <EditFormSettings VisibleIndex="4" ColumnSpan="500" />
                                </dx:GridViewDataComboBoxColumn>

                                <dx:GridViewDataColumn FieldName="DESCRIPTION" ShowInCustomizationForm="True" Caption="Description" VisibleIndex="5">
                                    <EditFormSettings VisibleIndex="5" ColumnSpan="500" />
                                </dx:GridViewDataColumn>

                                <dx:GridViewDataColumn FieldName="OFFICE_PRIMARILY_RESPONSIBLE" ShowInCustomizationForm="True" Caption="Office Primarily Responsible" VisibleIndex="6">
                                    <EditFormSettings VisibleIndex="6" ColumnSpan="100" />
                                </dx:GridViewDataColumn>

                                 <dx:GridViewDataTextColumn FieldName="BUDGET" Caption="Estimate Budget" VisibleIndex="7">
                                    <PropertiesTextEdit DisplayFormatString="{0:N}"/>
                                     <EditFormSettings VisibleIndex="7" ColumnSpan="100" />
                                 </dx:GridViewDataTextColumn>

                                <dx:GridViewDataDateColumn FieldName="TIME_START" ShowInCustomizationForm="True" Caption="Date Start" PropertiesDateEdit-DisplayFormatString="dd MMMM yyyy" VisibleIndex="8">
                                    <EditFormSettings VisibleIndex="8" ColumnSpan="4" />
                                </dx:GridViewDataDateColumn>

                                <dx:GridViewDataDateColumn FieldName="TIME_END" ShowInCustomizationForm="True" Caption="Date End" PropertiesDateEdit-DisplayFormatString="dd MMMM yyyy" VisibleIndex="9">
                                    <EditFormSettings VisibleIndex="9" ColumnSpan="4" />
                                </dx:GridViewDataDateColumn>

                                <dx:GridViewDataComboBoxColumn FieldName="CLASSIFICATION" ShowInCustomizationForm="True" Caption="Classification" VisibleIndex="10">
                                    <EditFormSettings VisibleIndex="10" ColumnSpan="100" />
                                    <PropertiesComboBox AllowNull="false">
                                        <Items>
                                            <dx:ListEditItem Text="Short Term (Less than 2 years)" Value="Short Term (Less than 2 years)" />
                                            <dx:ListEditItem Text="Mid-Term (2-5 years)" Value="Mid-Term (2-5 years)" />
                                            <dx:ListEditItem Text="Long Term (More than 5 years)" Value="Long Term (More than 5 years)" />
                                        </Items>
                                    </PropertiesComboBox>
                                </dx:GridViewDataComboBoxColumn>

                                <dx:GridViewDataComboBoxColumn FieldName="STATUS_PAPS" UnboundType="String" Caption="Status" VisibleIndex="11">
                                    <%--<PropertiesComboBox DataSourceID="DropDownTbl" IncrementalFilteringMode="StartsWith"
                                        TextField="STATUS" ValueField="STATUS" ValueType="System.String" DropDownStyle="DropDownList">
                                        <ClearButton DisplayMode="OnHover" />
                                    </PropertiesComboBox>--%>
                                    <PropertiesComboBox AllowNull="false">
                                        <Items>
                                            <dx:ListEditItem Text="ACCOMPLISHED" Value="ACCOMPLISHED" />
                                            <dx:ListEditItem Text="ONGOING" Value="ONGOING" />
                                            <%-- <dx:ListEditItem Text="FOR IMPLEMENTATION" Value="FOR IMPLEMENTATION" />--%>
                                            <dx:ListEditItem Text="DELAYED" Value="DELAYED" />
                                              <dx:ListEditItem Text="CANCELLED" Value="CANCELLED" />
                                        </Items>
                                    </PropertiesComboBox>
                                    <EditFormSettings VisibleIndex="11" ColumnSpan="100" />
                                </dx:GridViewDataComboBoxColumn>

                                <dx:GridViewDataColumn FieldName="UP_BY_USERID" ShowInCustomizationForm="True" Caption="Updated By USERID" Visible="false" VisibleIndex="12">
                                    <EditFormSettings VisibleIndex="12" ColumnSpan="50" Visible="False" />
                                </dx:GridViewDataColumn>

                                <dx:GridViewDataColumn FieldName="UP_BY_FULLNAME" ShowInCustomizationForm="True" Caption="Updated by" Visible="false" VisibleIndex="13">
                                    <EditFormSettings VisibleIndex="13" ColumnSpan="500" Visible="False" />
                                </dx:GridViewDataColumn>

                                <dx:GridViewDataDateColumn FieldName="UP_BY_DATE" ShowInCustomizationForm="True" Caption="Date Updated" Visible="false" VisibleIndex="14">
                                    <EditFormSettings VisibleIndex="14" ColumnSpan="4" Visible="False" />
                                </dx:GridViewDataDateColumn>

                                <dx:GridViewDataDateColumn FieldName="DATE_CREATED" ShowInCustomizationForm="True" Caption="Date Created" PropertiesDateEdit-DisplayFormatString="dd MMMM yyyy" VisibleIndex="15">
                                    <EditFormSettings VisibleIndex="15" ColumnSpan="4" Visible="False" />
                                </dx:GridViewDataDateColumn>

                                <dx:GridViewDataDateColumn FieldName="CREATED_BY_ID" ShowInCustomizationForm="True" Caption="Created by ID" Visible="false" VisibleIndex="16">
                                    <EditFormSettings VisibleIndex="16" ColumnSpan="4" Visible="False" />
                                </dx:GridViewDataDateColumn>

                                <dx:GridViewDataDateColumn FieldName="CREATED_BY_FULLNAME" ShowInCustomizationForm="True" Caption="Created by" VisibleIndex="17">
                                    <EditFormSettings VisibleIndex="17" ColumnSpan="4" Visible="False" />
                                </dx:GridViewDataDateColumn>

                                <dx:GridViewDataColumn FieldName="CQ_SEARCH" ShowInCustomizationForm="True" Caption="CQ Search" Visible="false" VisibleIndex="18">
                                    <EditFormSettings VisibleIndex="18" ColumnSpan="2000" Visible="False" />
                                </dx:GridViewDataColumn>
                                <%--<dx:GridViewDataColumn FieldName="PAPSYEAR_ID" ShowInCustomizationForm="True" Caption="PAPSYEAR_ID" VisibleIndex="16" Visible="true">
                                    <EditFormSettings VisibleIndex="15" ColumnSpan="2000" />
                                </dx:GridViewDataColumn>--%>

                                <dx:GridViewDataColumn FieldName="IS_DELETED" ShowInCustomizationForm="True" Caption="Retrieve Value" VisibleIndex="19" Visible="false">
                                    <EditFormSettings VisibleIndex="19" ColumnSpan="2000" Visible="false" />
                                </dx:GridViewDataColumn>

                                <dx:GridViewCommandColumn ShowEditButton="true" Caption="Modify" VisibleIndex="20" />

                                <dx:GridViewCommandColumn ShowDeleteButton="true" Caption="Archive" VisibleIndex="21" />

                                <dx:GridViewCommandColumn Caption="Action Plan" VisibleIndex="22">
                                    <CustomButtons>
                                        <dx:GridViewCommandColumnCustomButton Text="&#xf044; Details" Styles-FocusRectStyle-Font-Size="Large">
                                            <Styles Style-ForeColor="#507DC1"></Styles>

                                        </dx:GridViewCommandColumnCustomButton>
<%--                                        <dx:GridViewCommandColumnCustomButton Text="&#xf044; Modify" Styles-FocusRectStyle-Font-Size="Large">
                                            <Styles Style-ForeColor="#507DC1"></Styles>

                                        </dx:GridViewCommandColumnCustomButton>
                                          <dx:GridViewCommandColumnCustomButton Text="&#xf187; Archive" Styles-FocusRectStyle-Font-Size="Large">
                                            <Styles Style-ForeColor="#507DC1"></Styles>

                                        </dx:GridViewCommandColumnCustomButton>--%>
                                    </CustomButtons>

                                </dx:GridViewCommandColumn>
                            </Columns>

                                <%-- COLORED STATUS -CANCELLED  - DELAYED - ONGOING - ACCOMPLISHED--%>
                                    <FormatConditions>

                                       <%-- <dx:GridViewFormatConditionHighlight FieldName="STATUS_PAPS" Expression="[STATUS_PAPS] = 'CANCELLED'" Format="" />--%>
                                        <dx:GridViewFormatConditionHighlight FieldName="STATUS_PAPS" Expression="[STATUS_PAPS] = 'DELAYED'" Format="LightRedFillWithDarkRedText" />
                                        <dx:GridViewFormatConditionHighlight FieldName="STATUS_PAPS" Expression="[STATUS_PAPS] = 'ONGOING'" Format="YellowFillWithDarkYellowText" />
                                        <dx:GridViewFormatConditionHighlight FieldName="STATUS_PAPS" Expression="[STATUS_PAPS] = 'ACCOMPLISHED'" Format="GreenFillWithDarkGreenText" />
                                    </FormatConditions>


                            <Styles>
                                <FocusedRow BackColor="#F5F5F5" ForeColor="Black"></FocusedRow>
                            </Styles>


                            <%--EXPORT TO EXCEL FILE--%>
                            <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" />

                            <%-- POPUP EDIT FORM--%>
                            <SettingsEditing EditFormColumnCount="3" Mode="PopupEditForm" />
                           
                            <EditFormLayoutProperties>
                                
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="768" />

                            </EditFormLayoutProperties>

                            <SettingsPopup EditForm-HorizontalAlign="WindowCenter" EditForm-VerticalAlign="WindowCenter">
                                <EditForm Width="800">
                                    <SettingsAdaptivity Mode="OnWindowInnerWidth" SwitchAtWindowInnerWidth="768" />
                                </EditForm>
                            </SettingsPopup>

                            <%--  <SettingsPager Mode="ShowAllRecords" />--%>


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

    <%-- <Tabpages>

        Create Plans and Prog
        <dx:TabPage Text="Create Plans and Program">
            <contentcollection>
                <dx:ContentControl>

                    <panelcollection>
                        <dx:PanelContent>
                            <div class="container1" style="padding-top: 20px; margin: 0px 120px;">
                                <div class="row">
                                    <a href="#" onclick="onBackClick()" class="flow-text" style="float: left; color: #D0D0D0; margin-left: 20px;"><i class="fa fa-arrow-left"></i>&nbsp;BACK |</a>
                                    <label class="head1">Create New Plans and Program</label>
                                </div>
                                <div class="card row" style="padding: 20px; border-radius: 8px; padding-bottom: 40px;">

                                    <div class="col xl4 l4 m12 s12">
                                        <dx:ASPxTextBox Width="100%" runat="server" ID="txtPlans" ClientInstanceName="txtPlans" MaxLength="150" Caption="Priority Plans and Programs" CaptionSettings-Position="Top">
                                            <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                           
                                        </dx:ASPxTextBox>

                                        <dx:ASPxTextBox Width="100%" runat="server" ID="txtDoj" ClientInstanceName="txtDoj" MaxLength="150" Caption="DOJ Strategy Matrix" CaptionSettings-Position="Top">
                                            <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                        </dx:ASPxTextBox>

                                        <dx:ASPxTextBox Width="100%" runat="server" ID="txtBiQual" ClientInstanceName="txtBiQual" MaxLength="150" Caption="BI Quality Objective" CaptionSettings-Position="Top">
                                            <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                        </dx:ASPxTextBox>

                                        <dx:ASPxTextBox Width="100%" runat="server" ID="txtKey" ClientInstanceName="txtKey" MaxLength="150" Caption="Key Focus Area" CaptionSettings-Position="Top">
                                            <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                        </dx:ASPxTextBox>

                                        <dx:ASPxTextBox Width="100%" runat="server" ID="txtDesc" ClientInstanceName="txtDesc" MaxLength="150" Caption="Description" CaptionSettings-Position="Top">
                                            <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                        </dx:ASPxTextBox>
                                    </div>

                                    <div class="col xl4 l4 m12 s12">

                                        <dx:ASPxTextBox Width="100%" runat="server" ID="txtOffice" ClientInstanceName="txtOffice" MaxLength="150" Caption="Office Primarily Responsible" CaptionSettings-Position="Top">
                                            <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                        </dx:ASPxTextBox>

                                        <dx:ASPxDateEdit Width="100%" runat="server" ID="txtTstart" ClientInstanceName="txtTstart"  Caption="Date Start" CaptionSettings-Position="Top">
                                            <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                        </dx:ASPxDateEdit>

                                        <dx:ASPxDateEdit Width="100%" runat="server" ID="txtTend" ClientInstanceName="txtTend" Caption="Date End" CaptionSettings-Position="Top">
                                            <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                        </dx:ASPxDateEdit>

                                        <dx:ASPxComboBox Width="100%" runat="server" ID="cmbClass" ClientInstanceName="cmbClass" Caption="Classification" CaptionSettings-Position="Top">
                                            <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                            <Items>
                                                <dx:ListEditItem Text="Short Term (Less than 2 years)" Value="Short Term (Less than 2 years)" />
                                                <dx:ListEditItem Text="Mid-Term (2-5 years)" Value="Mid-Term (2-5 years)" />
                                                <dx:ListEditItem Text="Long Term (More than 5 years)" Value="Long Term (More than 5 years)" />
                                            </Items>
                                        </dx:ASPxComboBox>

                                        <dx:ASPxComboBox Width="100%" runat="server" ID="cmbStat" ClientInstanceName="cmbStat" Caption="Status" CaptionSettings-Position="Top">
                                            <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                            <Items>
                                                <dx:ListEditItem Text="ACCOMPLISHED" Value="ACCOMPLISHED" />
                                                <dx:ListEditItem Text="ONGOING" Value="ONGOING" />
                                                <dx:ListEditItem Text="FOR IMPLEMENTATION" Value="FOR IMPLEMENTATION" />
                                                <dx:ListEditItem Text="DELAYED" Value="DELAYED" />
                                            </Items>

                                        </dx:ASPxComboBox>
                                           </div>
                                                </div>




                                            </dx:PanelContent>
                                        </PanelCollection>
                                   



                                </dx:ContentControl>
                            </ContentCollection>
    </Tabpages>SELECT PLANS_PROG.PRIORITY_PLANS_AND_PROGRAMS, PLANS_PROG.ID, PLANS_PROG.DOJ_STRAT_MATRIX, PLANS_PROG.BI_QUAL_OBJ, PLANS_PROG.KEY_FOCUS, PLANS_PROG.OFFICE_PRIMARILY_RESPONSIBLE, '₱' | | PLANS_PROG.BUDGET AS BUDGET, 
        PLANS_PROG.TIME_START, PLANS_PROG.TIME_END, PLANS_PROG.CLASSIFICATION, PLANS_PROG.STATUS_PAPS, PLANS_PROG.DESCRIPTION, PLANS_PROG.DATE_CREATED, PLANS_PROG.CREATED_BY_FULLNAME FROM PLANS_PROG WHERE PLANS_PROG.IS_DELETED = '0'--%>




    <%--PLANS_PROG connection string SELECT * FROM PLANS_PROG WHERE IS_DELETED = '0'--%>
    <asp:SqlDataSource runat="server" ID="SqlDataSource1" ConnectionString='<%$ ConnectionStrings:BI_PAPS %>' ProviderName='<%$ ConnectionStrings:BI_PAPS.ProviderName %>'
        SelectCommand="SELECT * FROM PAPS_PLANS_PROG WHERE IS_DELETED = '0'"
        InsertCommand='INSERT INTO "PAPS_PLANS_PROG" 
                            ("ID","PRIORITY_PLANS_AND_PROGRAMS", "DOJ_STRAT_MATRIX", "BI_QUAL_OBJ", "KEY_FOCUS", "DESCRIPTION", "OFFICE_PRIMARILY_RESPONSIBLE", "BUDGET", "TIME_START", "TIME_END", "CLASSIFICATION", "STATUS_PAPS", "DATE_CREATED", "CREATED_BY_ID", "CREATED_BY_FULLNAME", "CQ_SEARCH") 
                            VALUES (:ID, :PRIORITY_PLANS_AND_PROGRAMS, :DOJ_STRAT_MATRIX, :BI_QUAL_OBJ, :KEY_FOCUS, :DESCRIPTION, :OFFICE_PRIMARILY_RESPONSIBLE, :BUDGET, :TIME_START, :TIME_END, :CLASSIFICATION, :STATUS_PAPS, :DATE_CREATED, :CREATED_BY_ID, :CREATED_BY_FULLNAME, :CQ_SEARCH)'
        
        UpdateCommand='UPDATE PAPS_PLANS_PROG SET PRIORITY_PLANS_AND_PROGRAMS = :PRIORITY_PLANS_AND_PROGRAMS, DOJ_STRAT_MATRIX = :DOJ_STRAT_MATRIX, 
            BI_QUAL_OBJ = :BI_QUAL_OBJ, KEY_FOCUS = :KEY_FOCUS, DESCRIPTION = :DESCRIPTION, OFFICE_PRIMARILY_RESPONSIBLE = :OFFICE_PRIMARILY_RESPONSIBLE, BUDGET = :BUDGET, TIME_START = :TIME_START, TIME_END = :TIME_END,
            CLASSIFICATION = :CLASSIFICATION, STATUS_PAPS = :STATUS_PAPS, UP_BY_USERID = :UP_BY_USERID, UP_BY_FULLNAME = :UP_BY_FULLNAME, UP_BY_DATE = :UP_BY_DATE, CQ_SEARCH = :CQ_SEARCH WHERE (ID = :ID)'
        DeleteCommand="UPDATE PAPS_PLANS_PROG SET IS_DELETED = '1' WHERE ID = :ID">



        <DeleteParameters>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
        </DeleteParameters>

        <InsertParameters>

             <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                            
            <asp:Parameter Name="PRIORITY_PLANS_AND_PROGRAMS" Type="String"></asp:Parameter>

            <asp:Parameter Name="DOJ_STRAT_MATRIX" Type="String"></asp:Parameter>

            <asp:Parameter Name="BI_QUAL_OBJ" Type="String"></asp:Parameter>

            <asp:Parameter Name="KEY_FOCUS" Type="String"></asp:Parameter>

            <asp:Parameter Name="DESCRIPTION" Type="String"></asp:Parameter>

            <asp:Parameter Name="OFFICE_PRIMARILY_RESPONSIBLE" Type="String"></asp:Parameter>

            <asp:Parameter Name="BUDGET" Type="String"></asp:Parameter>

            <asp:Parameter Name="TIME_START" Type="DateTime"></asp:Parameter>

            <asp:Parameter Name="TIME_END" Type="DateTime"></asp:Parameter>

            <asp:Parameter Name="CLASSIFICATION" Type="String"></asp:Parameter>

            <asp:Parameter Name="STATUS_PAPS" Type="String"></asp:Parameter>

            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>

            <asp:Parameter Name="CREATED_BY_ID" Type="String"></asp:Parameter>

            <asp:Parameter Name="CREATED_BY_FULLNAME" Type="String"></asp:Parameter>

            <asp:Parameter Name="CQ_SEARCH" Type="String"></asp:Parameter>



        </InsertParameters>

        <UpdateParameters>

            <asp:Parameter Name="PRIORITY_PLANS_AND_PROGRAMS" Type="String"></asp:Parameter>

            <asp:Parameter Name="ID" Type="String"></asp:Parameter>

            <asp:Parameter Name="DOJ_STRAT_MATRIX" Type="String"></asp:Parameter>

            <asp:Parameter Name="BI_QUAL_OBJ" Type="String"></asp:Parameter>

            <asp:Parameter Name="KEY_FOCUS" Type="String"></asp:Parameter>

            <asp:Parameter Name="DESCRIPTION" Type="String"></asp:Parameter>

            <asp:Parameter Name="OFFICE_PRIMARILY_RESPONSIBLE" Type="String"></asp:Parameter>

              <asp:Parameter Name="BUDGET" Type="String"></asp:Parameter>

            <asp:Parameter Name="TIME_START" Type="DateTime"></asp:Parameter>

            <asp:Parameter Name="TIME_END" Type="DateTime"></asp:Parameter>

            <asp:Parameter Name="CLASSIFICATION" Type="String"></asp:Parameter>

            <asp:Parameter Name="STATUS_PAPS" Type="String"></asp:Parameter>

            <asp:Parameter Name="UP_BY_USERID" Type="String"></asp:Parameter>

            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>

            <asp:Parameter Name="UP_BY_DATE" Type="DateTime"></asp:Parameter>

            <asp:Parameter Name="CQ_SEARCH" Type="String"></asp:Parameter>




        </UpdateParameters>

    </asp:SqlDataSource>

    <%--DropDownTbl connection string

    <asp:SqlDataSource ID="DropDownTbl" runat="server" ConnectionString='<%$ ConnectionStrings:ConnectionString2 %>' ProviderName='<%$ ConnectionStrings:ConnectionString2.ProviderName %>'
        SelectCommand='SELECT * FROM "DropDownTbl"'></asp:SqlDataSource>--%>

 <%--   PLANS AND PROGS LOGS--%>
      <asp:SqlDataSource ID="PAPS_PLANS_PROG_LOGS" runat="server" ConnectionString='<%$ ConnectionStrings:BI_PAPS %>' ProviderName='<%$ ConnectionStrings:BI_PAPS.ProviderName %>'
          InsertCommand='INSERT INTO "PAPS_PLANS_PROG_LOGS" 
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
