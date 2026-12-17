import { useNavigate } from 'react-router'
import '@styles/SWGOH.css'

// Homepage for the DDV application
export default function DDVHome() {
    let navigate = useNavigate();

    return (
        <>
            <div className="page-content">
                <h1>Disney Dreamlight Valley Tracking</h1>
                <button onClick={() => navigate("/")}>To Home Page</button>
            </div>
        </>
    )
}