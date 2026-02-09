<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="ocom-override.aspx.cs" Inherits="BIIS_PORTAL.old_vimsreport.ocom_override" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <br />
    <br />
    <br />
    <%--  --%>
    <%--  --%>
    <div class="row container">
        <div class="row ">
            <div class="col l3 m4 s6">
                <dx:ASPxTextBox runat="server" ID="applic_txt" AutoPostBack="false" ClientInstanceName="applic_txt" Font-Bold="true" NullText="APPLIC NO....." Font-Size="Large" NullTextStyle-Font-Italic="true" Width="100%">
                </dx:ASPxTextBox>
            </div>

            <div class="col l3 m4 s6">
                <dx:ASPxButton runat="server" ID="cmdSearch" ClientInstanceName="cmdSearch" Height="60px" Text="SEARCH" Width="30%" AutoPostBack="false">
                    <ClientSideEvents Click=" function (s,e) { cb_getapplic.PerformCallback();}" />
                </dx:ASPxButton>
            </div>
        </div>


        <dx:ASPxCallbackPanel runat="server" ID="cb_getapplic" ClientInstanceName="cb_getapplic" OnCallback="cb_getapplic_Callback">
            <PanelCollection>
                <dx:PanelContent>


                    <dx:ASPxFormLayout ColCount="1" ID="form_profile" ClientInstanceName="form_profile" Width="100%" runat="server" DataSourceID="SQL_getapplic_id">
                        <SettingsItemCaptions Location="Left" />
                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />

                        <Items>
                            <dx:LayoutGroup Caption="PASSPORT IMAGE" GroupBoxDecoration="HeadingLine" Width="50%">
                                <Items>
                                    <dx:LayoutItem Caption=""></dx:LayoutItem>

                                    <dx:LayoutItem FieldName="" Caption="">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxBinaryImage ID="PASSPORT_IMAGE" Width="100%" EmptyImage-Url="../assets/images/Globe_01-01.png" runat="server"></dx:ASPxBinaryImage>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>

                                </Items>
                            </dx:LayoutGroup>
                            <dx:LayoutGroup ColCount="1" Caption="PROFILE DETAILS" GroupBoxDecoration="HeadingLine" Width="50%">

                                <Items>

                                    <dx:LayoutItem Caption=""></dx:LayoutItem>
                                    <dx:LayoutItem FieldName="APPLIC_ID" CaptionStyle-Font-Bold="true" Caption="APPLIC NO." CaptionStyle-Font-Size="17px" CaptionStyle-ForeColor="Black">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Font-Bold="true" Font-Size="17px" CaptionStyle-Font-Bold="true" Width="100%" ID="txt_applic_no" Text="------------------------"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>

                                    <dx:LayoutItem FieldName="LASTNAME" CaptionStyle-Font-Bold="true" Caption="LASTNAME" CaptionStyle-Font-Size="17px" CaptionStyle-ForeColor="Black">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" Font-Size="17px" Width="100%" ID="LASTNAME" Text="------------------------"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>

                                    <dx:LayoutItem FieldName="FIRSTNAME" CaptionStyle-Font-Bold="true" Caption="FIRSTNAME" CaptionStyle-Font-Size="17px" CaptionStyle-ForeColor="Black">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" Font-Size="17px" Width="100%" ID="FIRSTNAME" Text="------------------------"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>

                                    <dx:LayoutItem FieldName="MIDDLENAME" CaptionStyle-Font-Bold="true" Caption="MIDDLENAME" CaptionStyle-Font-Size="17px" CaptionStyle-ForeColor="Black">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" Font-Size="17px" Width="100%" ID="MIDDLENAME" Text="------------------------"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>

                                    <dx:LayoutItem FieldName="BDATE" Caption="DATE OF BIRTH" CaptionStyle-Font-Size="17px" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="Black">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="100%" ID="txt_date_of_birth" Font-Size="17px" Text="------------------------"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>

                                    <dx:LayoutItem FieldName="GENDER" Caption="GENDER" CaptionStyle-Font-Bold="true" CaptionStyle-Font-Size="17px" CaptionStyle-ForeColor="Black">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="100%" ID="txt_gender" Font-Size="17px" Text="------------------------"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>

                                    <dx:LayoutItem FieldName="CTRY_CITZ" Caption="CITY OF CITZ" CaptionStyle-Font-Bold="true" CaptionStyle-Font-Size="17px" CaptionStyle-ForeColor="Black">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="100%" ID="txt_city_of_citz" Font-Size="17px" Text="------------------------"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>

                                    <dx:LayoutItem FieldName="ORNO" Caption="OR NO" CaptionStyle-Font-Bold="true" CaptionStyle-Font-Size="17px" CaptionStyle-ForeColor="Black">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="100%" ID="txt_orno" Font-Size="17px" Text="------------------------"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>


                                    <dx:LayoutItem FieldName="ORDATE" Caption="OR DATE" CaptionStyle-Font-Bold="true" CaptionStyle-Font-Size="17px" CaptionStyle-ForeColor="Black">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="100%" ID="txt_ordate" Font-Size="17px" Text="------------------------"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>

                                    <dx:LayoutItem FieldName="LOCATION_NAME" Caption="OFFICE LOCATION" CaptionStyle-Font-Bold="true" CaptionStyle-Font-Size="17px" CaptionStyle-ForeColor="Black">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel runat="server" Width="100%" ID="txt_recieved_by" Font-Size="17px" Text="------------------------"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                </Items>
                            </dx:LayoutGroup>

                        </Items>
                    </dx:ASPxFormLayout>


                    <dx:ASPxGridView runat="server" ID="grin_transaction" Width="100%" DataSourceID="sql_agendalist_approoval_data" OnRowInserting="grin_transaction_RowInserting" KeyFieldName="APPLIC_ID" ClientInstanceName="grin_transaction">
                      <ClientSideEvents CustomButtonClick="function(s, e) { cb_updateStatus.PerformCallback(); }" />
                            <%-- <ClientSideEvents EndCallback="function(s, e) { grid_print.Refresh(); }" />--%>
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
                            <LoadingPanel BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanel>
                        </Styles>
                        <Toolbars>
                            <dx:GridViewToolbar Visible="true">
                                <Items>
                                    <dx:GridViewToolbarItem>
                                        <Template>
                                            <dx:ASPxButtonEdit ID="txtSearch" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                        </Template>
                                    </dx:GridViewToolbarItem>
                                    <dx:GridViewToolbarItem Command="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                    <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                    <dx:GridViewToolbarItem Command="Delete" Text="Delete" BeginGroup="true" DisplayMode="ImageWithText" />
                                </Items>
                            </dx:GridViewToolbar>
                        </Toolbars>
                        <Columns>
                            <dx:GridViewDataTextColumn FieldName="FOLDER_NO" Caption="FOLDER_NO" VisibleIndex="1" ></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="PETITIONER" Caption="PETITIONER" VisibleIndex="2" ></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="VISA_TYPE" Caption="VISA_TYPE" VisibleIndex="3">
                                 <EditFormSettings  Visible="False"/>
                            </dx:GridViewDataTextColumn>
                           
                            <dx:GridViewDataDateColumn FieldName="VALIDITY" Caption="VALIDITY">
                                                    <EditFormSettings VisibleIndex="4"/>
                                                    <PropertiesDateEdit AllowMouseWheel="false" NullText="MM/DD/YYYY">
                                                    </PropertiesDateEdit>
                                                </dx:GridViewDataDateColumn>
                           
                            <dx:GridViewDataComboBoxColumn FieldName="HEARING_OFFICER" Caption="HEARING_OFFICER" VisibleIndex="5">
                        <EditFormSettings />
                        <PropertiesComboBox DataSourceID="sql_hearingofficer" ValueField="OFFICER_NAME" TextField="OFFICER_NAME">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesComboBox>
                    </dx:GridViewDataComboBoxColumn>


                            <dx:GridViewDataDateColumn FieldName="AGENDA_DATE" Caption="AGENDA_DATE">
                                                    <EditFormSettings VisibleIndex="6" />
                                                    <PropertiesDateEdit AllowMouseWheel="false" NullText="MM/DD/YYYY">
                                                    </PropertiesDateEdit>
                                                </dx:GridViewDataDateColumn>
                        </Columns>
                    </dx:ASPxGridView>
                </dx:PanelContent>
            </PanelCollection>
        </dx:ASPxCallbackPanel>
    </div>

    <asp:SqlDataSource ID="SQL_getapplic_id" runat="server" ConnectionString='<%$ ConnectionStrings:BIVAIS_CONSO_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_CONSO_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT DISTINCT * FROM OR_MSTR WHERE APPLIC_ID = :APPLIC_ID AND OR_TYPE = 'M'">
        <SelectParameters>
            <asp:ControlParameter ControlID="applic_txt" PropertyName="Value" Name="APPLIC_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="sql_agendalist_approoval_data" runat="server" ConnectionString='<%$ ConnectionStrings:BIVAIS_DBA_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_DBA_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT DISTINCT * FROM AGENDA_LIST WHERE APPLIC_ID = :APPLIC_ID" InsertCommand="INSERT INTO AGENDA_LIST (APPLIC_ID, APPLICANT_NAME, NATIONALITY, PETITIONER, VISA_TYPE, VALIDITY, HEARING_OFFICER, AGENDA_DATE, AGENDA_ID, LOCATION_ID, PREPARED_BY, ORDATE, BDATE) VALUES (:APPLIC_ID, :APPLICANT_NAME, :NATIONALITY, :PETITIONER, :VISA_TYPE, :VALIDITY, :HEARING_OFFICER, :AGENDA_DATE, :AGENDA_ID, :LOCATION_ID, :PREPARED_BY, :ORDATE, :BDATE)">
        <InsertParameters>
             <asp:Parameter Name="APPLIC_ID" Type="String"></asp:Parameter>
             <asp:Parameter Name="APPLICANT_NAME" Type="String"></asp:Parameter>
             <asp:Parameter Name="NATIONALITY" Type="String"></asp:Parameter>
             <asp:Parameter Name="PETITIONER" Type="String"></asp:Parameter>
             <asp:Parameter Name="VISA_TYPE" Type="String"></asp:Parameter> 
             <asp:Parameter Name="VALIDITY" Type="DateTime"></asp:Parameter>
             <asp:Parameter Name="HEARING_OFFICER" Type="String"></asp:Parameter>
             <asp:Parameter Name="AGENDA_DATE" Type="DateTime"></asp:Parameter>
             <asp:Parameter Name="AGENDA_ID" Type="String"></asp:Parameter>
             <asp:Parameter Name="LOCATION_ID" Type="String"></asp:Parameter>
             <asp:Parameter Name="PREPARED_BY" Type="String"></asp:Parameter>
             <asp:Parameter Name="ORDATE" Type="DateTime"></asp:Parameter>
             <asp:Parameter Name="BDATE" Type="DateTime"></asp:Parameter>
        </InsertParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="applic_txt" PropertyName="Value" Name="APPLIC_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
    </asp:SqlDataSource>
     <asp:SqlDataSource ID="sql_hearingofficer" runat="server" ConnectionString='<%$ ConnectionStrings:BIVAIS_DBA_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_DBA_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT DISTINCT * FROM HEARING_OFFICER WHERE STATUS = '1'">
    </asp:SqlDataSource>

</asp:Content>
