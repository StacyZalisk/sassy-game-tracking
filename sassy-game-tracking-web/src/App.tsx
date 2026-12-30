import { useNavigate } from 'react-router'
import './App.css'

// The home page for the tracking app
// Allows navigation between the different app area
export default function App() {

  let navigate = useNavigate();

  return (
    <>
      <div className="page-content">
        <h1>Welcome to Sassy's Game Tracking!</h1>
        <div>Click a button to navigate to that game's tracking site</div>
        <div className="site-selector-container">
          <button className="site-selector-button" onClick={() => navigate("/test")}>To Test Page</button>
          <button className="site-selector-button" onClick={() => navigate("/swgoh")}>To SWGOH</button>
          <button className="site-selector-button" onClick={() => navigate("/ddv")}>To DDV</button>
        </div>
      </div>
    </>
  )
}
