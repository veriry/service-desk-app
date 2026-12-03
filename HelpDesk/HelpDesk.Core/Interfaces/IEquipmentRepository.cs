using HelpDesk.Core.Domain;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace HelpDesk.Core.Interfaces
{
    public interface IEquipmentRepository
    {
        // Мягко удалённое не возвращается (null).
        Task<Equipment?> GetByIdAsync(int id);

        // Всё оборудование, кроме мягко удалённого.
        Task<List<Equipment>> GetAllAsync();
    }
}
