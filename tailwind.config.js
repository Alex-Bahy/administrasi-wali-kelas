/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      colors: {
        primary: '#60A5FA',
        secondary: '#3B82F6',
        accent: '#1E40AF'
      }
    },
  },
  plugins: [],
}
