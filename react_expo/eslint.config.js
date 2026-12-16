// ESLint v10 flat config for scan_wifi (React Native Expo SDK 58)

import plugin from '@typescript-eslint/eslint-plugin';
import parser from '@typescript-eslint/parser';
import importPlugin from 'eslint-plugin-import';
import reactHooksPlugin from 'eslint-plugin-react-hooks';
import reactNativePlugin from 'eslint-plugin-react-native';

export default [
  {
    ignores: [
      'referensi_github',
      '**/node_modules/**',
      '**/referensi_github/**',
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
        projectService: true,
        ecmaFeatures: {
          jsx: true,
        },
      },
    },
    plugins: {
      '@typescript-eslint': plugin,
      import: importPlugin,
      'react-native': reactNativePlugin,
      'react-hooks': reactHooksPlugin,
    },
    rules: {
      /* === TypeScript Runtime Safety (mencegah bug runtime) === */
      // https://typescript-eslint.io/rules/no-unsafe-assignment/
      '@typescript-eslint/no-unsafe-assignment': 'error',
      // https://typescript-eslint.io/rules/no-unsafe-call/
      '@typescript-eslint/no-unsafe-call': 'error',
      // https://typescript-eslint.io/rules/no-unsafe-member-access/
      '@typescript-eslint/no-unsafe-member-access': 'error',
      // https://typescript-eslint.io/rules/no-unsafe-return/
      '@typescript-eslint/no-unsafe-return': 'error',
      // https://typescript-eslint.io/rules/no-unsafe-argument/
      '@typescript-eslint/no-unsafe-argument': 'error',

      /* === TypeScript Strict Type Safety (ketat, mencegah bug tipe) === */
      // https://typescript-eslint.io/rules/no-floating-promises/
      '@typescript-eslint/no-floating-promises': 'error',
      // https://typescript-eslint.io/rules/no-misused-promises/
      '@typescript-eslint/no-misused-promises': 'error',
      // https://typescript-eslint.io/rules/no-explicit-any/
      '@typescript-eslint/no-explicit-any': 'error',
      // https://typescript-eslint.io/rules/no-non-null-assertion/
      '@typescript-eslint/no-non-null-assertion': 'error',
      // https://typescript-eslint.io/rules/prefer-nullish-coalescing/
      '@typescript-eslint/prefer-nullish-coalescing': 'warn',
      // https://typescript-eslint.io/rules/prefer-optional-chain/
      '@typescript-eslint/prefer-optional-chain': 'warn',
      // https://typescript-eslint.io/rules/switch-exhaustiveness-check/
      '@typescript-eslint/switch-exhaustiveness-check': 'error',
      // https://typescript-eslint.io/rules/no-unnecessary-condition/
      '@typescript-eslint/no-unnecessary-condition': 'error',

      /* === Type Assertition (larang 'as' untuk type safety) === */
      // https://typescript-eslint.io/rules/consistent-type-assertions/
      '@typescript-eslint/consistent-type-assertions': [
        'error',
        { assertionStyle: 'never' },
      ],

      /* === Code Style === */
      // https://eslint.org/docs/latest/rules/eqeqeq
      eqeqeq: ['error', 'always'],
      // https://eslint.org/docs/latest/rules/semi
      semi: ['error', 'always'],
      // https://eslint.org/docs/latest/rules/quotes
      quotes: ['error', 'single', { avoidEscape: true }],
      /* === Import ordering === */
      // https://github.com/import-js/eslint-plugin-import/blob/main/docs/rules/order.md
      'import/order': [
        'warn',
        {
          groups: [
            'builtin',
            'external',
            'internal',
            'parent',
            'sibling',
            'index',
          ],
          'newlines-between': 'always',
          alphabetize: { order: 'asc', caseInsensitive: true },
        },
      ],
      // https://github.com/import-js/eslint-plugin-import/blob/main/docs/rules/first.md
      'import/first': 'error',
      // https://github.com/import-js/eslint-plugin-import/blob/main/docs/rules/no-duplicates.md
      'import/no-duplicates': 'error',
      // https://github.com/import-js/eslint-plugin-import/blob/main/docs/rules/newline-after-import.md
      'import/newline-after-import': 'warn',

      /* === Deprecated API === */
      // https://typescript-eslint.io/rules/no-deprecated/
      '@typescript-eslint/no-deprecated': 'warn',

      /* === React Hooks: correctness, lifecycle, dan render performance === */
      // https://react.dev/reference/eslint-plugin-react-hooks/lints/rules-of-hooks
      'react-hooks/rules-of-hooks': 'error',
      // https://react.dev/reference/eslint-plugin-react-hooks/lints/exhaustive-deps
      'react-hooks/exhaustive-deps': 'error',
      // https://react.dev/reference/eslint-plugin-react-hooks/lints/immutability
      'react-hooks/immutability': 'error',
      // https://react.dev/reference/eslint-plugin-react-hooks/lints/purity
      'react-hooks/purity': 'error',
      // https://react.dev/reference/eslint-plugin-react-hooks/lints/refs
      'react-hooks/refs': 'error',
      // https://react.dev/reference/eslint-plugin-react-hooks/lints/set-state-in-effect
      'react-hooks/set-state-in-effect': 'error',
      // https://react.dev/reference/eslint-plugin-react-hooks/lints/set-state-in-render
      'react-hooks/set-state-in-render': 'error',
      // https://react.dev/reference/eslint-plugin-react-hooks/lints/static-components
      'react-hooks/static-components': 'error',
      // https://react.dev/reference/eslint-plugin-react-hooks/lints/incompatible-library
      'react-hooks/incompatible-library': 'warn',

      /* === React Native === */
      // https://github.com/Intellicode/eslint-plugin-react-native/blob/master/docs/rules/no-unused-styles.md
      'react-native/no-unused-styles': 'warn',

      /* === Control Flow === */
      // https://eslint.org/docs/latest/rules/no-unreachable
      'no-unreachable': 'error',
      // https://eslint.org/docs/latest/rules/no-constant-condition
      'no-constant-condition': 'error',

      /* === Unused / Console / Debugger === */
      // https://eslint.org/docs/latest/rules/no-unused-vars
      'no-unused-vars': 'off',
      // https://typescript-eslint.io/rules/no-unused-vars/
      '@typescript-eslint/no-unused-vars': 'warn',
      // https://eslint.org/docs/latest/rules/no-console
      'no-console': 'off',
      // https://eslint.org/docs/latest/rules/no-debugger
      'no-debugger': 'error',
    },
  },
];
