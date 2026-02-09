<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="document-requests.aspx.cs" Inherits="BIIS_PORTAL.RA9225.document_requests" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function gvcustombtnclick(s, e) {
            if (e.buttonID == 'checkstatus') {
                s.GetRowValues(e.visibleIndex, 'ID;LAST_NAME;FIRST_NAME;MIDDLE_NAME;STATUS;HAS_DOCUMENTS;CHECKED_BY_REMARKS;APPLIC_ID', ongetdetails1);
            } else if (e.buttonID == 'checkdrvs') {
                s.GetRowValues(e.visibleIndex, 'LAST_NAME;FIRST_NAME;MIDDLE_NAME', ongetdetails2);
            } else if (e.buttonID == 'whatstatus') {
                s.GetRowValues(e.visibleIndex, 'ID;LAST_NAME;FIRST_NAME;MIDDLE_NAME;STATUS;HAS_DOCUMENTS;APPLIC_ID', ongetdetails3);
            }
        }

        function ongetdetails1(values) {
            hfselectedid.Set("id", values[0]);
            var fullname = values[1] + ", " + values[2];
            var status = values[4];
            var hasdocu = values[5];
            var remarks = values[6];
            hfselectedid.Set("applicid", values[7]);
            if (status == '0') {
                lblreqstat.SetText("Please wait while the other office provides a confirmation whether " + fullname + " has documents or not.");
                lblreqremarks.SetText("");
                btnconfirm1.SetVisible(false);
            } else if (status == '1') {
                if (hasdocu == '1') { //no records
                    hfselectedid.Set("hasdocu", "done");
                    lblreqstat.SetText("No records has been found for " + fullname + ".");
                    lblreqremarks.SetText(remarks);
                    btnconfirm1.SetVisible(true);
                } else if (hasdocu == '2') { //check physical
                    hfselectedid.Set("hasdocu", "done");
                    lblreqstat.SetText("No DRVS results have been found for " + fullname + ".");
                    lblreqremarks.SetText(remarks);
                    btnconfirm1.SetVisible(false);
                } else if (hasdocu == '3') { //has drvs
                    hfselectedid.Set("hasdocu", "done");
                    lblreqstat.SetText("Records have been found for " + fullname + ".");
                    lblreqremarks.SetText(remarks);
                    btnconfirm1.SetVisible(true);
                }
            }
            ppccheckstatus.Show();
        }
        function ongetdetails2(values) {
            var newaddress = "../../drvss/deroimage.aspx?val1=" + values[1] + " " + values[0];
            window.open(newaddress, "_blank");
        }
        function ongetdetails3(values) {
            if (values[5] == "0") {
                hfselectedid.Set("id", values[0]);
                hfselectedid.Set("hasdocu", "what");
                hfselectedid.Set("applicid", values[6]);
                var fullname = values[1] + ", " + values[2];
                hfselectedid.Set("fullname", fullname);
                cmbstatus.SetSelectedIndex(0);
                lblrepstat.SetText("Upon checking, records of the client have been found. You may request Certified True Copies (CTC) of the client's Order of Approval and/or Oath of Allegiance in our office.");
                ppcreportstatus.Show();
            } else {
                alert("Update failed. Status has already been updated.");
            }
        }
        function btncallbackaction() {
            if (confirm("Confirm Update?")) {
                cbreportstatus.PerformCallback();
            }
        }
        function btncallbackactionend() {
            ppcreportstatus.Hide();
            ppccheckstatus.Hide();
            gvmain.Refresh();
            gvall.Refresh();
            gvlogs.Refresh();
        }

        //timer
        function refreshgrid() {
            //gvmain.Refresh();
            //gvall.Refresh();
            //gvlogs.Refresh();
        }
        //extra
        function changememotext() {
            var val = cmbstatus.GetValue();
            if (val == "3") { //has drvs
                lblrepstat.SetText("Upon checking, records of the client have been found. You may request Certified True Copies (CTC) of the client's Order of Approval and/or Oath of Allegiance in our office.");
            } else if (val == "2") { //check physical
                lblrepstat.SetText("No records of the client have been found in our system. Therefore, we will conduct a manual search to verify if the client has existing records inside the Bureau. We ask that you kindly wait until we provide a confirmation. Thank you.");
            } else if (val == "1") { //no records
                lblrepstat.SetText("After checking our system and manually searching, we regret to inform you that no records have been found.");
            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <%--timer--%>
    <dx:ASPxTimer runat="server" ID="t_refresh" ClientInstanceName="t_refresh" Interval="9000">
        <ClientSideEvents Tick="refreshgrid" />
    </dx:ASPxTimer>

    <%--hidden fields--%>
    <dx:ASPxHiddenField runat="server" ID="hfselectedid" ClientInstanceName="hfselectedid"></dx:ASPxHiddenField>

    <%--callbacks--%>
    <dx:ASPxCallback runat="server" ID="cbreportstatus" ClientInstanceName="cbreportstatus" OnCallback="cbreportstatus_Callback">
        <ClientSideEvents CallbackComplete="btncallbackactionend" />
    </dx:ASPxCallback>

    <%--main container--%>
    <div class="row container">
        <%--legend--%>
        <%--<div class="pull-right" style="padding-right: 40px; padding-top: 30px;">--%>
        <div class="pull-right" style="padding-bottom: 15px;">
            <div class="col">
                <dx:ASPxButton runat="server" Text="&#xf03a; View Logs" AutoPostBack="false">
                    <ClientSideEvents Click="function(){ ppclogs.Show(); }" />
                </dx:ASPxButton>
            </div>
        </div>
        <div class="pull-right" style="padding-bottom: 15px;">
            <div class="col">
                <dx:ASPxButton runat="server" Text="&#xf03a; View All" AutoPostBack="false">
                    <ClientSideEvents Click="function(){ ppcall.Show(); }" />
                </dx:ASPxButton>
            </div>
        </div>
        <%--gridview--%>
        <dx:ASPxGridView ID="gvmain" ClientInstanceName="gvmain" runat="server" Width="100%" KeyFieldName="ID" DataSourceID="sqlgvmain" OnHtmlRowPrepared="gvmain_HtmlRowPrepared">
            <ClientSideEvents CustomButtonClick="gvcustombtnclick" />
            <Images>
                <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
            </Images>
            <EditFormLayoutProperties>
                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="300" />
                <SettingsItemCaptions VerticalAlign="Middle" />
            </EditFormLayoutProperties>
            <SettingsLoadingPanel ImagePosition="Top" />
            <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AllowEllipsisInText="true" />
            <SettingsCommandButton>
                <CancelButton Text=" Cancel">
                    <Styles>
                        <Style CssClass="fa fa-times orange-text pull-right"></Style>
                    </Styles>
                </CancelButton>
                <DeleteButton Text="&#xf056;">
                    <Styles>
                        <Style CssClass="red-text" Font-Size="Large"></Style>
                    </Styles>
                </DeleteButton>
                <EditButton Text="&#xf044;">
                    <Styles>
                        <Style Font-Size="Large"></Style>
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
            <SettingsEditing EditFormColumnCount="1" Mode="EditFormAndDisplayRow"></SettingsEditing>
            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
            </SettingsPager>
            <SettingsPopup>
                <HeaderFilter Height="350" Width="250" />
            </SettingsPopup>
            <SettingsSearchPanel CustomEditorID="bemain" />
            <SettingsText SearchPanelEditorNullText="&#xf002; Search Name" />
            <Styles>
                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
            </Styles>
            <Toolbars>
                <dx:GridViewToolbar Visible="true" Name="userGroups">
                    <Items>
                        <dx:GridViewToolbarItem BeginGroup="true">
                            <Template>
                                <dx:ASPxButtonEdit ID="bemain" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                            </Template>
                        </dx:GridViewToolbarItem>
                        <dx:GridViewToolbarItem Command="Refresh" Text="Refresh" DisplayMode="ImageWithText" />
                        <dx:GridViewToolbarItem Alignment="Right">
                            <Template>
                                <div class="col">
                                    <dx:ASPxLabel runat="server" Text="&#xf0c8;" ForeColor="#00a700"></dx:ASPxLabel>
                                    <dx:ASPxLabel runat="server" Text="-Has Documents"></dx:ASPxLabel>
                                </div>
                                <%--<div class="col">
                                    <dx:ASPxLabel runat="server" Text="&#xf0c8;" ForeColor="#c37e00"></dx:ASPxLabel>
                                    <dx:ASPxLabel runat="server" Text="-Manually Verifying"></dx:ASPxLabel>
                                </div>--%>
                                <div class="col">
                                    <dx:ASPxLabel runat="server" Text="&#xf0c8;" ForeColor="#ff0000"></dx:ASPxLabel>
                                    <dx:ASPxLabel runat="server" Text="-No Documents"></dx:ASPxLabel>
                                </div>
                            </Template>
                        </dx:GridViewToolbarItem>
                    </Items>
                </dx:GridViewToolbar>
            </Toolbars>
            <Columns>
                <dx:GridViewCommandColumn Name="bsicol" Width="5%" Caption="" HeaderStyle-ForeColor="Transparent">
                    <CustomButtons>
                        <dx:GridViewCommandColumnCustomButton ID="checkstatus" Text="&#xf115;">
                            <Styles>
                                <Style ForeColor="Black" Font-Size="20px" Font-Names="FontAwesome"></Style>
                            </Styles>
                        </dx:GridViewCommandColumnCustomButton>
                    </CustomButtons>
                </dx:GridViewCommandColumn>
                <dx:GridViewCommandColumn Name="drvscol" Width="5%" Caption="" HeaderStyle-ForeColor="Transparent">
                    <CustomButtons>
                        <dx:GridViewCommandColumnCustomButton ID="checkdrvs" Text="&#xf002;">
                            <Styles>
                                <Style ForeColor="Black" Font-Size="20px" Font-Names="FontAwesome"></Style>
                            </Styles>
                        </dx:GridViewCommandColumnCustomButton>
                    </CustomButtons>
                </dx:GridViewCommandColumn>

                <dx:GridViewDataTextColumn FieldName="LAST_NAME" Caption="LAST NAME"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="FIRST_NAME" Caption="FIRST NAME"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="MIDDLE_NAME" Caption="MIDDLE NAME"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="AGE" Caption="AGE"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="DOB" Caption="BIRTHDATE"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="GENDER" Caption="SEX"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="CIVIL_STATUS" Caption="CIVIL STATUS"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="REQUESTED_BY" Caption="REQUESTED BY"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="REQUESTED_BY_DATE" Caption="DATE REQUESTED" SortIndex="0" SortOrder="Descending"></dx:GridViewDataTextColumn>

                <dx:GridViewCommandColumn Name="recordscol" Width="5%" Caption="" HeaderStyle-ForeColor="Transparent">
                    <CustomButtons>
                        <dx:GridViewCommandColumnCustomButton ID="whatstatus" Text="&#xf112">
                            <Styles>
                                <Style ForeColor="#54a540" Font-Size="20px" Font-Names="FontAwesome"></Style>
                            </Styles>
                        </dx:GridViewCommandColumnCustomButton>
                    </CustomButtons>
                </dx:GridViewCommandColumn>


                <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="STATUS" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="HAS_DOCUMENTS" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="CHECKED_BY_REMARKS" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Visible="false"></dx:GridViewDataTextColumn>
            </Columns>
        </dx:ASPxGridView>
    </div>

    <%--popups--%>
    <dx:ASPxPopupControl runat="server" ID="ppccheckstatus" ClientInstanceName="ppccheckstatus" HeaderText="&#xf06a; Verification Status" ShowOnPageLoad="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" Modal="true" HeaderStyle-BackColor="#ededed" Border-BorderWidth="0">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <dx:ASPxFormLayout runat="server" Width="1000px">
                    <Paddings PaddingLeft="15px" PaddingBottom="20px" />
                    <SettingsItemCaptions Location="Top" />
                    <Items>
                        <dx:LayoutGroup Caption="" ColCount="2" Width="50%" Height="100%" GroupBoxDecoration="None">
                            <SettingsItemCaptions Location="Top" />
                            <Items>
                                <dx:LayoutItem Caption="" ColumnSpan="2" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel runat="server" ClientInstanceName="lblreqstat" Text="" Font-Size="Large" Font-Bold="true"></dx:ASPxLabel>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="" ColumnSpan="2" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel runat="server" ClientInstanceName="lblreqremarks" Text="" Font-Size="Large"></dx:ASPxLabel>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                        <dx:LayoutGroup Caption="" ColumnCount="2" GroupBoxDecoration="None">
                            <Items>
                                <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                <dx:LayoutItem Caption="" ColumnSpan="1" Width="5%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxButton runat="server" ClientInstanceName="btnconfirm1" Text="&#xf00c; Confirm" Width="100%" AutoPostBack="false">
                                                <ClientSideEvents Click="btncallbackaction" />
                                            </dx:ASPxButton>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <%--checkstatus--%>
    <dx:ASPxPopupControl runat="server" ID="ppcreportstatus" ClientInstanceName="ppcreportstatus" HeaderText="&#xf06a; Verification Status" ShowOnPageLoad="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" Modal="true" HeaderStyle-BackColor="#ededed" Border-BorderWidth="0">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <dx:ASPxFormLayout runat="server" Width="1000px">
                    <Paddings PaddingLeft="15px" PaddingBottom="20px" />
                    <SettingsItemCaptions Location="Top" />
                    <Items>
                        <dx:LayoutGroup Caption="" ColCount="2" Width="50%" Height="100%" GroupBoxDecoration="None">
                            <SettingsItemCaptions Location="Top" />
                            <Items>
                                <dx:LayoutItem Caption="" ColumnSpan="2" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxComboBox runat="server" ID="cmbstatus" ClientInstanceName="cmbstatus" SelectedIndex="0" Width="100%" Font-Size="Large" Font-Bold="true">
                                                <ClientSideEvents SelectedIndexChanged="changememotext" />
                                                <Items>
                                                    <dx:ListEditItem Text="Has Records" Value="3" />
                                                    <%--<dx:ListEditItem Text="Manually Check Records" Value="2"/>--%>
                                                    <dx:ListEditItem Text="No Records" Value="1" />
                                                </Items>
                                            </dx:ASPxComboBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="" ColumnSpan="2" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxMemo runat="server" ID="lblrepstat" ClientInstanceName="lblrepstat" Text="" Font-Size="Large" Rows="10" MaxLength="500"></dx:ASPxMemo>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                        <dx:LayoutGroup Caption="" ColumnCount="2" GroupBoxDecoration="None">
                            <Items>
                                <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                <dx:LayoutItem Caption="" ColumnSpan="1" Width="5%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxButton runat="server" ClientInstanceName="btnconfirm2" Text="&#xf00c; Confirm" Width="100%" AutoPostBack="false">
                                                <ClientSideEvents Click="btncallbackaction" />
                                            </dx:ASPxButton>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <%--viewall--%>
    <dx:ASPxPopupControl runat="server" ID="ppcall" ClientInstanceName="ppcall" HeaderText="&#xf06a; View All Verifications" ShowOnPageLoad="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" Modal="true" HeaderStyle-BackColor="#ededed" Border-BorderWidth="0" Width="1500px" Height="500px">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <div style="padding-left: 25px; padding-bottom: 30px;">
                    <dx:ASPxGridView ID="gvall" ClientInstanceName="gvall" runat="server" Width="100%" KeyFieldName="ID" DataSourceID="sqlgvall">
                        <ClientSideEvents CustomButtonClick="gvcustombtnclick" />
                        <Images>
                            <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                        </Images>
                        <EditFormLayoutProperties>
                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="300" />
                            <SettingsItemCaptions VerticalAlign="Middle" />
                        </EditFormLayoutProperties>
                        <SettingsLoadingPanel ImagePosition="Top" />
                        <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" EnableRowHotTrack="true" AllowEllipsisInText="true" />
                        <SettingsEditing EditFormColumnCount="1" Mode="EditFormAndDisplayRow"></SettingsEditing>
                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10" ShowEmptyDataRows="true">
                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                        </SettingsPager>
                        <SettingsPopup>
                            <HeaderFilter Height="350" Width="250" />
                        </SettingsPopup>
                        <SettingsSearchPanel CustomEditorID="bemain" />
                        <SettingsText SearchPanelEditorNullText="&#xf002; Search Name" />
                        <Styles>
                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                        </Styles>
                        <%--<Toolbars>
                            <dx:GridViewToolbar Visible="true" Name="userGroups">
                                <Items>
                                    <dx:GridViewToolbarItem Alignment="Right">
                                        <Template>
                                            <div class="col">
                                                <dx:ASPxLabel runat="server" Text="&#xf0c8;" ForeColor="#00a700"></dx:ASPxLabel>
                                                <dx:ASPxLabel runat="server" Text="-Has Documents"></dx:ASPxLabel>
                                            </div>
                                            <div class="col">
                                                <dx:ASPxLabel runat="server" Text="&#xf0c8;" ForeColor="#ff0000"></dx:ASPxLabel>
                                                <dx:ASPxLabel runat="server" Text="-No Documents"></dx:ASPxLabel>
                                            </div>
                                            <div class="col">
                                                <dx:ASPxLabel runat="server" Text="&#xf0c8;" ForeColor="#c5c5c5"></dx:ASPxLabel>
                                                <dx:ASPxLabel runat="server" Text="-Request Closed"></dx:ASPxLabel>
                                            </div>
                                        </Template>
                                    </dx:GridViewToolbarItem>
                                </Items>
                            </dx:GridViewToolbar>
                        </Toolbars>--%>
                        <Columns>
                            <dx:GridViewDataTextColumn FieldName="CLIENT_NAME" Caption="CLIENT NAME"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="AGE" Caption="AGE"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="DOB" Caption="BIRTHDATE"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="GENDER" Caption="SEX"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="CIVIL_STATUS" Caption="CIVIL STATUS"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="REQUESTED_BY" Caption="REQUESTED BY"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="REQUESTED_BY_DATE" Caption="DATE REQUESTED" SortIndex="0" SortOrder="Descending"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="VERIFIED_BY" Caption="VERIFIED BY"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="CHECKED_BY_DATE" Caption="DATE VERIFIED" SortIndex="0" SortOrder="Descending"></dx:GridViewDataTextColumn>

                            <dx:GridViewDataTextColumn FieldName="STATUS" Visible="false"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="HAS_DOCUMENTS" Visible="false"></dx:GridViewDataTextColumn>
                        </Columns>
                    </dx:ASPxGridView>
                </div>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <%--viewlogs--%>
    <dx:ASPxPopupControl runat="server" ID="ppclogs" ClientInstanceName="ppclogs" HeaderText="&#xf06a; Verification History" ShowOnPageLoad="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" Modal="true" HeaderStyle-BackColor="#ededed" Border-BorderWidth="0" Width="1500px" Height="500px">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <div style="padding-left: 25px; padding-bottom: 30px;">
                    <dx:ASPxGridView ID="gvlogs" ClientInstanceName="gvlogs" runat="server" Width="100%" KeyFieldName="ID" DataSourceID="sqlgvlogs">
                        <ClientSideEvents CustomButtonClick="gvcustombtnclick" />
                        <Images>
                            <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                        </Images>
                        <EditFormLayoutProperties>
                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="300" />
                            <SettingsItemCaptions VerticalAlign="Middle" />
                        </EditFormLayoutProperties>
                        <SettingsLoadingPanel ImagePosition="Top" />
                        <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" EnableRowHotTrack="true" AllowEllipsisInText="true" />
                        <SettingsEditing EditFormColumnCount="1" Mode="EditFormAndDisplayRow"></SettingsEditing>
                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10" ShowEmptyDataRows="true">
                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                        </SettingsPager>
                        <SettingsPopup>
                            <HeaderFilter Height="350" Width="250" />
                        </SettingsPopup>
                        <SettingsSearchPanel CustomEditorID="bemain" />
                        <SettingsText SearchPanelEditorNullText="&#xf002; Search Name" />
                        <Styles>
                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                        </Styles>
                        <Columns>
                            <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC ID"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="CLIENT_NAME" Caption="CLIENT NAME"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="USERNAME" Caption="USER"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="ACTION_TAKEN" Caption="USER ACTION"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="ACTION_DATETIME" Caption="DATETIME"></dx:GridViewDataTextColumn>
                        </Columns>
                    </dx:ASPxGridView>
                </div>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <%--main datasource--%>
    <asp:SqlDataSource ID="sqlgvmain" runat="server" ConnectionString='<%$ ConnectionStrings:BI_BSI_DB %>' ProviderName='<%$ ConnectionStrings:BI_BSI_DB.ProviderName %>' SelectCommand="SELECT A.ID, A.STATUS, A.HAS_DOCUMENTS, C.LAST_NAME, C.FIRST_NAME, C.MIDDLE_NAME, C.AGE, C.DOB, C.GENDER, C.CIVIL_STATUS, B.FULLNAME AS REQUESTED_BY, A.REQUESTED_BY_DATE, A.CHECKED_BY_REMARKS, A.APPLIC_ID FROM RECORDS_DOCUMENT_REQUESTS A INNER JOIN BI_ASIS.EMP_INFO B ON A.REQUESTED_BY_ID = B.USER_ID INNER JOIN PRINCIPALS C ON A.APPLIC_ID = C.APPLICATION_ID WHERE A.STATUS < 3"></asp:SqlDataSource>
    <asp:SqlDataSource ID="sqlgvall" runat="server" ConnectionString='<%$ ConnectionStrings:BI_BSI_DB %>' ProviderName='<%$ ConnectionStrings:BI_BSI_DB.ProviderName %>' SelectCommand="SELECT A.ID, A.STATUS, A.HAS_DOCUMENTS, C.LAST_NAME || ' ' || C.FIRST_NAME AS CLIENT_NAME, C.AGE, C.DOB, C.GENDER, C.CIVIL_STATUS, B.FULLNAME AS REQUESTED_BY, A.REQUESTED_BY_DATE, C.FULLNAME AS VERIFIED_BY, A.CHECKED_BY_DATE, A.APPLIC_ID FROM RECORDS_DOCUMENT_REQUESTS A INNER JOIN BI_ASIS.EMP_INFO B ON A.REQUESTED_BY_ID = B.USER_ID LEFT OUTER JOIN BI_ASIS.EMP_INFO C ON A.CHECKED_BY_ID = C.USER_ID INNER JOIN PRINCIPALS C ON A.APPLIC_ID = C.APPLICATION_ID"></asp:SqlDataSource>
    <asp:SqlDataSource ID="sqlgvlogs" runat="server" ConnectionString='<%$ ConnectionStrings:BI_BSI_DB %>' ProviderName='<%$ ConnectionStrings:BI_BSI_DB.ProviderName %>' SelectCommand=" SELECT A.APPLIC_ID, C.LAST_NAME || ' ' || C.FIRST_NAME AS CLIENT_NAME, B.FULLNAME AS USERNAME, A.ACTION_TAKEN, A.ACTION_DATETIME FROM RECORDS_DOCUMENT_LOGS A INNER JOIN BI_ASIS.EMP_INFO B ON A.USER_ID = B.USER_ID INNER JOIN PRINCIPALS C ON A.APPLIC_ID = C.APPLICATION_ID "></asp:SqlDataSource>
</asp:Content>
