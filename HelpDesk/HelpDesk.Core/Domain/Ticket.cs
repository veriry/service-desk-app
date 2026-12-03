using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace HelpDesk.Core.Domain
{
    public class Ticket
    {
        public int Id { get; set; }
        public int AuthorId { get; set; }
        public int EquipmentId { get; set; }
        public string Title { get; set; } = string.Empty;
        public string Description { get; set; } = string.Empty;
        public Priority Priority { get; set; } = Priority.Normal;
        public Status Status { get; set; } = Status.New;
        public DateTimeOffset CreatedAt { get; set; }

        // Null — исполнитель пока не назначен.
        public int? AssigneeId { get; set; }

        // Задача B4: ticket.StatusHistory.Count
        public List<StatusHistoryEntry> StatusHistory { get; set; } = new();
    }
}
