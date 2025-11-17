import { useNavigate } from 'react-router'
import './App.css'

export default function TestPage() {

    let navigate = useNavigate();

    return (
        <>
            <div>This is the test page</div>
            <button onClick={() => navigate("/")}>To Home Page</button>
        </>
  )
}