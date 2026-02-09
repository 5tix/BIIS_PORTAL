<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="student-main.aspx.cs" Inherits="BIIS_PORTAL.Student.student_main" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function submit_applications(s, e) {
            if (ASPxClientEdit.ValidateGroup('txtapplication')) {
                cb_print_atbo.PerformCallback();
            }
        }
    </script>
</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <dx:ASPxCallback runat="server" ID="callbackSchoolInfo" ClientInstanceName="callbackSchoolInfo" OnCallback="callbackSchoolInfo_Callback">
        <ClientSideEvents EndCallback="function(s, e)
            {       stud_getdata.PerformCallback();      
            }" />
    </dx:ASPxCallback>
    <dx:ASPxCallback runat="server" ID="callbackRefresh" ClientInstanceName="callbackRefresh" OnCallback="callbackRefresh_Callback"></dx:ASPxCallback>
    <dx:ASPxCallback runat="server" ID="callbackstud" ClientInstanceName="callbackstud" OnCallback="callbackstud_Callback">
        <ClientSideEvents EndCallback="function(s, e) { popupBarCodeViewer.Hide(); stud_getdata.PerformCallback(); }" />
    </dx:ASPxCallback>
    <dx:ASPxCallback runat="server" ID="callbackser" ClientInstanceName="callbackser" OnCallback="callbackser_Callback">
        <ClientSideEvents
            EndCallback="function(s, e)
            {                 
                    var e = cmb_stud_database.GetValue();
                    if(e=='VIMS'){
                       
                        stud_getdata.PerformCallback(); 
                    }      
                    else
                    {
                        
                        popupBarCodeViewer.Show(); 
                        GRID_ASSESITEMS.Refresh();
                    }
                    
                
            }" />
    </dx:ASPxCallback>
    <dx:ASPxPopupControl HeaderText="SEARCH RESULTS" Font-Names="NewsCycle" CssClass="popup-panel" ScrollBars="None" Width="1200px" Height="750px" AutoUpdatePosition="true" AllowResize="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ID="popupBarCodeViewer" ClientInstanceName="popupBarCodeViewer" runat="server" CloseAction="CloseButton" CloseOnEscape="true">
        <HeaderStyle CssClass="popup-header" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">

                <dx:ASPxGridView runat="server" ID="stud_grsearchresults" KeyFieldName="ICNO" Width="100%" DataSourceID="sql_studentdb_searchresults" ClientInstanceName="GRID_ASSESITEMS" AutoGenerateColumns="False">
                    <ClientSideEvents RowDblClick="function(s, e) { callbackstud.PerformCallback(); }" />
                    <Images>
                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                    </Images>
                    <EditFormLayoutProperties>
                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                    </EditFormLayoutProperties>
                    <SettingsLoadingPanel ImagePosition="Top" />
                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" AllowSelectByRowClick="true" />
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
                        <dx:GridViewDataTextColumn FieldName="LOCATION" Caption="LOCATION">
                            <EditFormSettings />
                            <PropertiesTextEdit>
                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                </ValidationSettings>
                            </PropertiesTextEdit>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="APPLIC_STATUS" Caption="STATUS">
                            <EditFormSettings />
                            <PropertiesTextEdit>
                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                </ValidationSettings>
                            </PropertiesTextEdit>
                        </dx:GridViewDataTextColumn>
                    </Columns>
                </dx:ASPxGridView>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <dx:ASPxPopupControl HeaderText="PRINT ORDER" Font-Names="NewsCycle" CssClass="popup-panel" ScrollBars="None" Width="1000px" Height="750px" AutoUpdatePosition="true" AllowResize="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ID="popupPrintOrder" ClientInstanceName="popupPrintOrder" runat="server" CloseAction="CloseButton" CloseOnEscape="true">
        <HeaderStyle CssClass="popup-header" />
    </dx:ASPxPopupControl>
    <dx:ASPxCallbackPanel runat="server" ID="stud_getdata" ClientInstanceName="stud_getdata" OnCallback="stud_getdata_Callback">
        <PanelCollection>
            <dx:PanelContent>


                <div id="cleartxt">
                    <dx:ASPxFormLayout ID="formassessitems" ClientInstanceName="formassessitems" Width="100%" Styles-LayoutItem-Caption-Font-Bold="true" runat="server">
                        <SettingsItemCaptions Location="Top" />
                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                        <Items>
                            <dx:LayoutGroup ColCount="4" Width="100%" Caption="STUDENT DESK" GroupBoxStyle-Caption-Font-Bold="true" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxDecoration="HeadingLine">
                                <GroupBoxStyle>
                                    <Caption Font-Bold="True" Font-Size="Large"></Caption>
                                </GroupBoxStyle>
                                <Items>
                                    <dx:LayoutItem Caption="">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxComboBox runat="server" ID="cmb_stud_database" Width="100%" NullText="DATABASE" ClientInstanceName="cmb_stud_database">
                                                    <Items>
                                                        <dx:ListEditItem Text="VIMS" Value="VIMS"></dx:ListEditItem>
                                                        <dx:ListEditItem Text="STUDENT" Value="STUDENT"></dx:ListEditItem>
                                                    </Items>
                                                </dx:ASPxComboBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxComboBox runat="server" ID="cmb_stud_searchby" Width="100%" NullText="SEARCH BY">
                                                    <Items>
                                                        <dx:ListEditItem Text="ICNO" Value="ICNO"></dx:ListEditItem>
                                                        <dx:ListEditItem Text="NAME" Value="NAME"></dx:ListEditItem>
                                                        <dx:ListEditItem Text="SCHOOL" Value="SCHOOL"></dx:ListEditItem>
                                                        <dx:ListEditItem Text="OR NUMBER" Value="ORNO"></dx:ListEditItem>
                                                    </Items>
                                                </dx:ASPxComboBox>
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
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxTextBox runat="server" ID="txt_searchNumber" ClientInstanceName="txt_searchNumber" NullText="IC Number / OR Number / Name / School" Width="100%"></dx:ASPxTextBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxDateEdit runat="server" ID="txt_searchDOB" NullText="Search with Date of Birth"></dx:ASPxDateEdit>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxComboBox runat="server" ID="cmb_searchCitz" Width="100%" NullText="Search with Citizenship" TextField="CTRY_CODE3" ValueField="CTRY_CODE3">
                                                    <Items>
                                                    </Items>
                                                </dx:ASPxComboBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxButton runat="server" ID="cmdSearch" ClientInstanceName="cmdSearch" Text="SEARCH" Width="100%" AutoPostBack="false">
                                                    <%--<ClientSideEvents Click=" function (s,e) { stud_getdata.PerformCallback();   alert(txt_searchNumber.GetText()); }" />--%>
                                                    <ClientSideEvents Click="function(s,e){ callbackser.PerformCallback();  }" />
                                                </dx:ASPxButton>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                </Items>
                            </dx:LayoutGroup>
                            <dx:LayoutGroup ColCount="2" Width="100%" Caption="" GroupBoxStyle-Caption-Font-Bold="true" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxDecoration="HeadingLine">
                                <GroupBoxStyle>
                                    <Caption Font-Bold="True" Font-Size="Large"></Caption>
                                </GroupBoxStyle>
                                <Items>
                                    <dx:LayoutItem Caption="">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxComboBox runat="server" ID="cmbSubports" Width="100%" NullText="LOCATION">
                                                    <Items>
                                                        <dx:ListEditItem Text="STUDENT VISA SECTION" Value="MAIN"></dx:ListEditItem>
                                                        <dx:ListEditItem Text="CEBU JMALL" Value="JMALL"></dx:ListEditItem>
                                                        <dx:ListEditItem Text="ANGELES" Value="ANGELES"></dx:ListEditItem>
                                                    </Items>
                                                </dx:ASPxComboBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxComboBox runat="server" ID="cmb_stud_applicationtype" Width="100%" NullText="APPLICATION TYPE" ClientInstanceName="cmb_stud_applicationtype1">
                                                    <Items>
                                                        <dx:ListEditItem Text="New Student" Value="N" Selected="true"></dx:ListEditItem>
                                                        <dx:ListEditItem Text="Extension" Value="E"></dx:ListEditItem>
                                                        <dx:ListEditItem Text="Conversion 9(A) to 9(F)" Value="C"></dx:ListEditItem>
                                                    </Items>
                                                    <ClientSideEvents SelectedIndexChanged="function(s, e)            {       stud_getdata.PerformCallback();                  }" />
                                                </dx:ASPxComboBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxButton runat="server" ID="cmdNew" ClientInstanceName="cmdNew" Text="NEW APPLICATION" Width="49%" AutoPostBack="false">
                                                    <ClientSideEvents Click="function(s,e){  ClearMe(); callbackRefresh.PerformCallback();  }" />
                                                </dx:ASPxButton>
                                                <dx:ASPxButton runat="server" ID="cmdPrint" ClientInstanceName="cmdPrint" Text="PRINT ORDER" Width="49%" AutoPostBack="false">
                                                    <ClientSideEvents Click="function(s,e){ popupPrintOrder1(popupPrintOrder);   }" />
                                                </dx:ASPxButton>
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
                    <dx:ASPxPageControl runat="server" Width="100%" TabPosition="Top">
                        <TabPages>

                            <dx:TabPage Text="APPLICATION INFORMATION">
                                <ContentCollection>
                                    <dx:ContentControl>
                                        <dx:ASPxFormLayout ID="frmstud_mainlayout" runat="server" ClientInstanceName="frmstud_mainlayout" Styles-LayoutItem-Caption-Font-Bold="true" BackColor="WhiteSmoke" Width="100%" DataSourceID="sql_stud_studentdb">
                                            <SettingsItemCaptions Location="Top" />
                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                                            <Items>
                                                <dx:LayoutGroup ColCount="4" Caption="PERSONAL INFORMATION" GroupBoxStyle-Caption-Font-Bold="true" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxDecoration="HeadingLine">
                                                    <GroupBoxStyle>
                                                        <Caption Font-Bold="True" Font-Size="Large"></Caption>
                                                    </GroupBoxStyle>
                                                    <Items>
                                                        <dx:LayoutItem FieldName="STUDENT_ID" Caption="STUDENT ID">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtstud_studentid" Width="100%" runat="server" Enabled="FALSE">
                                                                    </dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="ICNO" Caption="ICNO">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtstud_ICNO" ClientInstanceName="txtstud_ICNO1" Width="100%" runat="server" Text="1">
                                                                    </dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="SURNAME" Caption="SURNAME">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtsurname_stud" Width="100%" runat="server" ClientEnabled="true">
                                                                        <ValidationSettings Display="Dynamic" ValidationGroup="txtapplication" SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Right">
                                                                            <RequiredField IsRequired="true" ErrorText="" />
                                                                        </ValidationSettings>
                                                                    </dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="FIRSTNAME" Caption="FIRSTNAME">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtfirstname_stud" Width="100%" runat="server"></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>

                                                        <dx:LayoutItem FieldName="MIDDLENAME" Caption="MIDDLENAME">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtmiddlename_stud" Width="100%" runat="server"></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="BIRTHDATE" Caption="BIRTHDATE">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxDateEdit runat="server" ID="txtdob_stud" NullText="Date Issued"></dx:ASPxDateEdit>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="PASSPORT" Caption="PASSPORT">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtpassport_stud" Width="100%" runat="server"></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="SEX" Caption="GENDER">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxComboBox runat="server" ID="cmbGender" Width="100%" TextField="SEX" ValueField="SEX">
                                                                        <Items>
                                                                            <dx:ListEditItem Text="MALE" Value="M" Selected="true" />
                                                                            <dx:ListEditItem Text="FEMALE" Value="F" />
                                                                        </Items>
                                                                    </dx:ASPxComboBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="" Caption="NATIONALITY">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxComboBox runat="server" ID="txtCitz_stud" Width="100%" TextField="CTRY_CODE3" ValueField="CTRY_CODE3">
                                                                    </dx:ASPxComboBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                    </Items>
                                                </dx:LayoutGroup>
                                                <dx:LayoutGroup ColCount="4" Caption="ADDRESS" GroupBoxStyle-Caption-Font-Bold="true" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxDecoration="HeadingLine">
                                                    <GroupBoxStyle>
                                                        <Caption Font-Bold="True" Font-Size="Large"></Caption>
                                                    </GroupBoxStyle>
                                                    <Items>
                                                        <dx:LayoutItem FieldName="ADDRESS_STREET" Caption="STREET">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtstreet_stud" Width="100%" runat="server"></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="ADDRESS_BRGY" Caption="BARANGAY">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtbrgy_stud" Width="100%" runat="server"></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="ADDRESS_CITY" Caption="CITY">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtcity_stud" Width="100%" runat="server"></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="ADDRESS_PROV" Caption="PROVINCE">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtprov_stud" Width="100%" runat="server"></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="ZIPCODE" Caption="ZIP CODE">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtzipcode_stud" Width="100%" runat="server"></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                    </Items>
                                                </dx:LayoutGroup>
                                                <dx:LayoutGroup ColCount="4" Caption="VALIDITY" GroupBoxStyle-Caption-Font-Bold="true" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxDecoration="HeadingLine">
                                                    <GroupBoxStyle>
                                                        <Caption Font-Bold="True" Font-Size="Large"></Caption>
                                                    </GroupBoxStyle>
                                                    <Items>
                                                        <dx:LayoutItem FieldName="VALID_UNTIL" Caption="ARRIVAL">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxDateEdit runat="server" ID="txtarrival_stud"></dx:ASPxDateEdit>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="VALID_UNTIL" Caption="VALID UNTIL">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxDateEdit runat="server" ID="txtvaliduntil"></dx:ASPxDateEdit>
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
                                        <dx:ASPxButton runat="server" ID="cmd_submitapplication" AutoPostBack="false" Width="100%" Text="SAVE APPLICATION INFORMATION ">
                                            <ClientSideEvents Click=" function (s,e) { cmbsubmitapplication.PerformCallback(); }" />

                                        </dx:ASPxButton>
                                        <dx:ASPxCallback runat="server" ID="cmbsubmitapplication" ClientInstanceName="cmbsubmitapplication" OnCallback="cmbsubmitapplication_Callback">
                                            <ClientSideEvents EndCallback="function(s, e) {       stud_getdata.PerformCallback(); alert('Save Successful!'); }" />
                                        </dx:ASPxCallback>
                                    </dx:ContentControl>
                                </ContentCollection>
                            </dx:TabPage>

                            <dx:TabPage Text="SCHOOL INFORMATION">
                                <ContentCollection>
                                    <dx:ContentControl>
                                        <dx:ASPxFormLayout ID="frmlayout_schoolinfo" runat="server" Styles-LayoutItem-Caption-Font-Bold="true" BackColor="WhiteSmoke" Width="100%" DataSourceID="sql_stud_studentdb">
                                            <SettingsItemCaptions Location="Top" />
                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                                            <Items>
                                                <dx:LayoutGroup ColCount="4" Caption="SCHOOL" GroupBoxStyle-Caption-Font-Bold="true" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxDecoration="HeadingLine">
                                                    <GroupBoxStyle>
                                                        <Caption Font-Bold="True" Font-Size="Large"></Caption>
                                                    </GroupBoxStyle>
                                                    <Items>
                                                        <dx:LayoutItem FieldName="SCHOOL" Caption="SCHOOL">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">

                                                                    <dx:ASPxComboBox ID="txtschool_stud" runat="server" Width="100%" ClientInstanceName="txtschool_stud" ClientSideEvents-SelectedIndexChanged="function (s,e) { callbackSchoolInfo.PerformCallback(); }" TextField="SCHOOL_NAME" ValueField="SCHOOL_NAME" OnSelectedIndexChanged="txtschool_stud_SelectedIndexChanged">
                                                                        <%-- <ClientSideEvents SelectedIndexChanged="function (s,e) { callbackSchoolInfo.PerformCallback(); }" />--%>
                                                                    </dx:ASPxComboBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="SCHL_NO" Caption="SCHOOL NUMBER">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtschoolnumber_stud" Width="100%" runat="server"></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="SCHL_STREET" Caption="STREET">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtschoolstreet_stud" Width="100%" runat="server"></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="SCHL_BRGY" Caption="BARANGAY">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtschoolbrgy_stud" Width="100%" runat="server"></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="SCHL_CITY" Caption="CITY/MUNICIPALITY">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtschoolcity_stud" Width="100%" runat="server"></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>

                                                        <dx:LayoutItem FieldName="SCHL_PROV" Caption="PROVINCE">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtschoolprov_stud" Width="100%" runat="server"></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="SCHL_ZIP" Caption="ZIP CODE">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtschoolzip_stud" Width="100%" runat="server"></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="COURSE" Caption="COURSES OFFERED">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtschoolcourse_stud" Width="100%" runat="server"></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                    </Items>
                                                </dx:LayoutGroup>
                                                <dx:LayoutGroup ColCount="4" Caption="STATUS" GroupBoxStyle-Caption-Font-Bold="true" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxDecoration="HeadingLine">
                                                    <GroupBoxStyle>
                                                        <Caption Font-Bold="True" Font-Size="Large"></Caption>
                                                    </GroupBoxStyle>
                                                    <Items>
                                                        <dx:LayoutItem FieldName="FIRSTYEAR" Caption="FIRST YEAR">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtfirstyear_stud" Width="100%" runat="server" ></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="SECONDYEAR" Caption="SECOND YEAR">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtsecondyear_stud" Width="100%" runat="server"></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="THIRDYEAR" Caption="THIRD YEAR">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtthirdyear_stud" Width="100%" runat="server"></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="FOURTHYEAR" Caption="FOURTH YEAR">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtfourthyear_stud" Width="100%" runat="server"></dx:ASPxTextBox>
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
                                        <dx:ASPxButton runat="server" ID="cmd_submitschool" AutoPostBack="false" Width="100%" Text="SAVE SCHOOL INFORMATION ">
                                            <ClientSideEvents Click=" function (s,e) { callbackschool.PerformCallback(); alert('Save Successful!'); }" />
                                        </dx:ASPxButton>
                                        <dx:ASPxCallback runat="server" ID="callbackschool" ClientInstanceName="callbackschool" OnCallback="callbackschool_Callback"></dx:ASPxCallback>
                                    </dx:ContentControl>
                                </ContentCollection>
                            </dx:TabPage>
                            <dx:TabPage Text="PAYMENT DETAILS">
                                <ContentCollection>
                                    <dx:ContentControl>
                                        <dx:ASPxFormLayout ID="frmlayout_payment" runat="server" Styles-LayoutItem-Caption-Font-Bold="true" BackColor="WhiteSmoke" Width="100%" DataSourceID="sql_stud_studentdb">
                                            <SettingsItemCaptions Location="Top" />
                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                                            <Items>
                                                <dx:LayoutGroup ColCount="3" Caption="OR DETAILS" GroupBoxStyle-Caption-Font-Bold="true" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxDecoration="HeadingLine">
                                                    <GroupBoxStyle>
                                                        <Caption Font-Bold="True" Font-Size="Large"></Caption>
                                                    </GroupBoxStyle>
                                                    <Items>
                                                        <dx:LayoutItem FieldName="APPLIC_ID" Caption="APPLIC_ID">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtapplicid_stud" Width="100%" runat="server"></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>                                                      

                                                        <dx:LayoutItem FieldName="DATE_OR" Caption="OR DATE">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxDateEdit runat="server" ID="txtmordate_stud"></dx:ASPxDateEdit>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                    </Items>
                                                </dx:LayoutGroup>
                                                <dx:LayoutGroup ColCount="3" Caption="OR MISC" GroupBoxStyle-Caption-Font-Bold="true" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxDecoration="HeadingLine">
                                                    <GroupBoxStyle>
                                                        <Caption Font-Bold="True" Font-Size="Large"></Caption>
                                                    </GroupBoxStyle>
                                                    <Items>
                                                        <dx:LayoutItem FieldName="ORNO_REG" Caption="OR NUMBER">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtmorno_stud" Width="100%" runat="server"></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="" Caption="">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="" Caption="">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="EXTENSION_FEE" Caption="EXTENSION FEE">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtmoramt_stud" Width="100%" runat="server"></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="FILING_FEE" Caption="FILING FEE">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtmoramt_filingfee" Width="100%" runat="server"></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="CONVERSION_FEE" Caption="CONVERSION FEE">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtmoramt_conversionfee" Width="100%" runat="server"></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="IMPLEMENT_FEE" Caption="IMPLEMENT FEE">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtmoramt_implementfee" Width="100%" runat="server"></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="VISA_FEE" Caption="VISA FEE">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtmoramt_visafee" Width="100%" runat="server"></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="LRF_FEE" Caption="LRF FEE">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtmoramt_lrfee" Width="100%" runat="server"></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="FINES" Caption="FINES">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtfines_stud" Width="100%" runat="server"></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                    </Items>
                                                </dx:LayoutGroup>
                                                <dx:LayoutGroup ColCount="3" Caption="OR EXPRESS" GroupBoxStyle-Caption-Font-Bold="true" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxDecoration="HeadingLine">
                                                    <GroupBoxStyle>
                                                        <Caption Font-Bold="True" Font-Size="Large"></Caption>
                                                    </GroupBoxStyle>
                                                    <Items>
                                                        <dx:LayoutItem FieldName="ORNO_EXPRS" Caption="OR NUMBER">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txteorno_stud" Width="100%" runat="server"></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="EXPRESS_FEE" Caption="OR AMOUNT">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txteoramt_stud" Width="100%" runat="server"></dx:ASPxTextBox>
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
                                        <dx:ASPxButton runat="server" ID="cmd_submitpayment" AutoPostBack="false" Width="100%" Text="SAVE PAYMENT INFORMATION">
                                            <ClientSideEvents Click=" function (s,e) { callbackpayments.PerformCallback(); alert('Save Successful!'); }" />
                                        </dx:ASPxButton>
                                        <dx:ASPxCallback runat="server" ID="callbackpayments" ClientInstanceName="callbackpayments" OnCallback="callbackpayments_Callback"></dx:ASPxCallback>
                                    </dx:ContentControl>
                                </ContentCollection>
                            </dx:TabPage>
                            <dx:TabPage Text="APPLICATION STATUS">
                                <ContentCollection>
                                    <dx:ContentControl>
                                        <dx:ASPxFormLayout ID="ASPxFormLayout1" runat="server" Styles-LayoutItem-Caption-Font-Bold="true" BackColor="WhiteSmoke" Width="100%" DataSourceID="sql_stud_studentdb">
                                            <SettingsItemCaptions Location="Top" />
                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                                            <Items>
                                                <dx:LayoutGroup ColCount="1" Caption="" GroupBoxStyle-Caption-Font-Bold="true" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxDecoration="HeadingLine">
                                                    <GroupBoxStyle>
                                                        <Caption Font-Bold="True" Font-Size="Large"></Caption>
                                                    </GroupBoxStyle>
                                                    <Items>
                                                        <dx:LayoutItem FieldName="REMARKS" Caption="REMARKS">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxTextBox ID="txtRemarks" Width="100%" runat="server"></dx:ASPxTextBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                    </Items>
                                                </dx:LayoutGroup>
                                                <dx:LayoutGroup ColCount="1" Caption="" GroupBoxStyle-Caption-Font-Bold="true" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxDecoration="HeadingLine">
                                                    <GroupBoxStyle>
                                                        <Caption Font-Bold="True" Font-Size="Large"></Caption>
                                                    </GroupBoxStyle>
                                                    <Items>
                                                        <dx:LayoutItem FieldName="APPLIC_STATUS" Caption="STATUS">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxComboBox runat="server" ID="cmbStud_status" Width="100%">
                                                                        <Items>
                                                                            <dx:ListEditItem Text="APPROVED" Value="A" Selected="true"></dx:ListEditItem>
                                                                            <dx:ListEditItem Text="DISAPPROVED" Value="D"></dx:ListEditItem>
                                                                            <dx:ListEditItem Text="WARNING" Value="W"></dx:ListEditItem>
                                                                        </Items>
                                                                    </dx:ASPxComboBox>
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
                                        <dx:ASPxButton runat="server" ID="cmdSubmitStatus" AutoPostBack="false" Width="100%" Text="SAVE APPLICATION STATUS ">
                                            <ClientSideEvents Click=" function (s,e) { callbackApplicStatus.PerformCallback(); alert('Save Successful!'); }" />
                                        </dx:ASPxButton>
                                        <dx:ASPxCallback runat="server" ID="callbackApplicStatus" ClientInstanceName="callbackApplicStatus" OnCallback="callbackApplicStatus_Callback"></dx:ASPxCallback>
                                    </dx:ContentControl>
                                </ContentCollection>
                            </dx:TabPage>
                        </TabPages>
                    </dx:ASPxPageControl>
                </div>

            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>

    <asp:SqlDataSource runat="server" ID="sql_stud_studentdb" ConnectionString='<%$ ConnectionStrings:BI_Student %>' ProviderName='<%$ ConnectionStrings:BI_Student.ProviderName %>'>
        <%-- <SelectParameters>
            <asp:ControlParameter ControlID="txt_searchNumber" PropertyName="Text" Name="APPLICID" Type="String" />
             <asp:SessionParameter SessionField="APPLICID" Name="APPLICID" Type="String" />
        </SelectParameters>--%>
    </asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="sql_studentdb_searchresults" ConnectionString='<%$ ConnectionStrings:BI_Student %>' ProviderName='<%$ ConnectionStrings:BI_Student.ProviderName %>' SelectCommand=""></asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="sql_stud_citizenship" ConnectionString='<%$ ConnectionStrings:BI_Student %>' ProviderName='<%$ ConnectionStrings:BI_Student.ProviderName %>' SelectCommand="SELECT CTRY_CODE3 FROM CITIZENSHIP ORDER BY CTRY_CODE3"></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="sql_stud_school" ConnectionString='<%$ ConnectionStrings:BI_Student %>' ProviderName='<%$ ConnectionStrings:BI_Student.ProviderName %>' SelectCommand="SELECT SCHOOL_NAME FROM SCHOOL_INFO WHERE SCHOOL_NAME IS NOT NULL ORDER BY SCHOOL_NAME"></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="sql_stud_vaisormisc" ConnectionString='<%$ ConnectionStrings:BI_VAIS %>' ProviderName='<%$ ConnectionStrings:BI_VAIS.ProviderName %>'></asp:SqlDataSource>

    <script type="text/javascript">
        function CreateBarcodeOnPopUpContentUrl(popup) {
            var reportPath = 'student-searchresults.aspx';
            popup.Show();
            popup.SetContentUrl(reportPath);
            popup.SetHeaderText('SEARCH RESULTS');
        }
        function onPanelCallbackMessage(msg) {
            if (msg === undefined) {
            } else {
                if (msg != '' && msg != null) {
                    popupMsgBox.Show();
                    lblPopUpMsg.SetText(msg);
                }
            }
        }
        function ClearMe() {
            ASPxClientEdit.ClearEditorsInContainerById('cleartxt');
            GRID_ASSESITEMS.PerformCallback('clear');
            alert('hi');
        }
        function popupPrintOrder1(popup) {
            var icno = txtstud_ICNO1.GetText();

            //alert(icno);
            var reportPath = 'Student-Printorders.aspx?id=' + icno;
            popup.Show();
            popup.SetContentUrl(reportPath);
            popup.SetHeaderText('PRINT ORDER');
        }
    </script>

</asp:Content>
