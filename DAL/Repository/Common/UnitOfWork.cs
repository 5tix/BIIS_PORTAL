using BIIS_PORTAL.DAL.Interface.Common;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.DAL.Repository.Common
{
  
    public class UnitOfWork : IUnitOfWork, IDisposable
    {
     
        Guid _id = Guid.Empty;
        OracleConnection _connection;
        OracleTransaction _transaction;

        public Guid Id => _id;
        public OracleConnection Connection => _connection;
        public OracleTransaction Transaction => _transaction;


        public UnitOfWork(string connStr)
        {
            _id = Guid.NewGuid();
            _connection = new OracleConnection(connStr);
        }


        /// <summary>
        /// Begin transaction will explicitly open database connection and start database transaction.
        /// </summary>
        public void BeginTransaction()
        {
            _connection.Open();
            _transaction = _connection.BeginTransaction();
        }

        /// <summary>
        /// Commit transaction
        /// </summary>
        public void CommitTransaction()
        {
            _transaction.Commit();
        }

        /// <summary>
        /// Rollback transaction
        /// </summary>
        public void RollbackTransaction()
        {
            _transaction.Rollback();
        }

        public void Dispose()
        {
            if (_transaction != null)
            {
                _transaction.Dispose();
                _transaction = null;
            }
                
            if(_connection != null)
            {
                _connection.Close();
                _connection.Dispose();
                _connection = null;
            }
        }

        /// <summary>
        /// Manually open database connection
        /// </summary>
        public void Open()
        {
            _connection.Open();
        }

      
    }


  

}