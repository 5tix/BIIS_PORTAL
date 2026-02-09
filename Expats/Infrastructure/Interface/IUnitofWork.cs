using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace APIHUB_CORE.Infrastructure.Interface
{
    public interface IUnitofWork : IDisposable
    {
        Guid Id { get; }
        OracleConnection Connection { get; }
        IDbTransaction Transaction { get; }
        void Begin();
        void Commit();
        void Rollback();
    }
}
