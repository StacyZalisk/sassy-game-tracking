import { useNavigate } from 'react-router'
import SWGOHNavigationHeader from '@components/SWGOH/SWGOHNavigationHeader';
import '@styles/SWGOH.css'

// Homepage for the SWGOH application
export default function SWGOHHome() {
    let navigate = useNavigate();

    return (
        <>
            <SWGOHNavigationHeader />
            <div className="page-content">
                <h1>SWGOH Tracking</h1>
                <div className="dippy-lightsabers">
                    <div className="blue-saber">
                        <div className="hilt"></div>
                        <div className="blade"></div>
                    </div>
                    <div className="red-saber">
                        <div className="blade"></div>
                        <div className="hilt"></div>
                    </div>
                </div>
                <button onClick={() => navigate("/")}>To Home Page</button>
            </div>
        </>
    )
}