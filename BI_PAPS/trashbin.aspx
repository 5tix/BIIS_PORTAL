<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="trashbin.aspx.cs" Inherits="BIIS_PORTAL.BI_PAPS.trashbin" %>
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
            top:45px;
            left:10px;
         

        }
        .imglogo {
            height:150px;
            width:150px;
            float:left;
/*            position:relative;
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
               <%-- <center>--%>
                    <div class="row">
                        <img src="../assets/images/bi-logo.png" class="imglogo"/>
                       <%--<img src="../assets/images/ppd-logo.png" class="imglogo"/>--%>

                    <h2 class="lblPageTitleHead"><b>TRASHBIN</b></h2>
                    <center>
                        </div>
                <%--GRIDVIEW--%>
      <dx:ASPxGridView ID="ActionGrid1" ClientInstanceName="ActionGrid1" DataSourceID="SqlDataSource1" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" OnHtmlDataCellPrepared="ColoredStatus_HtmlDataCellPrepared">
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
                              <dx:GridViewCommandColumn  ShowDeleteButton="true" VisibleIndex="0" Caption="Retrieve" />

                                <dx:GridViewDataColumn FieldName="ID" ShowInCustomizationForm="True" Caption="ID" VisibleIndex="1" Visible="false">
                                    <EditFormSettings VisibleIndex="0" ColumnSpan="50" />
                                </dx:GridViewDataColumn>

                                <dx:GridViewDataColumn FieldName="ACTION_STEPS" ShowInCustomizationForm="True" Caption="Action Steps" VisibleIndex="2">
                                    <EditFormSettings VisibleIndex="1" ColumnSpan="200" />
                                </dx:GridViewDataColumn>

                                <dx:GridViewDataColumn FieldName="TARGET_OUTPUT" ShowInCustomizationForm="True" Caption="Target Output" VisibleIndex="3">
                                    <EditFormSettings VisibleIndex="2" ColumnSpan="200" />
                                </dx:GridViewDataColumn>

                                <dx:GridViewDataColumn FieldName="OFFICE_PRIMARILY_RESPONSIBLE" ShowInCustomizationForm="True" Caption="Office Primarily Responsible" VisibleIndex="4">
                                    <EditFormSettings VisibleIndex="3" ColumnSpan="200" />
                                </dx:GridViewDataColumn>

                                <dx:GridViewDataDateColumn FieldName="DEADLINE" ShowInCustomizationForm="True" Caption="Deadline" PropertiesDateEdit-DisplayFormatString="MMMM yyyy" VisibleIndex="5">
                                    <EditFormSettings VisibleIndex="4" ColumnSpan="4" />
                                </dx:GridViewDataDateColumn>

                               <dx:GridViewDataComboBoxColumn FieldName="PERCENTAGE" Caption="Percentage" VisibleIndex="5">
                                               <PropertiesComboBox AllowNull="false" DropDownStyle="DropDown" >
                                                <Items>
                                                    <dx:ListEditItem Text="0%" Value="0" />
                                                    <dx:ListEditItem Text="100%" Value="100" />
                                                </Items>
                                            </PropertiesComboBox>
                                            <EditFormSettings VisibleIndex="5" ColumnSpan="4" />
                                        </dx:GridViewDataComboBoxColumn>

                                <dx:GridViewDataComboBoxColumn FieldName="STATUS" UnboundType="String" Caption="Status" VisibleIndex="7" >
                                    
                                 <%--   <PropertiesComboBox DataSourceID="DropDownTbl" IncrementalFilteringMode="StartsWith" 
                                        TextField="STATUS" ValueField="STATUS" ValueType="System.String" DropDownStyle="DropDownList">
                                             <ClientSideEvents SelectedIndexChanged="changeStat" />
                                        <ClearButton DisplayMode="OnHover" />
                                    </PropertiesComboBox>--%>
                                      <PropertiesComboBox AllowNull="false">
                                 <ClientSideEvents SelectedIndexChanged="changeStat" />
                                     
                                <Items>
                                    <dx:ListEditItem Text="ACCOMPLISHED" Value="ACCOMPLISHED" />
                                    <dx:ListEditItem Text="ONGOING" Value="ONGOING" />
                                    <%--<dx:ListEditItem Text="FOR IMPLEMENTATION" Value="FOR IMPLEMENTATION" />--%>
                                    <dx:ListEditItem Text="DELAYED" Value="DELAYED" />
                                    <dx:ListEditItem Text="CANCELLED" Value="CANCELLED" />
                                </Items>
                            </PropertiesComboBox>
                                    <EditFormSettings VisibleIndex="6" ColumnSpan="100" />
                                    
                                </dx:GridViewDataComboBoxColumn>

                                <dx:GridViewDataColumn FieldName="ROOT_CAUSE_ANALYSIS" ShowInCustomizationForm="True" Caption="Root Cause Analysis"  VisibleIndex="8">
                                    <EditFormSettings VisibleIndex="7" ColumnSpan="200" Caption="Root Cause Analysis (5 Whys)" />
                                </dx:GridViewDataColumn>

                                 <dx:GridViewDataColumn FieldName="CORRECTIVE_ACTION" ShowInCustomizationForm="True" Caption="Corrective Action" VisibleIndex="9">
                                    <EditFormSettings VisibleIndex="8" ColumnSpan="2000" />
                                </dx:GridViewDataColumn>

                                <dx:GridViewDataColumn FieldName="UP_BY_USERID" ShowInCustomizationForm="True" Caption="Updated by USERID" Visible="False" VisibleIndex="10" >
                                    <EditFormSettings VisibleIndex="9" ColumnSpan="50" Visible="False" />
                                </dx:GridViewDataColumn>

                                <dx:GridViewDataColumn FieldName="UP_BY_FULLNAME" ShowInCustomizationForm="True" Caption="Updated by Fullname" Visible="False" VisibleIndex="11" >
                                    <EditFormSettings VisibleIndex="10" ColumnSpan="500" Visible="False" />
                                </dx:GridViewDataColumn>

                                <dx:GridViewDataDateColumn FieldName="UP_BY_DATE" ShowInCustomizationForm="True" Caption="Date Updated" Visible="False" VisibleIndex="12" >
                                    <EditFormSettings VisibleIndex="11" ColumnSpan="4" Visible="False" />
                                </dx:GridViewDataDateColumn>

                                <dx:GridViewDataDateColumn FieldName="DATE_CREATED" ShowInCustomizationForm="True" Caption="Date Created" VisibleIndex="13" >
                                    <EditFormSettings VisibleIndex="12" ColumnSpan="4" Visible="False" />
                                </dx:GridViewDataDateColumn>

                                <dx:GridViewDataDateColumn FieldName="CREATED_BY_ID" ShowInCustomizationForm="True" Caption="Created by ID" Visible="False" VisibleIndex="14" >
                                    <EditFormSettings VisibleIndex="13" ColumnSpan="4" Visible="False" />
                                </dx:GridViewDataDateColumn>

                                 <dx:GridViewDataDateColumn FieldName="CREATED_BY_FULLNAME" ShowInCustomizationForm="True" Caption="Created by Fullname" VisibleIndex="15" >
                                    <EditFormSettings VisibleIndex="14" ColumnSpan="4" Visible="False" />
                                </dx:GridViewDataDateColumn>

                                <dx:GridViewDataColumn FieldName="CQ_SEARCH" ShowInCustomizationForm="True" Caption="CQ Search" VisibleIndex="16" Visible="False" >
                                    <EditFormSettings VisibleIndex="15" ColumnSpan="2000" Visible="False" />
                                </dx:GridViewDataColumn>

                                <dx:GridViewDataComboBoxColumn FieldName="IS_DELETED" ShowInCustomizationForm="True" Caption="Retrieve Value" VisibleIndex="17" Visible="False" >
                                    <EditFormSettings VisibleIndex="16" ColumnSpan="2000" Visible="true" />
                                     <PropertiesComboBox AllowNull="false">
                                     
                                <Items>
                                    <dx:ListEditItem Text="0" Value="0" />
                                </Items>
                            </PropertiesComboBox>
                                </dx:GridViewDataComboBoxColumn>

                                <dx:GridViewDataColumn FieldName="PAPSYEAR_ID" ShowInCustomizationForm="True" Caption="PAPS ID" Visible="false" VisibleIndex="18">
                                    <EditFormSettings VisibleIndex="17" ColumnSpan="2000" Visible="False" />
                                </dx:GridViewDataColumn>


                            </Columns>

                            <FormatConditions>

                                <%--  STATUS in database FOR DropDownTbl
                                     - DELAYED
                                     - ONGOING
                                     - ACCOMPLISHED--%>

                                <dx:GridViewFormatConditionHighlight FieldName="STATUS" Expression="[STATUS] = 'DELAYED'" Format="LightRedFillWithDarkRedText" />
                                <dx:GridViewFormatConditionHighlight FieldName="STATUS" Expression="[STATUS] = 'ONGOING'" Format="YellowFillWithDarkYellowText" />
                                <dx:GridViewFormatConditionHighlight FieldName="STATUS" Expression="[STATUS] = 'ACCOMPLISHED'" Format="GreenFillWithDarkGreenText" />
                            </FormatConditions>


                           <SettingsEditing EditFormColumnCount="3" Mode="PopupEditForm" />
                            <EditFormLayoutProperties AlignItemCaptionsInAllGroups="true">

                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="768" />
                          
                            </EditFormLayoutProperties>
                            <SettingsPopup EditForm-HorizontalAlign="WindowCenter">
                                <EditForm Width="800">
                                    <SettingsAdaptivity Mode="OnWindowInnerWidth" SwitchAtWindowInnerWidth="768" />
                                </EditForm>


                            </SettingsPopup>
                         <%--   <SettingsPager Mode="ShowAllRecords" />--%>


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

               <%-- RETRIEVING DATA--%>
     <asp:SqlDataSource runat="server" ID="SqlDataSource1" ConnectionString='<%$ ConnectionStrings:BI_PAPS %>' ProviderName='<%$ ConnectionStrings:BI_PAPS.ProviderName %>'
        SelectCommand="SELECT * FROM PAPS_ACTIONPLAN WHERE IS_DELETED = '1'"
          DeleteCommand="UPDATE PAPS_ACTIONPLAN SET IS_DELETED = '0' WHERE ID = :ID">

        
           <DeleteParameters>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
        </DeleteParameters>

           </asp:SqlDataSource>

</asp:Content>
