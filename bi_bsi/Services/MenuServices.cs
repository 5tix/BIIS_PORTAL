using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Threading.Tasks;
using Dapper;
using Dapper.Oracle;
using Oracle.ManagedDataAccess.Client;
using BIIS_PORTAL.bi_bsi.Contract;
using BIIS_PORTAL.bi_bsi.Helper;
using System.Data;
using BIIS_PORTAL.bi_bsi.Model;

namespace BIIS_PORTAL.bi_bsi.Services
{
    public class MenuServices : Transaction, IMenuCommand
    {
        public async Task<int> AddFileAsync(List<FileModel> fileModel)
        {
            return await dbConnection.ExecuteAsync("INSERT INTO FILE_LIST(FOLDER_ID, FILE_NAME, REMARKS, FILE_TYPE, FILE_BLOB, UP_UID, UP_NAME) VALUES (:FOLDER_ID, :FILE_NAME, :REMARKS, :FILE_TYPE, :FILE_BLOB, :UP_UID, :UP_NAME)", fileModel);
        }
        public async Task<int> AddFolderAsync(FolderModel folderModel)
        {
            return await dbConnection.ExecuteAsync("INSERT INTO FOLDER_LIST(FOLDER_NAME, UP_UID, UP_NAME) VALUES (:FOLDER_NAME, :UP_UID, :UP_NAME)", folderModel);
        }
        public async Task<int> DeletFolderAsync(string folderID)
        {
            return await dbConnection.ExecuteAsync("UPDATE FOLDER_LIST SET ISDELETED = 1 WHERE (ID = :ID)", new { ID = folderID });
        }
        public async Task<FileModel> GetDocumentInformation(string fileID)
        {
            return await dbConnection.QuerySingleOrDefaultAsync<FileModel>(sql: "SELECT ID,FILE_BLOB,FILE_TYPE,FILE_NAME FROM FILE_LIST WHERE (ID = :ID)", new { ID = fileID });
        }
        public async Task<IEnumerable<FileModel>> GetFileInformation(string folderID)
        {
            return await dbConnection.QueryAsync<FileModel>(sql: "SELECT * FROM FILE_LIST WHERE (FOLDER_ID = :FOLDER_ID) ORDER BY UP_DATE DESC", new { FOLDER_ID = folderID });
        }
        public async Task<FolderModel> GetFolderInformation(string folderID)
        {
            return await dbConnection.QuerySingleOrDefaultAsync<FolderModel>(sql: "SELECT * FROM FOLDER_LIST WHERE (ID = :ID)", new { ID = folderID });
        }
        public void Dispose()
        {
            dbConnection.Close();
        }
    }
}