import { useNavigate } from 'react-router'
import './App.css'

export default function App() {

  let navigate = useNavigate();

  return (
    <>
      <div>This is the home page</div>
      <button onClick={() => navigate("/test")}>To Test Page</button>
    </>
  )
}
