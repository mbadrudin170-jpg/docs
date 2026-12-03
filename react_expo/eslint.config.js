// ESLint v10 flat config for scan_wifi (React Native Expo SDK 58)

const parser = require('@typescript-eslint/parser');
const plugin = require('@typescript-eslint/eslint-plugin');

module.exports = [
  {
    ignores: [
      'referensi_github',
      'referensi_github/**',
      'node_modules/**',
      'android/**',
      'ios/**',
      'docs/react_expo/eslint.config.js.disabled',
    ],
  },
  {
    files: ['**/*.ts', '**/*.tsx'],
    languageOptions: {
      parser,
      parserOptions: {
        project: ['./tsconfig.json'],
      },
    },
    plugins: {
      '@typescript-eslint': plugin,
    },
    rules: {
      /* === TypeScript Runtime Safety (mencegah bug runtime) === */
      '@typescript-eslint/no-unsafe-assignment': 'error',
      '@typescript-eslint/no-unsafe-call': 'error',
      '@typescript-eslint/no-unsafe-member-access': 'error',
      '@typescript-eslint/no-unsafe-return': 'error',
      '@typescript-eslint/no-unsafe-argument': 'error',

      /* === Type Assertition (larang 'as' untuk type safety) === */
      '@typescript-eslint/consistent-type-assertions': ['error', { assertionStyle: 'never' }],

      /* === Code Style === */
      eqeqeq: ['error', 'always'],
      semi: ['error', 'always'],
      quotes: ['error', 'single'],

      /* === Deprecated API === */
      '@typescript-eslint/no-deprecated': 'warn',

      /* === Unused / Console / Debugger === */
      'no-unused-vars': 'off',
      'no-console': 'off',
      'no-debugger': 'error',
    },
  },
];
