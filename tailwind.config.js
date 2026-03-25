/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  darkMode: ['class', '[data-theme="dark"]'],
  theme: {
    extend: {
      colors: {
        primary: {
          DEFAULT: 'var(--brand-primary)',
          50: 'var(--brand-primary-subtle)',
          100: '#CCE0FF',
          200: '#99C2FF',
          300: '#66A3FF',
          400: '#3385FF',
          500: 'var(--brand-primary)',
          600: 'var(--brand-primary-hover)',
          text: 'var(--brand-primary-text)',
        },
        secondary: {
          DEFAULT: 'var(--brand-secondary)',
          50: 'var(--brand-secondary-subtle)',
          100: '#C0FFED',
          200: '#80FFDB',
          300: '#40FFC9',
          400: '#00EFA7',
          500: 'var(--brand-secondary)',
          600: 'var(--brand-secondary-hover)',
        },
        accent: {
          DEFAULT: 'var(--brand-accent)',
          50: 'var(--brand-accent-subtle)',
        },
        medical: {
          bg: 'var(--bg-primary)',
          surface: 'var(--surface-primary)',
          border: 'var(--border-primary)',
          textPrimary: 'var(--text-primary)',
          textSecondary: 'var(--text-secondary)',
        },
        background: {
          primary: 'var(--bg-primary)',
          secondary: 'var(--bg-secondary)',
          tertiary: 'var(--bg-tertiary)',
          elevated: 'var(--bg-elevated)',
          sunken: 'var(--surface-sunken)',
        },
        text: {
          primary: 'var(--text-primary)',
          secondary: 'var(--text-secondary)',
          muted: 'var(--text-muted)',
          inverse: 'var(--text-inverse)',
        }
      },
      backgroundColor: {
        base: 'var(--bg-primary)',
        secondary: 'var(--bg-secondary)',
        elevated: 'var(--bg-elevated)',
        input: 'var(--bg-input)',
      },
      borderColor: {
        DEFAULT: 'var(--border-primary)',
        primary: 'var(--border-primary)',
        secondary: 'var(--border-secondary)',
      },
      boxShadow: {
        'sm': 'var(--shadow-sm)',
        'md': 'var(--shadow-md)',
        'lg': 'var(--shadow-lg)',
        'xl': 'var(--shadow-xl)',
        'glow': 'var(--shadow-glow)',
      },
      borderRadius: {
        'sm': '6px',
        'md': '10px',
        'lg': '16px',
        'xl': '24px',
        'full': '9999px',
      },
      animation: {
        'pulse-slow': 'pulse 3s cubic-bezier(0.4, 0, 0.6, 1) infinite',
        'float': 'float 6s ease-in-out infinite',
        'shimmer': 'shimmer 2s linear infinite',
      },
    },
  },
  plugins: [],
}
