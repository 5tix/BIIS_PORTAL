using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Threading;
using System.Threading.Tasks;
using BIIS_PORTAL.bi_bsi.Model;

namespace BIIS_PORTAL.bi_bsi.Contract
{
    interface IMenuCommand : IDisposable
    {
        Task<IEnumerable<FileModel>> GetFileInformation(string folderID);
        Task<FileModel> GetDocumentInformation(string fileID);
        Task<FolderModel> GetFolderInformation(string folderID);
        Task<int> AddFolderAsync(FolderModel folderModel);
        Task<int> AddFileAsync(List<FileModel> fileModel);
        Task<int> DeletFolderAsync(string folderID);
    }
}