import { StrictMode } from 'react'
import { createRoot } from 'react-dom/client'
import { createBrowserRouter } from 'react-router'
import { RouterProvider } from 'react-router/dom'
import { QueryClient, QueryClientProvider } from '@tanstack/react-query'
import axios from 'axios'
import './index.css'
import App from './App.tsx'
import TestPage from './pages/TestPage.tsx'
import SWGOHHome from './pages/SWGOH/SWGOHHome.tsx'
import type { QueryKey } from '@tanstack/react-query'

const router = createBrowserRouter([
  {
    path: "/",
    element: <App/>,
  },  
  {
    path: "/test",
    element: <TestPage/>
  },
  // Navigation for the SWGOH landing page
  {
    path: "/swgoh",
    element: <SWGOHHome/>
  },
])

const defaultQueryFn = async ( { queryKey }: { queryKey: QueryKey } ) => {
  const { data } = await axios.get(
    `http://localhost:1994${queryKey[0]}`,
  )
  return data
}


const queryClient = new QueryClient({
  defaultOptions: {
    queries: {
      queryFn: defaultQueryFn
    }
  }
});

createRoot(document.getElementById('root')!).render(

  <StrictMode>
    <QueryClientProvider client={queryClient}>
      <RouterProvider router={router} />
    </QueryClientProvider>
  </StrictMode>,
)
