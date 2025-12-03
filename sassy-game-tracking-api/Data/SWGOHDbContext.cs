using Microsoft.EntityFrameworkCore;
using sassyGameTracking.Data.Models.SWGOH;
using System;

namespace sassyGameTracking.Data
{
    public class SWGOHDbContext:DbContext
    {
        public SWGOHDbContext(DbContextOptions<SWGOHDbContext> options) : base(options)
        {
        }

        public DbSet<Character> characters { get; set; }
        public DbSet<TerritoryBattleTypes> territory_battles { get; set; }        
    }
}
