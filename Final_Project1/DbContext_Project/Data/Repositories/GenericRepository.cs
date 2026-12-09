using System;
using System.Collections.Generic;
using System.Text;
using DbContext_Project.Interfaces;
using DbContext_Project.Models;
using Microsoft.EntityFrameworkCore;

namespace DbContext_Project.Repositories
{
    public class GenericRepository<T> : IGenericRepository<T> where T : BaseEntity
    {
        protected readonly App_DbContext _db;

        public GenericRepository(App_DbContext db)
        {
            _db = db;
        }

        public async Task<List<T>> GetAll()
        {
            return await _db.Set<T>().ToListAsync();
        }

        public async Task<T?> GetById(int id)
        {
            return await _db.Set<T>().FindAsync(id);
        }

        public async Task Add(T entity)
        {
            await _db.Set<T>().AddAsync(entity);
            await _db.SaveChangesAsync();
        }

        public async Task Update(T entity)
        {
            _db.Set<T>().Update(entity);
            await _db.SaveChangesAsync();
        }

        public async Task Delete(T entity)
        {
            _db.Set<T>().Remove(entity);
            await _db.SaveChangesAsync();
        }
    }
}