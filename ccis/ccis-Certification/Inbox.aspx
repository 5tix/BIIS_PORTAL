<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="Inbox.aspx.cs" Inherits="BIIS_PORTAL.ccis.ccis_Certification.Inbox" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script>
        //function gridview1_CustomButtonClick(s, e) {
        //    var i = e.visibleIndex;
        //    var btnId = e.buttonID;
        //    if (btnId == 'btnDetails') {
        //        s.GetRowValues(i, 'PersonId', OnGetRowValues);
        //    }
        //}
        //function OnGetRowValues(values) {

        //    cbpanelDetails.PerformCallback(values);
        //    gridview1.SetVisible(false);
        //    cbpanelDetails.SetVisible(true);
        //}
        
        function ASPxGridView1_CustomButtonClick(s, e) {
            var i = e.visibleIndex;
            var btnId = e.buttonID;
            s.GetRowValues(i, "APPLIC_ID;APPLIC_CODE", OnGetRowValues);
            cb_gridstatus.PerformCallback();
        }

        function OnGetRowValues(values) {
            alert(values[0]);
            if (values[1] == '160') {

                window.open('Verification.aspx?Applic_id=' + values[0]);

            }
            else if (values[1] == '161') {

                window.open('Dero-Search_ccs.aspx?Applic_id=' + values[0]);
            }
            else if (values[1] == '162') {

                window.open('Dero-Search_ccs.aspx?Applic_id=' + values[0]);
            }
            else if (values[1] == '163') {

                window.open('Dero-Search_ccs.aspx?Applic_id=' + values[0]);
            }
            else if (values[1] == '164') {

                window.open('Verification.aspx?Applic_id=' + values[0]);
            }

            return false;
        }
    </script>






</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <div class="row container">
        <div class="col s12 ">

            <hr />
         
            <dx:ASPxPageControl ID="tabNormal" EnableCallBacks="true" BackColor="Transparent" ClientInstanceName="tabctrlNormal" Width="100%" runat="server" TabStyle-HorizontalAlign="Left">
                <TabStyle Cursor="pointer" CssClass="left-tab" HoverStyle-CssClass="tab-hover-gray">
                    <HoverStyle CssClass="tab-hover-gray"></HoverStyle>
                </TabStyle>

                <TabPages>
                    <%-- Create New --%>
                    <dx:TabPage Text="Inbox">
                        <ContentCollection>
                            <dx:ContentControl>
                                   <div style="margin-bottom: 5px;">
                                    <dx:ASPxTextBox ID="search_inbox" NullText="Search......." ClientInstanceName="search_inbox" AutoPostBack="false" Width="30%" runat="server"></dx:ASPxTextBox>
                                </div>


                                   <dx:ASPxCallbackPanel ID="cb_gridstatus" ClientInstanceName="cb_gridstatus" OnCallback="cb_gridstatus_Callback" runat="server">
                                   <%--    <ClientSideEvents EndCallback="function(s,e) { gridget.Refresh();  }" />--%>
                                                        <PanelCollection>
                                                            <dx:PanelContent>

                                <dx:ASPxGridView runat="server" ID="application_inbox" Width="100%" DataSourceID="SQL_inbox" ClientInstanceName="application_inbox" KeyFieldName="APPLIC_ID">
                                     
                                     <ClientSideEvents CustomButtonClick="function(s,e){ ASPxGridView1_CustomButtonClick(s,e); }" />
                                    <Images>
                                        <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                    </Images>
                                    <Settings GridLines="Horizontal" />
                                    <EditFormLayoutProperties>
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                    </EditFormLayoutProperties>
                                    <SettingsLoadingPanel ImagePosition="Top" />
                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" EnableRowHotTrack="true" AllowFocusedRow="true" AllowSelectByRowClick="true" />
                                    <Settings ColumnMinWidth="90" />

                                    <SettingsSearchPanel CustomEditorID="search_inbox" />
                                    <SettingsEditing EditFormColumnCount="4"></SettingsEditing>
                                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager">
                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                    </SettingsPager>
                                    <Styles>
                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                    </Styles>

                                    <Columns>
                                        <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC ID" VisibleIndex="1" ReadOnly="True"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME" VisibleIndex="2" ReadOnly="True"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="ORNO" Caption="ORNO" SortOrder="Descending" VisibleIndex="3" ReadOnly="True"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="OR_DATE" Caption="OR DATE" VisibleIndex="4" ReadOnly="True"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="APPLIC_CODE" Caption="APPLICATION CODE" VisibleIndex="5" ReadOnly="True" Width="10%"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="CCS_STATUS_INBOX" VisibleIndex="6" ReadOnly="True" Visible="false" Width="10%"></dx:GridViewDataTextColumn>
                                        <dx:GridViewCommandColumn Caption="&#xf085;" VisibleIndex="0">
                                            <HeaderStyle HorizontalAlign="Center" />
                                            <CustomButtons>
                                                <dx:GridViewCommandColumnCustomButton ID="btnSEL" Text="&#xf003;">
                                                    <Styles>
                                                        <Style Font-Size="20px" ForeColor="ActiveCaptionText"></Style>
                                                    </Styles>
                                                </dx:GridViewCommandColumnCustomButton>
                                            </CustomButtons>
                                        </dx:GridViewCommandColumn>
                                    </Columns>
                                </dx:ASPxGridView>


 </dx:PanelContent>

                                                        </PanelCollection>
                                                    </dx:ASPxCallbackPanel>




                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>

                    <dx:TabPage Text="OUTBOX">
                        <ContentCollection>
                            <dx:ContentControl>
                                <div style="margin-bottom: 5px;">
                                    <dx:ASPxTextBox ID="search_outbox" NullText="Search......." ClientInstanceName="search_outbox" AutoPostBack="false" Width="30%" runat="server"></dx:ASPxTextBox>
                                </div>
                                <dx:ASPxGridView EnableRowsCache="true" runat="server" ID="grid_outbox" Width="100%"  ClientInstanceName="grid_outbox" >
                                    <Images>
                                        <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                    </Images>
                                    <Settings GridLines="Horizontal" />
                                    <EditFormLayoutProperties>
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                    </EditFormLayoutProperties>
                                    <SettingsLoadingPanel ImagePosition="Top" />
                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                    <Settings ColumnMinWidth="90" />
                                    <SettingsSearchPanel CustomEditorID="search_outbox" />
                                    <SettingsEditing EditFormColumnCount="4"></SettingsEditing>
                                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager">
                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                    </SettingsPager>
                                    <Styles>
                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                    </Styles>
                                    <Columns>
                                        <dx:GridViewDataTextColumn FieldName="APPLIC_ID" VisibleIndex="1" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="FULLNAME" VisibleIndex="2" ReadOnly="True"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="ORNO" SortOrder="Descending" VisibleIndex="3" ReadOnly="True"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn Caption="OR DATE" FieldName="OR_DATE" VisibleIndex="4" ReadOnly="True"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="APPLIC_CODE" VisibleIndex="5" ReadOnly="True" Visible="TRUE"></dx:GridViewDataTextColumn>
                                        <dx:GridViewCommandColumn Caption="&#xf085;" VisibleIndex="0">
                                            <HeaderStyle HorizontalAlign="Center" />
                                            <CustomButtons>
                                                <dx:GridViewCommandColumnCustomButton ID="btnReprint" Text="&#xf02f;">
                                                    <Styles>
                                                        <Style Font-Size="20px" ForeColor="ActiveCaptionText"></Style>
                                                    </Styles>
                                                </dx:GridViewCommandColumnCustomButton>
                                            </CustomButtons>
                                        </dx:GridViewCommandColumn>
                                    </Columns>
                                </dx:ASPxGridView>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>

                    <dx:TabPage Text="GRATIS INBOX">
                        <ContentCollection>
                            <dx:ContentControl>
                                 <div style="margin-bottom: 5px;">
                                    <dx:ASPxTextBox ID="search_gratis" NullText="Search......." ClientInstanceName="search_gratis" AutoPostBack="false" Width="30%" runat="server"></dx:ASPxTextBox>
                                </div>
                                <dx:ASPxGridView EnableRowsCache="true" runat="server" ID="gratis_inbox" Width="100%"  ClientInstanceName="gratis_inbox" >
                                    <Images>
                                        <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                    </Images>
                                    <Settings GridLines="Horizontal" />
                                    <EditFormLayoutProperties>
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                    </EditFormLayoutProperties>
                                    <SettingsLoadingPanel ImagePosition="Top" />
                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                    <Settings ColumnMinWidth="90" />

                                    <SettingsSearchPanel CustomEditorID="search_gratis" />
                                    <SettingsEditing EditFormColumnCount="4"></SettingsEditing>
                                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager">
                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                    </SettingsPager>
                                    <Styles>
                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                    </Styles>
                                    <Columns>
                                        <dx:GridViewDataTextColumn FieldName="APPLIC_ID" VisibleIndex="1" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="FULLNAME" VisibleIndex="2" ReadOnly="True"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="APPLIC_CODE" VisibleIndex="5" ReadOnly="True" Visible="TRUE" Width="10%"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="CCS_STATUS_INBOX" VisibleIndex="6" ReadOnly="True" Visible="false" Width="10%"></dx:GridViewDataTextColumn>
                                        <dx:GridViewCommandColumn Caption="&#xf085;" VisibleIndex="0">
                                            <HeaderStyle HorizontalAlign="Center" />
                                            <CustomButtons>
                                                <dx:GridViewCommandColumnCustomButton ID="btnSE" Text="&#xf003;">
                                                    <Styles>
                                                        <Style Font-Size="20px" ForeColor="ActiveCaptionText"></Style>
                                                    </Styles>
                                                </dx:GridViewCommandColumnCustomButton>
                                            </CustomButtons>
                                        </dx:GridViewCommandColumn>
                                    </Columns>
                                </dx:ASPxGridView>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>

                </TabPages>

            </dx:ASPxPageControl>
        </div>
    </div>

    <asp:SqlDataSource ID="SQL_inbox" runat="server" ConnectionString='<%$ ConnectionStrings:BIVAIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT A.APPLIC_ID AS APPLIC_ID , B.LASTNAME | | ', ' | | B.FIRSTNAME | | ' ' | | B.MIDDLENAME AS FULLNAME, C.MORNO AS ORNO, TO_CHAR(C.MORDATE, 'dd MON YYYY') AS OR_DATE, A.APPLIC_CODE AS APPLIC_CODE, D.CCS_STATUS_INBOX FROM APPLIC_MSTR A, PROFILE_MSTR B, ORMISC C, CCS_CERT_REQ D WHERE A.APPLIC_ID = C.APPLIC_ID AND A.PROFILE_ID = B.PROFILE_ID AND A.APPLIC_ID = D.APPLIC_ID AND A.STATUS_CODE = '051' AND A.APPLIC_CODE IN ('161', '160', '162') AND C.MORDATE BETWEEN (SELECT trunc(SYSDATE) - 200 FROM DUAL) AND (SELECT trunc(SYSDATE) FROM DUAL )"></asp:SqlDataSource>

</asp:Content>
