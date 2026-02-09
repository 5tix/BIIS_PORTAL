<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="Drvs_Image.aspx.cs" Inherits="BIIS_PORTAL.cqss.Drvs_Image" %>


<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
   
    <div style="width: 980px" class="center-block">
         <br />
          <div class="col-md-8">
                         <dx:ASPxLabel runat="server" Font-Size="30px" Font-Bold="true" ID="reference_no"></dx:ASPxLabel>
       
            <div class="pull-right">
                <dx:ASPxButton ID="btn_back" ClientInstanceName="btn_back" AutoPostBack="false" runat="server" Text="&#xf060; Back">
                    <ClientSideEvents Click="function (s,e) { window.close(); }" />
                </dx:ASPxButton>
                  <dx:ASPxButton ID="btn_print" ClientInstanceName="btn_print" AutoPostBack="false" runat="server" Text=" Print Image">
                   <ClientSideEvents Click="function (s,e) { cb_print.PerformCallback(); }" />
                  </dx:ASPxButton>
               <dx:ASPxButton ID="btn_download" ClientInstanceName="btn_download" AutoPostBack="false" ClientVisible="false" runat="server" Text="&#xf019; Download Image"></dx:ASPxButton>
               <dx:ASPxButton ID="btn_search" ClientInstanceName="btn_search" AutoPostBack="false" ClientVisible="false" runat="server" Text="&#xf002; Search">
               </dx:ASPxButton>
               <dx:ASPxCallback runat="server" ID="cb_print" ClientInstanceName="cb_print"  >
                  <%-- <ClientSideEvents EndCallback="function (s, e) {  window.open('print.aspx','_blank')  }" />--%>
               </dx:ASPxCallback>
             </div>
        </div>
    </div>
        <dx:Aspxformlayout runat="server" width="100%" Border-BorderColor="Transparent" Border-BorderStyle="Double">
        <Items>
            <dx:LayoutGroup Caption="" HorizontalAlign="Center">
                <Items>
                    <dx:LayoutItem Caption="" Border-BorderStyle="None">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                        <dx:ASPxImageSlider ID="imageSliderDero" runat="server" Border-BorderColor="Black"  ClientInstanceName="imageSliderDero" Width="921" Height="800px">
                                            <SettingsImageArea ImageSizeMode="ActualSizeOrFit" NavigationButtonVisibility="OnMouseOver" ShowItemText="False" ItemTextVisibility="OnMouseOver" AnimationType="Fade" NavigationDirection="Horizontal"></SettingsImageArea>
                                            <SettingsNavigationBar Position="Right" PagingMode="Page" ThumbnailsNavigationButtonPosition="Outside"></SettingsNavigationBar>
                                            <SettingsBehavior AllowMouseWheel="true" />
                                        </dx:ASPxImageSlider>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                    </Items>
                </dx:LayoutGroup>
            </Items>
        </dx:Aspxformlayout>
     
</asp:Content>
