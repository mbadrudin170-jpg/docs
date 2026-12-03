// ESLint v10 flat config for scan_wifi (React Native Expo SDK 58)

const parser = require('@typescript-eslint/parser');
const plugin = require('@typescript-eslint/eslint-plugin');

module.exports = [
  {
    ignores: [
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
      '@typescript-eslint/no-deprecated': 'warn',
      semi: ['error', 'always'],
      quotes: ['error', 'single'],
      'no-unused-vars': 'warn',
      'no-console': 'off',
      'no-debugger': 'error',
      // curly: ['error', 'all'],
      eqeqeq: ['error', 'always'],
    },
  },
];
