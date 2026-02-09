<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="account-settings.aspx.cs" Inherits="BIIS_PORTAL.user.account_settings" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="container">
        <div class="row">
            <div class="col s12 m3 l3"></div>
            <div class="col s12 m6 l6">
                <dx:ASPxFormLayout ID="frmlytAccount" runat="server" ColCount="1" Width="100%">
                    <SettingsItemCaptions Location="Top" />
                    <Styles>
                        <LayoutItem>
                            <Caption Font-Size="Medium"></Caption>
                        </LayoutItem>
                    </Styles>
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                    <Items>
                        <dx:LayoutGroup Caption="Account Settings">
                            <Items>
                                <dx:LayoutItem FieldName="USER_ID" ClientVisible="false">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                            <dx:ASPxTextBox runat="server" ID="frmlytAccount_E1"></dx:ASPxTextBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>

                                <dx:LayoutItem FieldName="USERNAME" Caption="&#xf007; Username" HelpText="Must be unique. Alphanumeric characters only.">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                            <dx:ASPxTextBox runat="server" Width="100%" ID="txtUsername" ClientInstanceName="txtUsername" MaxLength="25">
                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                    <RegularExpression ValidationExpression="^[A-Za-z][A-Za-z0-9]*$" ErrorText="Alphanumeric only" />
                                                </ValidationSettings>
                                            </dx:ASPxTextBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>

                                  <dx:LayoutItem FieldName="PASSWORD" Caption="&#xf084; Password" HelpText="Password is case sensitive">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                            <dx:ASPxTextBox runat="server" Width="100%" ID="txtPassword" Password="true" ClientInstanceName="txtPassword">
                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                </ValidationSettings>
                                            </dx:ASPxTextBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>


                                <dx:LayoutItem FieldName="DISPLAY_NAME" Caption="&#xf06e; Display Name">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                            <dx:ASPxTextBox runat="server" Width="100%" ID="txtDisplayName" ClientInstanceName="txtDisplayName" MaxLength="25">
                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                </ValidationSettings>
                                            </dx:ASPxTextBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>


                                <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="Center">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                            <dx:ASPxButton runat="server" ID="btnUpdate" Text="Update" OnClick="btnUpdate_Click">
                                                <ClientSideEvents Click="function(s, e){ e.processOnServer = confirm('Confirm changes?'); }" />
                                            </dx:ASPxButton>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="Center">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                            <dx:ASPxLabel runat="server" ID="lblMsg" Text="" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>
            </div>
            <div class="col s12 m3 l3"></div>
        </div>
    </div>
</asp:Content>
