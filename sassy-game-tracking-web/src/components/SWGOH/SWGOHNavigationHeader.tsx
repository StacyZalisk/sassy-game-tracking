import { useState } from 'react'
import { useNavigate } from 'react-router'
import Button from '@mui/material/Button';
import Menu from '@mui/material/Menu';
import MenuItem from '@mui/material/MenuItem';
import '@src/styles/SWGOH.css'

// The different menu types present in the SWGOH header
enum menuTypes {
    character = "character",
    journey = "journey",
    territoryBattles = "territory_battles",
    conquest = "conquest",
    tools = "tools"
}

// A navigation header to display across the top of all SWGOH pages
export default function SWGOHNavigationHeader() {
    let navigate = useNavigate();

    // State variables for differente menu item anchors
    const [characterAnchorEl, setCharacterAnchorEl] = useState<null | HTMLElement>(null);

    // Universal event to navigate to a page
    const navigateToPage = (route: string, menu: menuTypes) => {
        // Close the menu  
        closeMenu(menu);

        // Navigate to the page provided
        navigate(route);
    }
 
    // Universal event to open a menu, uses menuType to select which menu to open
    const openMenu = (menuType: menuTypes, event: React.MouseEvent<HTMLButtonElement>) => {
        switch (menuType) {
            case menuTypes.character:
                setCharacterAnchorEl(event.currentTarget);
        }
    };

    // Universal event to close a menu, uses MenuType to select menu to close
    const closeMenu = (menuType: menuTypes) => {
        switch (menuType) {
            case menuTypes.character:
            setCharacterAnchorEl(null);
        }
    };

    return (
        <>
            <div className="navigation-header">
                <Button onClick={() => navigate("/")}>Site Home</Button>
                <Button onClick={() => navigate("/swgoh")}>SWGOH Home</Button>
                {/* Character Menu & Button */}
                <Button 
                    onClick={(event) => openMenu(menuTypes.character, event)}>
                    Characters
                </Button>
                <Menu
                    id="basic-menu"
                    anchorEl={characterAnchorEl}
                    open={Boolean(characterAnchorEl)}
                    onClose={() => closeMenu(menuTypes.character)}
                    slotProps={{
                    list: {
                        'aria-labelledby': 'basic-button',
                    },
                    }}>
                    <MenuItem onClick={() => navigateToPage("/swgoh/characters", menuTypes.character)}>All Characters</MenuItem>
                </Menu>
                {/* Journey Menu & Button */}
                <Button>Journey</Button>
                {/* TB Menu & Button */}
                <Button>Territory Battles</Button>
                {/* Conquest Menu & Button */}
                <Button>Conquest</Button>
                {/* Tools Menu & Button */}
                <Button>Tools</Button>
            </div>
        </>
    )
}
