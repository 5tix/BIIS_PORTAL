using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.DAL.Interface.Common
{
    public interface IUnitOfWork : IDisposable
    {
        Guid Id { get; }
        OracleConnection Connection { get; }
        OracleTransaction Transaction { get; }
        void Open();
        void BeginTransaction();
        void CommitTransaction();
        void RollbackTransaction();
    }
}