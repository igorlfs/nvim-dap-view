# Changelog

## [1.5.0](https://github.com/igorlfs/nvim-dap-view/compare/v1.4.0...v1.5.0) (2026-12-17)


### Features

* **breakpoints:** show and edit hit conditions ([#221](https://github.com/igorlfs/nvim-dap-view/issues/221)) ([d5ba32a](https://github.com/igorlfs/nvim-dap-view/commit/d5ba32a83475da3be4d99654f6149903ade0ddcf))


### Bug Fixes

* **exceptions:** reload on capabilities ([#215](https://github.com/igorlfs/nvim-dap-view/issues/215)) ([0d5e27f](https://github.com/igorlfs/nvim-dap-view/commit/0d5e27fc6ce2b1cb92f988b33cd83114c8187f44))
* **exceptions:** update exception breakpoints more eagerly ([#219](https://github.com/igorlfs/nvim-dap-view/issues/219)) ([e5a14a9](https://github.com/igorlfs/nvim-dap-view/commit/e5a14a9dbbf8ffe53b590adcc097a8e7f3dd4d60))
* **js-debug:** return value workaround is no longer necessary ([9004f16](https://github.com/igorlfs/nvim-dap-view/commit/9004f16bf099adfc79c9d9a414bc8258168d4669))
* use `virt_lines_overflow` compatible with 0.12 ([#216](https://github.com/igorlfs/nvim-dap-view/issues/216)) ([f06c871](https://github.com/igorlfs/nvim-dap-view/commit/f06c8715ea112bd4ae0f3514fecfac8702072e28))

## [1.4.0](https://github.com/igorlfs/nvim-dap-view/compare/v1.3.0...v1.4.0) (2026-12-08)


### Features

* allow opening just the views, not the console ([#187](https://github.com/igorlfs/nvim-dap-view/issues/187)) ([0a935ca](https://github.com/igorlfs/nvim-dap-view/commit/0a935cad699cd29eae1415ab561af9ef98f55631))
* **breakpoints:** enable completions for edit condition / log message ([d5ddf87](https://github.com/igorlfs/nvim-dap-view/commit/d5ddf879130da99ed5f07b0c7681301b848122cf))
* **breakpoints:** set condition and log message ([#138](https://github.com/igorlfs/nvim-dap-view/issues/138)) ([536c810](https://github.com/igorlfs/nvim-dap-view/commit/536c810c596dadbd9f6cacbd3d694c39edbb382f))
* **breakpoints:** show conditions and log messages ([#138](https://github.com/igorlfs/nvim-dap-view/issues/138)) ([32eed6f](https://github.com/igorlfs/nvim-dap-view/commit/32eed6f6c3df040b8cf0888e63623ef7abb20be3))
* **breakpoints:** toggle (deactivate) a breakpoint ([#74](https://github.com/igorlfs/nvim-dap-view/issues/74)) ([4bf569a](https://github.com/igorlfs/nvim-dap-view/commit/4bf569aa73c14610aee5c00ef130394fe8d0b8e3))
* conditional exception breakpoints ([1b33ce8](https://github.com/igorlfs/nvim-dap-view/commit/1b33ce898479c7b0e32c95f16d392c98a5b37e68))
* **custom-views:** cond function controls when view is shown ([03ceef3](https://github.com/igorlfs/nvim-dap-view/commit/03ceef3a2167a32b837a901a557fcad1dbb97ac7))
* **custom-views:** set common keymaps ([ed546ac](https://github.com/igorlfs/nvim-dap-view/commit/ed546acdf6d78b08252921be4c8fb1c88b5659b6))
* **threads:** exclude caller (js-debug-adapter) ([e013f26](https://github.com/igorlfs/nvim-dap-view/commit/e013f26a948d524405a2df8af84f057dfa244277))
* **watches:** allow adding expressions when not stopped ([#210](https://github.com/igorlfs/nvim-dap-view/issues/210)) ([1c3b9cc](https://github.com/igorlfs/nvim-dap-view/commit/1c3b9cc295303fc173f24d442739a8557e23e987))


### Bug Fixes

* **breakpoints:** removal and setting condition works with inactive bps ([c262bff](https://github.com/igorlfs/nvim-dap-view/commit/c262bffe7a21a5c69ac2d30efccb2148021773b1))
* **breakpoints:** typo for `hit_condition` ([bfbbea7](https://github.com/igorlfs/nvim-dap-view/commit/bfbbea7c5b1ba0a6de2079a8cc56000c09467f0b))
* **custom-views:** make conditional views more reliable ([65eb639](https://github.com/igorlfs/nvim-dap-view/commit/65eb639214ab418838d33258984092d102f73468))
* handle `setExpression` discrepancy from vscode-js-debug ([1133aab](https://github.com/igorlfs/nvim-dap-view/commit/1133aab106ac9454165dd5411475f15f167c7858))
* properly wrap new features in coroutines ([#212](https://github.com/igorlfs/nvim-dap-view/issues/212)) ([c11c375](https://github.com/igorlfs/nvim-dap-view/commit/c11c375370e8e4da8baa23ec58d8f3a6bc0dce0a))
* **virtual-text:** trim leading dollar to match treesitter names ([#213](https://github.com/igorlfs/nvim-dap-view/issues/213)) ([d1953f3](https://github.com/igorlfs/nvim-dap-view/commit/d1953f389e257d464fb01d4860f90c3860718cd8))
* **watches:** calculate ids for pending expressions ([ad5dfcd](https://github.com/igorlfs/nvim-dap-view/commit/ad5dfcd8aa200940503f0443255c3bbfa2cf38e3))

## [1.3.0](https://github.com/igorlfs/nvim-dap-view/compare/v1.2.1...v1.3.0) (2026-11-05)


### Features

* `open` as auto_toggle option ([#205](https://github.com/igorlfs/nvim-dap-view/issues/205)) ([b9d8e6c](https://github.com/igorlfs/nvim-dap-view/commit/b9d8e6ce7e4c5d2b9bb35f57578948ff7e183b71))
* completion ([#152](https://github.com/igorlfs/nvim-dap-view/issues/152)) ([b271278](https://github.com/igorlfs/nvim-dap-view/commit/b271278390c3005a3b8245f92ad7f0fbee1c78ce))


### Bug Fixes

* allow manually resizing windows ([#203](https://github.com/igorlfs/nvim-dap-view/issues/203)) ([a89b819](https://github.com/igorlfs/nvim-dap-view/commit/a89b81930b726c573073738f8a61bfe7d99941af))
* **completion:** make it show up with built-in completion ([253edbe](https://github.com/igorlfs/nvim-dap-view/commit/253edbe6d3ffe24e3e6e5fb07608466e038948bb))
* **console:** fit reused terminals to the window ([#202](https://github.com/igorlfs/nvim-dap-view/issues/202)) ([#209](https://github.com/igorlfs/nvim-dap-view/issues/209)) ([8cfadf9](https://github.com/igorlfs/nvim-dap-view/commit/8cfadf9e6784f0af5d5efa1e435e77d51ca14741))
* handle completions not at the start (built-in) ([b4486a6](https://github.com/igorlfs/nvim-dap-view/commit/b4486a6e83c45db4712849c09a76ef95b41a2133))
* sometimes lua_ls is cringy with renames ([43a2ccf](https://github.com/igorlfs/nvim-dap-view/commit/43a2ccf5618ea26a9b11575ff18ded1cc82746bf))

## [1.2.1](https://github.com/igorlfs/nvim-dap-view/compare/v1.2.0...v1.2.1) (2026-07-31)


### Bug Fixes

* **hover:** disable sign column in hover window ([#196](https://github.com/igorlfs/nvim-dap-view/issues/196)) ([440ec66](https://github.com/igorlfs/nvim-dap-view/commit/440ec66c2b26470ec97cd4d6667cdd4b51cbc7cb))
* **hover:** ensure win is valid ([#198](https://github.com/igorlfs/nvim-dap-view/issues/198)) ([b8c8aa9](https://github.com/igorlfs/nvim-dap-view/commit/b8c8aa91f42055d7f69012587cde4f1d99f2a701))
* **session:** use SessionWritePre to save session if available ([de3a490](https://github.com/igorlfs/nvim-dap-view/commit/de3a490c6006d4cd7d0fca3023cc78ad800d2faa))
* **switchbuf:** missing parameter to `position` on some calls ([91a2b0e](https://github.com/igorlfs/nvim-dap-view/commit/91a2b0eab74cc889499587166cc6e3d53a7e1e45))

## [1.2.0](https://github.com/igorlfs/nvim-dap-view/compare/v1.1.1...v1.2.0) (2026-06-03)


### Features

* autoresize when opening / closing other windows ([#190](https://github.com/igorlfs/nvim-dap-view/issues/190)) ([b5cc6e1](https://github.com/igorlfs/nvim-dap-view/commit/b5cc6e1c4cd188478fdad2e0b58dbca08fd6d363))
* **config:** allow always hiding terminal ([499f31a](https://github.com/igorlfs/nvim-dap-view/commit/499f31a456e9574a6771da0f548f2dd1f0e366a8))
* configurable keymaps (WIP) ([#159](https://github.com/igorlfs/nvim-dap-view/issues/159)) ([10139a3](https://github.com/igorlfs/nvim-dap-view/commit/10139a388619ab5d5b1107fd3f721ed23ecfbb73))
* dim readOnly variables ([e8199a2](https://github.com/igorlfs/nvim-dap-view/commit/e8199a2c2202415785b65799fa92e1a1cd2f4d4f))
* fully configurable keymaps ([#164](https://github.com/igorlfs/nvim-dap-view/issues/164)) ([#159](https://github.com/igorlfs/nvim-dap-view/issues/159)) ([3dc38f1](https://github.com/igorlfs/nvim-dap-view/commit/3dc38f1ac1fa042eb7fd9f37f6d9d82579e07f99))
* highlight "asyncfunction" var type ([01ad453](https://github.com/igorlfs/nvim-dap-view/commit/01ad4537bac9a0843e72c9615fa7fcaa69b119eb))
* highlight "undefined" var type ([3d4c116](https://github.com/igorlfs/nvim-dap-view/commit/3d4c116afe5e22e500dc2b64d391473f968758ae))
* hover ([6e7c49a](https://github.com/igorlfs/nvim-dap-view/commit/6e7c49a107f70af237543413690a60a63d8d7725))
* **hover:** allow overriding context ([#181](https://github.com/igorlfs/nvim-dap-view/issues/181)) ([e541ff9](https://github.com/igorlfs/nvim-dap-view/commit/e541ff9ed4b209a9620413c9fc43ae23fccc257a))
* **hover:** custom border ([#188](https://github.com/igorlfs/nvim-dap-view/issues/188)) ([#189](https://github.com/igorlfs/nvim-dap-view/issues/189)) ([ed40313](https://github.com/igorlfs/nvim-dap-view/commit/ed4031366efa44db5fd0b2a618d2ee937f74ec69))
* **keymaps:** add descriptions (WIP) ([#164](https://github.com/igorlfs/nvim-dap-view/issues/164)) ([516c118](https://github.com/igorlfs/nvim-dap-view/commit/516c1187cbae16bc08593bbcb0c9b03d53048fdc))
* **keymaps:** add descriptions to winbar keymaps ([#183](https://github.com/igorlfs/nvim-dap-view/issues/183)) ([bee02fb](https://github.com/igorlfs/nvim-dap-view/commit/bee02fbea056adf46de06ed49da7bcd1dee76c84))
* **virtual-text:** eol position, prefix and suffix functions ([#171](https://github.com/igorlfs/nvim-dap-view/issues/171)) ([134c018](https://github.com/igorlfs/nvim-dap-view/commit/134c018903abc2c9b6fd5fc34c64d906db468c9f))
* **virtual-text:** handle dap-src buffers ([cdfd88f](https://github.com/igorlfs/nvim-dap-view/commit/cdfd88f60d6c4a42cf941d3cc58ff9dc0732f5d5))
* **winbar:** configurable separators ([#173](https://github.com/igorlfs/nvim-dap-view/issues/173)) ([1dd4ba2](https://github.com/igorlfs/nvim-dap-view/commit/1dd4ba2307245ca9517a4b9d99f3bf80830e4397))


### Bug Fixes

* **autoscroll:** handle early win closing ([#178](https://github.com/igorlfs/nvim-dap-view/issues/178)) ([57961b3](https://github.com/igorlfs/nvim-dap-view/commit/57961b30d2d4054d2e1f549a2edad2e47731007f))
* change key 'buf' to 'buffer' to support 0.11 ([#184](https://github.com/igorlfs/nvim-dap-view/issues/184)) ([988c0cf](https://github.com/igorlfs/nvim-dap-view/commit/988c0cfa8740fcf6c0528ddf11e2651d2d0ae792))
* guard readOnly dim highlight ([c9f3a7b](https://github.com/igorlfs/nvim-dap-view/commit/c9f3a7b81fa40ff4ba804f93b7777225154eeae6))
* **hover:** handle multi-byte characters in width calculation ([2fe1056](https://github.com/igorlfs/nvim-dap-view/commit/2fe10567913fca43f352791ac83d19b9fdeacc95))
* **keymaps:** do not mix up console keymaps with others ([8d01f14](https://github.com/igorlfs/nvim-dap-view/commit/8d01f149bf6b423072a816c6e30c12f3e541f4ea))
* strip whitespace (newlines only) when strictly necessary ([#179](https://github.com/igorlfs/nvim-dap-view/issues/179)) ([dd43736](https://github.com/igorlfs/nvim-dap-view/commit/dd43736f30ed70571a02e8c560ab69746ad7a1ed))
* **types:** minor keymap related fixes ([f227b1f](https://github.com/igorlfs/nvim-dap-view/commit/f227b1fa7456f1f3771db5e210b5f99c7bf25630))
* **virtual-text:** clear extmarks from all bufs on exit ([0a0cafc](https://github.com/igorlfs/nvim-dap-view/commit/0a0cafc020137c7111a8212cdd9cd24b0f7650da))
* **virtual-text:** handle injections ([6be5247](https://github.com/igorlfs/nvim-dap-view/commit/6be52475fe770495a3ca20b5beec090c5d02a126))
* **winbar:** ensure win is valid before setting keymaps ([3e30b31](https://github.com/igorlfs/nvim-dap-view/commit/3e30b31a23e3b9b15be90da05d13cc9bcc59e73d))
* **winbar:** properly handle missing window ([3f328fc](https://github.com/igorlfs/nvim-dap-view/commit/3f328fc8d59835b09b65f85cd62cb255bf93dce5))

## [1.1.1](https://github.com/igorlfs/nvim-dap-view/compare/v1.1.0...v1.1.1) (2026-04-12)


### Bug Fixes

* MIT -&gt; GPL v3 ([683a97d](https://github.com/igorlfs/nvim-dap-view/commit/683a97d8a545aa8884f2fef85b55964d2ef7a837))

## [1.1.0](https://github.com/igorlfs/nvim-dap-view/compare/v1.0.1...v1.1.0) (2026-04-11)


### Features

* inline virtual text ([78080d3](https://github.com/igorlfs/nvim-dap-view/commit/78080d3655b67b67e48eea06c20249138debfd45))


### Bug Fixes

* breakpoint misspelling in page.md ([e57ac40](https://github.com/igorlfs/nvim-dap-view/commit/e57ac4051aa56293e89991ab93bc148de35321ca))

## [1.0.1](https://github.com/igorlfs/nvim-dap-view/compare/v1.0.0...v1.0.1) (2026-03-17)


### Bug Fixes

* set exception breakpoints for child sessions ([#160](https://github.com/igorlfs/nvim-dap-view/issues/160)) ([cd14d34](https://github.com/igorlfs/nvim-dap-view/commit/cd14d34150b05d633610ff8d39d6934110696923))

## 1.0.0 (2026-03-05)


### ⚠ BREAKING CHANGES

* **custom-labels:** rename `part` -> `text`
* **winbar:** fancier highlights
* dynamic labels
* **threads:** custom formatting
* **watches:** allow prepending expressions to list ([#141](https://github.com/igorlfs/nvim-dap-view/issues/141))
* **config:** merge `terminal.start_hidden` into `auto_toggle` ([#123](https://github.com/igorlfs/nvim-dap-view/issues/123))
* **layout:** use `size` instead of `height` and `width` ([#116](https://github.com/igorlfs/nvim-dap-view/issues/116))
* advise against lazy loading
* hardcode actions for built-in views
* append 'uselast' to default switchbuf
* **threads:** don't show stack if no thread is stopped
* **setup:** make optional
* do not open console on session initialization
* allow more icons to be customizable
* **buttons:** restore previous config for icons
* **controls:** full customization of default buttons
* make default height proportional to screen size
* full customization of sections
* do not use `newtab` by default for switchbuf
* **term:** delete buffers when finishing sessions
* cleanup README
* remove help file
* do not autogenerate help file
* **threads:** only show valid frames
* specify adapters for which the terminal should be hidden ([#10](https://github.com/igorlfs/nvim-dap-view/issues/10))
* avoid boolean concat
* remove hooks that close the plugin on session end
* swapped `show`

### fixup

* avoid boolean concat ([3b79d9d](https://github.com/igorlfs/nvim-dap-view/commit/3b79d9de31c45f461e0e39570b176113aeb93e2c))
* swapped `show` ([08ad351](https://github.com/igorlfs/nvim-dap-view/commit/08ad351aecb76e3f6afb4db3e04d2fc835397ced))


### Features

* "console" &gt; hidden_adapter ([b5e5d38](https://github.com/igorlfs/nvim-dap-view/commit/b5e5d381141dc0fffd35f9e1fdf7183f2d09c719))
* `DapViewShow` command ([c31ef8b](https://github.com/igorlfs/nvim-dap-view/commit/c31ef8b67e3dfd1751957f8cb832cbc37f6e478e))
* `DapViewToggle!`, `DapViewClose!`, start_hidden option ([#17](https://github.com/igorlfs/nvim-dap-view/issues/17)) ([c86697c](https://github.com/igorlfs/nvim-dap-view/commit/c86697ce5ee5bd7930f3ec3895b8a7b01a98bc52))
* add toggling arrows for scopes and watches ([#130](https://github.com/igorlfs/nvim-dap-view/issues/130)) ([d24f94f](https://github.com/igorlfs/nvim-dap-view/commit/d24f94f01bb3d8d89f55ce21b6a68ffe37e2640f))
* adds filetypes to dap-view buffers ([5d8daeb](https://github.com/igorlfs/nvim-dap-view/commit/5d8daeb5c9d4922914c2fde3a386ebe6371be701))
* allow aligning content inside breakpoints and threads ([#129](https://github.com/igorlfs/nvim-dap-view/issues/129)) ([b1eadfa](https://github.com/igorlfs/nvim-dap-view/commit/b1eadfadf7f161a707a3ebc100fb3989d06eaa29))
* allow collapsing via foldmethod = indent ([ca7906a](https://github.com/igorlfs/nvim-dap-view/commit/ca7906af3c787c8952f87c1ed58c405341fa3d5d))
* allow console to be the default section ([033e8c3](https://github.com/igorlfs/nvim-dap-view/commit/033e8c3788b1d4c32d9bd386e287c51636271b19))
* allow custom sections to set buffer function and ft ([902e8ed](https://github.com/igorlfs/nvim-dap-view/commit/902e8ed4fe632fdc46503484ec5a6b4a4419c3a4))
* allow evaluating more complex expressions ([ba72154](https://github.com/igorlfs/nvim-dap-view/commit/ba721546577e1c16bbb24e252ee62693e57790d4))
* allow extensions to register views ([ad85982](https://github.com/igorlfs/nvim-dap-view/commit/ad859822e1bd144738cd57d0ca168d40197c986f))
* allow follow_tab to be a function ([cc4cecb](https://github.com/igorlfs/nvim-dap-view/commit/cc4cecbc24d33ee9820bcfe507a19938a2ed0403))
* allow height to be float ([0d537ca](https://github.com/igorlfs/nvim-dap-view/commit/0d537ca353a225496b9e8ab0063d9f44275a8ff0))
* allow more icons to be customizable ([0473e4c](https://github.com/igorlfs/nvim-dap-view/commit/0473e4c6a76edd63c3782fa2328afc1aecf4d28f))
* allow overriding help border ([b0cd4e1](https://github.com/igorlfs/nvim-dap-view/commit/b0cd4e1eb7b856e4f7359923fdf4397324cd92ac))
* allow overriding switchbuf for a single jump ([7881908](https://github.com/igorlfs/nvim-dap-view/commit/788190807ae98a5b0ff3eb9d836fe4e35ba75c23))
* allow restoring terminal even when there's no session ([#147](https://github.com/igorlfs/nvim-dap-view/issues/147)) ([7a7aef3](https://github.com/igorlfs/nvim-dap-view/commit/7a7aef3f0067fecbd37d3071636334c6169d2b4a))
* allow spawning windows in a different direction ([5e69020](https://github.com/igorlfs/nvim-dap-view/commit/5e69020bba51c790d3daa77921f2382850b46cad))
* allow switchbuf to be a function ([94d35d1](https://github.com/igorlfs/nvim-dap-view/commit/94d35d165ac318fb73a63f4b5734f8ad32f14b6b))
* append 'uselast' to default switchbuf ([666b2a1](https://github.com/igorlfs/nvim-dap-view/commit/666b2a111c124ebd25b267e2630906f28814b78b))
* **auto_toggle:** allow keeping terminal open ([2f23a65](https://github.com/igorlfs/nvim-dap-view/commit/2f23a65d8a6f785947aef387aee65371209ffd99))
* **auto_toggle:** handle multiple sessions ([82bf760](https://github.com/igorlfs/nvim-dap-view/commit/82bf760de305b2d34930eac4eae757859ce278b3))
* basic config validation ([28d0d54](https://github.com/igorlfs/nvim-dap-view/commit/28d0d542caaddf38e3cfbd9c295db35ad9ff37fe))
* **breakpoints:** custom formatting ([b3bc749](https://github.com/igorlfs/nvim-dap-view/commit/b3bc74969ac56b28c9f45398e54774cdd6f36b61))
* **breakpoints:** delete breakpoint ([93d44eb](https://github.com/igorlfs/nvim-dap-view/commit/93d44eb7624187f49ed7d15a0948bfc38591116f))
* **breakpoints:** jump to a breakpoint ([90da63c](https://github.com/igorlfs/nvim-dap-view/commit/90da63caa5fedc9e5571bebc7934980eeed16ab1))
* **buttons:** restore previous config for icons ([390dae6](https://github.com/igorlfs/nvim-dap-view/commit/390dae6bf67f3342ebb481159932ef0fe54822ba))
* close term window if outside of session ([17ec283](https://github.com/igorlfs/nvim-dap-view/commit/17ec2831dd94b06188cd442c31865ce35123364b))
* colors, handle deleting expressions ([ca7906a](https://github.com/igorlfs/nvim-dap-view/commit/ca7906af3c787c8952f87c1ed58c405341fa3d5d))
* **config:** allow hiding winbar ([3eddba5](https://github.com/igorlfs/nvim-dap-view/commit/3eddba5b5b0879e6e1e5720c1b2e57567db3e015))
* configurable height ([84dbbcf](https://github.com/igorlfs/nvim-dap-view/commit/84dbbcf79dd5576da2eef14b17d76e7fd86e74b0))
* console view ([589dd18](https://github.com/igorlfs/nvim-dap-view/commit/589dd1802137289b3ffbfd8448b79d685dcd7cdf))
* console view ([7d6335e](https://github.com/igorlfs/nvim-dap-view/commit/7d6335ea5f5f4699f9d367b4a95131e6ad6bcd07))
* **console:** restore terminal output when there's no session ([#83](https://github.com/igorlfs/nvim-dap-view/issues/83)) ([9492aef](https://github.com/igorlfs/nvim-dap-view/commit/9492aef2994d86887cee040a5057ce6ad3960d7a))
* **controls:** full customization of default buttons ([25dead9](https://github.com/igorlfs/nvim-dap-view/commit/25dead9fc459ca8a1e555dda74fcfea711917290))
* copy expression to clipboard ([ca7906a](https://github.com/igorlfs/nvim-dap-view/commit/ca7906af3c787c8952f87c1ed58c405341fa3d5d))
* **custom-labels:** rename `part` -&gt; `text` ([18f8e38](https://github.com/igorlfs/nvim-dap-view/commit/18f8e38b9e18e04219547ba81ceddad050f3a17c))
* DapViewJump command ([cd8781a](https://github.com/igorlfs/nvim-dap-view/commit/cd8781a0a63c1384c12839a22c2d6a8571cc241d))
* define custom hl groups ([29f6e7a](https://github.com/igorlfs/nvim-dap-view/commit/29f6e7a16c014423d55951017efe8ff9957aa202))
* delete watch expr ([1fbebae](https://github.com/igorlfs/nvim-dap-view/commit/1fbebaeb3badc760928cf5cf79a2949bb64f3160))
* do not open console on session initialization ([e7dd190](https://github.com/igorlfs/nvim-dap-view/commit/e7dd190b7ef9c620e251d537b6404026d1d7d978))
* dynamic labels ([f45da34](https://github.com/igorlfs/nvim-dap-view/commit/f45da34ac253d644a0f29ad4bc264dc36ac670b3))
* dynamic layout 🎄 ([a0665a9](https://github.com/igorlfs/nvim-dap-view/commit/a0665a9b5bfbc84fab2d7f8dbec4a6ee84205049))
* edit expression ([fba18ea](https://github.com/igorlfs/nvim-dap-view/commit/fba18eae850740e9f21b65465855fc96657e6c58))
* edit expressions ([ca7906a](https://github.com/igorlfs/nvim-dap-view/commit/ca7906af3c787c8952f87c1ed58c405341fa3d5d))
* **exceptions:** store exceptions_options per adapter ([2c733c0](https://github.com/igorlfs/nvim-dap-view/commit/2c733c0570952f9edfd7f74ceba18538d7d06f80))
* experimental REPL support ([49ce20e](https://github.com/igorlfs/nvim-dap-view/commit/49ce20eef5226cc40f769076ed7cba96a9e9bf2e))
* expose terminal bufnr/winnr in state module ([#19](https://github.com/igorlfs/nvim-dap-view/issues/19)) ([a0c5f9f](https://github.com/igorlfs/nvim-dap-view/commit/a0c5f9f59a3b65397c01de12722ecf1eae00a52e))
* expose user commands ([6695fd1](https://github.com/igorlfs/nvim-dap-view/commit/6695fd1ad42fbbd2d7ffdb90042ccc5ad2e3a2f3))
* follow the current tab ([4ef43cb](https://github.com/igorlfs/nvim-dap-view/commit/4ef43cb40ae652fcd19ab8f6f3d477e13394d1ce))
* full customization of sections ([108c05a](https://github.com/igorlfs/nvim-dap-view/commit/108c05a85bd49257436dda728041b8099caf68f7))
* handle emptiness in views ([a59639a](https://github.com/igorlfs/nvim-dap-view/commit/a59639ae46ef4d9feed721d675bfc0d6982eaa1e))
* handle window assignment for custom sections ([d5c7968](https://github.com/igorlfs/nvim-dap-view/commit/d5c796866efee179d426f1c67d98d2b6ce2ab256))
* hardcode actions for built-in views ([b3b62a1](https://github.com/igorlfs/nvim-dap-view/commit/b3b62a13f3b40d0bdbc0bef9284859a6cead493a))
* highlight variables that were updated with a different color ([4fb6235](https://github.com/igorlfs/nvim-dap-view/commit/4fb62357ce36554526060d470cf27135eb297bf6))
* **highlight:** Do not force override highlight groups ([1a6bef3](https://github.com/igorlfs/nvim-dap-view/commit/1a6bef363f4fc2f1edfcb60ebaf7b23a87ff0bc5))
* hijack terminal ([ab13019](https://github.com/igorlfs/nvim-dap-view/commit/ab13019b9d3705d7e97c7fcf02dbbc528ec5b297))
* improve multitab support ([960e219](https://github.com/igorlfs/nvim-dap-view/commit/960e219c6a12b4cd60413d7918c877a1454cee31))
* **jump:** add basic DapViewJump argument completion ([#54](https://github.com/igorlfs/nvim-dap-view/issues/54)) ([47c1c2e](https://github.com/igorlfs/nvim-dap-view/commit/47c1c2eded6f1aca90a61495cef2e8e097f3f801))
* **keymaps:** allow using double click instead of &lt;CR&gt; ([8d08da1](https://github.com/igorlfs/nvim-dap-view/commit/8d08da19c2108b1f2f45d13c7b9728fcbc5d831d))
* **layout:** use `size` instead of `height` and `width` ([#116](https://github.com/igorlfs/nvim-dap-view/issues/116)) ([3d4db4b](https://github.com/igorlfs/nvim-dap-view/commit/3d4db4b741e4fdb236e705d2b92bde13c9c4aba6))
* make buffer non modifiable ([#140](https://github.com/igorlfs/nvim-dap-view/issues/140)) ([cdc0e25](https://github.com/igorlfs/nvim-dap-view/commit/cdc0e25a22f56cac5747b4a8a9e2d06bdb38cc8f))
* make default height proportional to screen size ([5271162](https://github.com/igorlfs/nvim-dap-view/commit/52711627ad85387e0632dfc7d6c7c82ab2b85fbd))
* multi session support ([1183ed9](https://github.com/igorlfs/nvim-dap-view/commit/1183ed980c4280ee4d7bc6266342fddfae12a789))
* navigate from the current view ([ee4f69c](https://github.com/igorlfs/nvim-dap-view/commit/ee4f69c92069fd785b16c5620582969450feff22))
* notification when a variable is copied to the clipboard ([e509cd5](https://github.com/igorlfs/nvim-dap-view/commit/e509cd589702172aeea5ced3cf7a2b6861c6f29d))
* only add expr if not present ([40e36bf](https://github.com/igorlfs/nvim-dap-view/commit/40e36bf0674e2a60f125da4ff350c3943e92d3c5))
* partially restore state when restoring vim sessions ([b8eb024](https://github.com/igorlfs/nvim-dap-view/commit/b8eb02427993e454f7da658e0bcf3d1110423494))
* redraw view after expressions are evaluated ([34bc1ec](https://github.com/igorlfs/nvim-dap-view/commit/34bc1ecd0f65e8b1a2c565177c9e8b685159abc0))
* remove hooks that close the plugin on session end ([9ae880f](https://github.com/igorlfs/nvim-dap-view/commit/9ae880f27c4a5eac7a61aae8bc68d60fc67d17f3))
* restore cursor position per view ([e2adb2a](https://github.com/igorlfs/nvim-dap-view/commit/e2adb2ac37e20da0fe1c6362ea5b66dbdd39ffa8))
* scopes view ([#30](https://github.com/igorlfs/nvim-dap-view/issues/30)) ([b411a0f](https://github.com/igorlfs/nvim-dap-view/commit/b411a0f957f26f2c537202acd3ab18d0608e0344))
* **scopes,watches:** jump to parent node ([#155](https://github.com/igorlfs/nvim-dap-view/issues/155)) ([fdd1ad3](https://github.com/igorlfs/nvim-dap-view/commit/fdd1ad32b441d7e442ded68eab2efb60a5f6be44))
* **scopes:** `s` to set the value of an expression ([aa2c962](https://github.com/igorlfs/nvim-dap-view/commit/aa2c9627df2d2e803222cab14f744a90f2b384ab))
* **scopes:** allow collapsing scopes ([#149](https://github.com/igorlfs/nvim-dap-view/issues/149)) ([bd67e84](https://github.com/igorlfs/nvim-dap-view/commit/bd67e84de295455a5cd994b8f227438e8c696ea9))
* **scopes:** allow reordering variables ([771ccb0](https://github.com/igorlfs/nvim-dap-view/commit/771ccb0543f84195820d24674b4fd6b9bf3b094d))
* **scopes:** set value ([2923811](https://github.com/igorlfs/nvim-dap-view/commit/2923811709ec5b69fc0ccd6b4baa7097a5ec9b54))
* sessions view ([2582a97](https://github.com/igorlfs/nvim-dap-view/commit/2582a972922851778bb28303cc82e57ab21a4c0c))
* set a custom filetype for the help window ([f2527f4](https://github.com/igorlfs/nvim-dap-view/commit/f2527f4d493293935cde3072a996fbc09f9f2fda))
* **setup:** make optional ([75c9025](https://github.com/igorlfs/nvim-dap-view/commit/75c902564f94a2b64a5908594b4ddc606b3ed1cf))
* show keymaps with `g?` ([5ebd677](https://github.com/igorlfs/nvim-dap-view/commit/5ebd6772809a13181267c212784f90f284578ff1))
* slightly better error handling when evaluating ([0215c6b](https://github.com/igorlfs/nvim-dap-view/commit/0215c6be14f6f1f1cce20929687ddb6882e22c49))
* specify adapters for which the terminal should be hidden ([#10](https://github.com/igorlfs/nvim-dap-view/issues/10)) ([80381ef](https://github.com/igorlfs/nvim-dap-view/commit/80381efd1d2684880e842fecbc215a38489a9ebf))
* start watches view ([8a16d0a](https://github.com/igorlfs/nvim-dap-view/commit/8a16d0a2a83f0166b035f69fa876646503ac9670))
* support opening terminal in any direction ([72ba31f](https://github.com/igorlfs/nvim-dap-view/commit/72ba31fa15107659ff049bc7a046d1f9619ddd36))
* switchbuf option ([#39](https://github.com/igorlfs/nvim-dap-view/issues/39)) ([b09f567](https://github.com/igorlfs/nvim-dap-view/commit/b09f5673358b8934422ec80eb26851e6ec5d4a8f))
* **term:** autoscroll ([6fe523b](https://github.com/igorlfs/nvim-dap-view/commit/6fe523b73fa66af53bd402744b50c95aad5f6404))
* **term:** configurable width ([7e3ab6d](https://github.com/igorlfs/nvim-dap-view/commit/7e3ab6d55ea2ca3357df4b9ff9620e5d7cfada79))
* **terminal:** config position ([#9](https://github.com/igorlfs/nvim-dap-view/issues/9)) ([273bcde](https://github.com/igorlfs/nvim-dap-view/commit/273bcde82713604d8ef489a28dff3f514bf69bfa))
* **term:** navigate between nested sessions ([2bf2e00](https://github.com/igorlfs/nvim-dap-view/commit/2bf2e004eed4d4a355a5f030ef9ef59082948b5a))
* **term:** navigate between sessions ([a9e4701](https://github.com/igorlfs/nvim-dap-view/commit/a9e47010e14e0da858fdaa109e804a2d40583180))
* threads and stacks view ([#20](https://github.com/igorlfs/nvim-dap-view/issues/20)) ([360a97f](https://github.com/igorlfs/nvim-dap-view/commit/360a97f627ffc972f710f179dc62bbad36bd09d6))
* **threads:** cursor follows frame ([269ce63](https://github.com/igorlfs/nvim-dap-view/commit/269ce6361d7018ac4f5cce501a1ad75d7c9e7235))
* **threads:** custom formatting ([2e0fc1f](https://github.com/igorlfs/nvim-dap-view/commit/2e0fc1f43173e341d36600df1f97454c818b40b7))
* **threads:** filter threads by name ([a186abf](https://github.com/igorlfs/nvim-dap-view/commit/a186abf6cf082c787221ccaabbfc543f6f9dd831))
* **threads:** highlight current frame ([0e41468](https://github.com/igorlfs/nvim-dap-view/commit/0e41468c2609e97d85bf73373a07283b696a8aa1))
* **threads:** highlight current frame to EOL ([265e5cc](https://github.com/igorlfs/nvim-dap-view/commit/265e5cccf8185494cee6298d01bdb20d142e95be))
* **threads:** highlights for filter ([a14fb28](https://github.com/igorlfs/nvim-dap-view/commit/a14fb28c34d70508785432ad543299a132a650f2))
* **threads:** only show valid frames ([0e3aa00](https://github.com/igorlfs/nvim-dap-view/commit/0e3aa00a8ae86f4d304aa01da3c72f97b23466ae))
* toggle with term ([c86697c](https://github.com/igorlfs/nvim-dap-view/commit/c86697ce5ee5bd7930f3ec3895b8a7b01a98bc52))
* try to keep cursor position ([611eadb](https://github.com/igorlfs/nvim-dap-view/commit/611eadbe35b967956128a8664f3653463154058c))
* tweak docs, simplify auto toggle setup ([56c651a](https://github.com/igorlfs/nvim-dap-view/commit/56c651a31b593c6dac2799752d4ba492b45cf86e))
* types for config validation, add namespace ([ac2b062](https://github.com/igorlfs/nvim-dap-view/commit/ac2b062511fca566cb845bbb7df8afc8e745cca2))
* **ui:** auto-switch inactive headers to icons when width is limited ([3b0c4a9](https://github.com/igorlfs/nvim-dap-view/commit/3b0c4a9c41470eeefeba5d141c4507c66cdf888c))
* update and highlight changed expressions ([ca7906a](https://github.com/igorlfs/nvim-dap-view/commit/ca7906af3c787c8952f87c1ed58c405341fa3d5d))
* use on_session listener to switch sessions ([4ca34f7](https://github.com/igorlfs/nvim-dap-view/commit/4ca34f7cfad5f572353465b9fb195240da843e93))
* use top-level split ([71ed672](https://github.com/igorlfs/nvim-dap-view/commit/71ed6720f04650bd0a21e36283ff15a4111d2ae7))
* watches MVP ([2bbd070](https://github.com/igorlfs/nvim-dap-view/commit/2bbd070cc1936061cb918b4580c4cf95b79222b4))
* **watches:** `setExpression` and `setVariable` requests ([#48](https://github.com/igorlfs/nvim-dap-view/issues/48)) ([fe49f81](https://github.com/igorlfs/nvim-dap-view/commit/fe49f81a6ba13e642bde43b77cec5e523c0628b6))
* **watches:** allow add_expr to take custom expression, `DapViewWatch` in visual mode ([#55](https://github.com/igorlfs/nvim-dap-view/issues/55)) ([6ebc617](https://github.com/igorlfs/nvim-dap-view/commit/6ebc617807990ed886ecb565fc76410249d51518))
* **watches:** allow prepending expressions to list ([#141](https://github.com/igorlfs/nvim-dap-view/issues/141)) ([73ef426](https://github.com/igorlfs/nvim-dap-view/commit/73ef426c6995b04739a02105e413c65f5f3bec69))
* **watches:** bool hl alias ([ebd4778](https://github.com/igorlfs/nvim-dap-view/commit/ebd47788efcc17f459622f7ef8f88788d5c84193))
* **watches:** copy value of variable ([9076a7d](https://github.com/igorlfs/nvim-dap-view/commit/9076a7d5f0bed19e1719491a5b3715915abf6229))
* **watches:** do not use virtual lines  ([#46](https://github.com/igorlfs/nvim-dap-view/issues/46)) ([ca7906a](https://github.com/igorlfs/nvim-dap-view/commit/ca7906af3c787c8952f87c1ed58c405341fa3d5d))
* **watches:** expand variables ([#49](https://github.com/igorlfs/nvim-dap-view/issues/49)) ([adbe984](https://github.com/igorlfs/nvim-dap-view/commit/adbe984fc9f7ccb17e74b44ad1bb1fa8718dce1b))
* **watches:** highlight "nonetype" ([e20d3a1](https://github.com/igorlfs/nvim-dap-view/commit/e20d3a16e7d2adc1bee22b328f77c95c6a556593))
* **watches:** highlight updated variables ([ca7906a](https://github.com/igorlfs/nvim-dap-view/commit/ca7906af3c787c8952f87c1ed58c405341fa3d5d))
* **watches:** refresh when updating session ([fb79f18](https://github.com/igorlfs/nvim-dap-view/commit/fb79f18918c8ae8bbddbb680c80b4f8abb1f5a74))
* **watches:** scroll virtual lines ([299594c](https://github.com/igorlfs/nvim-dap-view/commit/299594c0e20afb985da052f4f2a6a8c0f940d9b8))
* **watches:** sort expressions by insertion order ([03897e1](https://github.com/igorlfs/nvim-dap-view/commit/03897e133f2c6bb03c1aacd57e1632fa042573d0))
* **watches:** update on step ([b35efce](https://github.com/igorlfs/nvim-dap-view/commit/b35efce062bc6dcdc43ee6db24e80585bed913e6))
* **winbar:** add configurable control buttons with support for custom buttons ([#44](https://github.com/igorlfs/nvim-dap-view/issues/44)) ([29dbe37](https://github.com/igorlfs/nvim-dap-view/commit/29dbe37d80ddf257a1aa1b7ada78c53186af9ae7))
* **winbar:** auto refresh on WinClosed,WinNew ([51df784](https://github.com/igorlfs/nvim-dap-view/commit/51df78414479657ad3f083bfa65cba352134c000))
* **winbar:** clickable headers (fix [#35](https://github.com/igorlfs/nvim-dap-view/issues/35)) ([#40](https://github.com/igorlfs/nvim-dap-view/issues/40)) ([ca373a2](https://github.com/igorlfs/nvim-dap-view/commit/ca373a2c8d85a696f667bfc6b14500ad4d386241))
* **winbar:** configurable header labels ([#41](https://github.com/igorlfs/nvim-dap-view/issues/41)) ([de489c1](https://github.com/igorlfs/nvim-dap-view/commit/de489c1b1e0fa426c5e6c42e05218c707e2c7373))
* **winbar:** fancier highlights ([615cef4](https://github.com/igorlfs/nvim-dap-view/commit/615cef4f80fed2e1d1a7f13064f9571d9dbda6fb))
* **windows:** anchor main window to another window ([499b3fa](https://github.com/igorlfs/nvim-dap-view/commit/499b3fae6d44cdd6ac574cef9f6594e3aadcc650))


### Bug Fixes

* **actions:** close leftover term_winnr when closing ([100938b](https://github.com/igorlfs/nvim-dap-view/commit/100938b06f02a54b8f96a6a10e4d0381f50d7152))
* **actions:** don't try to go the previous buffer ([b0b3861](https://github.com/igorlfs/nvim-dap-view/commit/b0b38615064f7fb473523b357256e16a72b60ec5))
* allow closing as the last window ([b0563ca](https://github.com/igorlfs/nvim-dap-view/commit/b0563caf8595e1c3cd65579bb6ec1ca08a943fe6))
* allow overriding `cursorline` ([#143](https://github.com/igorlfs/nvim-dap-view/issues/143)) ([c3dcedd](https://github.com/igorlfs/nvim-dap-view/commit/c3dcedd11715fc1daa59de332df78093e85f8cfd))
* also apply workaround for go adapter ([#148](https://github.com/igorlfs/nvim-dap-view/issues/148)) ([e17b395](https://github.com/igorlfs/nvim-dap-view/commit/e17b395bb0fd99713a13c5f3841520b83b7f7648))
* **auto_toggle:** prefer `disconnect` over `event_exited` to close ([f45fff6](https://github.com/igorlfs/nvim-dap-view/commit/f45fff63c37949a481173c11122967189592bcc3))
* autoscroll in case of early terminal focus ([#111](https://github.com/igorlfs/nvim-dap-view/issues/111)) ([dc07ea1](https://github.com/igorlfs/nvim-dap-view/commit/dc07ea15988be4233445fcf541bda9aa8b3b362d))
* avoid relying on ugly hacks to handle races ([88df133](https://github.com/igorlfs/nvim-dap-view/commit/88df133fff3656aca6488d1d499f7ebd61c3007e))
* **breakpoints:** regression after changing types ([3e5085e](https://github.com/igorlfs/nvim-dap-view/commit/3e5085eba9e4f58c667f9a3b5b349b22edeb4e40))
* **breakpoints:** use top-level split if creating new window ([dbf8d68](https://github.com/igorlfs/nvim-dap-view/commit/dbf8d68ec2d5478839f758448f6ae529f1f81091))
* check if win is valid before updating cursor pos ([a7c68d6](https://github.com/igorlfs/nvim-dap-view/commit/a7c68d6ef82b4f06aadf024f65ed2e1945c59239))
* check if win is valid in more places ([9d620a7](https://github.com/igorlfs/nvim-dap-view/commit/9d620a74edd3e55cb7b56da3f5c014f1fbbf06f5))
* clear win state when switching buffer ([8e5ae13](https://github.com/igorlfs/nvim-dap-view/commit/8e5ae13cf44a6868b4afa21e3278529431259ebd))
* **close:** do not call repl.close() ([e63ceab](https://github.com/igorlfs/nvim-dap-view/commit/e63ceab49feefe65e7a5c0d3706fd04958136830))
* closing the REPL may be necessary ([0fc730b](https://github.com/igorlfs/nvim-dap-view/commit/0fc730bd872ca7ccef416614f4be3a93c6950f0d))
* **config:** another wrong annotation ([6e2a9c6](https://github.com/igorlfs/nvim-dap-view/commit/6e2a9c648925213eeed765570c659a4d0b85ce0a))
* **config:** type annotation ([083abf3](https://github.com/igorlfs/nvim-dap-view/commit/083abf39c6416c11403170bd8d4fcc3abb72da04))
* **console:** apply win options even if console is not active ([c09478f](https://github.com/igorlfs/nvim-dap-view/commit/c09478f5a01c5c7290654580cc732a7adcfe36c3))
* **console:** check if buf is valid before switching ([8972e4f](https://github.com/igorlfs/nvim-dap-view/commit/8972e4fc91222107a6eaae23a63121df07b5a048))
* **console:** do not eagerly refresh winbar ([#136](https://github.com/igorlfs/nvim-dap-view/issues/136)) ([3508566](https://github.com/igorlfs/nvim-dap-view/commit/3508566d29a1c27429f3a91d6a940c205d5d22a1))
* **console:** set options before changing buf ([7b305ec](https://github.com/igorlfs/nvim-dap-view/commit/7b305ecbbdeb5c6fb7463e68e42c44c19add60b9))
* **console:** set window options for the current buffer ([2036cd6](https://github.com/igorlfs/nvim-dap-view/commit/2036cd64e9b7861134b0e6db3f8555936bd36337))
* **DapViewWatch:** switch to Watcher view when repl active ([#8](https://github.com/igorlfs/nvim-dap-view/issues/8)) ([b94ed42](https://github.com/igorlfs/nvim-dap-view/commit/b94ed42f1f40ed9d64c289101baaca39fe355b51))
* delete leftover term_buf when autoclosing ([fb3d8a4](https://github.com/igorlfs/nvim-dap-view/commit/fb3d8a400e16fd9b25024d1b0a116696ab193860))
* **delve:** workaround for misbehavior with exception breakpoints ([#148](https://github.com/igorlfs/nvim-dap-view/issues/148)) ([6be6d3c](https://github.com/igorlfs/nvim-dap-view/commit/6be6d3c3583c2f2e3d04baf1ccb5cfe4d077f30a))
* do not clear term on session termination ([#83](https://github.com/igorlfs/nvim-dap-view/issues/83)) ([7abd59c](https://github.com/igorlfs/nvim-dap-view/commit/7abd59c08ca48ec30770ab0bf542d3a57f3afe34))
* do not eagerly load nvim-dap ([88d8c4e](https://github.com/igorlfs/nvim-dap-view/commit/88d8c4ef1343a607c147fdc4744b7f154605c873))
* do not set foldmethod for views window ([995f5c6](https://github.com/igorlfs/nvim-dap-view/commit/995f5c6a80da3f2a55b5efc352754fb34230c87c))
* do not use `newtab` by default for switchbuf ([280213a](https://github.com/igorlfs/nvim-dap-view/commit/280213aa7a553c03fccf97771e340f991706478c))
* **docs:** define a color for visited links ([#93](https://github.com/igorlfs/nvim-dap-view/issues/93)) ([c738580](https://github.com/igorlfs/nvim-dap-view/commit/c7385808c7d6a4438f6eef50d539d7103146ba2b))
* **docs:** I forgor about gh-pages 💀 ([cc3f40d](https://github.com/igorlfs/nvim-dap-view/commit/cc3f40d926639105af3237f264134069ca5d2885))
* **docs:** redirect to home ([9127888](https://github.com/igorlfs/nvim-dap-view/commit/91278885feaff5041a58726415a73cdf534817e3))
* **docs:** use base when redirecting ([8ec9c33](https://github.com/igorlfs/nvim-dap-view/commit/8ec9c335939bf8951b0dc85db9c117abc4cd0e21))
* don't iterate over variables on error ([cfb960f](https://github.com/igorlfs/nvim-dap-view/commit/cfb960f37b22a3d987287532f4953bd66805e441))
* don't just show a notification if no term_buf was found ([dc3810e](https://github.com/igorlfs/nvim-dap-view/commit/dc3810e92085be626c5914c11899b0a6c53b41c9))
* don't update breakpoints view if current_section is not breakpoints ([3085423](https://github.com/igorlfs/nvim-dap-view/commit/30854235c13e92f138b47cd9dc42d47f434bc829))
* **events:** avoid race condition when getting threads ([8f66dd5](https://github.com/igorlfs/nvim-dap-view/commit/8f66dd5a8a69500e92a914edf157cc801f01c175))
* **exceptions:** apply filters to all sessions that match the adapter ([c75b6da](https://github.com/igorlfs/nvim-dap-view/commit/c75b6da1eb9c5fa1a8722d926182e09fd58cccdc))
* **exceptions:** error in events `after.initialize` if session doesn't have exceptionBreakpointFilters ([ead0226](https://github.com/igorlfs/nvim-dap-view/commit/ead0226a750dd2771dc409b684c352282f1894b1))
* filter conditions ([e2fa55b](https://github.com/igorlfs/nvim-dap-view/commit/e2fa55b89382a924438e453644107839d3c5e9fc))
* forbid certain actions if not stopped ([2896bc2](https://github.com/igorlfs/nvim-dap-view/commit/2896bc28d26507b147b6d7b34caf98a120b7183f))
* get_bufnr may return nil ([#96](https://github.com/igorlfs/nvim-dap-view/issues/96)) ([143411d](https://github.com/igorlfs/nvim-dap-view/commit/143411d3e5d76814345030d7029af935afc7116d))
* handle adapters returning hidden errors ([c4384f4](https://github.com/igorlfs/nvim-dap-view/commit/c4384f417dae719d21a4af0ab62c9a3ae3c518c8))
* handle leftover terminal when there are no sessions ([#144](https://github.com/igorlfs/nvim-dap-view/issues/144)) ([526e597](https://github.com/igorlfs/nvim-dap-view/commit/526e597a67e959c9064bf29d5810a490e7cd5c18))
* handle race condition when auto closing ([#154](https://github.com/igorlfs/nvim-dap-view/issues/154)) ([2e03486](https://github.com/igorlfs/nvim-dap-view/commit/2e034869cee524df5c61d54429c797f4f2f016d7))
* handle setting top-level variables with js-debug ([4b2bd17](https://github.com/igorlfs/nvim-dap-view/commit/4b2bd1773bbb0e2fa740ed6101dfeb50bd98ac38))
* handle switching buffers and tabs in a less hacky manner ([4f279ce](https://github.com/igorlfs/nvim-dap-view/commit/4f279cee2d421ce103506c86f985a3a45878991e))
* handle switching from REPL to console when there's no term_buf ([9efc7eb](https://github.com/igorlfs/nvim-dap-view/commit/9efc7eb267282c7d4b727d4c9ccca07698869618))
* handling if all scopes are expensive ([821a6d0](https://github.com/igorlfs/nvim-dap-view/commit/821a6d049096fea7023d8f5628ad1d35a02c88d0))
* **hl:** reload base links on updating colorscheme ([235f701](https://github.com/igorlfs/nvim-dap-view/commit/235f701073fd9603570c8164106e70cfdb55b2da))
* improve robustness when restoring vim session ([#132](https://github.com/igorlfs/nvim-dap-view/issues/132)) ([daf7289](https://github.com/igorlfs/nvim-dap-view/commit/daf728900a910995a2467a7fbcf71546cb4c6e31))
* infinite loop when fetching term_buf ([e3fcf53](https://github.com/igorlfs/nvim-dap-view/commit/e3fcf5348fa32e8e0d04e7eb3e0ad775907013a9))
* jumping to call in the stack, which expects the dap-view buf ([8e5ae13](https://github.com/igorlfs/nvim-dap-view/commit/8e5ae13cf44a6868b4afa21e3278529431259ebd))
* keep window proportions consistent ([8799d32](https://github.com/igorlfs/nvim-dap-view/commit/8799d323afd4e58463217327e5de25f276051443))
* **keymaps:** make mapping buflocal ([2d68f42](https://github.com/igorlfs/nvim-dap-view/commit/2d68f421fbcf495a5127486bdd5322adf11efe68))
* **listeners:** count sessions without terminals for auto_toggle ([9d057d1](https://github.com/igorlfs/nvim-dap-view/commit/9d057d1a1e6c6a4eafa4d04aca493d32eba7e591))
* **listeners:** delay setting up term buf until `configurationDone` ([1b9a063](https://github.com/igorlfs/nvim-dap-view/commit/1b9a0630d83f5bf1743edc2d498606bd82544d6e))
* listening after event_stopped works best for listening to watches ([3f1f888](https://github.com/igorlfs/nvim-dap-view/commit/3f1f88882788901cd47721f043b2897bc2bdbcbd))
* locally set window options ([186c958](https://github.com/igorlfs/nvim-dap-view/commit/186c9580895f8552a6e0eff8087e643a824dac2d))
* make actions noop if sections are not enabled ([ce304be](https://github.com/igorlfs/nvim-dap-view/commit/ce304be3ed323c04e0ecacec9373933e64434384))
* make scopes widget more robust ([15e17b8](https://github.com/igorlfs/nvim-dap-view/commit/15e17b82130f753baeef17a3f51cd05c37d5c851))
* make sessions widget more robust ([522361a](https://github.com/igorlfs/nvim-dap-view/commit/522361a2d8a2d45617ef1c589384e65a8f0c7100))
* make setup work ☝🏻 🤓 ([74125ec](https://github.com/igorlfs/nvim-dap-view/commit/74125ecba0405370c98723b02beea0958fb63a11))
* minor edge cases when refreshing ([395adc1](https://github.com/igorlfs/nvim-dap-view/commit/395adc1ccfc4b8fab06184baae6ba0a3c5cf6a36))
* minor issues with buf/win state management ([#73](https://github.com/igorlfs/nvim-dap-view/issues/73)) ([1ea46f5](https://github.com/igorlfs/nvim-dap-view/commit/1ea46f5ded7d5885a56adbe9e568bead45a9331c))
* missing variable ([0d22313](https://github.com/igorlfs/nvim-dap-view/commit/0d22313752808f584532d61c23a71780c93a1cb0))
* no need to clear namespace ([cc131a3](https://github.com/igorlfs/nvim-dap-view/commit/cc131a39e8c86f543ebffbe82552772a98b3ba39))
* nowait for delete variable from watch list ([1598abd](https://github.com/igorlfs/nvim-dap-view/commit/1598abdbd13c05d6cc7f73410ab7972d1050a207))
* only close win if it's valid ([18f7d15](https://github.com/igorlfs/nvim-dap-view/commit/18f7d15f340a0ed98bf017993de1eb06e9ee470e))
* potential out of bounds error ([a1ded91](https://github.com/igorlfs/nvim-dap-view/commit/a1ded91d357b0904d7623765161027a5803e219f))
* properly handle buffer deletion ([643345a](https://github.com/igorlfs/nvim-dap-view/commit/643345adbf96484fc2a1bc8f1f4b1542ad500668))
* **README:** typo in highlight groups closing details markup ([#47](https://github.com/igorlfs/nvim-dap-view/issues/47)) ([777624d](https://github.com/igorlfs/nvim-dap-view/commit/777624df5b768acfc693300798d1bbd316430006))
* refresh console when switching sessions ([8d22636](https://github.com/igorlfs/nvim-dap-view/commit/8d22636817c1cd75dc9931493bffee4ba1332d0d))
* refresh eligible views on disconnect ([e1b9e35](https://github.com/igorlfs/nvim-dap-view/commit/e1b9e3503df07d7c3f43abeffa91720a80a7896f))
* refresh exceptions view when initializing a new session ([b205f64](https://github.com/igorlfs/nvim-dap-view/commit/b205f64ec52d7c8f7226ded076491e49b2307535))
* refresh scopes when terminating session ([afa1922](https://github.com/igorlfs/nvim-dap-view/commit/afa19220bfad05322f92806ea24c8dc4f7753a37))
* remove useless command ([e85210b](https://github.com/igorlfs/nvim-dap-view/commit/e85210be1561ff4951e6ef22aeef7aa35d2617ff))
* removes trailing comma ([273bcde](https://github.com/igorlfs/nvim-dap-view/commit/273bcde82713604d8ef489a28dff3f514bf69bfa))
* respect windows.terminal.width option ([9aa35a6](https://github.com/igorlfs/nvim-dap-view/commit/9aa35a66997449cbc9e99f38f37676a008c3a3c6))
* restore current adapter ([926d326](https://github.com/igorlfs/nvim-dap-view/commit/926d3263c22b07e067c9355106e1f89a3f2dedbb))
* restore cursor column ([012be07](https://github.com/igorlfs/nvim-dap-view/commit/012be07eccff8dc0de81dacbcbf306abefc84ffc))
* restore cursor position after switching sessions ([701fc30](https://github.com/igorlfs/nvim-dap-view/commit/701fc30491668fd47bd9dc606c52d247bfa4f8af))
* revert not deleting term buf when no session was run yet ([c88146e](https://github.com/igorlfs/nvim-dap-view/commit/c88146e6652858467e1f18306fe616857fe5f23d))
* **scopes:** explicit message when no scopes are returned ([654bd03](https://github.com/igorlfs/nvim-dap-view/commit/654bd0355c8b63126c21a9efb57da57952c599f0))
* **scopes:** handle missing variables from all scopes ([4f73b98](https://github.com/igorlfs/nvim-dap-view/commit/4f73b98b4db88a953f1998175a4daaea2bf52d28))
* **scopes:** recreate widget when state.buffer changes ([e75ac47](https://github.com/igorlfs/nvim-dap-view/commit/e75ac47ce597fe80f82ce576f2cd71913296ce18))
* **scroll:** do not assume that the current window triggered the autocmd ([bba3a3c](https://github.com/igorlfs/nvim-dap-view/commit/bba3a3cac4b6d27fd3fa4677ccbe58db568ad575))
* **scroll:** fetch winnr on the fly ([8db3e37](https://github.com/igorlfs/nvim-dap-view/commit/8db3e3732484d5717027981837b50dc9f714a273))
* **scroll:** handle autoscroll in case of early terminal focus ([76f219c](https://github.com/igorlfs/nvim-dap-view/commit/76f219c2243a23c6fbfed95856deec58bd4cbec2))
* **scroll:** prevent nil access ([668e9e6](https://github.com/igorlfs/nvim-dap-view/commit/668e9e6e214a3cc8fe811b5c8d8b2776dc79378d))
* set `winfixbuf` ([c0611ef](https://github.com/igorlfs/nvim-dap-view/commit/c0611ef470515e4ec7f6ffbe57b38ea640b8573b))
* set terminal_win_cmd to just create a new buf ([dc31dce](https://github.com/igorlfs/nvim-dap-view/commit/dc31dcefab598c0f36ac2d0b776fb2206a236572))
* setup keymaps for views ([efb540a](https://github.com/igorlfs/nvim-dap-view/commit/efb540a4439f98dd32b5e89485def02fcc7b6f6d))
* some files were in the wrong place for some reason ([922d21d](https://github.com/igorlfs/nvim-dap-view/commit/922d21d29fce5906945f7b33f74efdc03f192193))
* **startup:** lazy load dap-view module ([#53](https://github.com/igorlfs/nvim-dap-view/issues/53)) ([f07180d](https://github.com/igorlfs/nvim-dap-view/commit/f07180d6e16646f89484f8beee0df34a16e55ed3))
* **switchbuf:** check if winfixbuf with `uselast` ([4f8ce88](https://github.com/igorlfs/nvim-dap-view/commit/4f8ce88ed273cee04761f457847599bbda411e5b))
* **switchbuf:** do not assume height in fallback behavior ([9293d1d](https://github.com/igorlfs/nvim-dap-view/commit/9293d1d62c532fe5c66f6d0021501e0a8df497f8)), closes [#122](https://github.com/igorlfs/nvim-dap-view/issues/122)
* **term:** apply term_position option when creating term ([19ea1e5](https://github.com/igorlfs/nvim-dap-view/commit/19ea1e5f076a43c11501c4785a328c3a44093fde))
* **term:** delete buffers when finishing sessions ([a37ff2c](https://github.com/igorlfs/nvim-dap-view/commit/a37ff2c1809dacce5b17c3b4675cd5b5a7e12724))
* **term:** ensure buffer is valid before trying to render ([cd0542d](https://github.com/igorlfs/nvim-dap-view/commit/cd0542d720c3d0d01d909df7b59c0daeea4fc6a9))
* **term:** follow winnr if "console" is enabled ([200127b](https://github.com/igorlfs/nvim-dap-view/commit/200127b641fc221d204c8a26023e67de7aaca52c))
* **term:** handle switching terms for nested js session ([b65888e](https://github.com/igorlfs/nvim-dap-view/commit/b65888e369acc47ab73ed5e755c5a8b498cc1663))
* **term:** make buf unlisted ([ebed529](https://github.com/igorlfs/nvim-dap-view/commit/ebed5294735a9ed9a843c1a2479d9fa37f75620c))
* **term:** make children inherit term buf from their parent ([e83c5e9](https://github.com/igorlfs/nvim-dap-view/commit/e83c5e9e62c8fe10d99d821fc552fb689c0c827c))
* **term:** make notifications less noisy ([5acdcde](https://github.com/igorlfs/nvim-dap-view/commit/5acdcde8076e9284cc61f399610c7679e3b9e6ce))
* **term:** schedule cursor setting for autoscroll ([#104](https://github.com/igorlfs/nvim-dap-view/issues/104)) ([603170a](https://github.com/igorlfs/nvim-dap-view/commit/603170a8bad75286082c2400cfd98ddea2085fe1))
* **threads:** avoid out of sync frame ids ([fc03150](https://github.com/igorlfs/nvim-dap-view/commit/fc0315087a871f9e74ef88559760b81dae81bc6d)), closes [#61](https://github.com/igorlfs/nvim-dap-view/issues/61)
* **threads:** do not refresh after stackTrace ([278fb4a](https://github.com/igorlfs/nvim-dap-view/commit/278fb4a90962e67d3fbf2607ffb426ad817c0b44))
* **threads:** don't show stack if no thread is stopped ([b617367](https://github.com/igorlfs/nvim-dap-view/commit/b617367e0c9086545ec8f18f5a11c2f6aaecce48))
* **threads:** don't use an empty table inside request ([dd949de](https://github.com/igorlfs/nvim-dap-view/commit/dd949de720c641a083ed639a0bf31709986ca29c))
* **threads:** enhance cursor pos stability when actions are run ([c3451ba](https://github.com/igorlfs/nvim-dap-view/commit/c3451babb7c860606424d2845ff84b30bf7e3a98))
* **threads:** ensure is stopped when setting frame ([559e2ff](https://github.com/igorlfs/nvim-dap-view/commit/559e2ff5dfa998c77a14d6b1941752a96c83e9a4))
* **threads:** handle out of bounds cursor position ([2b8870b](https://github.com/igorlfs/nvim-dap-view/commit/2b8870b08ea50aafea23cfc60fb1f612d7cc2726))
* **threads:** restore cursor position ([4eac690](https://github.com/igorlfs/nvim-dap-view/commit/4eac690a061aedf9523afc1557beb965cac18c1f))
* **ui:** account for double-width characters in label width calculation ([ecc95c9](https://github.com/igorlfs/nvim-dap-view/commit/ecc95c9bfec0fa79c817c849e1e69a6a7017cd17))
* **ui:** incorrect calculation of `controls_len` ([aa5315d](https://github.com/igorlfs/nvim-dap-view/commit/aa5315d4d211c749efe0512a81fb4d955e4a7fb2))
* use correct parameters for variables request ([1a4bf39](https://github.com/igorlfs/nvim-dap-view/commit/1a4bf396bace0d4bb2588aefa2aca4def4489b02))
* use default namespace when defining hlgroups ([a9d8b51](https://github.com/igorlfs/nvim-dap-view/commit/a9d8b51c984796e32a579ac1f672411b1e2e7f45))
* uses terse style for setting buftype and updates readme ([75845f4](https://github.com/igorlfs/nvim-dap-view/commit/75845f4bbd0751017762989f046ab80dd2b62ca4))
* **watches:** always reevaluate expressions, even if hidden ([7fbdd14](https://github.com/igorlfs/nvim-dap-view/commit/7fbdd1432646c89d13af587bb240743a8a60ac1d))
* **watches:** clear stored cache on redraw ([cbf4f05](https://github.com/igorlfs/nvim-dap-view/commit/cbf4f05b86dbbf01b74717b7445df8a63310da71))
* **watches:** edge case when setting a variable with a slow adapter ([b257cab](https://github.com/igorlfs/nvim-dap-view/commit/b257cab597d810b60882ac1637eef762cbc56ed2))
* **watches:** ensure redraw always happens after user actions ([4b0adae](https://github.com/igorlfs/nvim-dap-view/commit/4b0adae3dd2b1eb17b5ab69d69327bbb93d33939))
* **watches:** improve cursor position restoration ([25d8ef1](https://github.com/igorlfs/nvim-dap-view/commit/25d8ef1a815946fd4563215ff57e2fc127fce68c))
* **watches:** reset expanded state when setting var/expr ([57f31df](https://github.com/igorlfs/nvim-dap-view/commit/57f31df68a35510cb062bbe93835d2eddb84bf0f))
* **watches:** trimming variables too much ([eea1ec3](https://github.com/igorlfs/nvim-dap-view/commit/eea1ec389b60392aca42fc8ab8640e8fe4512f65))
* **watches:** workaround should only be used if there are expressions ([033b675](https://github.com/igorlfs/nvim-dap-view/commit/033b675efc3067a0fc7501f3b5247f02f5adedd9))
* **widgets:** always refresh ([0e9a872](https://github.com/igorlfs/nvim-dap-view/commit/0e9a87271cdd5f83a289a18c42ed6087aa3731ee))
* **widgets:** ensure window is valid before cleanup ([9f62327](https://github.com/igorlfs/nvim-dap-view/commit/9f62327666749fb33f530af7096c0941dd0df7ca))
* **winbar:** fail gracefully if view is not found ([e4145c4](https://github.com/igorlfs/nvim-dap-view/commit/e4145c4851c536a4f35ddd5b7b2d80d4daa096ed))
* **winbar:** improve validations ([aa189f0](https://github.com/igorlfs/nvim-dap-view/commit/aa189f0f4d9e998f761a3a348e2d15bb484992ec))
* **winbar:** only consider enabled fields to calculate length ([25dead9](https://github.com/igorlfs/nvim-dap-view/commit/25dead9fc459ca8a1e555dda74fcfea711917290))
* **winbar:** only count useful characters in length calculation ([aaaf2aa](https://github.com/igorlfs/nvim-dap-view/commit/aaaf2aa0e2dcaf7b0f8d5f531662a9f181a7b89d))


### Performance Improvements

* **watches:** massive rewrite to boost performance ([635f06a](https://github.com/igorlfs/nvim-dap-view/commit/635f06a605ceb4edc0b292e9845fdd172875c237))
* **watches:** remove unnecessary listener ([1fe98bc](https://github.com/igorlfs/nvim-dap-view/commit/1fe98bcb9dd5e28d659cf151960579f56f7a5019))


### Reverts

* **docs:** redirect to home ([116570c](https://github.com/igorlfs/nvim-dap-view/commit/116570ca3cfb64e2ebf96a72bd7858eedbd386b2))


### Documentation

* advise against lazy loading ([fd28190](https://github.com/igorlfs/nvim-dap-view/commit/fd28190c1d07b7b7818af6385d4f174be46a91d9))
* remove help file ([efa8f25](https://github.com/igorlfs/nvim-dap-view/commit/efa8f259046ae4b37cf2d65c7de262885d7fd892))


### Miscellaneous Chores

* cleanup README ([3a25929](https://github.com/igorlfs/nvim-dap-view/commit/3a259295786315fd059774e6ef615142af6cd12d))


### Code Refactoring

* **config:** merge `terminal.start_hidden` into `auto_toggle` ([#123](https://github.com/igorlfs/nvim-dap-view/issues/123)) ([f1ddcff](https://github.com/igorlfs/nvim-dap-view/commit/f1ddcff3b872af3b0e20d971e86e58756bf4c4d7))


### Continuous Integration

* do not autogenerate help file ([f9071c8](https://github.com/igorlfs/nvim-dap-view/commit/f9071c8e8a734b5cca54a31d3dd8f6b3313bd32c))
