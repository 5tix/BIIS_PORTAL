using System;

namespace BIIS_PORTAL._1Public
{
    public static class Module1
    {
        public static String errorMessageHelper(string errorMessage, string helpMessage)
        {
            return string.Format("{0} - {1}", errorMessage, helpMessage);
        }
        public static String strToUpNATrim(object val)
        {
            if (val == null)
                return "";
            string str = val.ToString().ToUpper().Trim();
            return (str == "NA" || str == "N/A") ? "" : str;
        }
        public static String strToLowNATrim(object val)
        {
            if (val == null)
                return "";
            string str = val.ToString().ToLower().Trim();
            return (str == "na" || str == "n/a") ? "" : str;
        }
        public static String strNATrim(object val)
        {
            if (val == null)
                return "";
            string str = val.ToString().Trim();
            return (str.ToLower() == "na" || str.ToLower() == "n/a") ? "" : str;
        }
    }
}