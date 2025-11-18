using Microsoft.EntityFrameworkCore;
using sassy_game_tracking_api.Data.Models;
using System;

namespace sassy_game_tracking_api.Data
{
    public class SWGOHDbContext:DbContext
    {
        public SWGOHDbContext(DbContextOptions<SWGOHDbContext> options) : base(options)
        {
        }

        public DbSet<TerritoryBattleTypes> territory_battles { get; set; }
    }
}
