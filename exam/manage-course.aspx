<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage-course.aspx.cs" Inherits="BIIS_PORTAL.exam.manage_course" %>

<%@ Register Assembly="DevExpress.Xpo.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Xpo" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

  

    <div class="container">
        <div class="row">
            <div class="col s12">
                <dx:ASPxGridView ID="ASPxGridView1" runat="server" Width="100%" ClientInstanceName="ASPxGridView1" AutoGenerateColumns="False" DataSourceID="XpoDataSource1" KeyFieldName="ID">
                    <ClientSideEvents CallbackError="function(s,e) { alert(e.message); e.handled = true; }" />
                    <Images>
                        <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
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
                    <Columns>
                        <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="COURSE_NAME" VisibleIndex="1">
                              <PropertiesTextEdit>
                                <ValidationSettings>
                                    <RequiredField  IsRequired="true"/>
                                </ValidationSettings>
                            </PropertiesTextEdit>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="COURSE_DESC" VisibleIndex="2">
                              <PropertiesTextEdit>
                                <ValidationSettings>
                                    <RequiredField  IsRequired="true"/>
                                </ValidationSettings>
                            </PropertiesTextEdit>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false" VisibleIndex="3"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataDateColumn FieldName="UP_BY_DATE" Visible="false" VisibleIndex="4"></dx:GridViewDataDateColumn>
                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false" VisibleIndex="5"></dx:GridViewDataDateColumn>
                        <dx:GridViewDataTextColumn FieldName="OptimisticLockFieldInDataLayer" Visible="false"></dx:GridViewDataTextColumn>
                    </Columns>
                    <Styles>
                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                    </Styles>
                    <Toolbars>
                        <dx:GridViewToolbar  Visible="true">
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

                    <Templates>
                        <EditForm>
                            <dx:ASPxGridViewTemplateReplacement runat="server" ID="r" ReplacementType="EditFormContent"></dx:ASPxGridViewTemplateReplacement>
                            <div style="display: none">
                                <asp:TextBox runat="server" ID="fake" Text='<%# Bind("OptimisticLockFieldInDataLayer") %>'></asp:TextBox>
                            </div>
                        </EditForm>
                    </Templates>


                </dx:ASPxGridView>
            </div>
        </div>
    </div>



    <dx:XpoDataSource runat="server" DefaultSorting="" TypeName="BI_EXAM.Models.EXAM_COURSE" ID="XpoDataSource1"></dx:XpoDataSource>

</asp:Content>
