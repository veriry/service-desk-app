using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace HelpDesk.Core.Domain
{
    public class TicketFilter
    {
        public Status? Status { get; set; }
        public Priority? Priority { get; set; }
        public int? AssigneeId { get; set; }
        public DateTimeOffset? CreatedFrom { get; set; }
        public DateTimeOffset? CreatedTo { get; set; }
    }
}
