let isFirstUpdateUploadFile = false;

function gvManageIssuanceOnRowDblClick(s, e) {
    s.ExpandDetailRow(e.visibleIndex);
}

function pcAddOnClosing(s, e) {
    ASPxClientEdit.ClearGroup('vgAdd');
    tbAddFile.ClearTokenCollection();
    clearPageSession();
}

function gvManageIssuanceToolbarItemClick(s, e) {
    let gridCurrentRowIndex = s.GetFocusedRowIndex();
    let id = s.GetRowKey(gridCurrentRowIndex);
    switch (e.item.name) {
        case 'btnAdd':
            pcAdd.Show();
            break;
        case 'btnUpdate':
            hdnUpdateId.Set('ID', id);
            pcUpdate.PerformCallback(id);
            break;
    }
}

function cpAddOnEndCallback(s, e) {
    if (s.cpAddResultType) {
        pcAdd.Hide();
        let isSuccess = s.cpAddResultType == 1;
        swal(isSuccess ? 'Success!' : 'Failed!', s.cpAddResultMessage, isSuccess ? 'success' : 'error')
            .then(() => {
                gvManageIssuance.Refresh();
            });
    }
}

function cpUpdateOnEndCallback(s, e) {
    if (s.cpUpdateResultType) {
        pcUpdate.Hide();
        let isSuccess = s.cpUpdateResultType == 1;
        swal(isSuccess ? 'Success!' : 'Failed!', s.cpUpdateResultMessage, isSuccess ? 'success' : 'error')
            .then(() => {
                gvManageIssuance.Refresh();
            });
    }
}

function ucAddFileOnFileUploadComplete(s, e) {
    tbAddFile.AddToken(e.callbackData);
}

function PreviewOnGetRowValues(val) {
    pcPreview.SetContentUrl(`preview.aspx?IssuanceId=${val}`);
    pcPreview.Show();
}

function DownloadOnGetRowValues(val) {
    window.open(`download.aspx?IssuanceId=${val}&DownloadTime=${new Date()}`, '_parent');
}

function ViewOnGetRowValues(val) {
    pcInfo.SetContentUrl(`gridviewinfo.aspx?IssuanceId=${val}`);
    pcInfo.Show();
}

function gvManageIssuanceCustomButtonClick(s, e) {
    switch (e.buttonID) {
        case 'btnPreview':
            s.GetRowValues(e.visibleIndex, 'ID', PreviewOnGetRowValues);
            break;
        case 'btnDownload':
            s.GetRowValues(e.visibleIndex, 'ID', DownloadOnGetRowValues);
            break;
        case 'btnView':
            s.GetRowValues(e.visibleIndex, 'ID', ViewOnGetRowValues);
            break;
    }
}

function txtAddReferenceNoValidation(s, e) {
    $.ajax({
        type: 'POST',
        url: 'manage.aspx/IsReferenceNoExist',
        async: true,
        dataType: 'json',
        contentType: 'application/json; charset=utf-8',
        data: "{ referenceNo: '" + s.GetText() + "'}",
        success: function (response) {
            if (response.d === true) {
                txtReferenceNoIsValid = false;
                s.SetIsValid(false);
                s.SetErrorText('Reference No. must be unique.');
            } else {
                txtReferenceNoIsValid = true;
            }
        }
    });
}

function txtAddTitleOnValidation(s, e) {
    $.ajax({
        type: 'POST',
        url: 'manage.aspx/IsTitleExist',
        async: true,
        dataType: 'json',
        contentType: 'application/json; charset=utf-8',
        data: "{ title: '" + s.GetText() + "'}",
        success: function (response) {
            if (response.d === true) {
                txtTitleIsValid = false;
                s.SetIsValid(false);
                s.SetErrorText('Title must be unique.');
            } else {
                txtTitleIsValid = true;
            }
        }
    });
}

function btnAddSubmitOnClick(s, e) {
    if (ASPxClientEdit.ValidateGroup('vgAdd') && txtReferenceNoIsValid) {
        cpAdd.PerformCallback();
    }
}

function btnUpdateSubmitOnClick(s, e) {
    if (ASPxClientEdit.ValidateGroup('vgUpdate')) {
        cpUpdate.PerformCallback();
    }
}

function pcUpdateOnEndCallback(s, e) {
    isFirstUpdateUploadFile = true;
    pcUpdate.Show();
}

function clearPageSession() {
    $.ajax({
        type: 'POST',
        url: 'manage.aspx/ClearPageSession',
        async: true,
        dataType: 'json',
        contentType: 'application/json; charset=utf-8',
        data: null,
        success: function () {
        }
    });
}

function pcUpdateOnClosing(s, e) {
    ASPxClientEdit.ClearGroup('vgUpdate');
    tbUpdateFile.ClearTokenCollection();
    clearPageSession();
}

function ucUpdateFileOnFileUploadComplete(s, e) {
    if (isFirstUpdateUploadFile) {
        tbUpdateFile.ClearTokenCollection();
        isFirstUpdateUploadFile = false;
    }
    tbUpdateFile.AddToken(e.callbackData);
}

var textSeparator = ";";

function getSelectedItemsText(items) {
    var texts = [];
    for (var i = 0; i < items.length; i++)
        texts.push(items[i].text);
    return texts.join(textSeparator);
}

function listboxAddDivisionsOnSelectedIndexChanged() {
    var selectedItems = listboxAddDivisions.GetSelectedItems();
    dropdownAddDivisions.SetText(getSelectedItemsText(selectedItems));
}

function listboxUpdateDivisionsOnSelectedIndexChanged() {
    var selectedItems = listboxUpdateDivisions.GetSelectedItems();
    dropdownUpdateDivisions.SetText(getSelectedItemsText(selectedItems));
}

function listboxUpdateDivisionsOnInit(s, e) {
    var selectedItems = listboxUpdateDivisions.GetSelectedItems();
    dropdownUpdateDivisions.SetText(getSelectedItemsText(selectedItems));
}

function listboxAddDivisionsOnInit() {
    var selectedItems = listboxAddDivisions.GetSelectedItems();
    dropdownAddDivisions.SetText(getSelectedItemsText(selectedItems));
}

function dropdownAddDivisionsOnTextChanged(s, e) {
    listboxAddDivisions.UnselectAll();
    var texts = s.GetText().split(textSeparator);
    var values = listBoxAddDivisionsOnGetValuesByTexts(texts);
    listboxAddDivisions.SelectValues(values);
    listboxAddDivisionsOnSelectedIndexChanged(); // for remove non-existing texts
}

function dropdownAddDivisionsOnDropDown(s, e) {
    listboxAddDivisions.UnselectAll();
    var texts = s.GetText().split(textSeparator);
    var values = listBoxAddDivisionsOnGetValuesByTexts(texts);
    listboxAddDivisions.SelectValues(values);
    listboxUpdateDivisionsOnSelectedIndexChanged(); // for remove non-existing texts
}

function dropdownUpdateDivisionsOnTextChanged(s, e) {
    listboxUpdateDivisions.UnselectAll();
    var texts = s.GetText().split(textSeparator);
    var values = listBoxUpdateDivisionsOnGetValuesByTexts(texts);
    listboxUpdateDivisions.SelectValues(values);
    listboxUpdateDivisionsOnSelectedIndexChanged(); // for remove non-existing texts
}

function dropdownUpdateDivisionsOnDropDown(s, e) {
    listboxUpdateDivisions.UnselectAll();
    var texts = s.GetText().split(textSeparator);
    var values = listBoxUpdateDivisionsOnGetValuesByTexts(texts);
    listboxUpdateDivisions.SelectValues(values);
    listboxAddDivisionsOnSelectedIndexChanged(); // for remove non-existing texts
}

function listBoxAddDivisionsOnGetValuesByTexts(texts) {
    var actualValues = [];
    var item;
    for (var i = 0; i < texts.length; i++) {
        item = listboxAddDivisions.FindItemByText(texts[i]);
        if (item != null)
            actualValues.push(item.value);
    }
    return actualValues;
}

function listBoxUpdateDivisionsOnGetValuesByTexts(texts) {
    var actualValues = [];
    var item;
    for (var i = 0; i < texts.length; i++) {
        item = listboxUpdateDivisions.FindItemByText(texts[i]);
        if (item != null)
            actualValues.push(item.value);
    }
    return actualValues;
}