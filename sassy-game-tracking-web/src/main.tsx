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
import CharacterHome from './pages/SWGOH/CharacterSelect.tsx'
import DDVHome from './pages/DDV/DDVHome.tsx'
import type { QueryKey } from '@tanstack/react-query'
import { ThemeProvider, createTheme } from '@mui/material/styles';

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
  // Navigation for the SWGOH show all characters page
  {
    path: "/swgoh/characters",
    element: <CharacterHome/>
  },
  // Navigation for the DDV landing page
  {
    path: "/ddv",
    element: <DDVHome/>
  },
])

const defaultQueryFn = async ( { queryKey }: { queryKey: QueryKey } ) => {
  const { data } = await axios.get(
    `http://localhost:1994${queryKey[0]}`,
  )
  return data
}

const darkTheme = createTheme({
  palette: {
    mode: 'dark',
  },
});

const queryClient = new QueryClient({
  defaultOptions: {
    queries: {
      queryFn: defaultQueryFn
    }
  }
});

createRoot(document.getElementById('root')!).render(

  <StrictMode>
    <ThemeProvider theme={darkTheme}>
      <QueryClientProvider client={queryClient}>
        <RouterProvider router={router} />
      </QueryClientProvider>
    </ThemeProvider>
  </StrictMode>,
)
