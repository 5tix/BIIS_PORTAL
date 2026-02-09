using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;
using BIIS_PORTAL.bi_ims.Models;
using Dapper;
using DevExpress.XtraCharts;

namespace BIIS_PORTAL.bi_ims.Repositories
{
    public class IssuancesRepository : BaseRepository
    {
        public static async Task<IEnumerable<Issuances>> GetAllAsync()
        {
            return await WithConnectionAsync(async connection =>
                await connection.QueryAsync<Issuances>("SELECT ID, REFERENCE_NO, TITLE, DOCUMENT_TYPE, DATE_EFFECTIVITY, ATTACHMENT_FILE_NAME, ATTACHMENT_FILE_TYPE, STATUS, CREATED_BY, USER_ID, DATE_CREATED FROM ISSUANCES WHERE IS_DELETED = 0"));
        }

        public static async Task InsertAsync(Issuances model)
        {
            await WithConnectionAsync(async connection => await connection.ExecuteAsync(
                "INSERT INTO ISSUANCES (ID, REFERENCE_NO, TITLE, DOCUMENT_TYPE, DATE_EFFECTIVITY, ATTACHMENT_FILE, ATTACHMENT_FILE_NAME, ATTACHMENT_FILE_TYPE, STATUS, CREATED_BY, USER_ID) VALUES (:ID, :REFERENCE_NO, UPPER(:TITLE), :DOCUMENT_TYPE, :DATE_EFFECTIVITY, :ATTACHMENT_FILE, :ATTACHMENT_FILE_NAME, :ATTACHMENT_FILE_TYPE, :STATUS, :CREATED_BY, :USER_ID)",
                model));
        }

        public static async Task UpdateAsync(Issuances model)
        {
            await WithConnectionAsync(async connection => await connection.ExecuteAsync(
                "UPDATE ISSUANCES SET REFERENCE_NO = :REFERENCE_NO, TITLE = UPPER(:TITLE), DOCUMENT_TYPE = UPPER(:DOCUMENT_TYPE), DATE_EFFECTIVITY = :DATE_EFFECTIVITY, ATTACHMENT_FILE = :ATTACHMENT_FILE, ATTACHMENT_FILE_NAME = :ATTACHMENT_FILE_NAME, ATTACHMENT_FILE_TYPE = :ATTACHMENT_FILE_TYPE, STATUS = :STATUS, LOCKFIELD_VER = LOCKFIELD_VER + 1, UPDATED_BY = :UPDATED_BY, UPDATED_AT = :UPDATED_AT WHERE ID = :ID AND LOCKFIELD_VER = :LOCKFIELD_VER",
                model));
        }

        public static async Task<Issuances> GetAsync(string id)
        {
            return await WithConnectionAsync(async connection => await connection.QueryFirstOrDefaultAsync<Issuances>("SELECT * FROM ISSUANCES WHERE ID = :ID",
                    new { ID = id }));
        }

        public static async Task<bool> IsTitleExistAsync(string title)
        {
            return await WithConnectionAsync(async connection =>
                await connection.ExecuteScalarAsync<bool>(
                    "SELECT COUNT(1) FROM ISSUANCES WHERE TITLE = :TITLE AND IS_DELETED = 0", new { TITLE = title }));
        }

        public static async Task<bool> IsReferenceNoExistAsync(string referenceNo)
        {
            return await WithConnectionAsync(async connection =>
                await connection.ExecuteScalarAsync<bool>(
                    "SELECT COUNT(1) FROM ISSUANCES WHERE REFERENCE_NO = :REFERENCE_NO AND IS_DELETED = 0", new { REFERENCE_NO = referenceNo }));
        }
    }
}