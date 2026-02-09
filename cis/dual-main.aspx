<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="dual-main.aspx.cs" Inherits="BIIS_PORTAL.cis.dual_main" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script>
        function get_value_cert(s, e) {
            var i = e.visibleIndex;
            var btnId2 = e.buttonID;
            grid_petition.GetRowValues(i, 'APPLIC_ID;APPLIC_CODE', OnGetRowValues);
            //CB_GRID_STATUS.PerformCallback();
        }
         function OnGetRowValue(values) {
           

        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div id="clear" class="col l6 m4 s12">
            <dx:ASPxCallbackPanel runat="server" ID="cb_getinfo_fromgrid" ClientInstanceName="cb_getinfo_fromgrid" OnCallback="cb_getinfo_fromgrid_Callback">
                <PanelCollection>
                    <dx:PanelContent>
                        <dx:ASPxFormLayout ID="formpassportdetails" ClientInstanceName="formpassportdetails" Width="100%" DataSourceID="SQL_PROFILEGET" Styles-LayoutItem-Caption-Font-Bold="true" runat="server">
                            <SettingsItemCaptions Location="Top" />
                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                            <Items>
                                <dx:LayoutGroup ColCount="2" Caption="PROFILE ENCODING" GroupBoxStyle-Caption-Font-Bold="true" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxStyle-Caption-BackColor="Transparent" GroupBoxDecoration="HeadingLine">
                                    <Items>
                                        <dx:LayoutItem FieldName="" Caption="" Width="100%">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server" Width="100%">
                                                    <dx:ASPxCallbackPanel runat="server" ID="cb_generateid" ClientInstanceName="cb_generateid" OnCallback="cb_generateid_Callback">
                                                        <PanelCollection>
                                                            <dx:PanelContent>
                                                                <dx:ASPxTextBox ID="group_id" Font-Bold="true" Font-Size="Large" Enabled="false" NullTextStyle-Font-Italic="true" NullText="PRINCIPAL ID!!" AutoPostBack="false" Width="100%" runat="server">
                                                                </dx:ASPxTextBox>
                                                                <div class="pull-right" style="margin-top: -45px;">
                                                                </div>
                                                            </dx:PanelContent>
                                                        </PanelCollection>
                                                    </dx:ASPxCallbackPanel>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem FieldName="LASTNAME" Caption="LASTNAME">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox ID="txt_lastname" ForeColor="#000000" Enabled="false" Font-Bold="true" AutoPostBack="false" Width="100%" runat="server"></dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem FieldName="FIRSTNAME" Caption="FIRSTNAME">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox ID="txt_firstname" Enabled="false" ForeColor="#000000" Font-Bold="true" AutoPostBack="false" Width="100%" runat="server"></dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem FieldName="MIDDLENAME" Caption="MIDDLENAME">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox ID="txt_middlename" Font-Bold="true" AutoPostBack="false" Width="100%" runat="server"></dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="ALIAS 1/2/3">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox ID="txt_aka" Font-Bold="true" AutoPostBack="false" Width="100%" runat="server"></dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="PASSPORT NO">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox ID="txt_passportNo" Font-Bold="true" AutoPostBack="false" Width="100%" runat="server"></dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem FieldName="BDATE" Caption="DATE OF BIRTH">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxDateEdit ID="txt_bdate" Enabled="false" ForeColor="#000000" Font-Bold="true" NullText="MM/DD/YYYY" DisplayFormatString="dd MMM yyyy" NullTextDisplayMode="UnfocusedAndFocused" AutoPostBack="false" runat="server" Width="100%">
                                                    </dx:ASPxDateEdit>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem FieldName="GENDER" Caption="GENDER">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxComboBox ID="txt_gender" ForeColor="#000000" Enabled="false" Font-Bold="true" Width="100%" AutoPostBack="false" runat="server">
                                                        <Items>
                                                            <dx:ListEditItem Text="MALE" Value="MALE" />
                                                            <dx:ListEditItem Text="FEMALE" Value="FEMALE" />
                                                        </Items>
                                                    </dx:ASPxComboBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="Place of Birth">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox ID="txt_placebirth" Font-Bold="true" AutoPostBack="false" Width="100%" runat="server"></dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem FieldName="CTRY_CITZ" Caption="Country Code">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox ID="txt_countrycodde" ForeColor="#000000" Enabled="false" Font-Bold="true" AutoPostBack="false" Width="100%" runat="server"></dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="Date of Oath">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxDateEdit ID="txt_dateoath" Font-Bold="true" NullText="MM/DD/YYYY" DisplayFormatString="dd MMM yyyy" NullTextDisplayMode="UnfocusedAndFocused" AutoPostBack="false" runat="server" Width="100%">
                                                    </dx:ASPxDateEdit>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="Place of Receipt">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox ID="txt_officeplace" Font-Bold="true" AutoPostBack="false" Width="100%" runat="server"></dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="APPLICATION TYPE">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxComboBox ID="txt_application" Font-Bold="true" Width="100%" AutoPostBack="false" runat="server">
                                                        <Items>
                                                            <dx:ListEditItem Text="DEPENDENT" Value="DEPENDENT" />
                                                            <dx:ListEditItem Text="PRINCIPAL" Value="PRINCIPAL" />
                                                        </Items>
                                                    </dx:ASPxComboBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem FieldName="" Caption="" Width="100%">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxButton runat="server" Text="SAVE PROFILE - *update status for approval*" Width="100%" AutoPostBack="false">
                                                        <ClientSideEvents Click="function(s, e) { insert_profile.PerformCallback(); }" />
                                                    </dx:ASPxButton>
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
        </div>
        <div class="col l6 m4 s12">
            <div style="margin-bottom: 5px;">
                <dx:ASPxFormLayout ID="ASPxFormLayout1" Width="100%" Styles-LayoutItem-Caption-Font-Bold="true" runat="server">
                    <SettingsItemCaptions Location="Top" />
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                    <Items>
                        <dx:LayoutGroup ColCount="2" Caption="INBOX OR" GroupBoxStyle-Caption-Font-Bold="true" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxStyle-Caption-BackColor="Transparent" GroupBoxDecoration="HeadingLine">
                            <Items>
                                <dx:LayoutItem FieldName="" Caption="" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                            <dx:ASPxGridView EnableRowsCache="true" runat="server" ID="application_inbox" Width="100%" DataSourceID="SQL_inbox" ClientInstanceName="application_inbox" KeyFieldName="APPLIC_ID">
                                                <ClientSideEvents RowDblClick=" function(s, e) { cb_getinfo_fromgrid.PerformCallback();} " />
                                                <Images>
                                                    <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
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
                                                <SettingsEditing EditFormColumnCount="4"></SettingsEditing>
                                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager">
                                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                </SettingsPager>
                                                <Styles>
                                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                </Styles>
                                                <SettingsSearchPanel CustomEditorID="inbox_search" />
                                                <Toolbars>
                                                    <dx:GridViewToolbar   Visible="true">
                                                        <Items>
                                                            <dx:GridViewToolbarItem>
                                                                <Template>
                                                                    <dx:ASPxButtonEdit ID="inbox_search" runat="server" AutoPostBack="false" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                                </Template>
                                                            </dx:GridViewToolbarItem>
                                                        </Items>
                                                    </dx:GridViewToolbar>
                                                </Toolbars>
                                                <Columns>
                                                    <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC ID" VisibleIndex="1" ReadOnly="True"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="PROFILE_ID" Caption="PROFILE ID" Visible="false" VisibleIndex="2" ReadOnly="True"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME" VisibleIndex="2" ReadOnly="True"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="MORNO" Caption="MORNO" SortOrder="Descending" VisibleIndex="3" ReadOnly="True"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="EORNO" Caption="EORNO" SortOrder="Descending" VisibleIndex="3" ReadOnly="True"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="OR_DATE" Caption="OR DATE" VisibleIndex="4" ReadOnly="True"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="APPLIC_CODE" Caption="APPLICATION CODE" Visible="false" VisibleIndex="5" ReadOnly="True" Width="10%"></dx:GridViewDataTextColumn>
                                                </Columns>
                                            </dx:ASPxGridView>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>
            </div>
        </div>
        <dx:ASPxCallback runat="server" ID="insert_profile" ClientInstanceName="insert_profile" OnCallback="insert_profile_Callback">
            <ClientSideEvents CallbackComplete="function (s, e) { grid_petition.Refresh(); ASPxClientEdit.ClearEditorsInContainerById('clear');  } " />
        </dx:ASPxCallback>
        <dx:ASPxFormLayout ID="ASPxFormLayout2" Width="100%" Styles-LayoutItem-Caption-Font-Bold="true" runat="server">
            <SettingsItemCaptions Location="Top" />
            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
            <Items>
                <dx:LayoutItem FieldName="" Caption="" Width="100%">
                    <LayoutItemNestedControlCollection>
                        <dx:LayoutItemNestedControlContainer runat="server">

                            <dx:ASPxCallback runat="server" ID="cbsample" ClientInstanceName="cbsample" OnCallback="cbsample_Callback"></dx:ASPxCallback>
                            <dx:ASPxGridView runat="server" Settings-GridLines="Horizontal" KeyFieldName="PRINCIPAL_ID" Caption="PETITION GRID" ID="grid_petition" Width="100%" DataSourceID="SQL_PROFILE_DUAL" ClientInstanceName="grid_petition" AutoGenerateColumns="false">
                                 <ClientSideEvents CustomButtonClick="get_value_cert" />
                                <ClientSideEvents RowDblClick=" function(s, e) { cb_generateid.PerformCallback();} " />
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
                                <SettingsDetail ShowDetailRow="true" ShowDetailButtons="true" AllowOnlyOneMasterRowExpanded="true" />
                                <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                <SettingsEditing EditFormColumnCount="4"></SettingsEditing>
                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager">
                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                </SettingsPager>
                                <SettingsSearchPanel CustomEditorID="expr_search" />
                                <Columns>
                                    <dx:GridViewDataTextColumn FieldName="PETITIONER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="PRINCIPAL_ID" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="DEPENDENT_ID" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="DOCKET_NO" Caption="DOCKET NO" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataDateColumn FieldName="APPLIC_ID" Visible="false"></dx:GridViewDataDateColumn>
                                    <dx:GridViewDataTextColumn FieldName="PROFILE_ID" Visible="false" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="LASTNAME" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataDateColumn FieldName="FIRSTNAME" Visible="false"></dx:GridViewDataDateColumn>
                                    <dx:GridViewDataTextColumn FieldName="MIDDLENAME" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="GENDER" Caption="GENDER" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataDateColumn FieldName="BDATE" Caption="BDATE" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" VisibleIndex="5"></dx:GridViewDataDateColumn>
                                    <dx:GridViewDataTextColumn FieldName="PLACE_OF_BIRTH" Caption="PLACE OF BIRTH" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="PASSPORT_NO" Caption="PASSPORT NO" VisibleIndex="7"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="COUNTRY_CODE" Caption="COUNTRY" VisibleIndex="8"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataDateColumn FieldName="DATE_OATH" Caption="DATE OATH" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" VisibleIndex="9"></dx:GridViewDataDateColumn>
                                    <dx:GridViewDataTextColumn FieldName="MORNO" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="EORNO" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="OFFICE_RECEIPT" Caption="OFFICE" VisibleIndex="10"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="APPLICATION_TYPE" Caption="APPLICATION" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="UP_BY_USERID" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="UP_USER_DATE" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewCommandColumn Caption="&#xf085;">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <CustomButtons>
                                            <dx:GridViewCommandColumnCustomButton ID="btnprincipal" Text="&#xf02f;">
                                                <Styles>
                                                    <Style Font-Size="20px" ForeColor="ActiveCaptionText"></Style>
                                                </Styles>
                                            </dx:GridViewCommandColumnCustomButton>
                                        </CustomButtons>
                                    </dx:GridViewCommandColumn>
                                </Columns>


                                <Templates>
                                    <DetailRow>
                                        <%-- detailrow --%>
                                        <dx:ASPxGridView runat="server" ID="grid_dependent" Width="100%" KeyFieldName="DEPENDENT_ID" DataSourceID="sql_dependent_details" ClientInstanceName="grid_dependent" AutoGenerateColumns="false" OnBeforePerformDataSelect="grid_dependent_BeforePerformDataSelect">

                                            <Images>
                                                <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                            </Images>
                                            <EditFormLayoutProperties>
                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                            </EditFormLayoutProperties>
                                            <SettingsLoadingPanel ImagePosition="Top" />
                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowSelectByRowClick="true" AllowFocusedRow="true" />
                                            <Settings ColumnMinWidth="90" />
                                            <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                            <SettingsEditing EditFormColumnCount="4"></SettingsEditing>
                                            <SettingsPager Position="Bottom" AlwaysShowPager="false" Mode="ShowPager">
                                                <PageSizeItemSettings Position="Right" Visible="false" ShowAllItem="true"></PageSizeItemSettings>
                                            </SettingsPager>
                                            <SettingsSearchPanel CustomEditorID="txtSearch" />
                                            <Styles>
                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            </Styles>

                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="PETITIONER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="PRINCIPAL_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="DEPENDENT_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="DOCKET_NO" Caption="DOCKET NO" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataDateColumn FieldName="APPLIC_ID" Visible="false"></dx:GridViewDataDateColumn>
                                                <dx:GridViewDataTextColumn FieldName="PROFILE_ID" Visible="false" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="LASTNAME" Visible="false"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataDateColumn FieldName="FIRSTNAME" Visible="false"></dx:GridViewDataDateColumn>
                                                <dx:GridViewDataTextColumn FieldName="MIDDLENAME" Visible="false"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="GENDER" Caption="GENDER" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataDateColumn FieldName="BDATE" Caption="BDATE" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" VisibleIndex="5"></dx:GridViewDataDateColumn>
                                                <dx:GridViewDataTextColumn FieldName="PLACE_OF_BIRTH" Caption="PLACE OF BIRTH" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="PASSPORT_NO" Caption="PASSPORT NO" VisibleIndex="7"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COUNTRY_CODE" Caption="COUNTRY" VisibleIndex="8"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataDateColumn FieldName="DATE_OATH" Caption="DATE OATH" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" VisibleIndex="9"></dx:GridViewDataDateColumn>
                                                <dx:GridViewDataTextColumn FieldName="MORNO" Visible="false"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="EORNO" Visible="false"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OFFICE_RECEIPT" Caption="OFFICE" VisibleIndex="10"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="APPLICATION_TYPE" Caption="APPLICATION" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="UP_BY_USERID" Visible="false"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="UP_USER_DATE" Visible="false"></dx:GridViewDataTextColumn>
                                                <dx:GridViewCommandColumn Caption="&#xf085;">
                                                    <HeaderStyle HorizontalAlign="Center" />
                                                    <CustomButtons>
                                                        <dx:GridViewCommandColumnCustomButton ID="btndependent" Text="&#xf02f;">
                                                            <Styles>
                                                                <Style Font-Size="20px" ForeColor="ActiveCaptionText"></Style>
                                                            </Styles>
                                                        </dx:GridViewCommandColumnCustomButton>
                                                    </CustomButtons>
                                                </dx:GridViewCommandColumn>
                                            </Columns>
                                        </dx:ASPxGridView>
                                        <%-- detailrow --%>
                                    </DetailRow>
                                </Templates>

                                <Styles>
                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                    <Footer Font-Bold="true" Font-Names="Tahoma" Font-Size="Large"></Footer>
                                </Styles>
                                <Toolbars>
                                    <dx:GridViewToolbar   Visible="true">
                                        <Items>
                                            <dx:GridViewToolbarItem>
                                                <Template>
                                                    <dx:ASPxButtonEdit ID="expr_search" runat="server" AutoPostBack="false" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                </Template>
                                            </dx:GridViewToolbarItem>
                                            <dx:GridViewToolbarItem Text="&#xf0c7;" BeginGroup="true">
                                                <Items>
                                                    <dx:GridViewToolbarItem Name="ExportToPDF" Text="&#xf1c1; PDF" DisplayMode="Text" />
                                                    <dx:GridViewToolbarItem Name="ExportToXLSX" Text="&#xf1c3; XLSX" />
                                                    <dx:GridViewToolbarItem Name="ExportToXLS" Text="&#xf1c3; XLS" />
                                                </Items>
                                            </dx:GridViewToolbarItem>
                                        </Items>
                                    </dx:GridViewToolbar>
                                </Toolbars>
                            </dx:ASPxGridView>
                        </dx:LayoutItemNestedControlContainer>
                    </LayoutItemNestedControlCollection>
                </dx:LayoutItem>
            </Items>
        </dx:ASPxFormLayout>
    </div>

    <asp:SqlDataSource ID="SQL_PROFILE_DUAL" runat="server" ConnectionString='<%$ ConnectionStrings:BI_APPLIC_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT * FROM PROFILE_DUAL WHERE APPLICATION_TYPE = 'PRINCIPAL'"></asp:SqlDataSource>

    <asp:SqlDataSource ID="SQL_PROFILEGET" runat="server" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:BIVAIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_OracleDataAccessClient.ProviderName %>' SelectCommand=""></asp:SqlDataSource>

    <asp:SqlDataSource ID="SQL_inbox" runat="server" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:BIVAIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT A.APPLIC_ID AS APPLIC_ID,  B.PROFILE_ID as PROFILE_ID, B.LASTNAME | | ', ' | | B.FIRSTNAME | | ' ' | | B.MIDDLENAME AS FULLNAME, C.MORNO , D.EORNO, TO_CHAR(C.MORDATE, 'dd MON YYYY') AS OR_DATE, A.APPLIC_CODE AS APPLIC_CODE FROM APPLIC_MSTR A, PROFILE_MSTR B, ORMISC C, OREXPR D WHERE A.APPLIC_ID = C.APPLIC_ID AND A.APPLIC_ID = D.APPLIC_ID AND A.PROFILE_ID = B.PROFILE_ID AND A.STATUS_CODE = '051' AND A.APPLIC_CODE = '400' AND  TRUNC(DATERCVD) BETWEEN TRUNC(TO_DATE('01/01/2018', 'MM/dd/yyyy')) AND TRUNC(TO_DATE('07/13/2018', 'MM/dd/yyyy'))"></asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="sql_dependent_details" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:BI_APPLIC_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_APPLIC_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT * FROM PROFILE_DUAL WHERE DEPENDENT_ID = :DEPENDENT_ID AND APPLICATION_TYPE = 'DEPENDENT'">
        <SelectParameters>
            <asp:SessionParameter Name="DEPENDENT_ID" SessionField="EXPAND_DEPENDENT" />
        </SelectParameters>
    </asp:SqlDataSource>

</asp:Content>
