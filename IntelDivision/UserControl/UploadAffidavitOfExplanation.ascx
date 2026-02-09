<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="UploadAffidavitOfExplanation.ascx.cs" Inherits="BIIS_PORTAL.IntelDivision.UserControl.UploadAffidavitOfExplanation" %>




<div class="col s12 m6">
    <h5 class="red-text">Affidavit of Explanation : <%= ReportingSchedule.ToString("MM dd yyyy") %></h5>
    <h6 class="red-text">The affidavit is required in order to update the subject reporting for this schedule: <%= ReportingSchedule.ToString("MM dd yyyy") %></h6>
    <dx:ASPxUploadControl runat="server" ID="uploadExplanation" ShowTextBox="false" UploadMode="Standard">

        <ValidationSettings AllowedFileExtensions=".rtf, .pdf, .doc, .docx, .odt, .txt, .xls, .xlsx, .ods, .ppt, .pptx, .odp, .jpe, .jpeg, .jpg, .gif, .png"
            MaxFileSize="4194304">
        </ValidationSettings>
        <%--   <ClientSideEvents TextChanged="function(s,e) { txtExplanation.SetText(s.GetText()); }" />--%>
    </dx:ASPxUploadControl>
    <dx:ASPxTextBox runat="server" ID="txtExplanation" ClientInstanceName="txtExplanation" ReadOnly="true" Width="100%" Height="25">
        <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
        <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
        <ValidationSettings Display="Dynamic">
            <RequiredField IsRequired="false" ErrorText="Required Field" />
        </ValidationSettings>
    </dx:ASPxTextBox>
</div>
