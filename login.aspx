<%@ Page Title="Login" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="BIIS_PORTAL.login" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style>
        /*.blue.darken-4 {
            background-color: rgba(33, 33, 33, 0.7) !important;
        }*/
    </style>
    <script src="assets/js/jquery.backstretch.min.js"></script>
    <script>
        $(document).ready(function () {
            $(".btn-menu").sideNav();
        })
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="container row">
        <div>
            <h1 class="white-text">BIIS Portal</h1>
        </div>
        <div class="col l4 m3 s2"></div>
        <div class="col l4 m6 s8">
            <div class="card indigo darken-4 z-depth-5 center-align">
                <div class="card-content">
                    <div class="center">
                        <img src="assets/images/bi_logo_flat.png" />
                    </div>
                    <dx:ASPxTextBox runat="server" ID="txtUsername" NullText="&#xf2c0; &nbsp; Username" NullTextDisplayMode="UnfocusedAndFocused" ToolTip="Enter your given username" Width="100%" Font-Size="Large" MaxLength="75">
                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="Text" SetFocusOnError="true">
                            <ErrorFrameStyle CssClass="flow-text"></ErrorFrameStyle>
                            <RequiredField IsRequired="true" ErrorText="&#xf06a;" />
                        </ValidationSettings>
                    </dx:ASPxTextBox>
                    <br />
                    <dx:ASPxTextBox runat="server" ID="txtPassword" Password="true" NullText="&#xf084; &nbsp; Password" NullTextDisplayMode="UnfocusedAndFocused" ToolTip="Enter the password corresponding to your username" Width="100%" Font-Size="Large" MaxLength="75">
                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="Text" SetFocusOnError="true">
                            <ErrorFrameStyle CssClass="flow-text"></ErrorFrameStyle>
                            <RequiredField IsRequired="true" ErrorText="&#xf06a;" />
                        </ValidationSettings>
                    </dx:ASPxTextBox>
                    <div class="card-action">
                         <dx:ASPxButton runat="server" Text="Log In" Width="150px" CssClass="btn" Font-Size="Medium" ToolTip="Click to log in using the provided access credentials." TabIndex="2"></dx:ASPxButton>
                        <%--<dx:ASPxButton runat="server" Text="Log In" Width="150px" CssClass="btn" Font-Size="Medium" ToolTip="Click to log in using the provided access credentials." TabIndex="2" AutoPostBack="false">
                            <ClientSideEvents Click="function(){ cCaptcha.Refresh(); ppcCaptcha.Show(); }" />
                        </dx:ASPxButton>--%>
                    </div>                    
                    <div class="pull-right">
                        <dx:ASPxHyperLink runat="server" CssClass="" Text="Retrieve account" Cursor="pointer" ForeColor="CadetBlue">
                            <ClientSideEvents Click="function(s,e) { pcRetrieveAccount.Show(); }" />
                        </dx:ASPxHyperLink>
                    </div>
                </div>
            </div>
        </div>
        <div class="col l4 m3 s2"></div>
    </div>
    <dx:ASPxPopupControl runat="server" ID="pcLoginMessage" Modal="true" HeaderImage-IconID="iconbuilder_security_warningcircled1_svg_32x32" ClientInstanceName="pcLoginMessage" HeaderText="Sign In" ShowHeader="true" ShowCloseButton="false" AutoUpdatePosition="true" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" MinWidth="300px">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <div class="container1" style="padding-left: 20px;">
                    <div class="row">
                        <label style="text-align: left; float: left; width: 100%; letter-spacing:0.5px; font-size: 21px; margin-bottom: 10px; color: #800000; font-weight: 500;"> <%= LoginMessage %></label>
                    </div>
                </div>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>
    <dx:ASPxPopupControl ClientInstanceName="pcRetrieveAccount" runat="server" Modal="true" AutoUpdatePosition="true" PopupHorizontalAlign="WindowCenter" Width="400px" HeaderText="Retrieve Account" PopupVerticalAlign="WindowCenter" CloseAction="CloseButton">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <div class="container">
                    Tips:
                                                                    <br />
                    <ul>
                        <li>-For married female, try using the following last name format: 'Maiden Last Name - Husband's Last Name'</li>
                        <li>-Try using all variations of 'MARIA' ('MA.', 'MA')</li>
                        <li>-Sometimes suffixes such as JR, JR. are appended on the last name</li>
                    </ul>
                </div>
                <dx:ASPxPageControl runat="server" Width="100%" ClientInstanceName="pc1">
                    <ClientSideEvents ActiveTabChanged="function(s,e){ if(e.tab.index == 0){ pc1.GetTab(1).SetVisible(false); } }" />
                    <TabPages>
                        <dx:TabPage Text="Verify">
                            <ContentCollection>
                                <dx:ContentControl>

                                    <dx:ASPxFormLayout runat="server" Width="100%">
                                        <Items>
                                            <dx:LayoutGroup Caption="" ShowCaption="False">
                                                <SettingsItemCaptions VerticalAlign="Middle" HorizontalAlign="Left" />
                                                <Items>
                                                    <dx:LayoutItem ShowCaption="False" HelpText="Enter Last Name" RequiredMarkDisplayMode="Hidden">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxTextBox runat="server" ID="txtLastName" Width="100%" NullTextDisplayMode="UnfocusedAndFocused" NullText="Last Name">
                                                                    <ValidationSettings ErrorTextPosition="Bottom" ValidationGroup="g1" Display="Dynamic" ErrorDisplayMode="Text">
                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                    </ValidationSettings>
                                                                </dx:ASPxTextBox>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem ShowCaption="False" HelpText="Enter First Name" RequiredMarkDisplayMode="Hidden">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxTextBox runat="server" ID="txtFirstName" Width="100%" NullTextDisplayMode="UnfocusedAndFocused" NullText="First Name">
                                                                    <ValidationSettings ErrorTextPosition="Bottom" ValidationGroup="g1" Display="Dynamic" ErrorDisplayMode="Text">
                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                    </ValidationSettings>
                                                                </dx:ASPxTextBox>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem ShowCaption="False" HelpText="Enter Birth Date" RequiredMarkDisplayMode="Hidden">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxDateEdit runat="server" ID="dateDob" Width="100%" NullText="yyyy / MM / dd" UseMaskBehavior="true" NullTextDisplayMode="UnfocusedAndFocused" DisplayFormatString="yyyy / MM / dd" EditFormatString="yyyy / MM /dd">

                                                                    <ValidationSettings ErrorTextPosition="Bottom" ValidationGroup="g1" Display="Dynamic" ErrorDisplayMode="Text">
                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                    </ValidationSettings>
                                                                </dx:ASPxDateEdit>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem ShowCaption="False">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxButton runat="server" Text="Verify" ValidationGroup="g1" AutoPostBack="false" CssClass="right">
                                                                    <ClientSideEvents Click="function(s,e) { if(ASPxClientEdit.ValidateGroup('g1') ) { cbPanelReset.PerformCallback('Verify'); pc1.GetTab(1).SetVisible(true); pc1.SetActiveTabIndex(1);  }   }" />
                                                                </dx:ASPxButton>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                </Items>
                                            </dx:LayoutGroup>
                                        </Items>
                                    </dx:ASPxFormLayout>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="Reset" ClientVisible="false">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxCallbackPanel runat="server" ID="cbPanelReset" Width="100%" HideContentOnCallback="true" ClientInstanceName="cbPanelReset" OnCallback="cbPanelReset_Callback">
                                        <PanelCollection>
                                            <dx:PanelContent>
                                                <dx:ASPxFormLayout ID="formReset" runat="server" Width="100%">
                                                    <Items>
                                                        <dx:LayoutGroup Caption="">
                                                            <SettingsItemCaptions Location="Top" VerticalAlign="Middle" />
                                                            <Items>
                                                                <dx:LayoutItem Name="Message" Caption=" " HelpText=" ">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxLabel runat="server" ID="txtResetMessage" CssClass="red-text" Text="If you can't remember your password, you may reset it here."></dx:ASPxLabel>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Name="UserId" Visible="false" Caption="User Id" RequiredMarkDisplayMode="Hidden">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxTextBox runat="server" ID="txtUserId" ReadOnly="true" Width="100%" NullTextDisplayMode="UnfocusedAndFocused" NullText="Last Name">
                                                                                <ValidationSettings ErrorTextPosition="Bottom" ValidationGroup="g1" Display="Dynamic" ErrorDisplayMode="Text">
                                                                                    <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                                <ReadOnlyStyle ForeColor="Black"></ReadOnlyStyle>
                                                                            </dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Name="Username" Caption="Username" RequiredMarkDisplayMode="Hidden">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxTextBox runat="server" ID="txtUsernameReset" ReadOnly="true" Width="100%" NullTextDisplayMode="UnfocusedAndFocused" NullText="Username">
                                                                                <ValidationSettings ErrorTextPosition="Bottom" ValidationGroup="g2" Display="Dynamic" ErrorDisplayMode="Text">
                                                                                    <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                                <ReadOnlyStyle ForeColor="Black"></ReadOnlyStyle>
                                                                            </dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Name="ResetButton" HelpText=" " ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxButton runat="server" Text="Reset Account" ValidationGroup="g2" AutoPostBack="false" CssClass="right">
                                                                                <ClientSideEvents Click="function(s, e) { ConfirmReset(s,e); }" />
                                                                            </dx:ASPxButton>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Name="DefaultUserPassword" Caption="Your new Username and Password" Visible="false" HelpText="Copy & Paste to login" RequiredMarkDisplayMode="Hidden">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxTextBox runat="server" ID="txtDefaultAccount" ReadOnly="true" Width="100%" NullTextDisplayMode="UnfocusedAndFocused" NullText="Username">
                                                                                <ValidationSettings ErrorTextPosition="Bottom" ValidationGroup="g2" Display="Dynamic" ErrorDisplayMode="Text">
                                                                                    <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                                <ReadOnlyStyle ForeColor="Black"></ReadOnlyStyle>
                                                                            </dx:ASPxTextBox>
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
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                    </TabPages>
                </dx:ASPxPageControl>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <%--captcha code--%>
    <dx:ASPxPopupControl runat="server" ID="ppcCaptcha" ClientInstanceName="ppcCaptcha" ShowOnPageLoad="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="&#xf023; Security Check" Modal="false" Width="250px" Height="190px" ShowCloseButton="false">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <div style="padding-left: 25px; padding-bottom: 25px;">
                    <dx:ASPxCaptcha ID="cCaptcha" ClientInstanceName="cCaptcha" runat="server" TextBox-Position="Bottom" Width="100%" CharacterSet="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz" CodeLength="5">
                        <%--<ChallengeImage FontFamily="Arial"></ChallengeImage>--%>
                        <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" />
                    </dx:ASPxCaptcha>
                    <dx:ASPxButton runat="server" Text="Confirm" CssClass="btn" Width="100%"></dx:ASPxButton>
                </div>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>
    <%--captcha code--%>

    <script>        
        $.backstretch("assets/images/bg1.jpg");
        function ValidatePassword(s, e) {
            if (txtPasswordReset.GetText() !== txtConfirmPasswordReset.GetText()) {
                e.errorText = "The password you entered does not match";
                e.isValid = false;
            }
        }
        function ConfirmReset(s, e) {
            if (ASPxClientEdit.ValidateGroup('g2')) {
                if (confirm('Are you sure you want to reset your account?')) {
                    cbPanelReset.PerformCallback('Reset Password');
                }
            }
        }
    </script>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient.ProviderName %>'></asp:SqlDataSource>
</asp:Content>
