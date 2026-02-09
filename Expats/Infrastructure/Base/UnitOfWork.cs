using APIHUB_CORE.Infrastructure.Interface;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace APIHUB_CORE.Infrastructure.Base
{
    public class UnitOfWork : IUnitofWork
    {

        public Guid Id => _id;

        public OracleConnection Connection => _connection;

        public IDbTransaction Transaction => _transaction;

        OracleConnection _connection;
        IDbTransaction _transaction;
        Guid _id = Guid.Empty;


        public UnitOfWork(OracleConnection connection)
        {
            _id = Guid.NewGuid();
            _connection = connection;
        }



        public void Begin()
        {
            _transaction = _connection.BeginTransaction();
        }

        public void Commit()
        {
            _transaction.Commit();
            Dispose();
        }

        public void Rollback()
        {
            _transaction.Rollback();
            Dispose();
        }

        public void Dispose()
        {
            if (_transaction != null)
                _transaction.Dispose();

            _transaction = null;
        }
    }
}

