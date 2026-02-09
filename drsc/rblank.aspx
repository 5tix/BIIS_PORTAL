<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="rblank.aspx.cs" Inherits="BIIS_PORTAL.drsc.rmainplaceholder" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function openSettings(){
            popupSettings.Show();
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <div class="row col s12">
        <dx:ASPxCallbackPanel runat="server" ID="cbpanel_main" ClientInstanceName="cbpanel_main" OnCallback="cbpanel_main_Callback">
            <PanelCollection>
                <dx:PanelContent>
                    <dx:ASPxSplitter runat="server" ID="splitterMain" ClientInstanceName="splitterMain" FullscreenMode="true">
                        <Panes>
                            <dx:SplitterPane Name="spMain" ContentUrl="~/drsc/rmain.aspx" AutoHeight="true">
                            </dx:SplitterPane>
                        </Panes>
                    </dx:ASPxSplitter>
                </dx:PanelContent>
            </PanelCollection>
        </dx:ASPxCallbackPanel>
    </div>

    <div class="row col s12">
        <div class="pull-right" style="padding-right:15px; ">
            <dx:ASPxLabel runat="server" ID="lbl_settings" ClientInstanceName="lbl_settings" Text="&#xf013; Settings" Cursor="pointer" Font-Size="20px">
                <ClientSideEvents Click="openSettings" />
            </dx:ASPxLabel>
        </div>
    </div>

    <dx:ASPxPopupControl runat="server" ID="popupSettings" ClientInstanceName="popupSettings" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowOnPageLoad="false" HeaderText="Settings" Width="400px">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <div class="col s12">
                    <div class="row col s12">
                        <dx:ASPxLabel runat="server" Text="Select Collection">
                        </dx:ASPxLabel>
                        <dx:ASPxComboBox runat="server" ID="cmb_rmainsource" ClientInstanceName="cmb_rmainsource" DataSourceID="sql_source_table" TextField="GROUP_NAME" ValueField="GROUP_DIRECTORY" Width="100%">
                        </dx:ASPxComboBox>
                    </div>
                    <div class="row col s12">
                        <div class="pull-left">
                            <dx:ASPxLabel runat="server" Text="Auto Refresh">
                            </dx:ASPxLabel>
                            <dx:ASPxCheckBox Text="&#xf2d0;" TextAlign="Left" runat="server" ID="cbRefresh" ClientInstanceName="cbRefresh">
                            </dx:ASPxCheckBox>
                        </div>
                    </div>
                    <div class="row col s12">
                        <div class="pull-right">
                            <dx:ASPxButton runat="server" ID="btn_setsource" ClientInstanceName="btn_setsource" Text="&#xf00c;" AutoPostBack="false">
                                <ClientSideEvents Click="function(){ cbpanel_main.PerformCallback(); }" />
                            </dx:ASPxButton>
                        </div>
                    </div>
                </div>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <asp:SqlDataSource ID="sql_source_table" runat="server" ConnectionString='<%$ ConnectionStrings:BI_DRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_DRS_OracleDataAccessClient.ProviderName %>' SelectCommand='select t2.GROUP_DIRECTORY AS GROUP_DIRECTORY, t1.ACCESS_TYPE, t2.GROUP_NAME AS GROUP_NAME from USER_TABLE t1 inner join group_table t2 on t1.GROUP_ID = t2.GROUP_ID WHERE USER_ID = :USER_ID'>
        <SelectParameters>
            <asp:SessionParameter SessionField="USER_ID" Name="USER_ID" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>

</asp:Content>
