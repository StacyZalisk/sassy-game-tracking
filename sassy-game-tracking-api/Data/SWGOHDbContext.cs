using Microsoft.EntityFrameworkCore;
using SassyGameTracking.Data.Models.SWGOH;
using System;

namespace SassyGameTracking.Data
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
