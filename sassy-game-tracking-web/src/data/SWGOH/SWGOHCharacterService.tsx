export const SWGOHCharacterService = {
    
    async getCharacters() {
        const results = await fetch(`http://localhost:1994/swgoh/characters/list`)
        return await results.json();
    }
}