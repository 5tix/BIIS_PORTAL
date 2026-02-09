using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;
using BIIS_PORTAL.bi_ims.Models;
using Dapper;

namespace BIIS_PORTAL.bi_ims.Repositories
{
    public class IssuancesDivisionsRepository : BaseRepository
    {
        public static async Task DeleteByIssuanceIdAsync(string issuanceId)
        {
            await WithConnectionAsync(async connection =>
                await connection.ExecuteAsync("DELETE FROM ISSUANCES_DIVISIONS WHERE ISSUANCE_ID = :ISSUANCE_ID",
                    new { ISSUANCE_ID = issuanceId }));
        }

        public static async Task<IssuancesDivisions> GetByDivisionIdAsync(string divisionId)
        {
            return await WithConnectionAsync(async connection =>
                await connection.QueryFirstOrDefaultAsync<IssuancesDivisions>(
                    "SELECT * FROM ISSUANCES_DIVISIONS WHERE DIVISION_ID = :DIVISION_ID AND DELETED_AT IS NULL",
                    new { DIVISION_ID = divisionId }));
        }

        public static async Task BulkInsertAsync(List<IssuancesDivisions> model)
        {
            await WithConnectionAsync(async connection => await connection.ExecuteAsync("INSERT INTO ISSUANCES_DIVISIONS (ISSUANCE_ID, DIVISION_ID, CREATED_BY, CREATED_AT) VALUES (:ISSUANCE_ID, :DIVISION_ID, :CREATED_BY, :CREATED_AT)", model));
        }

        public static async Task InsertAsync(IssuancesDivisions model)
        {
            await WithConnectionAsync(async connection => await connection.ExecuteAsync("INSERT INTO ISSUANCES_DIVISIONS (ISSUANCE_ID, DIVISION_ID, CREATED_BY, CREATED_AT) VALUES (:ISSUANCE_ID, :DIVISION_ID, :CREATED_BY, :CREATED_AT)", model));
        }

        public static async Task<IEnumerable<IssuancesDivisions>> GetAllAsync(string issuanceId)
        {
            return await WithConnectionAsync(async connection =>
                await connection.QueryAsync<IssuancesDivisions, DivisionCluster, IssuancesDivisions>(
                    "SELECT * FROM ISSUANCES_DIVISIONS A INNER JOIN BI_ASIS.DIVISION_CLUSTER B ON A.DIVISION_ID = B.ID WHERE A.ISSUANCE_ID = :ISSUANCE_ID AND A.DELETED_AT IS NULL",
                    (issuancesDivisions, divisionCluster) =>
                    {
                        issuancesDivisions.DivisionCluster = divisionCluster;
                        return issuancesDivisions;
                    }, new { ISSUANCE_ID = issuanceId }));
        }


        public static async Task<IEnumerable<IssuancesDivisions>> GetAllByDivisionIdAsync(string divisionId)
        {
            return await WithConnectionAsync(async connection =>
            {
                return await connection.QueryAsync<IssuancesDivisions, Issuances, IssuancesDivisions>(
                    "SELECT A.*, B.ID, B.REFERENCE_NO, B.TITLE, B.DOCUMENT_TYPE, B.DATE_EFFECTIVITY, B.ATTACHMENT_FILE_NAME, B.ATTACHMENT_FILE_TYPE, B.STATUS, B.CREATED_BY, B.USER_ID, B.DATE_CREATED FROM ISSUANCES_DIVISIONS A INNER JOIN ISSUANCES B ON A.ISSUANCE_ID = B.ID WHERE A.DIVISION_ID = :DIVISION_ID",
                    (issuancesDivisions, issuances) =>
                    {
                        issuancesDivisions.Issuances = issuances;
                        return issuancesDivisions;
                    }, new { DIVISION_ID = divisionId });
            });
        }
    }
}