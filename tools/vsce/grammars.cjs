// Resolve the real TextMate grammar scopes against every contributed theme.
// Arguments are the editor's resources/app/extensions and a Pascal grammar.
const fs = require('node:fs');
const path = require('node:path');
const assert = require('node:assert/strict');
const tm = require('vscode-textmate');
const onig = require('vscode-oniguruma');

const [, , extensions, pascal] = process.argv;
const samples = [
  ['python/MagicPython', 'python.py'], ['javascript/JavaScript', 'symbols.js'],
  ['typescript-basics/TypeScript', 'typescript.ts'], ['cpp/c', 'c.c'], ['cpp/cpp', 'cpp.cpp'],
  ['rust/rust', 'rust.rs'], ['go/go', 'go.go'], ['lua/lua', '../rosette/observatory.lua'],
  ['sql/sql', 'sample.sql'], ['pascal', 'pascal_delphi.pas']
];

async function run() {
  await onig.loadWASM(fs.readFileSync(require.resolve('vscode-oniguruma/release/onig.wasm')));
  const sources = new Map();
  for (const [name] of [...samples, ['cpp/cpp.embedded.macro'], ['cpp/platform']]) {
    const [folder, stem] = name.split('/');
    const file = name === 'pascal' ? pascal : path.join(extensions, folder, 'syntaxes', stem + '.tmLanguage.json');
    sources.set(name, tm.parseRawGrammar(fs.readFileSync(file, 'utf8'), file));
  }
  const registry = new tm.Registry({
    onigLib: Promise.resolve(onig),
    loadGrammar: async scope => [...sources.values()].find(g => g.scopeName === scope) || null
  });
  const themes = require('../../editors/vscode/package.json').contributes.themes;
  for (const [name, sample] of samples) {
    const grammar = await registry.loadGrammar(sources.get(name).scopeName);
    const lines = fs.readFileSync(path.resolve('samples/omega', sample), 'utf8').split(/\r?\n/);
    if (name === 'pascal') lines.push('type TStar = class(TObject)', 'public', 'property Name: string read FName;', 'end;');
    for (const entry of themes) {
      const theme = require('../../editors/vscode/' + entry.path);
      registry.setTheme({settings: [{settings: {foreground: theme.colors['editor.foreground'],
        background: theme.colors['editor.background']}}, ...theme.tokenColors]});
      const colors = new Set();
      let stack = tm.INITIAL;
      for (const line of lines) {
        const result = grammar.tokenizeLine2(line, stack);
        stack = result.ruleStack;
        // EncodedTokenAttributes foreground occupies bits 15 to 23.
        for (let i = 1; i < result.tokens.length; i += 2) colors.add((result.tokens[i] >>> 15) & 511);
      }
      assert(colors.size >= 4, name + ' missing syntax colours in ' + theme.name);
    }
    console.log(name, themes.length, 'themes passed');
  }
  registry.dispose();
}
run().catch(error => { console.error(error); process.exitCode = 1; });
