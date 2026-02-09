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

namespace BIIS_PORTAL.bi_bsi.Helper
{
    public class Transaction : ConnectionString
    {
        private IDbConnection _connection;
        private IDbTransaction _transaction;
        private bool disposedValue;

        public async Task StartTransaction()
        {
            _connection = GetConnection();
            _connection.Open();
            _transaction = _connection.BeginTransaction();
        }
        public async Task CommitTransaction()
        {
            _transaction?.Commit();
            _transaction?.Dispose();
            _connection?.Close();
        }
        public async Task RollBackTransaction()
        {
            _transaction?.Rollback();
        }
        public IDbConnection trconnection { get => _connection; }
        public IDbConnection dbConnection => _connection = GetConnection();
        public IDbConnection vimsConnection => _connection = GetVimbsConnections();
    }
}