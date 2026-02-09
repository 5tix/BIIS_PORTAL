using System.ComponentModel.DataAnnotations.Schema;
using System.ComponentModel.DataAnnotations;
using System.Data;
using System.Reflection;
using System.Text;
using APIHUB_CORE.Infrastructure.Interface;
using Dapper;
using static Dapper.SqlMapper;

namespace APIHUB_CORE.Infrastructure.Base
{
    public class BaseRepository<T> : IBaseRepository<T> where T : class
    {
        public IUnitofWork UnitOfWork { get; private set; }
        
        public BaseRepository(IUnitofWork unitofWork)
        {
            UnitOfWork = unitofWork;
        }

        public async Task<bool> Add(T entity)
        {
            int rowsEffected = 0;

            string tableName = GetTableName();
            string columns = GetColumns();
            string properties = GetPropertyNames();
            string query = $"INSERT INTO {tableName} ({columns}) VALUES ({properties})";
            
            rowsEffected = await UnitOfWork.Connection.ExecuteAsync(query, entity, transaction: UnitOfWork.Transaction);


            return rowsEffected > 0;
        }

        public async Task<bool> AddMany(IEnumerable<T> entities)
        {
            int rowsEffected = 0;
            string tableName = GetTableName();
            string columns = GetColumns();
            string properties = GetPropertyNames();
            string query = $"INSERT INTO {tableName} ({columns}) VALUES ({properties})";

            rowsEffected = await UnitOfWork.Connection.ExecuteAsync(query, entities, transaction: UnitOfWork.Transaction);


            return rowsEffected > 0;

        }

        public async Task<bool> Update(T entity)
        {
            int rowsEffected = 0;
            string tableName = GetTableName();
            string keyColumn = GetKeyColumnName();
            string keyProperty = GetKeyPropertyName();

            StringBuilder query = new StringBuilder();
            query.Append($"UPDATE {tableName} SET ");

            foreach (var property in GetProperties(true))
            {
                var columnAttr = property.GetCustomAttribute<ColumnAttribute>();

                string propertyName = property.Name;
                string columnName = columnAttr.Name;

                query.Append($"{columnName} = {propertyName},");
            }

            query.Remove(query.Length - 1, 1);

            query.Append($" WHERE {keyColumn} = @{keyProperty}");

            rowsEffected = await UnitOfWork.Connection.ExecuteAsync(query.ToString(), entity, transaction: UnitOfWork.Transaction);


            return rowsEffected > 0 ? true : false;
        }
        public Task<int> Update(T entity, string[] columns)
        {
            string keyColumn = GetKeyColumnName();
            string keyProperty = GetKeyPropertyName();
            string tableName = GetTableName();

            StringBuilder query = new StringBuilder();
            query.Append($"UPDATE {tableName} SET ");
            foreach (var col in columns)
            {
                query.Append($"{col} = @{col},");
            }
            query.Remove(query.Length - 1, 1);
            query.Append($" WHERE {keyColumn} = @{keyProperty}");

            return UnitOfWork.Connection.ExecuteAsync(query.ToString(), entity, transaction: UnitOfWork.Transaction);



        }
        public async Task<bool> Delete(T entity)
        {
            int rowsEffected = 0;

            string tableName = GetTableName();
            string keyColumn = GetKeyColumnName();
            string keyProperty = GetKeyPropertyName();
            string query = $"DELETE FROM {tableName} WHERE {keyColumn} = @{keyProperty}";

            rowsEffected = await UnitOfWork.Connection.ExecuteAsync(query, entity, transaction: UnitOfWork.Transaction);


            return rowsEffected > 0 ? true : false;
        }

        public async Task<IEnumerable<T>> GetAll()
        {
            IEnumerable<T> result = null;
            try
            {
                string tableName = GetTableName();
                string query = $"SELECT * FROM {tableName}";

                result = await UnitOfWork.Connection.QueryAsync<T>(query);
            }
            catch (Exception ex) { }

            return result;
        }

        public async Task<T> GetById(string Id)
        {
            IEnumerable<T> result = null;
            try
            {
                string tableName = GetTableName();
                string keyColumn = GetKeyColumnName();
                string query = $"SELECT * FROM {tableName} WHERE {keyColumn} = '{Id}'";

                result = await UnitOfWork.Connection.QueryAsync<T>(query);
            }
            catch (Exception ex) { }

            return result.FirstOrDefault();
        }

        public async Task<List<T>> GetByColumnValue(string columnName, string value)
        {
            IEnumerable<T> result = null;
            try
            {
                string tableName = GetTableName();
                
                string query = $"SELECT * FROM {tableName} WHERE {columnName} = '{value}'";

                result = await UnitOfWork.Connection.QueryAsync<T>(query);
            }
            catch (Exception ex) { }

            return result.ToList();
        }

        #region internal

        private string GetTableName()
        {
            string tableName = "";
            var type = typeof(T);
            var tableAttr = type.GetCustomAttribute<TableAttribute>();
            if (tableAttr != null)
            {
                tableName = tableAttr.Name;
                return tableName;
            }

            return type.Name + "s";
        }

        protected static string GetKeyColumnName()
        {
            PropertyInfo[] properties = typeof(T).GetProperties();

            foreach (PropertyInfo property in properties)
            {
                object[] keyAttributes = property.GetCustomAttributes(typeof(KeyAttribute), true);

                if (keyAttributes != null && keyAttributes.Length > 0)
                {
                    object[] columnAttributes = property.GetCustomAttributes(typeof(ColumnAttribute), true);

                    if (columnAttributes != null && columnAttributes.Length > 0)
                    {
                        ColumnAttribute columnAttribute = (ColumnAttribute)columnAttributes[0];
                        return columnAttribute.Name;
                    }
                    else
                    {
                        return property.Name;
                    }
                }
            }

            return null;
        }

        protected string GetColumns(bool excludeKey = false)
        {
            var type = typeof(T);
            var columns = string.Join(", ", type.GetProperties()
                .Where(p => !excludeKey || !p.IsDefined(typeof(KeyAttribute)))
                .Select(p =>
                {
                    var columnAttr = p.GetCustomAttribute<ColumnAttribute>();
                    return columnAttr != null ? columnAttr.Name : p.Name;
                }));

            return columns;
        }

        protected string GetPropertyNames(bool excludeKey = false)
        {
            var properties = typeof(T).GetProperties()
                .Where(p => !excludeKey || p.GetCustomAttribute<KeyAttribute>() == null);

            var values = string.Join(", ", properties.Select(p =>
            {
                return $":{p.Name}";
            }));

            return values;
        }

        protected IEnumerable<PropertyInfo> GetProperties(bool excludeKey = false)
        {
            var properties = typeof(T).GetProperties()
                .Where(p => !excludeKey || p.GetCustomAttribute<KeyAttribute>() == null);

            return properties;
        }

        protected string GetKeyPropertyName()
        {
            var properties = typeof(T).GetProperties()
                .Where(p => p.GetCustomAttribute<KeyAttribute>() != null);

            if (properties.Any())
            {
                return properties.FirstOrDefault().Name;
            }

            return null;
        }

        #endregion

    }
}
