using Microsoft.EntityFrameworkCore.Metadata.Builders;
using System.ComponentModel.DataAnnotations.Schema;

namespace sassyGameTracking.Data.Models.SWGOH
{
    /**
     * A class representing basic SWGOH character data
     */
    [Table("characters")]
    public class Character
    {
        /**
         * The ID of the character
         */
        [Column("character_id")]
        public int CharacterId { get; set; }

        /**
         * The name of the character
         */
        [Column("name")]
        public required string Name { get; set; }

        /**
         * The alignment of the character
         */
        [Column("alignment")]
        public required string Alignment { get; set; }

        /**
         * The role of the character
         */
        [Column("role")]
        public required string Role { get; set; }

        /**
         * The shard farm type of the character
         */
        [Column("shard_farm_type")]
        public required string ShardType { get; set; }
    }
}
