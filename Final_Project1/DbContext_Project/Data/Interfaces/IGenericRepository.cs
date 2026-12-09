using System;
using System.Collections.Generic;
using System.Text;
using DbContext_Project.Models;

namespace DbContext_Project.Interfaces
{
    public interface IGenericRepository<T> where T : BaseEntity
    {
        Task<List<T>> GetAll();
        Task<T?> GetById(int id);
        Task Add(T entity);
        Task Update(T entity);
        Task Delete(T entity);
    }
}