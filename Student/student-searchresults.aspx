<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="student-searchresults.aspx.cs" Inherits="BIIS_PORTAL.Student.student_searchresults" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style>
        .btn-block {
            display: block;
            margin: 0 auto;
        }


        .dxXtraReports_dvSplControl {
            height: auto;
        }

        .center {
            display: flex;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <dx:ASPxCallback runat="server" ID="callbackstud" ClientInstanceName="callbackstud" OnCallback="callbackstud_Callback">

                
            </dx:ASPxCallback>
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
                </Columns>
            </dx:ASPxGridView>
        </div>

        <asp:SqlDataSource runat="server" ID="sql_studentdb_searchresults" ConnectionString='<%$ ConnectionStrings:BI_Student %>' ProviderName='<%$ ConnectionStrings:BI_Student.ProviderName %>'></asp:SqlDataSource>

        <script type="text/javascript">
            function gridviewApplicants_CustomButtonClick(s, e) {
                var i = e.visibleIndex;
                var btnId = e.buttonID;
                if (btnId == 'btnDL') {
                    s.GetRowValues(i, 'USER_ID;FULLNAME', OnGetRowValues);
                }
            }
            function OnGetRowValues(val) {
                window.open('download-applicant-attachment.aspx?id=' + val[0] + '&fullname=' + val[1], '_blank');
            }
        </script>
    </form>
</body>
</html>
