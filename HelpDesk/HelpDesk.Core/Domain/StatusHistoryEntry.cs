using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace HelpDesk.Core.Domain
{
    public class StatusHistoryEntry
    {
        public int Id { get; set; }
        public int TicketId { get; set; }

        // Null — первая запись при создании заявки.
        public Status? FromStatus { get; set; }

        public Status ToStatus { get; set; }
        public DateTimeOffset ChangedAt { get; set; }
        public int ChangedById { get; set; }
    }
}
