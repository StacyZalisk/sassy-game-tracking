import { useNavigate } from 'react-router'
import { useQuery } from '@tanstack/react-query'
import './App.css'

export default function App() {

  let navigate = useNavigate();

  const {error, data} = useQuery({
    queryKey:['/test/hello'],
  })

  return (
    <>
      <h1>Hello!</h1>
      <div>This is the home page</div>
      <button onClick={() => navigate("/test")}>To Test Page</button>
      <h2>Testing the API</h2>
      {}
      { data && <div>We have a response!</div> }
      { error && <div>Err</div> } 
    </>
  )
}
