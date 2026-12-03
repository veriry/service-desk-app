using HelpDesk.Core.Domain;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace HelpDesk.Core.Interfaces
{
    public interface ITicketRepository
    {
        // Заявка вместе с историей статусов. Null, если не найдена.
        Task<Ticket?> GetByIdAsync(int id);

        // Список по фильтру (пустой фильтр — все заявки), с историей статусов.
        Task<List<Ticket>> GetListAsync(TicketFilter filter);

        // Сохраняет заявку и её начальную запись истории в одной транзакции.
        // Возвращает Id заявки.
        Task<int> CreateAsync(Ticket ticket);

        // Обновляет поля заявки (исполнитель, заголовок, описание).
        Task UpdateAsync(Ticket ticket);

        // Меняет статус и пишет переход в историю — в одной транзакции (A4).
        Task ChangeStatusAsync(Ticket ticket, StatusHistoryEntry historyEntry);

        // Сколько у исполнителя заявок, которые ещё не закрыты.
        Task<int> CountUnclosedByAssigneeAsync(int employeeId);
    }
}
