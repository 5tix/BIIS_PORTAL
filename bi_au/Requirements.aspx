<%@ Page Title="List of Requirements" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="Requirements.aspx.cs" Inherits="BIIS_PORTAL.bi_au.Requirements" Async="true" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function gvRequirementsOnToolbarItemClick(s, e) {
            switch (e.item.name) {
                case 'btnAdd':
                    pcAddRequirement.Show();
                    break;
            }
        }
        function cmbApplicationTypeOnSelectedIndexChanged(s, e) {
            cmbCategoryType.PerformCallback(s.GetValue());
        }

        function btnSaveOnClick(s, e) {
            if (ASPxClientEdit.ValidateGroup('vgAddRequirement')) {
                cpAddRequirement.PerformCallback();
            }
        }

        function pcAddRequirementOnClosing(s, e) {
            ASPxClientEdit.ClearGroup('vgAddRequirement');
            gvRequirements.Refresh();
        }

        function cpAddRequirementOnEndCallback(s, e) {
            setTimeout(function () {
                lblMessage.SetVisible(false);
            }, 3000);
            cmbFormName.SetValue(null);
        }

        function deleteRequirementsOnGetRowValues(val) {
            if (confirm("You want to delete this record?")) {
                gvRequirements.PerformCallback(`Delete;${val}`);
            }
        }

        function gvRequirementsOnCustomButtonClick(s, e) {
            switch (e.buttonID) {
                case "btnEdit":
                    s.StartEditRow(e.visibleIndex);
                    break;
                case "btnDelete":
                    s.GetRowValues(e.visibleIndex, "ID", deleteRequirementsOnGetRowValues);
                    break;
            }
        }

        function gvRequirementsOnEndCallback(s, e) {
            if (s.cpGvRequirementsMessage) {
                alert(s.cpGvRequirementsMessage);
                s.cpGvRequirementsMessage = null;
                s.Refresh();
            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
            <div class="center-align">
                <h3><%: Page.Title %></h3>
            </div>
            <dx:ASPxGridView runat="server" ID="gvRequirements" ClientInstanceName="gvRequirements" Width="100%" AutoGenerateColumns="False" KeyFieldName="ID" OnCustomCallback="gvRequirements_CustomCallback" OnRowUpdating="gvRequirements_RowUpdating">
                <Settings ShowFilterRow="True"></Settings>
                <ClientSideEvents ToolbarItemClick="gvRequirementsOnToolbarItemClick" CustomButtonClick="gvRequirementsOnCustomButtonClick" EndCallback="gvRequirementsOnEndCallback" />
                <SettingsBehavior AllowSelectByRowClick="True" />
                <SettingsSearchPanel CustomEditorID="txtSearch" />
                <SettingsPager Visible="True" AlwaysShowPager="True" Position="TopAndBottom" SEOFriendly="Enabled" Mode="ShowPager">
                    <Summary Visible="True" Position="Left"></Summary>
                </SettingsPager>
                <Toolbars>
                    <dx:GridViewToolbar>
                        <Items>
                            <dx:GridViewToolbarItem Name="btnAdd" Text="Add" BeginGroup="True">
                                <Image IconID="actions_insert_16x16office2013" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Height="50px" />
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="True" DisplayMode="ImageWithText">
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Height="50px" />
                            </dx:GridViewToolbarItem>
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>
                <StylesToolbar>
                    <Style BackColor="#fcfcfc"></Style>
                </StylesToolbar>
                <Columns>
                    <dx:GridViewDataTextColumn FieldName="ID" Visible="false" ReadOnly="True" />
                    <dx:GridViewDataComboBoxColumn FieldName="APPLICATION_TYPE_ID" Caption="Application Type">
                        <PropertiesComboBox DataSourceID="dsApplicationType" ValueField="ID" TextField="NAME" ValueType="System.Int32" />
                        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                        <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="CATEGORY_TYPE_ID" Caption="Category Type">
                        <PropertiesComboBox DataSourceID="dsCategoryType" ValueField="ID" TextField="NAME" ValueType="System.Int32" />
                        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                        <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="REQUIREMENT_CATEGORY_ID" Caption="Requirement Type">
                        <PropertiesComboBox DataSourceID="dsRequirementCategory" ValueField="ID" TextField="NAME" ValueType="System.Int32" />
                        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                        <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataTextColumn FieldName="FORM_NAME" Caption="Form Name">
                        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                        <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataCheckColumn FieldName="IS_REQUIRED" Caption="Is Required">
                        <PropertiesCheckEdit ValueType="System.Boolean" DisplayTextChecked="True" DisplayTextUnchecked="False">
                        </PropertiesCheckEdit>
                        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                        <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                    </dx:GridViewDataCheckColumn>
                    <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Date Created" SortOrder="Descending" SortIndex="0" ReadOnly="True">
                        <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                        <PropertiesDateEdit DisplayFormatString="dddd, MMMM dd, yyyy hh:mm tt" EditFormatString="dddd, MMMM dd, yyyy hh:mm tt" />
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewBandColumn Caption="Action">
                        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                        <Columns>
                            <dx:GridViewCommandColumn Caption="Edit">
                                <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                <CustomButtons>
                                    <dx:GridViewCommandColumnCustomButton ID="btnEdit" Text=" ">
                                        <Image IconID="edit_edit_16x16office2013" />
                                    </dx:GridViewCommandColumnCustomButton>
                                </CustomButtons>
                            </dx:GridViewCommandColumn>
                            <dx:GridViewCommandColumn Caption="Delete">
                                <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                <CustomButtons>
                                    <dx:GridViewCommandColumnCustomButton ID="btnDelete" Text=" ">
                                        <Image IconID="actions_deletelist_16x16office2013" />
                                    </dx:GridViewCommandColumnCustomButton>
                                </CustomButtons>
                            </dx:GridViewCommandColumn>
                        </Columns>
                    </dx:GridViewBandColumn>
                </Columns>
                <EditFormLayoutProperties ColumnCount="12" AlignItemCaptions="True">
                    <SettingsItemCaptions Location="Top" />
                    <SettingsAdaptivity GridSettings-StretchLastItem="True" />
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="600" />
                    <Items>
                        <dx:GridViewColumnLayoutItem ColumnName="ID" ColumnSpan="12" ClientVisible="False" />
                        <dx:GridViewColumnLayoutItem ColumnName="APPLICATION_TYPE_ID" ColumnSpan="12" />
                        <dx:GridViewColumnLayoutItem ColumnName="CATEGORY_TYPE_ID" ColumnSpan="12" />
                        <dx:GridViewColumnLayoutItem ColumnName="REQUIREMENT_CATEGORY_ID" ColumnSpan="12" />
                        <dx:GridViewColumnLayoutItem ColumnName="FORM_NAME" ColumnSpan="12" />
                        <dx:GridViewColumnLayoutItem ColumnName="IS_REQUIRED" ColumnSpan="12" />
                        <dx:EditModeCommandLayoutItem Width="100%" HorizontalAlign="Right" ColumnSpan="12" />
                    </Items>
                </EditFormLayoutProperties>
                <SettingsCommandButton>
                    <CancelButton Text="Cancel" Styles-Style-CssClass="fa fa-times orange-text pull-right" />
                    <UpdateButton Text="Save Changes" Styles-Style-CssClass="fa fa-save pull-right" />
                </SettingsCommandButton>
            </dx:ASPxGridView>
        </div>
    </div>
    <dx:ASPxPopupControl runat="server" ID="pcAddRequirement" ClientInstanceName="pcAddRequirement" PopupAnimationType="Fade" Height="100%" Width="500" CloseAnimationType="Fade" CloseAction="CloseButton" Modal="true" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" CloseOnEscape="true" AutoUpdatePosition="true" ScrollBars="Auto" AllowResize="True" ShowFooter="True" HeaderText="Add Requirement" HeaderStyle-HorizontalAlign="Center">
        <ClientSideEvents Closing="pcAddRequirementOnClosing" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel runat="server" ID="cpAddRequirement" ClientInstanceName="cpAddRequirement" Width="100%" OnCallback="cpAddRequirement_Callback">
                    <ClientSideEvents EndCallback="cpAddRequirementOnEndCallback" />
                    <PanelCollection>
                        <dx:PanelContent runat="server">
                            <dx:ASPxFormLayout runat="server" ID="flAddRequirement" ClientInstanceName="flAddRequirement" Width="100%" ColumnCount="12">
                                <SettingsItemCaptions Location="Top" />
                                <SettingsAdaptivity>
                                    <GridSettings StretchLastItem="True" />
                                </SettingsAdaptivity>
                                <Items>
                                    <dx:LayoutItem ShowCaption="False" HorizontalAlign="Center" ColumnSpan="12">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" ID="lblMessage" ClientInstanceName="lblMessage" Font-Bold="true" Font-Size="Medium" Visible="false" />
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Application Type" ColumnSpan="12">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxComboBox runat="server" ID="cmbApplicationType" ClientInstanceName="cmbApplicationType" Width="100%" ValueField="ID" TextField="NAME" ValueType="System.Int32" DataSourceID="dsApplicationType" DropDownStyle="DropDownList">
                                                    <ClientSideEvents SelectedIndexChanged="cmbApplicationTypeOnSelectedIndexChanged" />
                                                    <ValidationSettings ValidationGroup="vgAddRequirement" ErrorTextPosition="Bottom" ErrorDisplayMode="Text" SetFocusOnError="True" Display="Dynamic">
                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxComboBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Category Type" ColumnSpan="12">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxComboBox runat="server" ID="cmbCategoryType" ClientInstanceName="cmbCategoryType" Width="100%" ValueField="ID" TextField="NAME" ValueType="System.Int32" DropDownStyle="DropDownList" OnCallback="cmbCategoryType_Callback">
                                                    <ValidationSettings ValidationGroup="vgAddRequirement" ErrorTextPosition="Bottom" ErrorDisplayMode="Text" SetFocusOnError="True" Display="Dynamic">
                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxComboBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Requirement Type" ColumnSpan="12">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxComboBox runat="server" ID="cmbRequirementCategory" ClientInstanceName="cmbRequirementCategory" Width="100%" ValueField="ID" TextField="NAME" ValueType="System.Int32" DataSourceID="dsRequirementCategory" DropDownStyle="DropDownList">
                                                    <ValidationSettings ValidationGroup="vgAddRequirement" ErrorTextPosition="Bottom" ErrorDisplayMode="Text" SetFocusOnError="True" Display="Dynamic">
                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxComboBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Form Name" ColumnSpan="12">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxComboBox runat="server" ID="cmbFormName" ClientInstanceName="cmbFormName" Width="100%" DataSourceID="dsRequirement" ValueField="FORM_NAME" TextField="FORM_NAME" ValueType="System.String" DropDownStyle="DropDown">
                                                    <ValidationSettings ValidationGroup="vgAddRequirement" ErrorTextPosition="Bottom" ErrorDisplayMode="Text" SetFocusOnError="True" Display="Dynamic">
                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxComboBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ShowCaption="False" ColumnSpan="12">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxCheckBox runat="server" ID="cbIsRequired" ClientInstanceName="cbIsRequired" Text="Is Required" Width="100%">
                                                    <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAddRequirement" Display="Dynamic">
                                                    </ValidationSettings>
                                                </dx:ASPxCheckBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                </Items>
                            </dx:ASPxFormLayout>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </dx:PopupControlContentControl>
        </ContentCollection>
        <FooterContentTemplate>
            <dx:ASPxButton runat="server" Width="100%" Height="50px" ID="btnSave" ClientInstanceName="btnSave" RenderMode="Button" Text="SAVE" AutoPostBack="False" UseSubmitBehavior="False" CssClass="btn green darken-1 waves-effect waves-light">
                <ClientSideEvents Click="btnSaveOnClick" />
            </dx:ASPxButton>
        </FooterContentTemplate>
    </dx:ASPxPopupControl>
    <asp:SqlDataSource runat="server" ID="dsApplicationType" ConnectionString="<%$ ConnectionStrings:BI_AU %>" ProviderName="<%$ ConnectionStrings:BI_AU.ProviderName %>" SelectCommand="SELECT * FROM APPLICATION_TYPE" />
    <asp:SqlDataSource runat="server" ID="dsCategoryType" ConnectionString="<%$ ConnectionStrings:BI_AU %>" ProviderName="<%$ ConnectionStrings:BI_AU.ProviderName %>" SelectCommand="SELECT * FROM CATEGORY_TYPE" />
    <asp:SqlDataSource runat="server" ID="dsRequirementCategory" ConnectionString="<%$ ConnectionStrings:BI_AU %>" ProviderName="<%$ ConnectionStrings:BI_AU.ProviderName %>" SelectCommand="SELECT * FROM REQUIREMENT_CATEGORIES ORDER BY PRIORITY" />
    <asp:SqlDataSource runat="server" ID="dsRequirement" ConnectionString="<%$ ConnectionStrings:BI_AU %>" ProviderName="<%$ ConnectionStrings:BI_AU.ProviderName %>" SelectCommand="SELECT DISTINCT FORM_NAME FROM ACCR_REQUIREMENTS" />
</asp:Content>
