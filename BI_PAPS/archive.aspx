<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="archive.aspx.cs" Inherits="BIIS_PORTAL.BI_PAPS.archive" %>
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
           /*position:relative;
            left: 600px;*/
          /*  text-underline-position: under;*/
             
     
            
            

        }
         /*.img {

             background-image: url(../assets/images/bi-logo.png) !important;
            position:absolute;
            height:650px;
            width:650px;
            opacity:0.2;
            background-repeat:no-repeat;
            right:100px;
            top:20px;
            z-index:-1000;
           
            
         }  */

        .dxmLite_MaterialCompact .dxctToolbar_MaterialCompact.dxm-main.dxmtb {
            background-color: transparent !important;
        }

        
 
      
   
        
    </style>


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

   <div class="container1" style="margin: 0px 150px;">
        <div class="row">
            <div class="col s12">
              
                    <div class="row">
                        <img src="../assets/images/bi-logo.png" class="imglogo"/>
                       <%--<img src="../assets/images/ppd-logo.png" class="imglogo"/>--%>

                    <h2 class="lblPageTitleHead"><b>ARCHIVE</b></h2>
                    
                        </div>
      <dx:ASPxGridView ID="ActionGrid1" ClientInstanceName="ActionGrid1" DataSourceID="SqlDataSource1" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID">
                            <SettingsSearchPanel CustomEditorID="txtSearch" />
                             <Styles>
                           
                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                            
                        </Styles>
                                <Toolbars>
                            <dx:GridViewToolbar Visible="true">
                                <Items>
                                    <dx:GridViewToolbarItem>
                                        <Template>
                                            <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                        </Template>
                                    </dx:GridViewToolbarItem>

                                </Items>
                            </dx:GridViewToolbar>

                        </Toolbars>
                            <SettingsSearchPanel Visible="true" />
                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" EnableRowHotTrack="true" AllowFocusedRow="true" />
                            <Settings ColumnMinWidth="90" />
                            

                          <%--  <SettingsPopup>
                                <HeaderFilter Height="350" Width="250" />
                            </SettingsPopup>--%>

                           <%-- <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />--%>

                             <SettingsCommandButton>
                              <DeleteButton Text="&#xf0e2;">
                                    <Styles>
                                        <Style Font-Size="Large" ForeColor="#507DC1"></Style>
                                    </Styles>
                                </DeleteButton>

                                 </SettingsCommandButton>

             <Columns>
                               <dx:GridViewCommandColumn ShowDeleteButton="true" Caption="Retrieve" VisibleIndex="0" />

                                <dx:GridViewDataColumn FieldName="ID" ShowInCustomizationForm="True" Caption="ID" VisibleIndex="1" Visible="false">
                                    <EditFormSettings VisibleIndex="0" ColumnSpan="50" />
                                </dx:GridViewDataColumn>
                                <dx:GridViewDataColumn FieldName="PRIORITY_PLANS_AND_PROGRAMS" ShowInCustomizationForm="True" Caption="Priority PAPs" VisibleIndex="2">
                                    <EditFormSettings VisibleIndex="1" ColumnSpan="500" />
                                </dx:GridViewDataColumn>

                                <dx:GridViewDataComboBoxColumn FieldName="DOJ_STRAT_MATRIX" ShowInCustomizationForm="True" Caption="DOJ Strategy Matrix" VisibleIndex="3">
                                    <%-- <PropertiesComboBox AllowNull="false">
                                        <Items>
                                            <dx:ListEditItem Text="ACCOMPLISHED" Value="ACCOMPLISHED" />
                                            <dx:ListEditItem Text="ONGOING" Value="ONGOING" />
                                            <dx:ListEditItem Text="FOR IMPLEMENTATION" Value="FOR IMPLEMENTATION" />
                                            <dx:ListEditItem Text="DELAYED" Value="DELAYED" />
                                        </Items>
                                    </PropertiesComboBox>--%>
                                    <EditFormSettings VisibleIndex="2" ColumnSpan="500" />
                                </dx:GridViewDataComboBoxColumn>

                                <dx:GridViewDataComboBoxColumn FieldName="BI_QUAL_OBJ" ShowInCustomizationForm="True" Caption="BI Quality Objective" VisibleIndex="4">
                                    <PropertiesComboBox AllowNull="false">
                                        <Items>
                                            <dx:ListEditItem Text="1. The management commits to develop, implement, and continually improve the effectiveness of systems and processes through sound policy making and effective implementation of management strategies" Value="1. The management commits to develop, implement, and continually improve the effectiveness of systems and processes through sound policy making and effective implementation of management strategies" />
                                            <dx:ListEditItem Text="2. Securing the borders through systematic immigration control" Value="2. Securing the borders through systematic immigration control" />
                                            <dx:ListEditItem Text="3. Regulating the movement of foreign nationals in the country and providing excellent service in compliance with applicable laws, rules and regulations" Value="3. Regulating the movement of foreign nationals in the country and providing excellent service in compliance with applicable laws, rules and regulations" />
                                            <dx:ListEditItem Text="4. Providing adequate general administrative and support services to operations" Value="4. Providing adequate general administrative and support services to operations" />
                                            <dx:ListEditItem Text="5. Ensuring personnel welfare and competency through strategic Human Resource and Capacity Building Programs" Value="5. Ensuring personnel welfare and competency through strategic Human Resource and Capacity Building Programs" />
                                            <dx:ListEditItem Text="6. Adopting current trends of technology and streamlining of processes as far as practicable" Value="6. Adopting current trends of technology and streamlining of processes as far as practicable" />
                                            <dx:ListEditItem Text="7. Strengthening cooperation with other government agencies, immigration counterparts and stakeholders" Value="7. Strengthening cooperation with other government agencies, immigration counterparts and stakeholders" />
                                        </Items>
                                    </PropertiesComboBox>
                                    <EditFormSettings VisibleIndex="3" ColumnSpan="500" />
                                </dx:GridViewDataComboBoxColumn>

                                <dx:GridViewDataComboBoxColumn FieldName="KEY_FOCUS" ShowInCustomizationForm="True" Caption="Key Focus Area" VisibleIndex="5">
                                    <PropertiesComboBox AllowNull="false">
                                        <Items>
                                            <dx:ListEditItem Text="1. Anti-Corruption" Value="1. Anti-Corruption" />
                                            <dx:ListEditItem Text="2. Modernization" Value="2. Modernization" />
                                            <dx:ListEditItem Text="3. National Security" Value="3. National Security" />
                                            <dx:ListEditItem Text="4. Personnel Empowerment" Value="4. Personnel Empowerment" />
                                            <dx:ListEditItem Text="5. Rightsizing" Value="5. Rightsizing" />
                                        </Items>
                                    </PropertiesComboBox>
                                    <EditFormSettings VisibleIndex="4" ColumnSpan="500" />
                                </dx:GridViewDataComboBoxColumn>

                                <dx:GridViewDataColumn FieldName="DESCRIPTION" ShowInCustomizationForm="True" Caption="Description" VisibleIndex="6">
                                    <EditFormSettings VisibleIndex="5" ColumnSpan="500" />
                                </dx:GridViewDataColumn>

                                <dx:GridViewDataColumn FieldName="OFFICE_PRIMARILY_RESPONSIBLE" ShowInCustomizationForm="True" Caption="Office Primarily Responsible" VisibleIndex="7">
                                    <EditFormSettings VisibleIndex="6" ColumnSpan="100" />
                                </dx:GridViewDataColumn>

                                <dx:GridViewDataDateColumn FieldName="TIME_START" ShowInCustomizationForm="True" Caption="Date Start" PropertiesDateEdit-DisplayFormatString="MMMM yyyy" VisibleIndex="8">
                                    <EditFormSettings VisibleIndex="7" ColumnSpan="4" />
                                </dx:GridViewDataDateColumn>

                                <dx:GridViewDataDateColumn FieldName="TIME_END" ShowInCustomizationForm="True" Caption="Date End" PropertiesDateEdit-DisplayFormatString="MMMM yyyy" VisibleIndex="9">
                                    <EditFormSettings VisibleIndex="8" ColumnSpan="4" />
                                </dx:GridViewDataDateColumn>

                                <dx:GridViewDataComboBoxColumn FieldName="CLASSIFICATION" ShowInCustomizationForm="True" Caption="Classification" VisibleIndex="10">
                                    <EditFormSettings VisibleIndex="9" ColumnSpan="100" />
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
                                        </Items>
                                    </PropertiesComboBox>
                                    <EditFormSettings VisibleIndex="10" ColumnSpan="100" />
                                </dx:GridViewDataComboBoxColumn>

                                <dx:GridViewDataColumn FieldName="UP_BY_USERID" ShowInCustomizationForm="True" Caption="Updated By USERID" Visible="false" VisibleIndex="12" >
                                    <EditFormSettings VisibleIndex="11" ColumnSpan="50" Visible="False" />
                                </dx:GridViewDataColumn>

                                <dx:GridViewDataColumn FieldName="UP_BY_FULLNAME" ShowInCustomizationForm="True" Caption="Updated by Fullname" Visible="false" VisibleIndex="13" >
                                    <EditFormSettings VisibleIndex="12" ColumnSpan="500" Visible="False" />
                                </dx:GridViewDataColumn>

                                <dx:GridViewDataDateColumn FieldName="UP_BY_DATE" ShowInCustomizationForm="True" Caption="Date Updated" Visible="false" VisibleIndex="14" >
                                    <EditFormSettings VisibleIndex="13" ColumnSpan="4" Visible="False" />
                                </dx:GridViewDataDateColumn>

                                <dx:GridViewDataDateColumn FieldName="DATE_CREATED" ShowInCustomizationForm="True" Caption="Date Created" VisibleIndex="15" >
                                    <EditFormSettings VisibleIndex="14" ColumnSpan="4" Visible="False" />
                                </dx:GridViewDataDateColumn>

                                <dx:GridViewDataDateColumn FieldName="CREATED_BY_ID" ShowInCustomizationForm="True" Caption="Created by ID" Visible="false" VisibleIndex="16" >
                                    <EditFormSettings VisibleIndex="15" ColumnSpan="4" Visible="False"/>
                                </dx:GridViewDataDateColumn>

                                <dx:GridViewDataDateColumn FieldName="CREATED_BY_FULLNAME" ShowInCustomizationForm="True" Caption="Created by Fullname" VisibleIndex="17" >
                                    <EditFormSettings VisibleIndex="16" ColumnSpan="4" Visible="False"/>
                                </dx:GridViewDataDateColumn>

                                <dx:GridViewDataColumn FieldName="CQ_SEARCH" ShowInCustomizationForm="True" Caption="CQ Search" Visible="false" VisibleIndex="18" >
                                    <EditFormSettings VisibleIndex="17" ColumnSpan="2000" Visible="False"/>
                                </dx:GridViewDataColumn>
                                <%--<dx:GridViewDataColumn FieldName="PAPSYEAR_ID" ShowInCustomizationForm="True" Caption="PAPSYEAR_ID" VisibleIndex="16" Visible="true">
                                    <EditFormSettings VisibleIndex="15" ColumnSpan="2000" />
                                </dx:GridViewDataColumn>--%>

                  <dx:GridViewDataColumn FieldName="IS_DELETED" ShowInCustomizationForm="True" Caption="Retrieve Value" VisibleIndex="19" Visible="false">
                                            <EditFormSettings VisibleIndex="18" ColumnSpan="2000" Visible="false" />
                                        </dx:GridViewDataColumn>

                               <%-- <dx:GridViewCommandColumn Caption="Action Plan">
                                    <CustomButtons>
                                        <dx:GridViewCommandColumnCustomButton Text="&#xf044; Details" Styles-FocusRectStyle-Font-Size="Large">
                                            <Styles Style-ForeColor="#507DC1"></Styles>
                                        </dx:GridViewCommandColumnCustomButton>
                                    </CustomButtons>

                                </dx:GridViewCommandColumn>--%>
                            </Columns>

                         <SettingsEditing EditFormColumnCount="3" Mode="PopupEditForm" />
                            <EditFormLayoutProperties AlignItemCaptionsInAllGroups="true">

                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="768" />
                          
                            </EditFormLayoutProperties>
                            <SettingsPopup EditForm-HorizontalAlign="WindowCenter">
                                <EditForm Width="800">
                                    <SettingsAdaptivity Mode="OnWindowInnerWidth" SwitchAtWindowInnerWidth="768" />
                                </EditForm>


                            </SettingsPopup>

                    

                          <%-- COLORED STATUS  - DELAYED - ONGOING - ACCOMPLISHED--%>
                                    <FormatConditions>

                                        <dx:GridViewFormatConditionHighlight FieldName="STATUS_PAPS" Expression="[STATUS_PAPS] = 'DELAYED'" Format="LightRedFillWithDarkRedText" />
                                        <dx:GridViewFormatConditionHighlight FieldName="STATUS_PAPS" Expression="[STATUS_PAPS] = 'ONGOING'" Format="YellowFillWithDarkYellowText" />
                                        <dx:GridViewFormatConditionHighlight FieldName="STATUS_PAPS" Expression="[STATUS_PAPS] = 'ACCOMPLISHED'" Format="GreenFillWithDarkGreenText" />
                                    </FormatConditions>


                            <Styles>
                                <Header Font-Bold="false" HorizontalAlign="Left" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
                                <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                                <FocusedRow BackColor="#F5F5F5" ForeColor="Black"></FocusedRow>
                            </Styles> 
             <SettingsPager Mode="ShowAllRecords" />

                                    <%--PAGER--%>
                                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                            </SettingsPager>


                        </dx:ASPxGridView>
                        </div>
            </div>
        </div>

        <%-- ARCHIVE DATA--%>
     <asp:SqlDataSource runat="server" ID="SqlDataSource1" ConnectionString='<%$ ConnectionStrings:BI_PAPS %>' ProviderName='<%$ ConnectionStrings:BI_PAPS.ProviderName %>'
        SelectCommand="SELECT * FROM PAPS_PLANS_PROG WHERE IS_DELETED = '1'"
          DeleteCommand="UPDATE PAPS_PLANS_PROG SET IS_DELETED = '0' WHERE ID = :ID">

        
           <DeleteParameters>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
        </DeleteParameters>

           </asp:SqlDataSource>

</asp:Content>
