// Runs in a disposable extension host. This file is never part of the VSIX.
const assert = require('node:assert/strict');
const vscode = require('vscode');
const wait = ms => new Promise(resolve => setTimeout(resolve, ms));

exports.run = async () => {
  const {workspace, window, ColorThemeKind} = vscode;
  const kinds = {
    'vs': ColorThemeKind.Light, 'vs-dark': ColorThemeKind.Dark,
    'hc-black': ColorThemeKind.HighContrast, 'hc-light': ColorThemeKind.HighContrastLight
  };
  const extension = vscode.extensions.getExtension('ikelaiah.nebula-drift');
  assert(extension, 'VSIX is missing');
  const themes = extension.packageJSON.contributes.themes;
  assert.equal(themes.length, 8);
  const sample = require('node:path').resolve(__dirname, '../../samples/omega/python.py');
  const editor = await window.showTextDocument(await workspace.openTextDocument(sample));
  editor.selection = new vscode.Selection(15, 0, 15, 0);
  let applied = 0;
  for (const {label, uiTheme, path} of themes) {
    await workspace.getConfiguration('workbench').update('colorTheme', label, true);
    for (let i = 0; i < 60 && window.activeColorTheme.kind !== kinds[uiTheme]; i++) {
      await wait(100);
    }
    assert.equal(window.activeColorTheme.kind, kinds[uiTheme], label);
    assert.equal(workspace.getConfiguration('workbench').get('colorTheme'), label);
    console.log('Applied', label);
    applied++;
    if (process.env.NEBULA_CAPTURES) {
      await wait(850);
      const file = require('node:path').basename(path, '.json') + '.png';
      require('node:child_process').execFileSync('import', [
        '-window', 'root', '-strip', require('node:path').join(process.env.NEBULA_CAPTURES, file)
      ]);
    }
  }
  assert.equal(applied, 8);
  require('node:fs').writeFileSync(process.env.NEBULA_RESULT, 'passed');
};
