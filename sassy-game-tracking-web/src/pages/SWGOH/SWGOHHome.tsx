import { useNavigate } from 'react-router'
import '@src/styles/SWGOH.css'

// Homepage for the SWGOH application
export default function SWGOHHome() {
    let navigate = useNavigate();

    return (
        <>
            <h1>SWGOH Tracking</h1>
            <div className="dippy-lightsabers"></div>
            <button onClick={() => navigate("/")}>To Home Page</button>
        </>
    )
}