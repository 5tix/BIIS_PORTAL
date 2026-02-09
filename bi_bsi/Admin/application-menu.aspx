<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="application-menu.aspx.cs" Inherits="BIIS_PORTAL.bi_bsi.Admin.application_menu" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">

    <!--Import Google Icon Font-->
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet" />
    <!--Let browser know website is optimized for mobile-->
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="stylesheet" href="https://fonts.googleapis.com/icon?family=Material+Icons" />
    <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Roboto|Varela+Round" />
    <link rel="stylesheet" href="../Content/Css/application-evaluation.css" />
    <script type="text/javascript" src="../Content/Javascript/application.js"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <style>
        .fIXRvt {
            font-size: 1.71429em;
            font-style: inherit;
            color: rgb(23, 43, 77);
            font-weight: 500;
            letter-spacing: -0.01em;
            line-height: 32px;
            margin-top: 10px;
            outline: none;
            font-family: Roboto !important
        }

        .card-header-white {
            padding: 7px 7px 7px 7px;
            background: #FFFFFF;
            color: #484848;
            border-radius: 5px
        }

        .ioCYzD {
            height: 2px;
            border-radius: 3px;
            background-color: rgb(223, 225, 230);
        }
    </style>
    <div class="container">
        <div class="row">
            <div class="col s12">
                <h3 style="color: black; text-align: left; font-size: 38px">RA 9225 APPLICATION</h3>
                <h5 style="color: black; text-align: left; font-size: 18px">Centrally manage accounts and security policies globally across your sites and products.</h5>
                <dx:ASPxGridView ID="PrintDependentDocuments" ClientInstanceName="PrintDependentDocuments" runat="server" AutoGenerateColumns="False" Width="100%" DataSourceID="OrderList">
                    <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                    <ClientSideEvents CustomButtonClick="onActionButtonClick" ToolbarItemClick="onToolBackClick" />
                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                    <SettingsBehavior AllowDragDrop="false" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                    <Settings ColumnMinWidth="90" />
                    <SettingsPopup>
                        <HeaderFilter Height="350" Width="250" />
                    </SettingsPopup>
                    <SettingsSearchPanel CustomEditorID="txtfileSearch" Delay="1000" />
                    <Styles>
                        <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="None" Border-BorderColor="#7986CD" Border-BorderWidth="0" BackColor="#7986CD" ForeColor="White"></Header>
                        <Cell Border-BorderStyle="Solid" BorderBottom-BorderStyle="Solid"></Cell>
                        <FocusedRow BackColor="#fafbfc" ForeColor="Black"></FocusedRow>
                    </Styles>
                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5" Visible="true">
                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                    </SettingsPager>
                    <Toolbars>
                        <dx:GridViewToolbar Visible="true">
                            <Items>
                                <dx:GridViewToolbarItem>
                                    <Template>
                                        <dx:ASPxButtonEdit ID="txtfileSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                        </dx:ASPxButtonEdit>
                                    </Template>
                                </dx:GridViewToolbarItem>
                                <dx:GridViewToolbarItem BeginGroup="true" Name="ADDFOLDER" Text="Folder" DisplayMode="ImageWithText">
                                    <Image IconID="actions_add_16x16office2013" AlternateText="Folder"></Image>
                                </dx:GridViewToolbarItem>
                            </Items>
                        </dx:GridViewToolbar>
                    </Toolbars>
                    <SettingsBehavior AllowFocusedRow="True" />
                    <Columns>
                        <dx:GridViewCommandColumn VisibleIndex="0" Width="5%" Caption=" ">
                            <CustomButtons>
                                <dx:GridViewCommandColumnCustomButton ID="openfolder" Text="&#xf115;">
                                    <Styles>
                                        <Style ForeColor="Black" Font-Size="20px" Font-Names="FontAwesome"></Style>
                                    </Styles>
                                </dx:GridViewCommandColumnCustomButton>
                            </CustomButtons>
                        </dx:GridViewCommandColumn>
                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false">
                            <CellStyle HorizontalAlign="Center"></CellStyle>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="FOLDER_NAME" Caption="Folder Name" VisibleIndex="0">
                            <CellStyle HorizontalAlign="Left"></CellStyle>
                        </dx:GridViewDataTextColumn>
                    </Columns>
                </dx:ASPxGridView>
                <asp:SqlDataSource runat="server" ID="OrderList" ConnectionString='<%$ ConnectionStrings:BI_BSI_DB %>' ProviderName='<%$ ConnectionStrings:BI_BSI_DB.ProviderName %>' SelectCommand='SELECT "ID", "FOLDER_NAME" FROM "FOLDER_LIST" WHERE ("ISDELETED" = :ISDELETED)'>
                    <SelectParameters>
                        <asp:Parameter DefaultValue="0" Name="ISDELETED" Type="String"></asp:Parameter>
                    </SelectParameters>
                </asp:SqlDataSource>
            </div>
        </div>
    </div>



    <%-- FOLDER NAME ADD --%>
    <dx:ASPxPopupControl ID="FolderAdd" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="FolderAdd"
        ShowFooter="true"
        ShowCloseButton="true"
        FooterText="RA 9225 System | Bureau of Immigration"
        Font-Names="Roboto !important"
        FooterStyle-Font-Names="Roboto !important"
        HeaderStyle-Paddings-PaddingBottom="5px" HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#17a2b8" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" ShowHeader="false" BorderTop-BorderColor="#007BFF" BorderTop-BorderWidth="5" FooterStyle-BackColor="#eeeeee" FooterStyle-Paddings-PaddingTop="5px">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxWidth="700px" />
        <HeaderStyle Wrap="True" BackColor="#17A2B8" Font-Names="Roboto Regular" ForeColor="White">
            <Paddings PaddingTop="5px" PaddingBottom="5px"></Paddings>
        </HeaderStyle>
        <ClientSideEvents PopUp="function(s,e){ foldername.SetText(''); }" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel ID="AddfolderCallback" ClientInstanceName="AddfolderCallback" runat="server" Width="100%" OnCallback="AddfolderCallback_Callback">
                    <SettingsLoadingPanel Enabled="false" />
                    <ClientSideEvents EndCallback="onAddfolderEndCallback" BeginCallback="onAddfolderBeginCallback" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <span class="card-title grey-text text-darken-4" onclick="CloseAlias()" style="padding: 0px,0px,0px,0px; display: inline; font-size: 1.2em; cursor: pointer"><i class="material-icons right">&#xf00d;</i></span>
                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout9" ClientInstanceName="FolderFormLayout" CssClass="formLayout" Paddings-PaddingLeft="20px" Paddings-PaddingBottom="13px">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                <Items>
                                    <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true">
                                        <GroupBoxStyle>
                                            <Caption Font-Bold="true" Font-Size="16" />
                                        </GroupBoxStyle>
                                        <Items>
                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="left" VerticalAlign="Middle">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxLabel ID="ASPxLabel61" Wrap="true" runat="server" Text="File storage system" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
                                                        <dx:ASPxLabel ID="ASPxLabel62" Wrap="True" runat="server" Text="Creation of folder for specific types of file." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:LayoutGroup>
                                    <dx:LayoutGroup ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="false">
                                        <Paddings PaddingTop="10px"></Paddings>

                                        <GroupBoxStyle>
                                            <Caption Font-Bold="true" Font-Size="16" />
                                        </GroupBoxStyle>
                                        <Items>
                                            <dx:LayoutItem ShowCaption="False">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout10" CssClass="formLayout" Width="100%" Height="100%">
                                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                            <Items>
                                                                <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="false">
                                                                    <GroupBoxStyle>
                                                                        <Caption Font-Bold="true" Font-Size="16" />
                                                                    </GroupBoxStyle>
                                                                    <Items>
                                                                        <dx:LayoutItem Caption="Folder name" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                            <LayoutItemNestedControlCollection>
                                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                                    <dx:ASPxTextBox runat="server" ID="foldername" ClientInstanceName="foldername" Text="" NullText="Folder name" NullTextStyle-Font-Italic="true" ClientReadOnly="false">
                                                                                    </dx:ASPxTextBox>
                                                                                </dx:LayoutItemNestedControlContainer>
                                                                            </LayoutItemNestedControlCollection>
                                                                        </dx:LayoutItem>
                                                                    </Items>
                                                                </dx:LayoutGroup>
                                                            </Items>
                                                        </dx:ASPxFormLayout>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem ShowCaption="False" Name="LoadingCallback" ClientVisible="false">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <span style="font-size: 20px"><i class="fa fa-gear fa-spin fa-fw"></i><span style="font-size: medium; font-weight: bold; display: inline-block;">Executing action...</span></span>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:LayoutGroup>
                                </Items>
                            </dx:ASPxFormLayout>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </dx:PopupControlContentControl>
        </ContentCollection>
        <FooterContentTemplate>
            <dx:ASPxFormLayout runat="server" ID="footerFormLayout" Width="100%" CssClass="clearPaddings">
                <Styles LayoutItem-CssClass="clearPaddings" LayoutGroup-CssClass="clearPaddings" />
                <Items>
                    <dx:LayoutGroup GroupBoxDecoration="None">
                        <Paddings Padding="0" />
                        <Items>
                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <table class="responsive-table">
                                            <tr>
                                                <td style="padding-right: 0px; padding-top: 0px">
                                                    <dx:ASPxButton ID="txtCancel" ClientInstanceName="txtCancel" runat="server" Text="Cancel" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" BackColor="#eeeeee" ForeColor="#0052CC" Border-BorderWidth="0" Border-BorderColor="#007BFF" RenderMode="Outline" HoverStyle-BackColor="White">
                                                        <ClientSideEvents Click="function(s,e){FolderAdd.Hide();}" />
                                                    </dx:ASPxButton>
                                                </td>
                                                <td style="padding-left: 10px; padding-top: 12px">
                                                    <dx:ASPxButton ID="popupOK" ClientInstanceName="popupOK" runat="server" Text="Submit" AutoPostBack="false" CssClass="submitButton" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                        <ClientSideEvents Click="onAddfolderclick" />
                                                    </dx:ASPxButton>
                                                </td>
                                            </tr>
                                        </table>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                    </dx:LayoutGroup>
                </Items>
            </dx:ASPxFormLayout>
        </FooterContentTemplate>
    </dx:ASPxPopupControl>


    <%-- POPUP MESSAGE --%>
    <dx:ASPxPopupControl ID="ASPxPopupControl1" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="MessageControl" ShowFooter="true"
        ShowCloseButton="true"
        HeaderStyle-Paddings-PaddingBottom="5px" HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#17a2b8" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" ShowHeader="false" BorderTop-BorderColor="#007BFF" BorderTop-BorderWidth="5" FooterStyle-BackColor="White">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="450px" />
        <ClientSideEvents PopUp="MessageControlpopup" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout3" CssClass="formLayout" Paddings-PaddingLeft="20px" Width="100%" Height="100%">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                    <Items>
                        <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" Width="20%" Paddings-PaddingTop="10px">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <i class="fa fa-warning blue-color" style="color: red"></i>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" Width="80%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel ID="ASPxLabel23" Wrap="True" runat="server" Text="Are you sure?" Font-Bold="true" Font-Size="X-Large"></dx:ASPxLabel>
                                            <dx:ASPxLabel ID="ASPxLabel25" ClientInstanceName="popupMessage" Wrap="True" runat="server" Text="------" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>
            </dx:PopupControlContentControl>
        </ContentCollection>
        <FooterTemplate>
            <dx:ASPxFormLayout runat="server" ID="footerFormLayout" Width="100%" CssClass="clearPaddings">
                <Styles LayoutItem-CssClass="clearPaddings" LayoutGroup-CssClass="clearPaddings" />
                <Items>
                    <dx:LayoutGroup GroupBoxDecoration="None">
                        <Paddings Padding="0" />
                        <Items>
                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <table>
                                            <tr>
                                                <td style="padding-right: 0px; padding-top: 0px">
                                                    <dx:ASPxButton ID="txtCancel" ClientInstanceName="txtCancel" runat="server" Text="No" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" BackColor="White" ForeColor="#0052CC" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                        <ClientSideEvents Click="function(s,e){MessageControl.Hide();}" />
                                                    </dx:ASPxButton>
                                                </td>
                                                <td style="padding-left: 10px; padding-top: 12px">
                                                    <dx:ASPxButton ID="popupOK" ClientInstanceName="popupOK" runat="server" Text="Yes" AutoPostBack="false" CssClass="submitButton" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                        <ClientSideEvents Click="onConfirmAction" />
                                                    </dx:ASPxButton>
                                                </td>
                                            </tr>
                                        </table>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                    </dx:LayoutGroup>
                </Items>
            </dx:ASPxFormLayout>
        </FooterTemplate>
    </dx:ASPxPopupControl>



    <%-- FILE LIST POPUP --%>
    <dx:ASPxPopupControl ID="FileList" runat="server" Width="1200px" Height="400px"
        ShowPinButton="true" ShowRefreshButton="True" ShowCollapseButton="true" ShowMaximizeButton="True"
        ClientInstanceName="FileList"
        Modal="true"
        PopupVerticalAlign="WindowCenter" PopupHorizontalAlign="WindowCenter"
        AllowDragging="True" AllowResize="false" CloseAction="CloseButton"
        HeaderText="&#xf039; File List" HeaderStyle-Paddings-PaddingBottom="5px" HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True" HeaderStyle-BackColor="#0969da" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true"
        ScrollBars="None" ShowFooter="false" FooterText="Bureau Of Immigration | Payment Update System">
        <ClientSideEvents PopUp="loadGridview" />
        <SettingsLoadingPanel Enabled="false" />
        <ContentStyle Paddings-Padding="0">
        </ContentStyle>
        <ContentCollection>
            <dx:PopupControlContentControl>
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout1" CssClass="formLayout" Paddings-PaddingLeft="20px" Width="100%">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                    <Items>
                        <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true">
                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" VerticalAlign="Middle">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel ID="ASPxLabel3" Wrap="true" runat="server" Text="File storage system" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
                                            <dx:ASPxLabel ID="ASPxLabel4" Wrap="True" runat="server" Text="List of file designated in the folder." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>

                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="Center" VerticalAlign="Middle">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel ID="ASPxLabel1" ClientInstanceName="FolderNametxt" Wrap="true" runat="server" Font-Bold="false" Font-Size="Large" Font-Names="Roboto !important"></dx:ASPxLabel>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                        <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10" ColumnCount="2">
                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" Width="50%" VerticalAlign="Middle" HorizontalAlign="Left" Paddings-PaddingLeft="19px">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel ID="ASPxLabel37" Wrap="True" runat="server" Text="&#xf1e9; Upload Files to this folder by pressing Add." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="50%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <div class="buttonsContainer">
                                                <table class="responsive-table">
                                                    <tr>
                                                        <td style="padding-right: 8px;">
                                                            <dx:ASPxButton ID="ASPxButton13" runat="server" Text="Refresh &#xf021;" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
                                                                <ClientSideEvents Click="function(s,e) { FileListGrid.Refresh(); }" />
                                                            </dx:ASPxButton>
                                                        </td>
                                                        <td style="padding-right: 8px;">
                                                            <dx:ASPxButton ID="ASPxButton19" ClientInstanceName="FileAddbutton" runat="server" Text="Add &#xf0ee;" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
                                                                <ClientSideEvents Click="onFileAddbutton" />
                                                            </dx:ASPxButton>
                                                        </td>
                                                        <td>
                                                            <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="FolderDetails" ToolTip="Folder Details" runat="server" Text="&#xf0c9;" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
                                                                <ClientSideEvents Click="function(s,e){ ApplicationLogs.Show(); }" />
                                                            </dx:ASPxButton>
                                                        </td>
                                                    </tr>
                                                </table>
                                            </div>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                        <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true">
                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxCallbackPanel ID="FileListGridCallback" ClientInstanceName="FileListGridCallback" runat="server" OnCallback="FileListGridCallback_Callback" Width="100%">
                                                <SettingsLoadingPanel Enabled="false" />
                                                <PanelCollection>
                                                    <dx:PanelContent>
                                                        <dx:ASPxGridView ID="FileListGrid" ClientInstanceName="FileListGrid" runat="server" AutoGenerateColumns="False" Width="100%" OnDataBinding="FileListGrid_DataBinding">
                                                            <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                                                            <ClientSideEvents CustomButtonClick="onActionButtonClick" ToolbarItemClick="onToolBackClick" />
                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="700"></SettingsAdaptivity>
                                                            <SettingsBehavior AllowDragDrop="false" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                            <SettingsPopup>
                                                                <HeaderFilter Height="350" Width="250" />
                                                            </SettingsPopup>
                                                            <SettingsSearchPanel CustomEditorID="txtfile" Delay="1000" />
                                                            <Styles>
                                                                <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="Solid" Border-BorderColor="#dfdfdf" Border-BorderWidth="1" BackColor="#f8f9fa" ForeColor="Black"></Header>
                                                                <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                                                                <FocusedRow BackColor="#f8f9fa" ForeColor="Black"></FocusedRow>
                                                                <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                            </Styles>
                                                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5" Visible="true">
                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                            </SettingsPager>
                                                            <Toolbars>
                                                                <dx:GridViewToolbar Visible="true">
                                                                    <Items>
                                                                        <dx:GridViewToolbarItem>
                                                                            <Template>
                                                                                <dx:ASPxButtonEdit ID="txtfile" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                </dx:ASPxButtonEdit>
                                                                            </Template>
                                                                        </dx:GridViewToolbarItem>
                                                                    </Items>
                                                                </dx:GridViewToolbar>
                                                            </Toolbars>
                                                            <SettingsBehavior AllowFocusedRow="True" />
                                                            <Columns>
                                                                <dx:GridViewDataTextColumn FieldName="ID" Visible="false">
                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="FILE_NAME" Caption="File Name" VisibleIndex="0">
                                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="Remark" VisibleIndex="0">
                                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="UP_NAME" Caption="Uploader" VisibleIndex="0">
                                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataDateColumn FieldName="UP_DATE" Caption="Date Created" VisibleIndex="2">
                                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                    <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy"></PropertiesDateEdit>
                                                                </dx:GridViewDataDateColumn>
                                                                <dx:GridViewCommandColumn Caption="ACTION" VisibleIndex="5">
                                                                    <HeaderStyle HorizontalAlign="Center" />
                                                                    <CustomButtons>
                                                                        <dx:GridViewCommandColumnCustomButton ID="DOWNLOAD" Text="&#xf019;" Visibility="AllDataRows">
                                                                            <Styles Style-ForeColor="#35B86B" Style-HoverStyle-Font-Underline="true"></Styles>
                                                                        </dx:GridViewCommandColumnCustomButton>
                                                                    </CustomButtons>
                                                                </dx:GridViewCommandColumn>
                                                            </Columns>
                                                        </dx:ASPxGridView>
                                                    </dx:PanelContent>
                                                </PanelCollection>
                                            </dx:ASPxCallbackPanel>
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





    <%-- File Add --%>
    <dx:ASPxPopupControl ID="FileAdd" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="FileAdd"
        ShowFooter="true"
        ShowCloseButton="true"
        FooterText="RA 9225 System | Bureau of Immigration"
        Font-Names="Roboto !important"
        FooterStyle-Font-Names="Roboto !important"
        HeaderStyle-Paddings-PaddingBottom="5px" HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#17a2b8" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" ShowHeader="false" BorderTop-BorderColor="#007BFF" BorderTop-BorderWidth="5" FooterStyle-BackColor="#eeeeee" FooterStyle-Paddings-PaddingTop="5px">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxWidth="700px" />
        <HeaderStyle Wrap="True" BackColor="#17A2B8" Font-Names="Roboto Regular" ForeColor="White">
            <Paddings PaddingTop="5px" PaddingBottom="5px"></Paddings>
        </HeaderStyle>
        <ClientSideEvents PopUp="function(s,e){ ClearListCallback.PerformCallback(); foldername.SetText(''); UploadtxtVisible.SetText(''); txtRemarks.SetText('');  }" CloseUp="onFileClose" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallback ID="ClearListCallback" ClientInstanceName="ClearListCallback" runat="server" OnCallback="ClearListCallback_Callback"></dx:ASPxCallback>
                <dx:ASPxCallbackPanel ID="AddFileCallback" ClientInstanceName="AddFileCallback" runat="server" Width="100%" OnCallback="ASPxCallbackPanel1_Callback">
                    <ClientSideEvents EndCallback="function(s,e) { FileListGrid.Refresh();FileAdd.Hide();  }" />
                    <SettingsLoadingPanel Enabled="false" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <span class="card-title grey-text text-darken-4" onclick="CloseFile()" style="padding: 0px,0px,0px,0px; display: inline; font-size: 1.2em; cursor: pointer"><i class="material-icons right">&#xf00d;</i></span>
                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout2" CssClass="formLayout" Paddings-PaddingLeft="20px" Paddings-PaddingBottom="13px">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                <Items>
                                    <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true">
                                        <GroupBoxStyle>
                                            <Caption Font-Bold="true" Font-Size="16" />
                                        </GroupBoxStyle>
                                        <Items>
                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="left" VerticalAlign="Middle">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxLabel ID="ASPxLabel2" Wrap="true" runat="server" Text="File storage system" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
                                                        <dx:ASPxLabel ID="ASPxLabel5" Wrap="True" runat="server" Text="Uploading of files to the specified folder." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:LayoutGroup>
                                    <dx:LayoutGroup ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="false">
                                        <Paddings PaddingTop="10px"></Paddings>

                                        <GroupBoxStyle>
                                            <Caption Font-Bold="true" Font-Size="16" />
                                        </GroupBoxStyle>
                                        <Items>
                                            <dx:LayoutItem ShowCaption="False">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout4" CssClass="formLayout" Width="100%" Height="100%">
                                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                            <Items>
                                                                <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="false">
                                                                    <GroupBoxStyle>
                                                                        <Caption Font-Bold="true" Font-Size="16" />
                                                                    </GroupBoxStyle>
                                                                    <Items>
                                                                        <dx:LayoutItem Caption="Remarks" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                            <LayoutItemNestedControlCollection>
                                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                                    <div class="center-align">
                                                                                        <dx:ASPxMemo ID="txtRemarks" ClientInstanceName="txtRemarks" runat="server" Height="100" NullText="Remarks" NullTextStyle-Font-Italic="true"></dx:ASPxMemo>
                                                                                    </div>
                                                                                    <dx:ASPxUploadControl ID="ASPxUploadControl4" runat="server" AutoStartUpload="true" OnFileUploadComplete="ASPxUploadControl4_FileUploadComplete" Width="100%"
                                                                                        Paddings-PaddingTop="8px" Paddings-PaddingBottom="8px"
                                                                                        ShowProgressPanel="true">
                                                                                        <ClientSideEvents FileUploadComplete="ImageUploadFileCompleteDependent" FilesUploadStart="ImageUploadStart" />
                                                                                        <AdvancedModeSettings DropZoneText="Upload Files Here....." FileListItemStyle-HorizontalAlign="Center"></AdvancedModeSettings>
                                                                                        <AdvancedModeSettings EnableMultiSelect="true" EnableFileList="false" EnableDragAndDrop="True" />
                                                                                        <Paddings PaddingTop="8px" PaddingBottom="8px"></Paddings>
                                                                                    </dx:ASPxUploadControl>
                                                                                    <dx:ASPxLabel ID="ASPxLabel34" runat="server" ClientInstanceName="UploadtxtVisible" ClientVisible="false" ForeColor="Red" Font-Size=".91em" Font-Bold="true" Font-Names="Roboto !important"></dx:ASPxLabel>
                                                                                </dx:LayoutItemNestedControlContainer>
                                                                            </LayoutItemNestedControlCollection>
                                                                        </dx:LayoutItem>
                                                                    </Items>
                                                                </dx:LayoutGroup>
                                                            </Items>
                                                        </dx:ASPxFormLayout>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:LayoutGroup>
                                </Items>
                            </dx:ASPxFormLayout>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </dx:PopupControlContentControl>
        </ContentCollection>
        <FooterContentTemplate>
            <dx:ASPxFormLayout runat="server" ID="footerFormLayout" Width="100%" CssClass="clearPaddings">
                <Styles LayoutItem-CssClass="clearPaddings" LayoutGroup-CssClass="clearPaddings" />
                <Items>
                    <dx:LayoutGroup GroupBoxDecoration="None">
                        <Paddings Padding="0" />
                        <Items>
                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <table class="responsive-table">
                                            <tr>
                                                <td style="padding-right: 0px; padding-top: 0px">
                                                    <dx:ASPxButton ID="txtCancel" ClientInstanceName="txtCancel" runat="server" Text="Cancel" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" BackColor="#eeeeee" ForeColor="#0052CC" Border-BorderWidth="0" Border-BorderColor="#007BFF" RenderMode="Outline" HoverStyle-BackColor="White" HorizontalAlign="Right" Font-Names="Roboto !important">
                                                        <ClientSideEvents Click="function(s,e){FileAdd.Hide();}" />
                                                    </dx:ASPxButton>
                                                </td>
                                                <td style="padding-left: 10px; padding-top: 12px">
                                                    <dx:ASPxButton ID="popupOK" ClientInstanceName="popupOK" runat="server" Text="SAVE" AutoPostBack="false" CssClass="submitButton" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                        <ClientSideEvents Click="onSaveFileClick" />
                                                    </dx:ASPxButton>
                                                </td>
                                            </tr>
                                        </table>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                    </dx:LayoutGroup>
                </Items>
            </dx:ASPxFormLayout>
        </FooterContentTemplate>
    </dx:ASPxPopupControl>


    <%-- APPLICATION LOGS --%>
    <dx:ASPxPopupControl ID="ApplicationLogs" runat="server" CloseAction="OuterMouseClick" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="ApplicationLogs"
        ShowFooter="false"
        ShowCloseButton="true"
        Font-Names="Roboto !important"
        FooterStyle-Font-Names="Roboto !important"
        HeaderStyle-Paddings-PaddingBottom="5px" HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#17a2b8" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" ShowHeader="false" BorderTop-BorderColor="#007BFF" BorderTop-BorderWidth="5" FooterStyle-BackColor="#eeeeee" FooterStyle-Paddings-PaddingTop="5px">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxWidth="600px" />
        <ClientSideEvents PopUp="fileInfomrationDetails" />
        <FooterStyle BackColor="#EEEEEE" Font-Names="Roboto !important">
            <Paddings PaddingTop="5px"></Paddings>
        </FooterStyle>

        <HeaderStyle Wrap="True" BackColor="#17A2B8" Font-Names="Roboto Regular" ForeColor="White">
            <Paddings PaddingTop="5px" PaddingBottom="5px"></Paddings>
        </HeaderStyle>
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">

                <dx:ASPxCallbackPanel ID="FileInformationCallback" ClientInstanceName="FileInformationCallback" runat="server" OnCallback="FileInformationCallback_Callback">
                    <SettingsLoadingPanel Enabled="false" />
                    <ClientSideEvents EndCallback="FileInform" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <asp:HiddenField ID="LastUpdated" ClientIDMode="Static" runat="server" />
                            <asp:HiddenField ID="FolderNameH" ClientIDMode="Static" runat="server" />
                            <asp:HiddenField ID="Remarks" ClientIDMode="Static" runat="server" />
                            <asp:HiddenField ID="Created" ClientIDMode="Static" runat="server" />
                            <asp:HiddenField ID="Date" ClientIDMode="Static" runat="server" />
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>

                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout27" CssClass="formLayout" Paddings-PaddingLeft="20px">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                    <Items>
                        <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                            <Paddings PaddingTop="10px"></Paddings>

                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="Left" Width="10%" VerticalAlign="Middle" ClientVisible="false">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <img src="../../assets/images/Jira.png" width="40" height="40" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="left" Width="90%" VerticalAlign="Middle">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel ID="ASPxLabel39" Wrap="true" runat="server" Text="Folder Information" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="Left" Paddings-PaddingRight="30px" ColumnSpan="1">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel ID="ASPxLabel42" Wrap="True" runat="server" Text="View all the information regarding the folder." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>

                                    <Paddings PaddingRight="30px"></Paddings>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>

                    <Paddings PaddingLeft="20px"></Paddings>
                </dx:ASPxFormLayout>
                <dx:ASPxPageControl ID="ASPxPageControl3" ClientInstanceName="ApplicationLogsControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-Border-BorderStyle="Solid" ActiveTabStyle-BackColor="White" ActiveTabStyle-Border-BorderColor="White" ActiveTabStyle-BorderBottom-BorderColor="#7986CD" TabStyle-HoverStyle-BackColor="#f8f9fa" ActiveTabStyle-Border-BorderWidth="2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="true" EnableTabScrolling="true" Paddings-PaddingLeft="30px">
                    <TabPages>
                        <dx:TabPage Text="Document Information">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxFormLayout runat="server" ID="ApplicationDetailsForm" CssClass="formLayout">
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                        <Items>
                                            <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true">
                                                <GroupBoxStyle>
                                                    <Caption Font-Bold="true" Font-Size="16" />
                                                </GroupBoxStyle>
                                                <Items>
                                                    <dx:LayoutItem ShowCaption="False">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <ul class="collapsible">
                                                                    <li>
                                                                        <div class="collapsible-header">
                                                                            <p>&#xf067; <span style="font-family: Roboto !important;">Last Updated</span></p>
                                                                        </div>
                                                                        <div class="collapsible-body">
                                                                            <p>
                                                                                <dx:ASPxLabel ID="ASPxLabel41" ClientInstanceName="lastUpdate" Wrap="True" runat="server" Font-Bold="false" Font-Size="Small" Font-Names="Roboto !important"></dx:ASPxLabel>
                                                                            </p>
                                                                        </div>
                                                                    </li>
                                                                    <li>
                                                                        <div class="collapsible-header">
                                                                            <p>&#xf067; <span style="font-family: Roboto !important;">Folder Name</span></p>
                                                                        </div>
                                                                        <div class="collapsible-body">
                                                                            <p>
                                                                                <dx:ASPxLabel ID="ASPxLabel43" ClientInstanceName="folderNameS" Wrap="True" runat="server" Font-Bold="false" Font-Size="Small" Font-Names="Roboto !important"></dx:ASPxLabel>
                                                                            </p>
                                                                        </div>
                                                                    </li>
                                                                    <li>
                                                                        <div class="collapsible-header">
                                                                            <p>&#xf067; <span style="font-family: Roboto !important;">Remarks</span></p>
                                                                        </div>
                                                                        <div class="collapsible-body">
                                                                            <p>
                                                                                <dx:ASPxLabel ID="ASPxLabel44" ClientInstanceName="remarks" Wrap="True" runat="server" Font-Bold="false" Font-Size="Small" Font-Names="Roboto !important"></dx:ASPxLabel>
                                                                            </p>
                                                                        </div>
                                                                    </li>
                                                                    <li>
                                                                        <div class="collapsible-header">
                                                                            <p>&#xf067; <span style="font-family: Roboto !important;">Created by</span></p>
                                                                        </div>
                                                                        <div class="collapsible-body">
                                                                            <p>
                                                                                <dx:ASPxLabel ID="ASPxLabel45" ClientInstanceName="created" Wrap="True" runat="server" Font-Bold="false" Font-Size="Small" Font-Names="Roboto !important"></dx:ASPxLabel>
                                                                            </p>
                                                                        </div>
                                                                    </li>
                                                                    <li>
                                                                        <div class="collapsible-header">
                                                                            <p>&#xf067; <span style="font-family: Roboto !important;">Date Created</span></p>
                                                                        </div>
                                                                        <div class="collapsible-body">
                                                                            <p>
                                                                                <dx:ASPxLabel ID="ASPxLabel6" ClientInstanceName="date" Wrap="True" runat="server" Font-Bold="false" Font-Size="Small" Font-Names="Roboto !important"></dx:ASPxLabel>
                                                                            </p>
                                                                        </div>
                                                                    </li>
                                                                </ul>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem ShowCaption="False" HorizontalAlign="Left">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <table style="table-layout: auto; width: fit-content()" class="responsive-table">
                                                                    <tr>
                                                                        <td>
                                                                            <dx:ASPxButton ID="ASPxButton2" ClientInstanceName="txtDeny" runat="server" Text="Delete Folder" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="Red" Font-Names="Roboto !important">
                                                                                <ClientSideEvents Click="function(s,e){ popupDelete.Show(); }" />
                                                                            </dx:ASPxButton>
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                </Items>
                                            </dx:LayoutGroup>
                                        </Items>
                                    </dx:ASPxFormLayout>


                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                    </TabPages>

                    <Paddings PaddingLeft="30px"></Paddings>

                    <ActiveTabStyle Border-BorderColor="White" Border-BorderStyle="Solid" Border-BorderWidth="2px" BackColor="White" Font-Bold="True">
                        <BorderBottom BorderColor="#7986CD"></BorderBottom>
                    </ActiveTabStyle>

                    <TabStyle>
                        <HoverStyle BackColor="#F8F9FA"></HoverStyle>
                    </TabStyle>
                </dx:ASPxPageControl>
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout30" ClientInstanceName="ApplicationDetailsLoading" Width="100%">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                    <Items>
                        <dx:LayoutGroup ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="true">
                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" Name="DetailsLoadingCallback" ClientVisible="false" HorizontalAlign="Left" VerticalAlign="Bottom">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <span style="font-size: 20px"><i class="fa fa-gear fa-spin fa-fw"></i><span style="font-size: medium; font-weight: bold; display: inline-block;">Loading...</span></span>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>
            </dx:PopupControlContentControl>
        </ContentCollection>

        <BorderTop BorderColor="#007BFF" BorderWidth="5px"></BorderTop>
    </dx:ASPxPopupControl>




    <%-- DELETE FOLDER --%>
    <dx:ASPxCallback ID="DeleteFolderCallback" ClientInstanceName="DeleteFolderCallback" runat="server" OnCallback="DeleteFolderCallback_Callback">
        <ClientSideEvents EndCallback="DeleteRefresh" />
    </dx:ASPxCallback>

    <%-- POPUP DECLINE --%>
    <dx:ASPxPopupControl ID="popupDelete" runat="server" CloseAction="None" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="popupDelete" ShowFooter="false"
        ShowCloseButton="true"
        HeaderText="&#xf0c9; Application Action" ShowHeader="false" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#007BFF" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important"
        AllowDragging="True" PopupAnimationType="Slide" EnableViewState="False" AutoUpdatePosition="true" FooterStyle-BorderTop-BorderColor="White" Border-BorderColor="White" Border-BorderWidth="2">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowTop" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="450px" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout5" CssClass="formLayout" Width="100%" Height="100%">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                    <Items>
                        <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" Paddings-PaddingLeft="10px" VerticalAlign="Middle" HorizontalAlign="Left">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <div class="center-align">
                                                <i class="fa fa-warning" style="color: red; font-size: 20px; vertical-align: top"><span style="color: dimgray; font-family: Roboto !important; margin-left: 5px; font-size: 24px;">Delete Folder?</span></i>
                                                <dx:ASPxLabel ID="ASPxLabel10" Text="" runat="server" Font-Bold="false" Font-Size="Large" ForeColor="GrayText" Font-Names="Roboto !important"></dx:ASPxLabel>
                                            </div>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>

                                <dx:LayoutItem ShowCaption="False" Paddings-PaddingLeft="10px" VerticalAlign="Middle" HorizontalAlign="Left">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <div class="align-justify">
                                                <dx:ASPxLabel ID="ASPxLabel12" Text="This folder would be deleted and all of its containing files." runat="server" Font-Bold="false" Font-Size="Medium" ForeColor="GrayText" Font-Names="Roboto !important"></dx:ASPxLabel>
                                            </div>
                                            <div class="align-justify" style="margin-top: 10px">
                                                <dx:ASPxLabel ID="ASPxLabel14" Text=" Press delete to proceed with the process." runat="server" Font-Bold="false" Font-Size="Medium" ForeColor="GrayText" Font-Names="Roboto !important"></dx:ASPxLabel>
                                            </div>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" VerticalAlign="Middle" HorizontalAlign="Right" Paddings-PaddingTop="40px">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <table>
                                                <tr>
                                                    <td style="padding-right: 10px">
                                                        <dx:ASPxButton ID="ASPxButton4" ClientInstanceName="tblCancel" runat="server" Text="Back" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Right" Border-BorderWidth="1" Border-BorderColor="White" ForeColor="#42526e" BackColor="White" HoverStyle-BackColor="#eeeeee">
                                                            <ClientSideEvents Click="function(s,e){popupDelete.Hide();}" />
                                                        </dx:ASPxButton>
                                                    </td>
                                                    <td>
                                                        <dx:ASPxButton ID="popupOK" runat="server" Text="Delete" Font-Bold="false" AutoPostBack="false" CssClass="submitButton overrideButton" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" BackColor="Red" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="Red" Font-Names="Roboto !important">
                                                            <ClientSideEvents Click="onDeleteFolderClick" />
                                                        </dx:ASPxButton>
                                                    </td>
                                                </tr>
                                            </table>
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



    <%-- POPUP --%>
    <dx:ASPxPopupControl ID="popupMessageControl" runat="server" CloseAction="OuterMouseClick" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="popupMessageControl" ShowFooter="true"
        ShowCloseButton="true"
        HeaderText="&#xf0c9; Application Action" ShowHeader="false" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#007BFF" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" FooterStyle-BorderTop-BorderColor="White" Border-BorderColor="White" Border-BorderWidth="2">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="450px" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout32" CssClass="formLayout" Width="100%" Height="100%">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                    <Items>
                        <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" Paddings-PaddingLeft="10px" VerticalAlign="Middle" HorizontalAlign="Center">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <div class="center-align">
                                                <i class="fa fa-warning" style="color: red; font-size: 32px"></i>
                                                <dx:ASPxLabel ID="ASPxLabel56" runat="server" Text="No File Selected." Font-Bold="false" Font-Size="X-Large" ForeColor="GrayText" Font-Names="Roboto !important"></dx:ASPxLabel>
                                            </div>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>
            </dx:PopupControlContentControl>
        </ContentCollection>
        <FooterContentTemplate>
            <dx:ASPxFormLayout runat="server" ID="footerFormLayout" Width="100%" CssClass="clearPaddings">
                <Styles LayoutItem-CssClass="clearPaddings" LayoutGroup-CssClass="clearPaddings" />
                <Items>
                    <dx:LayoutGroup GroupBoxDecoration="None">
                        <Paddings Padding="0" />
                        <Items>
                            <dx:LayoutItem ShowCaption="False" VerticalAlign="Middle" HorizontalAlign="Right">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="buttonsContainer">
                                            <table>
                                                <tr>
                                                    <td>
                                                        <dx:ASPxButton ID="popupOK" runat="server" Text="okay" AutoPostBack="false" CssClass="submitButton" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                            <ClientSideEvents Click="function(s,e){popupMessageControl.Hide();}" />
                                                        </dx:ASPxButton>
                                                    </td>
                                                </tr>
                                            </table>
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                    </dx:LayoutGroup>
                </Items>
            </dx:ASPxFormLayout>
        </FooterContentTemplate>
    </dx:ASPxPopupControl>



</asp:Content>
