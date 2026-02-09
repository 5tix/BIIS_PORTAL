<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="Travel_Verification.aspx.cs" Inherits="BIIS_PORTAL.ccis.ccis_Certification.Travel_Verification" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <div class="row">
        <div class="col s12">
            <div class="col l7 m4 s12">
                <dx:ASPxFormLayout ID="formpassportdetails" Width="100%" Styles-LayoutItem-Caption-Font-Bold="true" runat="server">
                    <SettingsItemCaptions Location="Top" />
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                    <Items>
                        <dx:LayoutGroup ColCount="3" Caption=" " GroupBoxStyle-Caption-Font-Bold="true" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxStyle-Caption-BackColor="Transparent" GroupBoxDecoration="HeadingLine">
                            <Items>
                                <dx:LayoutItem FieldName="" Caption="LASTNAME">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">

                                            <dx:ASPxTextBox ID="txt_lastname" AutoPostBack="false" Width="100%" runat="server">
                                            </dx:ASPxTextBox>

                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="FIRSTNAME">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                            <dx:ASPxTextBox ID="txt_firstname" AutoPostBack="false" Width="100%" runat="server"></dx:ASPxTextBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="MIDDLENAME">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                            <dx:ASPxTextBox ID="txt_middlename" AutoPostBack="false" Width="100%" runat="server"></dx:ASPxTextBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem FieldName="" Caption="DATE OF BIRTH">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                            
                                           
                                              <dx:ASPxDateEdit runat="server" ID="txt_bdate" NullText="DD/MM/YYYY" DisplayFormatString="dd MMM yyyy" NullTextDisplayMode="UnfocusedAndFocused"></dx:ASPxDateEdit>
                                           

                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem FieldName="" Caption="PASSPORT NO.">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                           
                                               <dx:ASPxTextBox ID="txt_passport_no" AutoPostBack="false" Width="100%" runat="server"></dx:ASPxTextBox>

                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem FieldName="" Caption=" " Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server" Width="100%">
                                            <dx:ASPxButton runat="server" Text=" SEARCH" Width="100%" AutoPostBack="false">
                                                <ClientSideEvents Click="function (s, e) { cb_travel_searc.PerformCallback(); }" />
                                            </dx:ASPxButton>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>
            </div>

            <div class="col l5 m4 s12">
                <dx:ASPxFormLayout ID="ASPxFormLayout1" Width="100%" Styles-LayoutItem-Caption-Font-Bold="true" runat="server">
                    <SettingsItemCaptions Location="Top" />
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                    <Items>
                        <dx:LayoutGroup ColCount="2" Caption=" " GroupBoxStyle-Caption-Font-Bold="true" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxStyle-Caption-BackColor="Transparent" GroupBoxDecoration="HeadingLine">
                            <Items>
                                <dx:LayoutItem FieldName="" Caption=" ">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">

                                            <dx:ASPxButton runat="server" Text="&#xf02f; NO TRAVEL CERT" Width="100%" AutoPostBack="false">
                                            </dx:ASPxButton>

                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>

                                <dx:LayoutItem Caption=" ">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">

                                            <dx:ASPxButton runat="server" Text="&#xf02f; ARRIVAL OR DEPARTURE" Width="100%" AutoPostBack="false">
                                            </dx:ASPxButton>

                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption=" ">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">

                                            <dx:ASPxButton runat="server" Text="&#xf02f; ARRIVAL & DEPARTURE" Width="100%" AutoPostBack="false">
                                            </dx:ASPxButton>

                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem FieldName="" Caption=" ">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">

                                            <dx:ASPxButton runat="server" Text="&#xf02f; TRAVEL CERTIFICATE" Width="100%" AutoPostBack="false">
                                            </dx:ASPxButton>

                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem FieldName="" Caption=" ">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">

                                            <dx:ASPxButton runat="server" Text="&#xf02f; FIRE INCIDENT" Width="100%" AutoPostBack="false">
                                            </dx:ASPxButton>

                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem FieldName="" Caption=" ">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">

                                            <dx:ASPxButton runat="server" Text="&#xf02f; TRAVEL LIST" Width="100%" AutoPostBack="false">
                                            </dx:ASPxButton>

                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>
            </div>

            <dx:ASPxCallbackPanel runat="server" ID="cb_travel_searc" ClientInstanceName="cb_travel_searc" OnCallback="cb_travel_searc_Callback">

                <PanelCollection>
                    <dx:PanelContent>

                        <dx:ASPxGridView EnableRowsCache="true" runat="server" ID="grid_travel_result" DataSourceID="Sql_travel_verification" Width="100%" ClientInstanceName="grid_travel_result" KeyFieldName="TRAVEL_ID">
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
                            <Styles>
                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                            </Styles>

                            <Columns>
                                <dx:GridViewCommandColumn ShowClearFilterButton="true" ShowSelectCheckbox="true" SelectAllCheckboxMode="Page"  VisibleIndex="0"></dx:GridViewCommandColumn>
                                <dx:GridViewDataTextColumn Visible="FALSE" FieldName="TRAVEL_ID" ReadOnly="True" VisibleIndex="2" ></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn Caption="TRAVEL TYPE" FieldName="TRAVEL_TYPE" VisibleIndex="2" ></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="LASTNAME" VisibleIndex="2" ReadOnly="True" ></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="GIVENNAME" VisibleIndex="3" ></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="MIDDLENAME" VisibleIndex="4" ></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn Caption="BIRTHDATE" FieldName="BDATE" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn Caption="CITZ" FieldName="CTRY_CITZ" VisibleIndex="6" ></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn Caption="GENDER" FieldName="GENDER" VisibleIndex="7" ></dx:GridViewDataTextColumn>
                                <dx:GridViewDataDateColumn PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" Caption="TRAVEL DATE" FieldName="TRAVEL_DATE" SortOrder="Descending" VisibleIndex="8" >
                                </dx:GridViewDataDateColumn>
                                <dx:GridViewDataTextColumn Caption="FLIGHT NO" FieldName="FLIGHT_NO" VisibleIndex="9"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn  Caption="ACTION" FieldName="PRIMARY_ACTION_TYPE" VisibleIndex="11"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn Caption="OFFICER" FieldName="PRIMARY_OFFICER" VisibleIndex="12" ></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn Caption="PORT" FieldName="TRAVEL_PORT" VisibleIndex="13" ></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn Caption="PASSPORT" FieldName="TRAVEL_DOC_NUM" ></dx:GridViewDataTextColumn>
                            </Columns>

                        </dx:ASPxGridView>


                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxCallbackPanel>

        </div>
    </div>

    <asp:SqlDataSource ID="Sql_travel_verification" runat="server" ConnectionString='<%$ ConnectionStrings:CCS_TRAVEL_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:CCS_TRAVEL_OracleDataAccessClient.ProviderName %>' SelectCommand=""></asp:SqlDataSource>

</asp:Content>
