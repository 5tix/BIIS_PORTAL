<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="generate-or.aspx.cs" Inherits="BIIS_PORTAL.ecc.generate_or1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">

    <script type="text/javascript">

        function onParticipantsClick(s, e) {
            if (e.buttonID == 'DETAILS') {
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID;SSRN;REF_NO;NAME', OnParticipantValues);
            }
        }

        function OnParticipantValues(values) {
            var aApplicId = values[0];
            var aSSRN = values[1];
            var aREFNO = values[2];
            var aAppType = values[3];
            $("#hiddenSelectedID").val(aApplicId);
            $("#hiddenSelectedSSRN").val(aSSRN);
            $("#hiddenSelectedREFNO").val(aREFNO);
            $("#hiddenSelectedApplicType").val(aAppType);
            var indexTab = (PendingPageControl.GetActiveTab()).index;
            PendingPageControl.SetActiveTab(PendingPageControl.GetTab(indexTab + 1));
            lblPANEL.PerformCallback(values);
        }

        function onBackClick() {
            var indexTab = (PendingPageControl.GetActiveTab()).index;
            PendingPageControl.SetActiveTab(PendingPageControl.GetTab(indexTab - 1));
            location.reload();
        }

        function lblpanelCallback() {
            
        }

        function actionsEndCallback() {
            var result = $("#successcallback").val();

            if (result == "success") {

            }

            if (result == "finished") {
                btnSubmitOR.SetVisible(false);
                btnPrint.SetVisible(true);
                btnNextApplication.SetVisible(true);

                var url = document.URL.split('?')[0];
                window.open(url + "?Print=true", "PrintingFrame");
                var frameElement = document.getElementById("FrameToPrint");
                frameElement.addEventListener("load", function (e) {
                    if (frameElement.contentDocument.contentType !== "text/html")
                        frameElement.contentWindow.print();
                });
            }

            if (result == "errorPrinting") {
                btnSubmitOR.SetVisible(false);
                btnPrint.SetVisible(true);
                btnNextApplication.SetVisible(false);
            }

        }

        function saveORDetails() {
            cbpActions.PerformCallback("saveORDetails");
        }

        function printORDetails() {
            cbpActions.PerformCallback("printORDetails");
        }

    </script>

    <style>
        .head1 {
            font-size: 1.68rem;
            color: #039be5;
            font-weight: 500;
        }

        .lbMsg {
            color: #cc0000;
            font-size: 16px;
            font-weight: bold;
            letter-spacing: 0.5px;
        }

        .dxeEditAreaSys {
            height: 2rem !important;
        }

        .sm12 {
            padding-left: 20px;
            letter-spacing: 0.5px;
            font-weight: bold;
        }

        .head2 {
            float: left;
            width: 100%;
            height: auto;
            color: #124B81;
            font-size: 18px;
            font-weight: bold;
            letter-spacing: 0.3px;
            margin: 10px 0px 0px;
        }

        .lab2 {
            float: left;
            width: 100%;
            height: auto;
            color: black;
            font-size: 16px;
            letter-spacing: 0.3px;
            margin: 15px 10px 15px;
        }
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <br />
    <div class="container">
        <div class="row">
            <div class="col s12">
                <h5 style="color: black; text-align: left">FOR PAYMENT</h5>
                <iframe id="FrameToPrint" name="PrintingFrame" style="position:absolute; left: -10000px; top: -10000px;"></iframe>
                <dx:ASPxPageControl ID="PendingPageControl" ClientInstanceName="PendingPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false">
                    <TabPages>
                        <dx:TabPage Text="main">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxGridView ID="MainGrid" ClientInstanceName="MainGrid" runat="server" AutoGenerateColumns="false" Width="100%" DataSourceID="sqldtList" KeyFieldName="ID">
                                        <ClientSideEvents CustomButtonClick="onParticipantsClick" />
                                        <SettingsLoadingPanel ImagePosition="Top" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                        <Settings ColumnMinWidth="90" />
                                        <SettingsCommandButton>
                                            <CancelButton Text=" Cancel">
                                                <Styles>
                                                    <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                </Styles>
                                            </CancelButton>
                                            <UpdateButton Text=" Save">
                                                <Styles>
                                                    <Style CssClass="fa fa-save pull-right"></Style>
                                                </Styles>
                                            </UpdateButton>
                                        </SettingsCommandButton>

                                        <SettingsPopup>
                                            <HeaderFilter Height="350" Width="250" />
                                        </SettingsPopup>

                                        <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />
                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="ID" Caption="APPLICATION ID" ReadOnly="True" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="REF_NO" Caption="REFERENCE NUMBER" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ARPSID" Caption="ARPS ID" Visible="false" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="SSRN" Caption="SSRN" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="NAME" Caption="APPLICATION TYPE" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="STATUS_DESC" Caption="STATUS" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                            <dx:GridViewCommandColumn Caption="ACTION" VisibleIndex="5">
                                                <HeaderStyle HorizontalAlign="Center" />
                                                <CustomButtons>
                                                    <dx:GridViewCommandColumnCustomButton ID="DETAILS" Text="DETAILS" Visibility="AllDataRows">
                                                    </dx:GridViewCommandColumnCustomButton>
                                                </CustomButtons>
                                            </dx:GridViewCommandColumn>
                                        </Columns>
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                        </Styles>
                                        <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>

                                        <Toolbars>
                                            <dx:GridViewToolbar Visible="true">
                                                <Items>

                                                    <dx:GridViewToolbarItem>
                                                        <Template>
                                                            <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                            </dx:ASPxButtonEdit>
                                                        </Template>

                                                    </dx:GridViewToolbarItem>

                                                    <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />

                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>

                                    </dx:ASPxGridView>
                                    <asp:SqlDataSource runat="server" ID="sqldtList" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>'></asp:SqlDataSource>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="main1">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxCallbackPanel runat="server" ID="lblPANEL" ClientInstanceName="lblPANEL" OnCallback="lblPANEL_Callback">
                                        <ClientSideEvents EndCallback="lblpanelCallback" />
                                        <PanelCollection>
                                            <dx:PanelContent>

                                                <asp:HiddenField runat="server" ID="hiddenSelectedID" ClientIDMode="Static" />
                                                <asp:HiddenField runat="server" ID="hiddenSelectedSSRN" ClientIDMode="Static" />
                                                <asp:HiddenField runat="server" ID="hiddenSelectedREFNO" ClientIDMode="Static" />
                                                <asp:HiddenField runat="server" ID="hiddenSelectedApplicType" ClientIDMode="Static" />

                                                <div class="row">
                                                    <a href="#" onclick="onBackClick()" class="flow-text" style="color: #D0D0D0;"><i class="fa fa-arrow-left"></i>&nbsp;BACK |</a>
                                                    <dx:ASPxLabel ID="lblSelectedApplicID" ClientInstanceName="lblSelectedApplicID" runat="server" CssClass="head1"></dx:ASPxLabel>
                                                    <dx:ASPxLabel ID="lblSelectedApplicType" ClientInstanceName="lblSelectedApplicType" runat="server" CssClass="sm12"></dx:ASPxLabel>

                                                    <dx:ASPxLabel ID="lblSelectedSSRN" ClientInstanceName="lblSelectedSSRN" runat="server" CssClass="sm12"></dx:ASPxLabel>
                                                    <dx:ASPxLabel ID="lblSelectedREFNO" ClientInstanceName="lblSelectedREFNO" runat="server" CssClass="sm12"></dx:ASPxLabel>
                                                </div>

                                                <dx:ASPxFormLayout ID="frmARPSData" ClientInstanceName="frmARPSData" Width="100%" runat="server" ColumnCount="4" DataSourceID="dtARPSDetails">
                                                    <SettingsItemCaptions Location="Top" />
                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                                                    <Items>

                                                        <dx:LayoutGroup Caption="ARPS PHOTO" ColumnCount="3" Width="25%" GroupBoxStyle-Caption-Font-Bold="false" GroupBoxStyle-Caption-Font-Size="medium" GroupBoxDecoration="Default">
                                                            <GroupBoxStyle>
                                                                <Caption Font-Bold="True" Font-Size="medium"></Caption>
                                                            </GroupBoxStyle>
                                                            <Items>

                                                                <dx:LayoutItem Caption="" ColumnSpan="3">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxBinaryImage ID="ProfileImage" runat="server" ShowLoadingImage="true" Width="215px" Height="215px" Border-BorderStyle="Groove" Border-BorderWidth="1px" BorderBottom-BorderColor="Gray"></dx:ASPxBinaryImage>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                            </Items>
                                                        </dx:LayoutGroup>

                                                        <dx:LayoutGroup Caption="ARPS Details" ColumnCount="3" Width="72%" GroupBoxStyle-Caption-Font-Bold="false" GroupBoxStyle-Caption-Font-Size="medium" GroupBoxDecoration="Default">
                                                            <GroupBoxStyle>
                                                                <Caption Font-Bold="True" Font-Size="medium"></Caption>
                                                            </GroupBoxStyle>
                                                            <Items>

                                                                <dx:LayoutItem FieldName="Id" Caption="ID" ColumnSpan="3" Visible="false">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtArpsID" ClientInstanceName="txtArpsID" ClientReadOnly="true"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem FieldName="SSRN" Caption="SSRN" ColumnSpan="3" Visible="false">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtArpsSSRN" ClientInstanceName="txtArpsSSRN" ClientReadOnly="true"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem FieldName="FirstName" Caption="Firstname" ColumnSpan="1">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtArpsFname" ClientInstanceName="txtArpsFname" ClientReadOnly="true" BackColor="#f2fbff"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem FieldName="LastName" Caption="Lastname" ColumnSpan="1">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtArpsLname" ClientInstanceName="txtArpsLname" ClientReadOnly="true" BackColor="#f2fbff"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem FieldName="MiddleName" Caption="Middlename" ColumnSpan="1">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtArpsMname" ClientInstanceName="txtArpsMname" ClientReadOnly="true"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem FieldName="Suffix" Caption="Suffix" ColumnSpan="1">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtArpsSuffix" ClientInstanceName="txtArpsSuffix" ClientReadOnly="true"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem FieldName="BirthDate" Caption="Birth Date (dd/mm/yyyy)" ColumnSpan="1">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <%--<dx:ASPxTextBox runat="server" ID="txtArpsDOB" ClientInstanceName="txtArpsDOB" ClientReadOnly="true" OnDataBound="txtArpsDOB_DataBound"></dx:ASPxTextBox>--%>
                                                                            <dx:ASPxDateEdit runat="server" ID="txtArpsDOB1" ClientInstanceName="txtArpsDOB1" Width="100%" EditFormatString="dd/MM/yyyy" ClientReadOnly="true" DropDownButton-ClientVisible="false"></dx:ASPxDateEdit>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem FieldName="Sex" Caption="Gender" ColumnSpan="1">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtArpsGender" ClientInstanceName="txtArpsGender" ClientReadOnly="true"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem FieldName="Citizenship" Caption="Country of Citizenship" ColumnSpan="1">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtArpsCitz" ClientInstanceName="txtArpsCitz" ClientReadOnly="true"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem FieldName="CivilStatus" Caption="Civil Status" ColumnSpan="1">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtArpsCivilStatus" ClientInstanceName="txtArpsCivilStatus" ClientReadOnly="true"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem Caption="" ColumnSpan="1">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <%--<dx:LayoutItem FieldName="PassportNo" Caption="Passport No" ColumnSpan="1">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtArpsPassportNo" ClientInstanceName="txtArpsPassportNo" ClientReadOnly="true"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem FieldName="IssuedAt" Caption="Passport Issued At (Country)" ColumnSpan="1">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtArpsPassportIssuedAt" ClientInstanceName="txtArpsPassportIssuedAt" ClientReadOnly="true"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem FieldName="Expiry" Caption="Passport Expiry Date (dd/mm/yyyy)" ColumnSpan="1">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtArpsPassportExpiry" ClientInstanceName="txtArpsPassportExpiry" ClientReadOnly="true" OnDataBound="txtArpsPassportExpiry_DataBound"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>--%>

                                                            </Items>
                                                        </dx:LayoutGroup>

                                                    </Items>
                                                </dx:ASPxFormLayout>

                                                <asp:SqlDataSource ID="dtARPSDetails" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>'
                                                    SelectCommand='SELECT p."Id", p.SSRN, p."LastName", p."FirstName", p."MiddleName", p."Suffix", p."BirthDate", p."Sex", p."Citizenship", p."CivilStatus", pp."PassportNo", pp."IssuedAt", pp."Expiry" FROM BI_ARP."Profile" p LEFT JOIN BI_ARP."ProfilePassport" pp ON pp."ProfileId" = p."Id" WHERE p.SSRN = :SRCHDATA'>
                                                    <SelectParameters>
                                                        <asp:Parameter Name="SRCHDATA" Type="String"></asp:Parameter>
                                                    </SelectParameters>
                                                </asp:SqlDataSource>

                                                <dx:ASPxCallbackPanel runat="server" ID="cbpActions" ClientInstanceName="cbpActions" OnCallback="cbpActions_Callback">
                                                    <ClientSideEvents EndCallback="actionsEndCallback" />
                                                    <PanelCollection>
                                                        <dx:PanelContent>

                                                            <asp:HiddenField ID="successcallback" ClientIDMode="Static" runat="server" />

                                                            <dx:ASPxPageControl ID="actionsTab" ClientInstanceName="actionsTab" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false">
                                                                <TabPages>

                                                                    <dx:TabPage Text="OFFICIAL RECEIPT (OR)">
                                                                        <ContentCollection>
                                                                            <dx:ContentControl>

                                                                                <div class="col s9">
                                                                                    <div class="row">

                                                                                        <asp:Label ID="Label6" runat="server" Text="ASSESSED ITEMS BY" CssClass="head2"></asp:Label>
                                                                                        <asp:Label ID="lblOPSBy" runat="server" Text="" CssClass="lab2"></asp:Label>

                                                                                        <dx:ASPxGridView ID="orGrid" ClientInstanceName="orGrid" runat="server" DataSourceID="dtAssessedItems" KeyFieldName="ID" AutoGenerateColumns="false" Width="100%">
                                                                                            <%--<ClientSideEvents CustomButtonClick="" />--%>
                                                                                            <SettingsLoadingPanel ImagePosition="Top" />
                                                                                            <%--<SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>--%>
                                                                                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                                            <Settings ColumnMinWidth="90" />
                                                                                            <SettingsCommandButton>
                                                                                                <CancelButton Text=" Cancel">
                                                                                                    <Styles>
                                                                                                        <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                                                                    </Styles>
                                                                                                </CancelButton>
                                                                                                <UpdateButton Text=" Save">
                                                                                                    <Styles>
                                                                                                        <Style CssClass="fa fa-save pull-right"></Style>
                                                                                                    </Styles>
                                                                                                </UpdateButton>
                                                                                            </SettingsCommandButton>

                                                                                            <SettingsPopup>
                                                                                                <HeaderFilter Height="350" Width="250" />
                                                                                            </SettingsPopup>

                                                                                            <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />
                                                                                            <Settings ShowFooter="true" />
                                                                                            <TotalSummary>
                                                                                                <dx:ASPxSummaryItem FieldName="TOTAL" ShowInColumn="TOTAL" SummaryType="Sum" DisplayFormat="TOTAL = #,###.##" />
                                                                                            </TotalSummary>

                                                                                            <Columns>
                                                                                                <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" VisibleIndex="1" Visible="false"></dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="NAME" Caption="DESCRIPTION" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="QTY" Caption="QTY" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="PRICE" Caption="ITEM FEE" VisibleIndex="4" Visible="true"></dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="TOTAL" Caption="TOTAL" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                                                                            </Columns>
                                                                                            <Styles>
                                                                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                                            </Styles>
                                                                                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowAllRecords" PageSize="10">
                                                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                            </SettingsPager>
                                                                                        </dx:ASPxGridView>

                                                                                        <dx:ASPxButton runat="server" ID="btnSubmitOR" ClientInstanceName="btnSubmitOR" AutoPostBack="false" CssClass="btn pull-right blue" Visible="true" Text="SUBMIT ASSESSED ITEMS" Style="margin-top: 10px;">
                                                                                            <ClientSideEvents Click="saveORDetails" />
                                                                                        </dx:ASPxButton>

                                                                                        <dx:ASPxButton runat="server" ID="btnPrint" ClientInstanceName="btnPrint" AutoPostBack="false" CssClass="btn pull-right green" Text="PRINT OR" Style="margin: 10px 5px;" ClientVisible="false">
                                                                                            <ClientSideEvents Click="printORDetails" />
                                                                                        </dx:ASPxButton>

                                                                                    </div>
                                                                                </div>


                                                                            </dx:ContentControl>
                                                                        </ContentCollection>
                                                                    </dx:TabPage>

                                                                </TabPages>
                                                            </dx:ASPxPageControl>

                                                            <div class="col s8" style="padding-left:50px;">
                                                                <dx:ASPxLabel ID="lblMsg" CssClass="lbMsg" runat="server" Text=""></dx:ASPxLabel>

                                                                <div class="row" style="margin-top:10px;">

                                                                    <dx:ASPxButton runat="server" ID="btnNextApplication" ClientInstanceName="btnNextApplication" AutoPostBack="false" CssClass="btn pull-left red" Visible="true" Text="CLEAR" Style="margin: 20px 10px;" ClientVisible="false">
                                                                        <ClientSideEvents Click="onBackClick" />
                                                                    </dx:ASPxButton>

                                                                </div>
                                                                
                                                            </div>

                                                            <asp:SqlDataSource ID="dtAssessedItems" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>'
                                                                SelectCommand="SELECT af.ID, if.NAME, af.QTY, af.ITEM_FEE AS PRICE, (af.ITEM_FEE*af.QTY) AS TOTAL FROM APP_FEES af LEFT JOIN ITM_FEES if ON if.ID = af.ITMFEE_ID WHERE af.APP_ID = :APP_ID AND af.STATUS IS NULL ORDER BY if.NAME">
                                                                <SelectParameters>
                                                                    <asp:Parameter Name="APP_ID" Type="String"></asp:Parameter>
                                                                </SelectParameters>
                                                            </asp:SqlDataSource>

                                                            <%--<asp:SqlDataSource ID="dtAssessedItems" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>'
                                                                SelectCommand="SELECT ap.ID, if.NAME, ap.QTY, if.PRICE,(if.PRICE*ap.QTY) AS TOTAL FROM APP_FEES ap LEFT JOIN ITM_FEES if ON if.ID = ap.ITMFEE_ID WHERE ap.APP_ID = :APP_ID AND ap.STATUS IS NULL">
                                                                <SelectParameters>
                                                                    <asp:Parameter Name="APP_ID" Type="String"></asp:Parameter>
                                                                </SelectParameters>
                                                            </asp:SqlDataSource>--%>

                                                        </dx:PanelContent>
                                                    </PanelCollection>
                                                </dx:ASPxCallbackPanel>




                                            </dx:PanelContent>
                                        </PanelCollection>
                                    </dx:ASPxCallbackPanel>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>

                    </TabPages>
                </dx:ASPxPageControl>

            </div>
        </div>
    </div>

</asp:Content>
