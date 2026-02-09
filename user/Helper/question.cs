using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.personal_record.Helper
{
    public class question
    {
        public string Question1() {
            return "Please select all that apply that you have experienced in the last 14 days.";
        }
        public string Question2() {
            return "Have you ever come in close contact to a person with fever, cough, colds and sore throat or provide direct care to COVID-19 patient in the last 14 days?";
        }
        public string Question3() {
            return "Do you have any history of illness (ex. Diabetes, hypertension, heart and lung problems, etc.)?";
        }
        public string Remarks() {
            return "If yes, please specify:";
        }

    }
}