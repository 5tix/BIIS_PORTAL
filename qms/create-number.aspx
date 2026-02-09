<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="create-number.aspx.cs" Inherits="BIIS_PORTAL.queuing.create_number" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style>
        .dxgvLoadingPanel_Material {
            left: 0 !important;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col l4 m6 s12">
            <dx:ASPxFormLayout ID="frmlytCreateNumber" runat="server" ColCount="3" Width="100%">
                <SettingsItemCaptions Location="Top" />
                <Styles>
                    <LayoutItem>
                        <Caption Font-Size="Medium"></Caption>
                    </LayoutItem>
                </Styles>
                <Items>
                    <dx:LayoutItem Caption="Office - Transaction" ColSpan="3">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxComboBox ID="txtTransaction" ClientInstanceName="txtTransaction" ValueField="ID" TextField="CLUSTER_NAME" runat="server" DataSourceID="datasrcTransaction" Width="100%" OnSelectedIndexChanged="txtTransaction_SelectedIndexChanged" Font-Bold="true" Font-Size="Large">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { grdvwCreateNumber.Refresh(); }" />
                                    <ClientSideEvents GotFocus="function(s, e) { txtTransaction.SelectAll(); }" />                                    
                                    <ValidationSettings SetFocusOnError="true" ValidationGroup="queuing" Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" ErrorTextPosition="Right">
                                        <RequiredField ErrorText="Required" IsRequired="true" />
                                    </ValidationSettings>
                                </dx:ASPxComboBox>                                
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Client Name" ColSpan="3">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxTextBox ID="txtFname" ClientInstanceName="txtFname" runat="server" Width="100%">
                                    
                                   <%-- <ValidationSettings SetFocusOnError="true" ValidationGroup="queuing" Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" ErrorTextPosition="Right">
                                        <RequiredField ErrorText="Required" IsRequired="true" />
                                    </ValidationSettings>--%>
                                </dx:ASPxTextBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>

                    <dx:LayoutItem Caption="Middle Name" ClientVisible="false">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxTextBox ID="txtMname" ClientInstanceName="txtMname" runat="server" Width="100%">
                                </dx:ASPxTextBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Last Name" ClientVisible="false">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxTextBox ID="txtLname" ClientInstanceName="txtLname" runat="server" Width="100%">
                                  <%--  <ValidationSettings SetFocusOnError="true" ValidationGroup="queuing" Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" ErrorTextPosition="Right">
                                        <RequiredField ErrorText="Required" IsRequired="true" />
                                    </ValidationSettings>--%>
                                </dx:ASPxTextBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Date of Birth" Visible="false" >
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxDateEdit ID="txtBdate" ClientInstanceName="txtBdate" NullText="DD/MM/YYYY" NullTextDisplayMode="UnfocusedAndFocused" AllowMouseWheel="false" runat="server" Width="100%">
                                   <%-- <ValidationSettings SetFocusOnError="true" ValidationGroup="queuing" Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" ErrorTextPosition="Right">
                                        <RequiredField ErrorText="Required" IsRequired="true" />
                                    </ValidationSettings>--%>
                                </dx:ASPxDateEdit>                                
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>

                    <dx:LayoutItem Caption="Sex" Visible="false" >
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxComboBox ID="txtSex" ClientInstanceName="txtSex" runat="server" ValueType="System.String" Width="100%">
                                   <%-- <ClientSideEvents GotFocus="function(s, e) { s.SelectAll(); }" />--%>
                                    <%--<ValidationSettings SetFocusOnError="true" ValidationGroup="queuing" Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" ErrorTextPosition="Right">
                                        <RequiredField ErrorText="Required" IsRequired="true" />
                                    </ValidationSettings>--%>
                                    <Items>
                                        <dx:ListEditItem Text="MALE" Value="MALE" />
                                        <dx:ListEditItem Text="FEMALE" Value="FEMALE" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>

                    <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                    <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                    <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                  <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
             <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
         
                    <dx:LayoutItem Caption=" ">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxButton runat="server" AutoPostBack="false" Text="Create No." Width="100%" ID="btnCreate" CssClass="btn-large" ValidationGroup="queuing">
                                    <ClientSideEvents Click="function(s,e){ 
                                        
                                                clbckSubmit.PerformCallback();
                                           
                                         }" />

                                    <%-- if ((txtFname.GetText() != ''))
                                            {  }--%>
                                </dx:ASPxButton>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                </Items>
            </dx:ASPxFormLayout>
        </div>
        <div class="col l8 m6 s12">
            <dx:ASPxGridView ID="grdvwCreateNumber" ClientInstanceName="grdvwCreateNumber" runat="server" Width="100%" DataSourceID="datasrcQueuing" KeyFieldName="ID" AutoGenerateColumns="False">
                <%--<ClientSideEvents Init="function(s, e) { grdvwCreateNumber.Refresh(); }" />--%>
                <Images>
                    <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                </Images>
                <SettingsLoadingPanel ImagePosition="Top" />
                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="400"></SettingsAdaptivity>
                <SettingsBehavior AllowSort="false" AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" AllowEllipsisInText="true" />
                <Settings ColumnMinWidth="20" />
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
                <SettingsDataSecurity AllowDelete="true" AllowInsert="true" />
                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                </SettingsPager>
                <SettingsSearchPanel CustomEditorID="txtSearch" />
                <SettingsText ConfirmDelete="Remove from queue?" />
                <Styles>
                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                </Styles>
                <Toolbars>
                    <dx:GridViewToolbar   Visible="true">
                        <Items>
                            <dx:GridViewToolbarItem>
                                <Template>
                                    <dx:ASPxButtonEdit ID="txtSearch" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002;"></dx:ASPxButtonEdit>
                                </Template>
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />                            
                            <%--<dx:GridViewToolbarItem BeginGroup="true" DisplayMode="Text" Text="&#xf02f; Print" ToolTip="Print Number" />--%>
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>
                <Columns>
                    <dx:GridViewDataTextColumn Caption="ID" FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn Caption="Queue #" FieldName="Q_NO" Width="4%">
                        <CellStyle HorizontalAlign="Center" Font-Bold="true"></CellStyle>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn Caption="Transaction" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn Caption="Name" FieldName="FULLNAME" Width="15%"></dx:GridViewDataTextColumn>
                 
                    <dx:GridViewDataTextColumn Caption="Date/Time Entered" FieldName="DATE_CREATED" Width="10%"></dx:GridViewDataTextColumn>
                   
                </Columns>
            </dx:ASPxGridView>
        </div>
    </div>

    <dx:ASPxCallback ID="clbckSubmit" ClientInstanceName="clbckSubmit" runat="server" OnCallback="clbckSubmit_Callback">
        <ClientSideEvents CallbackComplete="function(s,e) { grdvwCreateNumber.Refresh(); txtFname.SetText(''); txtMname.SetText(''); txtLname.SetText('');}" />
    </dx:ASPxCallback>

    <asp:SqlDataSource ID="datasrcQueuing" runat="server" ConnectionString='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient.ProviderName %>' ConflictDetection="CompareAllValues"></asp:SqlDataSource>

   <%-- <asp:SqlDataSource ID="datasrcTransaction" runat="server" ConnectionString='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT ID, OFFICE_TRANS_NAME FROM TRANS_OFFICE"></asp:SqlDataSource>--%>

     <asp:SqlDataSource ID="datasrcTransaction" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT ID, CLUSTER_NAME FROM DIVISION_CLUSTER"></asp:SqlDataSource>

     <%--<asp:SqlDataSource runat="server" ID="datasrcTransaction" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT ID, CLUSTER_NAME FROM DIVISION_CLUSTER WHERE ID = (SELECT PRESENT_DIV_CLUSTER FROM EMP_INFO WHERE USER_ID = :USER_ID)'>
        <SelectParameters>
            <asp:SessionParameter SessionField="USER_ID" Name="USER_ID" DefaultValue="123" />
        </SelectParameters>
    </asp:SqlDataSource>--%>
</asp:Content>
