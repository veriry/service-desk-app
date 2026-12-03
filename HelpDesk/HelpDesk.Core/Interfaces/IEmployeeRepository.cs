using HelpDesk.Core.Domain;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace HelpDesk.Core.Interfaces
{
    public interface IEmployeeRepository
    {
        // Мягко удалённые не возвращаются (null).
        Task<Employee?> GetByIdAsync(int id);

        // Все сотрудники, кроме мягко удалённых.
        Task<List<Employee>> GetAllAsync();

        // Помечает сотрудника is_deleted = true, в транзакции.
        Task SoftDeleteAsync(int id);
    }
}
