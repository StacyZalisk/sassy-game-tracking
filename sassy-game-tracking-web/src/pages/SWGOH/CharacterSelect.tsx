import { useQuery } from '@tanstack/react-query'
import {SWGOHCharacterService} from '@data/SWGOH/SWGOHCharacterService';
import SWGOHNavigationHeader from '@components/SWGOH/SWGOHNavigationHeader';
import '@styles/SWGOH.css'

export default function CharacterHome() {

    // Fetch the names of all characters
    const {error: error, data: data, isPending: loading} = useQuery<string[]>({
        queryKey:['/swgoh/characters/list'],
        queryFn: () => SWGOHCharacterService.getCharacters()
    });

    // Create an object with a button for each character
    const characterList = data?.map(name => <div className='character-name-item'>{name}</div>);

    return (
        <>
            <SWGOHNavigationHeader />
            <h1>All Characters</h1>
            { loading &&
                <div>Loading.....</div>
            }
            { !error && data && 
                <div>
                    <h2>Click on a character name to see that character's details</h2>
                    <div className='character-list'>
                        {characterList}
                    </div>
                </div>
            }
        </>
    )
}