 <%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="doj-strat.aspx.cs" Inherits="BIIS_PORTAL.BI_PAPS.doj_strat" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">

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

       /* body {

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

        .img {

            /* background-image: url(../assets/images/bi-logo.png) !important;*/
            position:absolute;
            height:650px;
            width:650px;
            opacity:0.2;
            background-repeat:no-repeat;
            right:100px;
            top:20px;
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

                        
                       <img src="../assets/images/bi-logo.png" class="imglogo"/>

                    <h2 class="lblPageTitleHead"><b>DOJ STRATEGY MATRIX</b></h2>
                    <center>
                        </div>
      <dx:ASPxGridView ID="DOJ_STRAT_GRID" ClientInstanceName="DOJ_STRAT_GRID" DataSourceID="SqlDataSource1" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID">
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
                            
                            <SettingsCommandButton>

                                <ClearFilterButton Styles-Style-ForeColor="Black" Styles-Style-Font-Bold="true" />

                            </SettingsCommandButton>

                                 

                            <Columns>
                        <%--      <dx:GridViewCommandColumn  ShowDeleteButton="true" VisibleIndex="0" Caption="Retrieve" />--%>

                                <dx:GridViewDataColumn FieldName="DOJ_STRAT_ID" ShowInCustomizationForm="True" Caption="DOJ ID" VisibleIndex="0" Visible="false">
                                    <EditFormSettings VisibleIndex="0" ColumnSpan="50" />
                                </dx:GridViewDataColumn>

                                <dx:GridViewDataComboBoxColumn FieldName="DOJ_STRAT_ID" Caption="Doj Strategy Matrix" VisibleIndex="1">
                                    <PropertiesComboBox DataSourceID="SqlDataSource2" ValueField="DOJ_STRAT_ID" IncrementalFilteringMode="StartsWith" Width="100%"
                                    TextField="DOJ_STRAT_NAME"  ValueType="System.Int32" DropDownStyle="DropDownList" >
                                    <ClearButton DisplayMode="OnHover" />
                                    </PropertiesComboBox>
                                    <EditFormSettings VisibleIndex="1" ColumnSpan="200" />
                                </dx:GridViewDataComboBoxColumn>

                                <dx:GridViewDataColumn FieldName="SUBSTRAT_ID" ShowInCustomizationForm="True" Caption="Doj Sub Strategy Matrix" VisibleIndex="2" Visible="false">
                                    <EditFormSettings VisibleIndex="2" ColumnSpan="200" />
                                </dx:GridViewDataColumn>

                                <dx:GridViewDataColumn FieldName="SUBSTRAT_SEQ" ShowInCustomizationForm="True" Caption="Sub Strategy Sequence" VisibleIndex="3" SortOrder="Ascending">
                                    <EditFormSettings VisibleIndex="3" ColumnSpan="200" />
                                </dx:GridViewDataColumn>

                                <dx:GridViewDataColumn FieldName="SUBSTRAT_NAME" ShowInCustomizationForm="True" Caption="Sub Strategy Matrix"  VisibleIndex="4">
                                    <EditFormSettings VisibleIndex="4" ColumnSpan="4" />
                                </dx:GridViewDataColumn>
                               
                               

                               

                            </Columns>
                            
                            <Settings ShowFilterRow="true" />

                       <%--    <SettingsEditing EditFormColumnCount="3" Mode="PopupEditForm" />
                            <EditFormLayoutProperties AlignItemCaptionsInAllGroups="true">

                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="768" />
                          
                            </EditFormLayoutProperties>
                            <SettingsPopup EditForm-HorizontalAlign="WindowCenter" EditForm-VerticalAlign="WindowCenter">
                                <EditForm Width="800">
                                    <SettingsAdaptivity Mode="OnWindowInnerWidth" SwitchAtWindowInnerWidth="768" />
                                </EditForm>


                            </SettingsPopup>--%>
                         <%--   <SettingsPager Mode="ShowAllRecords"  <dx:GridViewDataColumn FieldName="UP_BY_USERID" ShowInCustomizationForm="True" Caption="Updated by USERID" Visible="False" VisibleIndex="6" >
                                    <EditFormSettings VisibleIndex="5" ColumnSpan="50" Visible="False" />
                                </dx:GridViewDataColumn>

                                <dx:GridViewDataColumn FieldName="UP_BY_FULLNAME" ShowInCustomizationForm="True" Caption="Updated by" VisibleIndex="7" >
                                    <EditFormSettings VisibleIndex="6" ColumnSpan="500" Visible="False" />
                                </dx:GridViewDataColumn>

                                <dx:GridViewDataDateColumn FieldName="UP_BY_DATE" ShowInCustomizationForm="True" Caption="Date Updated" VisibleIndex="8" >
                                    <EditFormSettings VisibleIndex="7" ColumnSpan="4" Visible="False" />
                                </dx:GridViewDataDateColumn>

                                <dx:GridViewDataDateColumn FieldName="DATE_CREATED" ShowInCustomizationForm="True" Caption="Date Created" VisibleIndex="9" >
                                    <EditFormSettings VisibleIndex="8" ColumnSpan="4" Visible="False" />
                                </dx:GridViewDataDateColumn>

                                <dx:GridViewDataDateColumn FieldName="CREATED_BY_ID" ShowInCustomizationForm="True" Caption="Created by ID" Visible="False" VisibleIndex="10" >
                                    <EditFormSettings VisibleIndex="9" ColumnSpan="4" Visible="False" />
                                </dx:GridViewDataDateColumn>

                                 <dx:GridViewDataDateColumn FieldName="CREATED_BY_FULLNAME" ShowInCustomizationForm="True" Caption="Created by" VisibleIndex="11" >
                                    <EditFormSettings VisibleIndex="10" ColumnSpan="4" Visible="False" />
                                </dx:GridViewDataDateColumn>

                                <dx:GridViewDataColumn FieldName="CQ_SEARCH" ShowInCustomizationForm="True" Caption="CQ Search" VisibleIndex="12" Visible="False" >
                                    <EditFormSettings VisibleIndex="11" ColumnSpan="2000" Visible="False" />
                                </dx:GridViewDataColumn> />--%>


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

              
     <asp:SqlDataSource runat="server" ID="SqlDataSource1" ConnectionString='<%$ ConnectionStrings:BI_PAPS %>' ProviderName='<%$ ConnectionStrings:BI_PAPS.ProviderName %>'
        SelectCommand=" SELECT * FROM PAPS_DOJ_SUBSTRAT WHERE DOJ_STRAT_ID = DOJ_STRAT_ID  ">
            </asp:SqlDataSource>

         <asp:SqlDataSource runat="server" ID="SqlDataSource2" ConnectionString='<%$ ConnectionStrings:BI_PAPS %>' ProviderName='<%$ ConnectionStrings:BI_PAPS.ProviderName %>'
        SelectCommand=" SELECT * FROM PAPS_DOJ_STRAT_PARENT WHERE DOJ_STRAT_ID = DOJ_STRAT_ID ">

           </asp:SqlDataSource>

</asp:Content>
