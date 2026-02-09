function onCustomButtonClick(s, e) {
    s.GetRowValues(s.GetFocusedRowIndex(), 'REF_NO', onSetListGridView)
}

function onSetListGridView(value) {
    document.getElementById('hiddenReferenceNo').value = value;
    popupPassword.Show();
}

function onSuccessConfirmPassword(s, e) {
    cbGvListPage.PerformCallback();
}

function endCallbackGvListPage(s, e) {
    if (s.cpType) {
        if (s.cpType === 'DB') {
            popupPassword.Hide();
            var isSuccess = s.cpResponseStatus === 'SUCCESS'
            swal(isSuccess ? 'Success!' : 'Failed!', s.cpResponseMessage, isSuccess ? 'success' : 'error')
                .then(() => {
                    if (isSuccess) {
                        txtConfirmPW.SetText("");
                        gvListPage.Refresh();
                    }
                });
        }
    }
    else {
        popupPassword.Hide();
        swal('Failed!', "Something went wrong. Please try again later", 'error')
            .then(() => {
                txtConfirmPW.SetText("");
                gvListPage.Refresh();
            });
    }
}