import { useNavigate } from 'react-router'
import { useQuery } from '@tanstack/react-query'
import '@src/App.css'

export default function TestPage() {

    let navigate = useNavigate();

    const {error: error, data: data} = useQuery({
        queryKey:['/test/hello'],
    })

    const {error: errorDB, data: dataDB} = useQuery({
        queryKey:['/test/swgoh'],
    })

    return (
        <>
            <div>This is the test page</div>
            <button onClick={() => navigate("/")}>To Home Page</button>
            <h2>Testing the API</h2>
            {}
            { data && <div>We have a response!</div> }
            { error && <div>Err</div> } 
            <h2>Testing the DB Connection</h2>
            { dataDB && <div>The DB worked</div> }
            { errorDB && <div>Err</div> }
        </>
  )
}

// old test content for App.tsx
// import { useNavigate } from 'react-router'
// import { useQuery } from '@tanstack/react-query'
// import './App.css'

// export default function App() {

//   let navigate = useNavigate();

//   const {error: error, data: data} = useQuery({
//     queryKey:['/test/hello'],
//   })

//   const {error: errorDB, data: dataDB} = useQuery({
//     queryKey:['/test/swgoh'],
//   })

//   return (
//     <>
//       <h1>Hello!</h1>
//       <div>This is the home page</div>
//       <button onClick={() => navigate("/test")}>To Test Page</button>
//       <h2>Testing the API</h2>
//       {}
//       { data && <div>We have a response!</div> }
//       { error && <div>Err</div> } 
//       <h2>Testing the DB Connection</h2>
//       { dataDB && <div>The DB worked</div> }
//       { errorDB && <div>Err</div> } 
//     </>
//   )
// }
