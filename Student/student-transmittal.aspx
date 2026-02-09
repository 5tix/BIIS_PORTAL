<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="student-transmittal.aspx.cs" Inherits="BIIS_PORTAL.Student.student_transmittal" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <dx:ASPxPopupControl HeaderText="PRINT TRANSMITTAL" Font-Names="NewsCycle" CssClass="popup-panel" ScrollBars="None" Width="1200px" Height="750px" AutoUpdatePosition="true" AllowResize="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ID="popupPrintOrder" ClientInstanceName="popupPrintOrder" runat="server" CloseAction="CloseButton" CloseOnEscape="true">
        <HeaderStyle CssClass="popup-header" />
    </dx:ASPxPopupControl>
    <dx:ASPxCallback runat="server" ID="callbackPrint" ClientInstanceName="callbackPrint" OnCallback="callbackPrint_Callback">
        <ClientSideEvents EndCallback="function(s,e){ popupPrintOrder1(popupPrintOrder); }" />
    </dx:ASPxCallback>
    <dx:ASPxCallbackPanel runat="server" ID="student_callbackpanel1" ClientInstanceName="student_callbackpanel1" OnCallback="student_callbackpanel1_Callback">
        <PanelCollection>
            <dx:PanelContent>
                <dx:ASPxFormLayout ID="formassessitems" ClientInstanceName="formassessitems" Width="100%" Styles-LayoutItem-Caption-Font-Bold="true" runat="server">
                    <SettingsItemCaptions Location="Top" />
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                    <Items>
                        <dx:LayoutGroup ColCount="3" Width="100%" Caption="APPLIC MSTR" GroupBoxStyle-Caption-Font-Bold="true" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxDecoration="HeadingLine">
                            <GroupBoxStyle>
                                <Caption Font-Bold="True" Font-Size="Large"></Caption>
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem Caption="">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxButton runat="server" ID="cmdSearch" ClientInstanceName="cmdSearch" Text="GENERATE" Width="20%" AutoPostBack="false">
                                                <%-- <ClientSideEvents Click=" function (s,e) { grid_opsmisc.Refresh(); }" />--%>
                                                <ClientSideEvents Click=" function (s,e) { student_callbackpanel1.PerformCallback();   alert(txt_searchNumber.GetText()); }" />
                                            </dx:ASPxButton>
                                            <dx:ASPxButton runat="server" ID="cmdSubmit" ClientInstanceName="cmdSubmit" Text="SUBMIT" Width="20%" AutoPostBack="false">                                           
                                                <ClientSideEvents Click=" function (s,e) { stud_getdata.PerformCallback();   alert(txt_searchNumber.GetText()); }" />
                                            </dx:ASPxButton>
                                            <dx:ASPxButton runat="server" ID="cmdPreview" ClientInstanceName="cmdPreview" Text="PREVIEW" Width="20%" AutoPostBack="false">
                                                <ClientSideEvents Click="function(s,e){ alert('Hi'); callbackPrint.PerformCallback();   }" />
                                            </dx:ASPxButton>                                            
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxTextBox runat="server" ID="ASPxTextBox1" NullText="Batch Number" Width ="100%"></dx:ASPxTextBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem   Caption="">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxDateEdit runat="server" ID="txtstud_dateissd" Width="100%" NullText="Date Issued"></dx:ASPxDateEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem   Caption="">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxComboBox runat="server" ID="cmb_studvisatype" Width="100%" NullText="Visa Type">
                                                <Items>
                                                    <dx:ListEditItem  Text="CONVERSION" Value="CONVERSION" Selected="true"/>
                                                    <dx:ListEditItem  Text="EXTENSION" Value="EXTENSION"/>
                                                </Items>
                                            </dx:ASPxComboBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                 <dx:LayoutItem   Caption="">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxComboBox runat="server" ID="cmb_studofficer" Width="100%" NullText="Officer" ></dx:ASPxComboBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup> 
                         
                        <dx:LayoutGroup ColCount="1" Caption="TRANSMITTAL" GroupBoxStyle-Caption-Font-Bold="true" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxDecoration="HeadingLine">
                            <GroupBoxStyle>
                                <Caption Font-Bold="True" Font-Size="Large"></Caption>
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem Caption="">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                            <dx:ASPxRoundPanel Collapsed="true" runat="server" HeaderStyle-Font-Bold="true" Width="100%" HeaderText="TRANSMITTAL RECORDS" AllowCollapsingByHeaderClick="true" ShowCollapseButton="true">
                                                <Border BorderStyle="None" />
                                                <HeaderStyle Font-Bold="True"></HeaderStyle>
                                                <PanelCollection>
                                                    <dx:PanelContent>

                                                        <dx:ASPxGridView runat="server" ID="grid_studentransmittal" KeyFieldName="ICNO" Width="100%" DataSourceID="sql_studentdb_student" ClientInstanceName="GRID_ASSESITEMS" AutoGenerateColumns="False">
                                                            <Images>
                                                                <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                            </Images>
                                                            <EditFormLayoutProperties>
                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                            </EditFormLayoutProperties>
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
                                                            <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                                            <SettingsEditing EditFormColumnCount="4"></SettingsEditing>
                                                            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                            </SettingsPager>
                                                            <SettingsSearchPanel CustomEditorID="txtSearch" />
                                                            <Styles>
                                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                            </Styles>
                                                            <Toolbars>
                                                                <dx:GridViewToolbar   Visible="true">
                                                                    <Items>
                                                                        <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                    </Items>
                                                                </dx:GridViewToolbar>
                                                            </Toolbars>
                                                            <Columns>
                                                                <dx:GridViewCommandColumn ShowClearFilterButton="true" ShowSelectCheckbox="true" SelectAllCheckboxMode="AllPages" Width="2%"></dx:GridViewCommandColumn>                                                              
                                                                <dx:GridViewDataTextColumn FieldName="ICNO" Caption="ICNO">
                                                                    <EditFormSettings />
                                                                    <PropertiesTextEdit>
                                                                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                            <RequiredField IsRequired="True" ErrorText="Required" />
                                                                        </ValidationSettings>
                                                                    </PropertiesTextEdit>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME">
                                                                    <EditFormSettings />
                                                                    <PropertiesTextEdit>
                                                                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                            <RequiredField IsRequired="True" ErrorText="Required" />
                                                                        </ValidationSettings>
                                                                    </PropertiesTextEdit>
                                                                </dx:GridViewDataTextColumn>
                                                                <%--<dx:GridViewDataTextColumn FieldName="FIRSTNAME" Caption="FIRSTNAME">
                                                                    <EditFormSettings />
                                                                    <PropertiesTextEdit>
                                                                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                            <RequiredField IsRequired="True" ErrorText="Required" />
                                                                        </ValidationSettings>
                                                                    </PropertiesTextEdit>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="MIDDLENAME" Caption="MIDDLENAME">
                                                                    <EditFormSettings />
                                                                    <PropertiesTextEdit>
                                                                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                            <RequiredField IsRequired="True" ErrorText="Required" />
                                                                        </ValidationSettings>
                                                                    </PropertiesTextEdit>
                                                                </dx:GridViewDataTextColumn>--%>
                                                                <dx:GridViewDataTextColumn FieldName="BIRTHDATE" Caption="BIRTHDATE">
                                                                    <EditFormSettings />
                                                                    <PropertiesTextEdit>
                                                                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                            <RequiredField IsRequired="True" ErrorText="Required" />
                                                                        </ValidationSettings>
                                                                    </PropertiesTextEdit>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="CITIZENSHIP" Caption="CITIZENSHIP">
                                                                    <EditFormSettings />
                                                                    <PropertiesTextEdit>
                                                                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                            <RequiredField IsRequired="True" ErrorText="Required" />
                                                                        </ValidationSettings>
                                                                    </PropertiesTextEdit>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="TYPESTUD" Caption="VISA TYPE">
                                                                    <EditFormSettings />
                                                                    <PropertiesTextEdit>
                                                                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                            <RequiredField IsRequired="True" ErrorText="Required" />
                                                                        </ValidationSettings>
                                                                    </PropertiesTextEdit>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="SCHOOL" Caption="SCHOOL">
                                                                    <EditFormSettings />
                                                                    <PropertiesTextEdit>
                                                                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                            <RequiredField IsRequired="True" ErrorText="Required" />
                                                                        </ValidationSettings>
                                                                    </PropertiesTextEdit>
                                                                </dx:GridViewDataTextColumn>
                                                            </Columns>
                                                        </dx:ASPxGridView>
                                                    </dx:PanelContent>
                                                </PanelCollection>
                                            </dx:ASPxRoundPanel>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>

                    <Styles>
                        <LayoutItem>
                            <Caption Font-Bold="True"></Caption>
                        </LayoutItem>
                    </Styles>
                </dx:ASPxFormLayout>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>

    <asp:SqlDataSource runat="server" ID="sql_studentdb_student" ConnectionString='<%$ ConnectionStrings:BI_Student %>' ProviderName='<%$ ConnectionStrings:BI_Student.ProviderName %>'>
        <%-- <SelectParameters>
            <asp:ControlParameter ControlID="txt_searchNumber" PropertyName="Text" Name="APPLIC_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>--%>
    </asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="sql_student_officer" ConnectionString='<%$ ConnectionStrings:BI_Student %>' ProviderName='<%$ ConnectionStrings:BI_Student.ProviderName %>' SelectCommand='SELECT ENCODER FROM STUDENT ORDER BY ENCODER'>
        
    </asp:SqlDataSource>

     <script type="text/javascript">
 
         function ClearMe() {
             ASPxClientEdit.ClearEditorsInContainerById('cleartxt');
         }

         function popupPrintOrder1(popup) {
             var reportPath = 'Student-PrintTransmittal.aspx';
             popup.Show();
             popup.SetContentUrl(reportPath);
             popup.SetHeaderText('PRINT TRANSMITTAL');
         }

    </script>

</asp:Content>
