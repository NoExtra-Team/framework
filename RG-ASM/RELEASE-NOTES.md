# rg-asm release notes

> The assembler and linker for Atari ST, TT, Falcon, Jaguar, Lynx, 8-bit, and 2600/5200/7800. Newest release first.

## 0.14.16 — 2026-12-22

Refuses combinations that corrupt output streams and stops silent wrong output on raw-byte lines and symbol ordering.

### Bug fixes

- **Raw bytes at line head**: A line starting with raw non-ASCII bytes now fails with an error naming the line. Assembly no longer skips such lines silently and succeeds.
- **JSON with dash output**: Combining JSON output with a dash output name is now refused. The artifact and the report no longer interleave on stdout.
- **JSON help requests**: Asking for help with JSON output enabled now emits the JSON error envelope. Text help is no longer dumped where JSON was requested.
- **Symbol sort by value**: The value order now sorts by symbol value in objects and sidecars. It no longer falls back to alphabetical order.
- **Duplicate detection**: Giving one file under two spellings now warns. Detection follows symlinks and dot segments instead of comparing text.
- **DSP definedness probe**: The probe now sees command-line defines. A define given on the command line satisfies it.

### Improvements

- **Documentation accuracy**: The manual now states the spaced operator rule for Motorola dialects and the exact JSON parse-error behaviour.
- **DSP origin flags**: The origin flags now document that a source origin directive wins over the initial value.

## 0.14.15 — 2026-12-22

Caps repeated non-ASCII warnings when assembling binary or invalid input files.

### Bug fixes

- **Repeated non-ASCII warnings**: Capped repeated non-ASCII source warnings to three per file plus one summary notice so binary inputs no longer flood stderr.

## 0.14.14 — 2026-12-22

Fixes a bare-metal build failure in mapped include path lookup.

### Bug fixes

- **Mapped include path lookup**: Fixed an iterator item-type mismatch when searching the working directory first for mapped include paths on bare-metal targets.

## 0.14.13 — 2026-12-21

Fixes silent wrong output in mixed links and backslash label lines.

### Bug fixes

- **Mixed links keep command-line order**: Linking an object file beside a source now places sections in the order given. The entry point no longer moves when the object comes first.
- **Backslash label lines**: An instruction after a backslash label prefix on the same line is assembled instead of being dropped.
- **Output to standard output**: Writing the artifact to a dash output name now sends it to standard output. No file named `-` is created.
- **Quiet listings**: A quiet listing capture now contains only the listing. No trailing wrote line is added.
- **Command-line arguments**: A non-UTF-8 argument now produces a clean error naming the offender. The assembler no longer crashes on it.
- **JSON usage errors**: With JSON output enabled, command-line parse failures now emit the JSON error envelope.
- **Include diagnostics**: JSON include errors now report the correct kind and error code. Messages are cleaned and columns point at the include keyword.
- **Invalid define names**: Defines whose names are not valid identifiers are now rejected. The error names the offending define.
- **Target and CPU checks**: An explicitly requested Atari target beside a foreign CPU is now refused. A Jaguar target without a CPU warns about the control CPU default.
- **ELF machine type**: 6502 and Jaguar RISC objects no longer claim the MC68000 machine type. They stamp no machine and carry the architecture in the object.
- **Path mapping**: Mapped include paths now also resolve from the working directory. The documented layout assembles again.
- **Format validation order**: An unknown output format name is now reported before the no-inputs error. Unknown DSP formats are refused instead of falling back silently.
- **Duplicate inputs**: Giving the same input twice now warns. The file is no longer linked twice without a word.

### Improvements

- **Dependency listing**: The dependency list now prints the primary source first. It matches the make form.
- **List output**: The vasm_mot and vasm_std dialect spellings are now shown beside their dialects.

## 0.14.12 — 2026-12-21

Fixed silent wrong object output and improved diagnostic reporting across 680x0 and DSP assembly.

### Bug fixes

- **Location counter in data**: `dc.w *` now emits the current location counter instead of dropping the operand, while trailing comments after `*` stay ignored.
- **Malformed expressions and literals**: Bare `$` and missing operands now warn by default and fail in strict mode. Malformed numeric literals warn at the literal while still failing to assemble.
- **DRI object relocations**: Classic DRI output now writes 16-bit PC-relative relocations with the right symbol index and rejects unsupported relocation types instead of emitting broken entries.
- **Object emitter refusals**: `l.out` output now rejects relocations instead of emitting zeros. SEKA objects reject PC-relative relocations and pass data relocations through.
- **Include and CLI diagnostics**: Include errors keep full source locations and severity across text, JSON and error files. Removed duplicate prefix text and repeated define-error lines.

### Improvements

- **Command-line documentation**: Aligned README and reference docs with current flags, list-topic exit codes and dialect counts.

## 0.14.11 — 2026-12-21

Strengthened 6502 assembler regression coverage across three dialects. No intended changes to assembled output.

### Improvements

- **ca65**: Verified short-branch encoding for all eight long-branch conditions.
- **MADS**: Simplified procedure signature parsing and expanded checks for register arguments and variable widths.
- **DASM**: Simplified macro scanning and expanded checks for blank lines, comments and consecutive macro definitions in included files.

## 0.14.10 — 2026-12-19

Fixes raw binary text base addresses and rejects unsupported embedded symbol flags on Jaguar targets.

### Bug fixes

- **Raw binary base addresses**: Flat binary output now honours the configured text start address when resolving labels, including across relaxation passes.
- **Jaguar symbol options**: Targeting Jaguar now rejects explicit embedded symbol table formats instead of silently exiting without a symbol table.

## 0.14.9 — 2026-12-19

Aligned pipeline pairing cycle reports with displayed instructions and added more vasm listing and output flags.

### New features

- **Listing and dependency flags**: Added hidden options for octal opcodes and wide plain-text listings, and accepted `-dependall` in vasm compatibility mode.
- **Output sub-options**: Mapped `-stdsymbols` and `-monst` alongside long-name symbol support and section start addresses in vasm compatibility mode.

### Bug fixes

- **Pipeline pairing report**: Scoped displayed instructions and cycle totals to the same window so every instruction counted in the saving is shown.

## 0.14.8 — 2026-12-19

Expanded vasm command-line compatibility with optimisation reporting, listing controls, include deduplication, and error limits.

### New features

- **Optimisation report alias**: Added `--showopt` as an alias for `--opt-report` in both native and vasm compatibility modes.
- **vasm compatibility flags**: Added dialect and warning switches alongside pass-limit and output-control aliases for unmodified vasm command lines.
- **Listing controls**: Added hidden options to cap hex bytes per line and omit opcode bytes in plain-text listings.
- **Include deduplication**: Added a hidden flag to skip repeated includes without requiring `OPT INCONCE`.
- **Macro and error limits**: Added hidden limits for macro recursion depth and maximum reported error diagnostics.

### Bug fixes

- **vasm CPU aliases**: Fixed `-m68008` and `-m68020up` in vasm compatibility mode so they map to the 68000 and 68020 targets instead of invalid CPU names.

## 0.14.7 — 2026-12-18

Fixed maximum-skip handling for word alignment in GNU assembly.

### Bug fixes

- **Word alignment**: The maximum skip now limits padding, including when nearby branches change size.

### Breaking changes

- **CNOP alignment**: Relocatable output now rejects non-power-of-two alignments that cannot be preserved after loading. Fixed-origin flat binaries still support them.

## 0.14.6 — 2026-12-17

Preserved section alignment requested by CNOP directives in relocatable object files.

### Bug fixes

- **Section alignment for CNOP**: Relocatable sections now record the alignment requested by `CNOP` directives so the linker keeps aligned code and data on the right boundary.

## 0.14.5 — 2026-12-17

Expanded GNU assembler compatibility on 680x0 with word-fill alignment, single-precision floats, and absolute width suffixes.

### New features

- **GAS directives and float literals**: Added `.balignw` with repeating word fills, `.single` directives, and decimal floating-point literals in GNU mode.
- **GAS operand widths and mnemonics**: Added word and long absolute address width suffixes and `moveql` mnemonic support in GNU assembly.

## 0.14.4 — 2026-12-17

Fixed a bug where asking for an optimisation report in JSON could change the generated machine code. Also improved large object file compatibility and command-line diagnostics.

### Bug fixes

- **Instruction reordering**: JSON output, cycle snapshots and summary reports now preserve instruction scheduling on the 68000 and 68010.
- **Cycle counts**: Reports measure the final instruction order, including savings from pipeline pairing.
- **Large ELF objects**: Symbols in sections numbered 65,280 and above now use extended section indices so external tools can identify them correctly.
- **Atari 7800**: Cartridge titles containing non-ASCII characters or exceeding 32 bytes are rejected instead of being silently truncated.
- **Jaguar**: Unsupported symbol dump formats now produce an error instead of silently omitting the requested file.

### Improvements

- **Command-line help**: The help for symbol output explains which targets support each format and where the output is written.
- **Linker diagnostics**: Unrecognised object files produce a more useful error message with examples of supported formats.

## 0.14.3 — 2026-12-16

Optimisation reports now show how each rewrite contributes to the bytes saved on an instruction.

### Bug fixes

- **Savings**: Reports include overlapping rewrites and identify register loads correctly.
- **Source locations**: Reports preserve instruction columns and current-address operands. Source lines stay accurate across comments.
- **Pipeline pairing**: Long reordered blocks show their full byte counts and correct instruction addresses.
- **Cycle counts**: Reports omit timings when the target has no cycle model.

## 0.14.2 — 2026-12-16

Fixed a hang when assembling recursive macros containing labelled calls. The assembler now stops at the recursion limit and reports an error promptly.

### Bug fixes

- **Error reporting**: Independent macro calls continue to be checked after a recursion error.

## 0.14.1 — 2026-12-16

Added ELF32 extended section numbering support for objects with 65,280 or more sections.

### Improvements

- **Extended ELF32 section indices**: ELF emission now supports objects with 65,280 or more sections using extended section numbering.

## 0.14.0 — 2026-12-16

Added an optimisation report showing every 68000 transform applied during assembly, along with byte and cycle savings for the target CPU.

### New features

- **Per-line optimisation report**: Pass `--opt-report` to list each 68000 instruction rewritten by the optimiser, showing the source location alongside original forms and bytes saved.
- **Target CPU cycle savings**: Optimisation reports include per-instruction and total cycle deltas for the selected 68000-series CPU, and also appear in `--json` output.
- **Pipeline pairing and Devpac toggle**: Reports include instruction-pairing blocks from `--opt-reorder` in a separate section, and Devpac `OPT OW+` directives toggle reporting per region.

## 0.13.90 — 2026-12-16

Fixed help for subcommands and the source positions shown for unrecognised instructions. Scripts now get a clear error when a list topic is missing.

### Bug fixes

- **Command help**: Help for `list` and `lsp` now shows the full command and shared options in the same colours as the main help. The full option list also includes the vendor compatibility switch.
- **Missing list topic**: Running `list` in JSON mode without a topic now returns a JSON error and exits with status 1. Plain `list` still shows the available topics.
- **Instruction locations**: Errors for unknown instructions now point to the start of the mnemonic. Adding a trailing comment no longer moves the reported column.

## 0.13.89 — 2026-12-16

Compact, colour-styled help output and topic listings across terminals.

### Improvements

- **Styled CLI help**: Help output and topic listings now render in the Reservoir Gods cyan-and-magenta palette on colour terminals and fall back to plain text on pipes or consoles without colour support.
- **Compact help layout**: Default help now presents a concise single-line option summary across six sections, with advanced and compatibility flags grouped into dedicated help pages.
- **Topic listing ergonomics**: Global display flags now apply to topic listings, and running the list subcommand without a topic displays its usage summary.

## 0.13.88 — 2026-12-15

Diagnostic test dumps now include section relocations alongside raw bytes and symbols.

### Bug fixes

- **Relocations in diagnostic dumps**: Test dump output now lists each section's relocation records alongside its raw bytes and symbols.

## 0.13.87 — 2026-12-15

Fixed GAS global jump and call relaxation when upstream branch growth pushes a folded displacement past 16-bit range.

### Bug fixes

- **GAS global jump and call relaxation**: Folded global `jmp` and `jsr` instructions now record relaxation notes so they promote to 32-bit absolute forms when upstream growth crosses 16-bit range.

## 0.13.86 — 2026-12-15

Polished CLI diagnostics, compatibility shims, JSON reporting, and public documentation across supported Atari targets.

### Improvements

- **Help and JSON reporting**: Updated help pages with missing output formats and page-crossing warnings while aligning summary and dependency reporting across target backends.
- **Archive linking and extended 68k extensions**: Added support for additional 68k source file extensions, static archive inputs during linking, and long-name DRI symbol output when enabled.

### Bug fixes

- **Warning suppression and option validation**: Preserved hard assembly errors when warnings are suppressed and rejected invalid colour or flag arguments with accurate error codes.
- **Vendor compatibility shims**: Fixed flag translation and target defaults across heritage Motorola and 6502 assembler compatibility modes.

## 0.13.85 — 2026-12-15

Improved section and symbol fidelity across diagnostic, object, and DSP outputs alongside forward-reference layout and base-register fixes.

### Improvements

- **Sectioned test dumps**: Diagnostic test output now preserves individual sections and symbol records instead of flattening everything into one block.
- **VOBJ section alignment and empty sections**: VOBJ objects now preserve requested section alignment and retain empty sections that define symbols or receive relocations.

### Bug fixes

- **Base-register displacements and addends**: Zero-displacement checks and cross-section symbol addends now stay consistent under active base-register directives.
- **Forward-reference layout parity**: Forward-reference immediate optimisations now select consistent instruction sizes across layout and emission passes.
- **Large DSP block fill counts**: DSP load output no longer truncates block fill counts above 65,535 words.

## 0.13.84 — 2026-12-15

Added Motorola S-record, Intel HEX, and vbcc VOBJ output formats alongside broader vasm directive and optimisation compatibility.

### New features

- **S-record and Intel HEX output**: Added `--format=srec` and `--format=ihex` output along with matching compatibility flags.
- **vbcc VOBJ object output**: Added `--obj=vobj` and `-Fvobj` support for linking 68k objects with vlink.
- **vasm directives and small-data mode**: Added `basereg` base-register directives alongside `--small-data` addressing and diagnostic text output.
- **vasm optimisation parity**: Added 68000 and 68020+ multiply, divide and shift optimisations for vasm compatibility.

### Improvements

- **Flat binary compatibility**: Aligned raw binary output with vasm across section relocatability, label addressing and immediate folding.

### Bug fixes

- **Quiet and JSON help output**: Passing JSON output mode or clustered quiet flags now suppresses the Reservoir Gods masthead so machine-readable output stays clean.
- **Local labels named endb**: Dot-local labels such as `.endB` without an operand now parse as labels instead of colliding with the `ENDB` directive.

## 0.13.83 — 2026-12-15

Fixed unsized 68020+ conditional branch relaxation.

### Bug fixes

- **68020+ unsized conditional branches**: Unsized `Bcc` instructions targeting a displacement outside the 16-bit signed range now relax to the 32-bit 68020+ long branch form instead of failing pass-two encoding.

## 0.13.82 — 2026-12-14

Added the Reservoir Gods masthead to help and list output, updated the masthead tagline, and added a quick-start example to help.

### Improvements

- **Help and list masthead**: Running help or list commands now displays the Reservoir Gods masthead unless quiet or JSON output is requested.
- **Quick-start help header**: The help header now opens with a simple assembly and link example for new users.
- **Masthead tagline**: Updated the masthead tagline to list 680x0, 6502 and DSP 56k assembly.

## 0.13.81 — 2026-12-14

Fixed subcommand help flags and JSON error reporting for unsupported list topics.

### Bug fixes

- **Subcommand help flags**: Passing the help flag to the list or language server subcommands now prints their help text instead of failing.
- **JSON list errors**: Requesting JSON output for unsupported list topics now returns a structured JSON error instead of plain text on standard output.

## 0.13.80 — 2026-12-14

Fixed dependency-only depfile builds, 6502 page-crossing error promotion, and repeated symbol output files.

### Bug fixes

- **Dependency-only depfile builds**: Dependency-only modes no longer assemble or write a binary when a custom dependency output file is also requested.
- **Page-crossing warning errors**: Promoting 6502 page-crossing warnings to errors by category now fails the build as expected.
- **Repeated symbol outputs**: Passing multiple symbol output options now writes every requested symbol and equate file instead of keeping only the last one.

## 0.13.79 — 2026-12-14

Reorganised the command-line interface with grouped help, cleaner subcommands, and consistent flag syntax. Fixed escaped-quote handling in failed-build input protection.

### New features

- **Progressive help pages**: Core options now appear in grouped sections under `--help`, while `--help-targets` and the compatibility and full help flags cover specialist options.
- **LSP and list subcommands**: `rg-asm lsp` starts the language server and `rg-asm list` prints supported targets, CPUs and warning categories.

### Improvements

- **Consistent flag syntax**: Value-taking long options now accept both space-separated and equals forms, and boolean switches follow a uniform enable and disable naming pattern.
- **Consolidated option groups**: ColdFire targets, section bases and symbol reports now use grouped options instead of scattered single-purpose flags.
- **Summary output capitalisation**: Fixed the post-assembly summary line to start with a capital letter.

### Bug fixes

- **Single-quoted escape protection**: Failed builds now track backslash escapes only inside double-quoted strings when scanning semicolon-separated lines so character literals cannot hide included files.

### Breaking changes

- **Removed legacy option aliases**: Deprecated standalone flags such as `-c` and `--obj-format` have been removed in favour of the new subcommands and consolidated options.

## 0.13.78 — 2026-12-13

Fixed failed-build input protection when GAS directives follow strings with escaped quotes.

### Bug fixes

- **Escaped-quote include scanning**: Failed builds now track escaped quotes inside strings on semicolon-separated lines so writing an error log cannot overwrite included files.

## 0.13.77 — 2026-12-13

Fixed relocatable MOVEP displacements and semicolon-separated include protection on failed builds.

### Bug fixes

- **Relocatable MOVEP displacements**: MOVEP instructions now emit 16-bit relocations for external symbols, local labels, and symbol differences instead of rejecting them as unresolved constants.
- **Semicolon-separated includes**: Failed builds now scan statements after semicolons on a line so writing an error log cannot overwrite included files in multi-statement lines.

## 0.13.76 — 2026-12-13

Added linker compatibility checks for optional C++ runtime profiles in ELF objects.

### Improvements

- **C++ runtime profile markers**: ELF objects compiled with optional RTTI or exception support now carry local profile markers that survive partial links and reject mismatched object mixes at link time.

## 0.13.75 — 2026-12-13

Fixed failed-build input protection for legacy Latin-1 sources and colonless-labelled includes.

### Bug fixes

- **Legacy include protection**: Failed builds now scan Latin-1 sources and colonless-labelled include directives so writing an error log cannot overwrite referenced files.

## 0.13.74 — 2026-12-13

Fixed PC-relative references to undefined weak symbols in fixed-address raw binaries.

### Bug fixes

- **Raw binary weak branches**: Fixed-address raw binary outputs linked at base `0` now resolve PC-relative references to undefined weak symbols instead of rejecting them as relocatable GEMDOS images.

## 0.13.73 — 2026-12-12

Fixed error-log appending across repeated failing builds and tightened partial ELF link branch markers.

### Bug fixes

- **Error log appending**: Repeated failing builds now append to an existing diagnostics log instead of failing with a file-exists error while still protecting source and binary includes.
- **Partial ELF branch markers**: Partial ELF links now keep branch-target markers strictly for local word branches and leave PC-relative data references and global symbols untouched.

## 0.13.72 — 2026-12-12

Added clearer names for standard and Motorola assembly syntax. Fixed a bug that could turn a missing constant into zero.

### New features

- **Assembly syntax**: Use `--dialect=vasm_std` for standard syntax or `--dialect=vasm_mot` for Motorola syntax. Motorola syntax remains the default.
- **C symbol names**: Use `--underscore` to prefix ELF imports and exports with an underscore. Local labels keep their original names.

### Bug fixes

- **Missing constants**: Instructions such as `moveq` now report an error if the assembler cannot resolve the immediate value. Previously the instruction could use zero instead.
- **Syntax errors**: In Motorola mode the assembler now points to the `.type` directive and suggests `vasm_std`. It used to report duplicate labels and unknown instructions.

## 0.13.71 — 2026-12-12

Fixed a branch range error that could appear when linking object files in stages.

### Bug fixes

- **Partial ELF links**: The final link can widen a word branch to an alias if its target moves out of range after a partial link.

## 0.13.70 — 2026-12-12

Builds reject output paths that would overwrite an input file. This release also fixes linking errors that could send branches or symbol references to the wrong address.

### New features

- **Atari 8-bit object linking**: Native o65 objects can be passed straight to the linker. Check and dependency modes can read those objects without writing a binary.
- **Legacy 6502 objects**: Use `--legacy-6502-elf` to identify a trusted older ELF object that lacks a 6502 architecture tag.

### Bug fixes

- **Input and output collisions**: Refuses to overwrite sources or included files. An earlier source in the same invocation cannot overwrite a binary include used by a later source.
- **Object architecture checks**: Refuses incompatible ELF objects before linking and still allows Jaguar builds to combine 68000 code with GPU or DSP code.
- **Option checks**: Check mode rejects unsupported options for the chosen CPU, with the same error in the exit status and JSON report.
- **JSON build reports**: 6502 reports include cycle timings and identify listing and dependency files by their role.
- **DSP files in editors**: The editor recognises the same standalone DSP source extensions as the command line.
- **Undefined weak symbols**: A definition from another object can satisfy a weak reference. If no definition is available, the reference resolves to zero.
- **Branches to aliases**: A word branch through a `SET` alias can grow when linking moves its target out of range.
- **Weak symbol arithmetic**: A weak symbol inside a label difference cannot redirect a reference based on a different label.

## 0.13.69 — 2026-12-12

Fixed a bug that could give the same function different addresses in separately assembled files.

### Bug fixes

- **Weak function addresses**: Taking the address of a weak function in the file that defines it now gives you the address chosen by the linker.

## 0.13.68 — 2026-12-11

Fixes multiline string operands after colonless operand-free labels.

### Bug fixes

- **Colonless label multiline strings**: Preserves multiline string operand lexing when a colonless label shares its name with an operand-free instruction such as `NOP`.

## 0.13.67 — 2026-12-11

Distinguishes absolute and PC-relative external relocations in Amiga Hunk objects, prevents column-0 directives from arming multiline string lexing, and preserves user symbols named SozobonX.

### Bug fixes

- **Amiga Hunk external relocations**: Emits distinct `HUNK_EXT` record kinds for absolute and PC-relative external references across 8-, 16- and 32-bit widths.
- **Column-0 comment quotes**: Prevents column-0 operand-free directives followed by undelimited trailing comments with quotes from consuming subsequent source lines as multiline strings.
- **SozobonX sentinel collision**: Keeps the `SozobonX` object header sentinel separate from user symbols so exports and external references named `SozobonX` are preserved.

## 0.13.66 — 2026-12-10

Completes Lattice Amiga Hunk external symbols, adds SozobonX and Josy DRI object parity, fixes Seka section relocations, and aligns historical assembler defaults.

### Improvements

- **Lattice Amiga Hunk externals**: Emits external definitions and external references in Amiga Hunk objects and keeps section creation order across code, data and BSS hunks.
- **SozobonX and Josy DRI output**: Emits `SozobonX` extended symbol headers and long-name continuation records, and matches native symbol visibility and relocation tracking.
- **Historical dialect defaults**: Aligns default branch and size-optimisation behaviour across Atari ST assemblers with their native tools and keeps explicit `OPT O+` presets active.

### Bug fixes

- **Seka linkable relocations**: Emits distinct code and data relocation tags with section-relative target offsets in Seka linkable objects.
- **Devpac and Metacomco DRI relocations**: Maps intra-file text, data and BSS relocations to their standard DRI section indices.

## 0.13.65 — 2026-12-10

Aligns terminal chrome colours with the shared tool palette.

### Improvements

- **Unified terminal palette**: Aligns interactive banner and diagnostic colours with the shared tool palette.

## 0.13.64 — 2026-12-10

Fixes doubled quotes in string literals, trailing-comment box characters, stray quotes in comments, and parenthesised bitwise comparisons.

### Bug fixes

- **Doubled quotes in strings**: Repeated single or double quotes inside string literals now collapse to a single quote character in Motorola dialects.
- **Trailing comment characters**: Trailing backslashes after whitespace and pipe characters before non-expression tokens are now treated as comment text rather than line continuations or bitwise operators.
- **Comment quotes before strings**: Stray double quotes in undelimited trailing comments now end at the line break instead of swallowing lines up to a later string literal.
- **Parenthesised bitwise comparisons**: Parenthesised conditions with a bitwise operator on the left of a comparison now parse and evaluate properly.

## 0.13.63 — 2026-12-10

Allows user-defined print macros to shadow the built-in print directive and ignores un-semicoloned trailing comments on unquoted include and binary-include paths.

### Bug fixes

- **User print macro shadowing**: User-defined `print` macros now shadow the built-in `PRINT` directive instead of emitting assembly-time messages.
- **Unquoted include path comments**: Unquoted `incbin` and `include` paths now stop at whitespace so trailing comments without semicolons are no longer treated as part of the filename.

## 0.13.62 — 2026-12-10

Routes interactive terminal output for Windows and basic consoles, and fixes unsized address-register defaults, labelled alignment, CCR masking, word string packing, and unclosed quotes.

### Improvements

- **Terminal colour and fallback rendering**: Interactive output now adapts to terminal capabilities, enabling ANSI colours on Windows consoles while stripping escapes on pipes and using ASCII glyphs on basic terminals.

### Bug fixes

- **Unsized address-register defaults**: Unsized `movea` and `cmpa` instructions now default to 16-bit word size instead of 32-bit long size, matching Motorola assemblers.
- **Labelled alignment directives**: Labels placed on the same line as an `even` alignment directive now bind to the aligned address rather than the unaligned byte offset.
- **CCR immediate masking**: Immediate operands targeting the condition code register now mask the high byte to zero across logical immediate instructions.
- **Word and long string packing**: String literals in `dc.w` and `dc.l` directives now pack big-endian into 16-bit words and 32-bit longwords rather than expanding each character to a full element.
- **Unterminated comment quotes**: Unclosed double quotes in trailing comments now stop at the end of the line instead of swallowing the rest of the file.

## 0.13.61 — 2026-12-10

Fixes unsized MOVE instruction sizing in Motorola syntax and nested relational expressions in inline conditionals.

### Bug fixes

- **Unsized MOVE default size**: Unsized `move` instructions in vasm and Devpac dialects now default to 16-bit word size instead of 32-bit long size, matching Motorola assemblers.
- **Nested conditional comparisons**: Inline conditionals now evaluate chained bitwise and equality comparisons inside parenthesised expressions.

## 0.13.60 — 2026-12-09

Preserves the Jaguar target's default 68000 processor when assembling with the lyxass dialect.

### Bug fixes

- **Jaguar lyxass CPU routing**: Targeting Jaguar with the `lyxass` dialect and no explicit processor now keeps 68000 as the default CPU instead of switching to 65SC02.

## 0.13.59 — 2026-12-09

Fixes 68020 PC-indexed forward equates, post-definition symbol exports across object formats, and dialect routing, JSON reporting, and cycle listings across non-68000 targets.

### Improvements

- **Unified cycle listings**: DSP56001, Jaguar JRISC, and 6502 terminal listings now populate the cycle-cost column using the shared table formatter.

### Bug fixes

- **Lynx dialect auto-routing**: Selecting the `lyxass` dialect without an explicit CPU or target now defaults to 65SC02 assembly instead of 68000.
- **Post-definition exports**: Placing a global export directive after a label or equate now exports the defined symbol across ELF and classic Atari object formats.
- **68020 PC-indexed equates**: Forward absolute equates in 68020 PC-indexed operands now promote to the full extension format instead of failing layout checks.
- **Makefile dependency targets**: Printing Make dependency rules on 68000 builds without an explicit output path now targets the default executable instead of an object file.
- **Target JSON metadata**: Machine-readable JSON output now reports accurate target container kinds for Jaguar and 6502 builds.
- **Clean listing output**: Terminal cycle snapshots and listings on Jaguar JRISC and 6502 targets no longer interleave with the progress spinner.

## 0.13.58 — 2026-12-09

Fixes ELF alignment on debug and byte-packed sections and populates anchored debug line sections in place during assembly.

### Bug fixes

- **Byte-aligned debug and string sections**: Non-alloc ELF sections and single-byte string tables now default to 1-byte alignment instead of 2-byte alignment so linkers never pad DWARF headers.
- **Anchored debug line synthesis**: Empty `.debug_line` sections carrying a start label are now filled in place from `.loc` directives so debug info relocations target the section at offset zero.

## 0.13.57 — 2026-12-09

Adds 68060SP short move mnemonics and 68020+ cross-section PC-indexed relocations, and fixes GAS string escapes, post-definition global exports, and long multiply link relaxation.

### Improvements

- **68060SP short move mnemonics**: Added support for Motorola 68060SP short-spelling move stems in GAS dialect assembly.
- **68020+ cross-section PC indexing**: Indexed PC-relative operands targeting another section now emit a 68020+ full extension word with a 32-bit PC-relative relocation instead of overflowing 8 bits.

### Bug fixes

- **GAS string escapes**: Backslash escape sequences inside GAS string directives now decode to their real byte values including NUL terminators.
- **Forward 68020+ GAS pseudo-branches**: Forward `jbsr` and `jbra` targets to global labels on 68020 and newer CPUs now converge without layout drift or spurious branch-promotion warnings.
- **Post-definition global exports**: Global directives appearing after a label definition now export the defined symbol in ELF output rather than dropping it from the symbol table.
- **68020+ long multiply relaxation**: Out-of-range PC-relative operands on 68020+ two-word long multiply and divide instructions now relax to 32-bit absolute addressing during linking.

## 0.13.56 — 2026-12-09

Recognises spaced modulo operators in semicolon-separated GAS statements during dialect auto-detection.

### Bug fixes

- **Spaced modulo expressions**: Standalone modulo operators in semicolon-separated GAS expressions remain recognised during dialect auto-detection.

## 0.13.55 — 2026-12-08

Prevents comparison symbols in Motorola comments from triggering GAS dialect detection.

### Bug fixes

- **Motorola comment comparisons**: Inline semicolon comments containing bare comparison symbols and register names no longer trigger GAS dialect selection.

## 0.13.54 — 2026-12-08

Routes language server path normalisation through the configured filesystem abstraction.

### Bug fixes

- **Language server path resolution**: Symlink checks during URI normalisation in the language server now go through the server's filesystem interface instead of calling the host filesystem directly.

## 0.13.53 — 2026-12-08

Refines GAS dialect detection after semicolons and clarifies scanline warning options in the console guide.

### Bug fixes

- **Spaced shift expressions**: Spaced shift and bitwise expressions after semicolons remain recognised as GAS statements during dialect auto-detection.

## 0.13.52 — 2026-12-08

Fixes language server include tracking across search paths and symbolic links, and stops GAS dialect detection from matching Motorola inline comments.

### Bug fixes

- **Transitive include search paths**: Editing a nested included file found through the root directory's include search path now re-diagnoses open parent files in the language server.
- **Symlinked include paths**: Normalising parent directory segments now follows symbolic links rather than collapsing them lexically, keeping diagnostics and edits matched to the real file.
- **GAS comment auto-detection**: Motorola inline semicolon comments containing comma-separated prose and register names no longer trigger GAS dialect selection.

## 0.13.51 — 2026-12-08

Fixes GAS dialect auto-detection on multi-statement lines, nested include diagnostics in the language server, and zero-page bounds handling in o65 linking.

### Bug fixes

- **GAS register detection after semicolons**: Auto-detection now recognises GAS register operands in statements after a semicolon separator while still ignoring Motorola inline comments.
- **Nested include diagnostics**: Editing nested or relative-path included files in the language server now re-diagnoses every open parent file that pulls them in.
- **o65 zero-page linking**: Linking o65 objects now starts zero-page layout from the first object that uses zero-page storage and rejects allocations that overflow the 256-byte page.

## 0.13.50 — 2026-12-08

Fixes GAS m68k statement separators, file-local dotted labels, macro parameter pasting, and 68000 external pseudo-branches so large GAS codebases assemble and link accurately.

### Improvements

- **GAS macro expressions**: Added relational comparisons in `.if` conditionals, empty parameter separators and token-pasting tails in macro bodies.
- **Current PC and numeric locals**: Bare `.` now evaluates to the current program counter in GAS mode, and numeric local labels participate in PC-relative relaxation.

### Bug fixes

- **GAS semicolon statement separators**: Semicolons now separate statements on a line in GAS mode instead of acting as line comments so inline weak aliases assemble properly.
- **File-local dotted labels**: Dotted labels in GAS mode are now file-scoped rather than scoped under the previous global label so sibling functions can share local helpers.
- **External pseudo-branches on 68000**: GAS `jbsr` and `jbra` instructions targeting external symbols now emit 32-bit absolute calls or jumps on 68000 instead of overflowing 16-bit branches.

## 0.13.49 — 2026-12-08

Fixes language server re-diagnosis when editing clean included files and adds zero-page and uninitialised segment layout for o65 linking.

### Bug fixes

- **Clean include edits**: Editing an included file with no existing errors now re-diagnoses open parent files so contextual diagnostics stay current.
- **Zero-page and BSS o65 linking**: Linking o65 object files now lays out zero-page and uninitialised segments and resolves their symbols and relocations.

## 0.13.48 — 2026-12-07

Preserves contextual diagnostics from open parent files when editing an included file in the language server.

### Bug fixes

- **Parent root diagnostics**: Editing an open include now re-diagnoses open parent files so conditional diagnostics remain visible.

## 0.13.47 — 2026-12-07

Fixes Jaguar scaled bitmap operand validation and shared include diagnostics when opening or closing files in the language server.

### Bug fixes

- **Scaled bitmap operand limits**: Scaled bitmap assembly now rejects invocations with more than 14 operands instead of silently ignoring trailing values.
- **Open include diagnostics**: Opening a shared include preserves existing root diagnostics, and closing a root clears its diagnostics from still-open includes.

## 0.13.46 — 2026-12-07

Fixes shared include diagnostics in the language server and rejects unsupported short-form DSP56001 object relocations.

### Bug fixes

- **Shared include diagnostics**: Opening or closing one source file no longer overwrites another open file's diagnostics on a shared include.
- **Short-form DSP56001 relocations**: Relocatable COFF output now rejects short immediate or memory relocations instead of writing invalid jump relocations.

## 0.13.45 — 2026-12-07

Adds Jaguar scaled bitmap encoding parity and speeds up 68000, Jaguar, 6502 and mixed-target assembly.

### New features

- **Jaguar scaled bitmap encoding**: Added Object Processor scaled bitmap support matching the four-phrase hardware layout, fixed-point scale factors and default pitch.

### Improvements

- **Faster object and macro assembly**: Reduced heap allocations and sped up symbol, macro and dependency lookups across all supported targets.

## 0.13.44 — 2026-12-07

Fixes o65 local symbol resolution in shared linking, DSP56001 listing spaces and partial-link symbol mangling, Jaguar editor diagnostics and alignment, and 68000 LSP routing.

### Bug fixes

- **Shared o65 local symbols**: Shared 6502 object linking now resolves `o65` local symbol options inside expression relocations.
- **DSP56001 listings and partial links**: JSON listings now distinguish DSP memory spaces, linear affine expressions keep their relocation and partial linking avoids global symbol collisions.
- **Jaguar alignment and editor diagnostics**: `.objproc` alignment now honours non-zero origins and symbolic reservations, `scbitmap` accepts 14 arguments, unknown conditionals skip errors and shared JRISC includes preserve other roots.
- **68000 LSP routing**: Generic macro includes and `*=` comment banners no longer route 68000 `.s` files to the 6502 language server.

## 0.13.43 — 2026-12-06

Fixes o65 local expression relocations, DSP56001 partial object linking, Jaguar editor alignment and diagnostics, and 6502 UTF-8 handling.

### Bug fixes

- **Local o65 expression symbols**: 6502 `o65` linking now resolves unexported local labels inside expression relocations without colliding across modules.
- **DSP56001 partial linking and relocations**: Partial `.cln` linking now preserves module-local relocations across subsequent links, and non-linear relocatable expressions now report an error.
- **Jaguar editor and alignment fixes**: Fixed `.objproc` alignment after symbolic reservations, conditional linting for `ifgt` and else branches, JRISC include diagnostic ranges and stale-error clearing.
- **68000 LSP routing and UTF-8 strings**: Kept 68000 `.export` files out of 6502 diagnostics, and preserved UTF-8 characters when rewriting ca65 anonymous labels.

## 0.13.42 — 2026-12-06

Fixes 6502 object linking, DSP56001 COFF linking and cycle telemetry, Jaguar editor support and 6502 assembler edge cases.

### Improvements

- **Contiguous BLL and o65 linking**: 6502 linking now honours nonzero `o65` segment bases, evaluates expression relocations and refuses non-contiguous or rebased BLL modules.
- **DSP56001 linking and telemetry**: Multi-object DSP linking now keeps `local` and non-exported symbols module-private, checks 12-bit branch overflows and reports reserved space and `MOVEP` cycles.

### Bug fixes

- **Jaguar editor and depfile fixes**: Fixed `.objproc` diagnostic mapping, conditional linting and symbolic reservations, plus JRISC include diagnostics and dependency output.
- **6502 LSP routing and assembler fixes**: Fixed 68000 `rorg` misrouting, VCS and Atari 8-bit `.s` profile detection and several MADS and ca65 directive edge cases.

## 0.13.41 — 2026-12-06

Adds Jaguar Object Processor editor assistance, relocatable 6502 object linking and Lynx II CPU auto-detection.

### New features

- **Jaguar Object Processor LSP support**: The language server now provides live diagnostics, hover documentation and completions for Jaguar `.objproc` display list blocks.
- **Relocatable 6502 object linking**: Linking 6502 object files now supports `o65` relocatable objects and Lynx BLL `.o` modules alongside ELF objects.

### Improvements

- **Lynx II CPU auto-detection**: The language server now upgrades Lynx assembly files to the Lynx II `65SC02` variant automatically when Rockwell bit instructions are used.

## 0.13.40 — 2026-12-06

Adds multi-object DSP56001 linking across relocatable COFF modules.

### New features

- **Multi-object DSP56001 linker**: Relocatable `.cln` object files now link across modules into `.p56` binaries and DSP loader formats.

## 0.13.39 — 2026-12-06

Adds Atari 8-bit object linking into XEX executables and Atari 8-bit language-server support.

### New features

- **Atari 8-bit XEX object linking**: Linking 6502 object files for Atari 8-bit now uses the Atari 8-bit default base address and writes proper `.XEX` segments.
- **Atari 8-bit LSP support**: The language server now detects Atari 8-bit assembler dialects and directives without disturbing 68000 files.

## 0.13.38 — 2026-12-06

Adds Atari 2600 and 6507 language-server support for VCS assembly sources.

### New features

- **Atari 2600 VCS LSP support**: The language server now routes `.a26` files and VCS `.s` sources to 6507 DASM diagnostics and editor completions without disturbing 68000 files.

## 0.13.37 — 2026-12-06

Extends 6502 language-server diagnostics beyond Atari Lynx defaults to detect assembler dialects and CPU variants.

### New features

- **6502 LSP dialect and CPU detection**: The language server now detects 6502 assembler dialects and CPU variants from file extensions and source directives and retains Atari Lynx defaults for `.s65` and `.asm65` files.

## 0.13.36 — 2026-12-06

Adds cycle reporting and dependency files to standalone Jaguar JRISC assembly.

### New features

- **Standalone JRISC telemetry and depfiles**: Standalone Tom GPU and Jerry DSP builds now emit Makefile dependency rules alongside cycle snapshots and function summaries across terminal and JSON outputs.

## 0.13.35 — 2026-12-06

Adds Atari Jaguar JRISC language-server support for Tom GPU and Jerry DSP sources.

### New features

- **Jaguar JRISC LSP support**: Jaguar GPU and DSP sources now support live assembler diagnostics and target-filtered editor assistance without disturbing Falcon DSP56001 `.dsp` files.

## 0.13.34 — 2026-12-06

Adds listing, cycle reporting and function summaries for standalone DSP56001 assembly.

### New features

- **DSP56001 listing and cycle reports**: Standalone DSP assembly now emits per-line listings, instruction-cycle reports and function summaries across terminal and JSON outputs.

## 0.13.33 — 2026-12-06

Adds MiNT executable output alongside standard GEMDOS programs.

### New features

- **MiNT executable output**: `--format=aoutmint` emits GEMDOS-wrapped MiNT `a.out` executables with the extended header, 12-byte symbol table and TPA relocations.

## 0.13.32 — 2026-12-05

Matches DASM expression behaviour for empty immediates and non-hex dollar prefixes in 6502 assembly.

### Bug fixes

- **DASM expression quirks**: Evaluated empty immediate operands and dollar signs without following hex digits as zero in DASM mode, matching DASM output across Atari VCS sources.

## 0.13.31 — 2026-12-05

Fixes ca65 segment attributes, literal backslashes, modulo defines and inactive C comments alongside Jaguar object-processor and bank-allocation fixes.

### Bug fixes

- **ca65 segments and literals**: Supported colon segment attributes, literal backslashes, modulo operator defines and C comments inside inactive conditionals.
- **Jaguar object-processor blocks**: Preserved labels on `.objproc` block openers and tracked data-directive byte offsets before `bitmap` links.
- **JRISC register bank allocation**: Tracked explicit register-bank suffixes across aliases so automatic allocation skips occupied slots in the same bank.

## 0.13.30 — 2026-12-05

Expands Jaguar assembler compatibility with object-processor blocks, RMAC register-bank and alignment directives, and mixed-mode macro preservation.

### New features

- **Jaguar object-processor blocks**: Added `.objproc` block lowering for bitmap, branch, GPU and stop objects alongside origin and alignment directives.
- **Jaguar JRISC directives**: Added `.nojpad` and `.jpad` padding controls, register-bank directives and equate bank suffixes alongside standalone long alignment.

### Bug fixes

- **lyxass and RMAC JRISC parity**: Fixed `reg 99` auto-allocation, alternate-bank register collision checks and `.even` local-label resolution alongside lyxass instruction sizing.
- **Mixed-mode macro bodies**: Preserved JRISC instructions and parameterised repeat counts inside 68000 macro definitions, and exported JRISC equates back to the host assembler.

## 0.13.29 — 2026-12-05

Fixes ca65 C-style comments and define expansion, MADS long loop widths, JRISC preprocessor sizing and 68000 dialect auto-detection.

### Bug fixes

- **ca65 comments and defines**: Enabled C-style block comments after `.feature` directives, switched function-like defines to single-pass expansion and guarded hex literals from macro rewriting.
- **MADS and ca65 branch sizing**: Narrowed MADS `#while` long loop comparisons to three bytes and widened ca65 near-branch selection to cover the full backward byte range.
- **JRISC preprocessing and scoping**: Fixed logical operators in conditionals, tracked binary include sizing in preprocessing, preserved global scope delimiters on macros and added `ELSES` switch fallback.
- **68000 dialect auto-detection**: Guarded section and macro GAS heuristics so Motorola and RMAC sources with semicolon comments stay in Motorola mode.

## 0.13.28 — 2026-12-05

Fixes Jaguar RISC shift encoding, expands lyxass and ca65 macro and conditional support, and forwards 68000 macros into embedded GPU and DSP blocks.

### New features

- **lyxass JRISC compatibility**: Added register allocation directives, switch blocks and macro conditionals alongside local label scoping and byte-offset indirect addressing for Jaguar RISC sources.
- **ca65 directives and defines**: Added `.feature` and function-like `.define` macro expansion alongside short-branch selection for near backward targets in long-branch macros.

### Bug fixes

- **JRISC shift encoding**: Removed the duplicate immediate complement on `shlq` operands so Jaguar RISC shift counts encode accurately.
- **Conditional and local-label parsing**: Added comparison operators with signed PC tracking in JRISC conditionals and stopped `.el` local labels from being parsed as else branches.
- **Embedded GPU/DSP macro forwarding**: Expanded positional macro arguments and unique local-label suffixes when forwarding 68000 macros into embedded JRISC blocks.

## 0.13.27 — 2026-12-05

Adds support for the GNU assembler struct offset directive in GAS dialect mode.

### New features

- **GAS struct offset directive**: Added `.struct` support in GAS dialect mode to advance the absolute offset counter for constant field offsets without shadowing Motorola labels in other dialects.

## 0.13.26 — 2026-12-05

Adds relocatable expression evaluation, layout symbols, constructor tables and macro package support for Lynx linking.

### New features

- **Expression relocations**: Preserved unresolved linker arithmetic and bitwise expressions in `o65` objects for evaluation after layout.
- **Linker layout tables**: Added `ld65` segment symbol synthesis alongside constructor, destructor and interruptor tables with 1-byte alignment.

### Bug fixes

- **Forced imports and macro packs**: Emitted `.forceimport` symbols as external references and loaded `longbranch`, generic and CPU macro packages.

## 0.13.25 — 2026-12-04

Rejects undefined MADS public symbols, fixes DASM macro-local repeat counts and expands ca65 and Lynx 65SC02 object compatibility.

### Bug fixes

- **Undefined MADS public symbols**: Reported an assembly error in MADS relocatable objects when a `.public` symbol is undefined rather than exporting it as zero.
- **DASM macro-local repeat counts**: Evaluated `REPEAT` counts in the active macro scope so macro-local variables resolve at expansion time.
- **ca65 and Lynx 65SC02 compatibility**: Added zero-page indirect fixups, macro-expansion identifiers and `o65` relocation addend folding alongside missing directives and structures.

## 0.13.24 — 2026-12-04

Fixes final-segment external fixups in multi-segment MADS relocatable objects alongside forward buffer counts and buffer lookups.

### Bug fixes

- **Final-segment external fixups**: Collected `.extrn` fixups after appending the final segment so multi-segment MADS relocatable objects retain trailing external references.
- **Forward buffer counts**: Resolved forward `.sav` count expressions across passes and reported undefined counts instead of emitting zero bytes.
- **Forward buffer lookups**: Deferred unresolved `.put` slots for `.get` lookups while defaulting uninitialised buffer bytes to zero.

## 0.13.23 — 2026-12-04

Adds MADS buffer table emission and multi-segment relocatable object support, and fixes forward-equate word arithmetic, convergence pass limits and constant relocation filtering.

### New features

- **Buffer table emission**: Added MADS `.sav` indexed byte emission backed by `.put` expressions evaluated in pass two.
- **Multi-segment relocatable objects**: Extended MADS `'MR'` object output to emit multiple segments with per-segment relocations and external fixups.

### Bug fixes

- **Forward-equate word arithmetic**: Seeded constant lookups into two-argument `adw` and `sbw` pseudo-instruction expansion so forward equates below 256 use the short carry branch.
- **MADS convergence pass limit**: Raised the MADS multi-pass layout retry cap from three to sixteen passes so slow-converging forward origin expressions settle.
- **Constant relocation filtering**: Verified program-counter dependence before marking `*`-containing equates as relocatable so multiplication constants stay unrelocated.

## 0.13.22 — 2026-12-04

Adds MADS relocatable object output with external symbol records and memory-bank label scoping, and fixes forward macro definitions and structure array sizing.

### New features

- **MADS relocatable objects**: Added MADS `'MR'` relocatable object output under `.reloc` with relocation tables and public symbol descriptors.
- **External symbol records**: Added `.extrn` and `ext` symbol fixup emission for byte, word and procedure imports with addends.
- **Memory-bank expressions**: Added the unary `=` bank-number operator alongside bank-scoped label resolution for `lmb` blocks and forward bank references.

### Bug fixes

- **Forward macro and procedure blocks**: Fixed prescan and column-one block handling so `proc .macro` definitions expand on forward calls and nested procedure blocks are not mistaken for macros.
- **Structure array sizing**: Fixed `dta` structure array reservations to allocate one extra element before trailing variable blocks alongside omitted macro arguments and relocation expressions.

## 0.13.21 — 2026-12-04

Improves MADS repeat loops, screen-code strings, arrays and single-block segment output, and fixes indirect-Y word arithmetic and top-level variable allocation.

### New features

- **MADS arrays and screen strings**: Added three-byte and four-byte element widths in `.array` blocks alongside additive byte offsets in `.sb` directives.
- **Short branches and top-level variables**: Added short-branch relaxation in `#while` loops alongside post-origin top-level `.var` deferral before segment switches.

### Bug fixes

- **Shadowed repeat counts**: Fixed nested `.repeat` count expressions so outer loop indices resolve before inner parameter shadowing takes effect.
- **Indirect-Y word arithmetic**: Prevented two-argument immediate `adw` and `sbw` shortcuts from emitting invalid indirect-Y increment or decrement instructions.
- **Single-block segment prefixes and buffers**: Preserved custom `org` header prefixes under single-block mode alongside procedure-scoped `.put` buffer lookups.

## 0.13.20 — 2026-12-04

Adds custom MADS segment headers, multi-group variable declarations and deferred procedure variables, and fixes MADS and CA65 scoping, pseudo-instructions and 6502 binary output.

### New features

- **Custom segment headers and alignment**: Added custom `org` header prefixes alongside physical load splits, CPU mode tracking and alignment segment splits.
- **Procedure and variable declarations**: Added multi-group `.var` and `.zpvar` lines alongside deferred procedure storage, multi-byte while comparisons and undocumented opcodes.

### Bug fixes

- **MADS pseudo-instructions**: Fixed `adb` and `sbb` flag ordering alongside 8-bit word-add branches, constant folding and indirect-Y indexing.
- **Strings and macro arguments**: Fixed doubled-quote string escaping alongside `':1'` macro quote stripping and random-table operand preservation.
- **Scoping and label parsing**: Fixed anonymous label offsets, `.DEF` scope lookups and `CA65` same-line backward branches alongside directive-name label collisions.
- **Relocation and binary headers**: Fixed compile-time buffer persistence and `.reloc` zero-page suppression alongside dual `org` addresses, empty word reserves and single-block merging.

## 0.13.19 — 2026-12-04

Improves MADS and XASM compatibility with scoped macros, local scope reopening, forward origin evaluation, repeat aliases and Atari 8-bit headerless output.

### New features

- **MADS conditionals and scoping**: Added `eli` branches, `.local +name` scope reopening and repeat counter aliases.
- **Forward origins and relocation**: Added multi-pass resolution for forward `org` expressions and non-splitting XASM relocation.

### Bug fixes

- **MADS syntax and scoping**: Fixed column-1 label disambiguation, `jsr set` parsing and `.var` struct array declarations.
- **MADS encoding and headers**: Fixed zero-page relaxation, clustered `opt` flags, screen-code literals and headerless `.xex` headers.

## 0.13.18 — 2026-12-04

Adds CA65 anonymous labels, global scope prefixes, and forward DASM macro prescanning, and fixes DASM bracket grouping, size suffixes, subroutine scoping, and uninitialised reserves.

### New features

- **CA65 anonymous labels**: Added `:` anonymous branch labels alongside leading `::` global scope lookups.
- **Forward DASM macros**: Added recursive include prescanning so DASM macros defined in later includes resolve on the first pass.

### Bug fixes

- **DASM syntax and addressing**: Supported bracketed indexed expressions on non-65816 targets alongside width suffixes and signed 8-bit immediate and zero-page expressions.
- **DASM segments and labels**: Preserved `SUBROUTINE` scope across normal labels while fixing `seg.u` reserves, origin labels and pre-emit origin changes.

## 0.13.17 — 2026-12-04

Adds MADS arrays, structured while loops, compile-time buffers, forward macro and procedure calls, and CA65 string and repeat builtins, and fixes MADS scoping and opcode aliases.

### New features

- **MADS structured blocks**: Added `.array` tables and `#while` runtime loops alongside compile-time byte buffers.
- **MADS data and expressions**: Added three-byte `.long` directives, random data tables, inverse ATASCII string literals and opcode byte literals.
- **Forward macros and procedures**: Added forward `.macro` and `.proc` calls with named parameter substitution and inline operand-byte labels.
- **CA65 and XASM support**: Added `.strlen` and `.strat` string functions alongside repeat loops, CPU selection, zero-page imports and double-word data.

### Bug fixes

- **MADS scoping and labels**: Fixed local, enum and structure scoping alongside relocatable `.extrn` symbols and column-one labels matching directive names.
- **Undocumented opcodes and equates**: Enabled undocumented 6502 opcodes by default in MADS with common aliases, and allowed external equates in object builds.

## 0.13.16 — 2026-12-04

Adds MADS .defined checks, .a suffixes, ldxy, three-operand word arithmetic, dotted locals and relocatable directives, and fixes macro repeats, case-insensitive conditionals and UTF-8 repeat strings.

### New features

- **MADS conditionals and directives**: Added symbol-defined checks and parenthesised conditionals alongside data aliases for bytes and words, floats and PETSCII strings.
- **MADS addressing and pseudo-opcodes**: Added forced absolute `.a` suffixes, `ldxy` address loads and three-operand word arithmetic alongside dotted local symbol lookups.
- **Relocatable and segment directives**: Added relocatable `.reloc` and `.extrn` declarations alongside link directives, custom segments and single-quoted strings.

### Bug fixes

- **Macro repeats and UTF-8 text**: Fixed repeat-prefix detection inside macros so positional arguments expand, and preserved UTF-8 characters inside quoted repeat strings.
- **Case-insensitive MADS expressions**: Fixed conditional and sine-table expressions to honour case-insensitive symbols, and isolated hardware-register shorthand from MAC/65 bank-byte expressions.
- **Latin-1 hex tables and labels**: Fixed quoted `.he` literals to follow Latin-1 source encoding, and treated bare section-like names as labels in MADS and XASM.

## 0.13.15 — 2026-12-04

Adds MADS inline conditionals, sine-table generation, hardware-register shorthand and post-indexed addressing modes, and fixes UTF-8 anonymous labels, case-insensitive binary paths and byte-selector expressions.

### New features

- **MADS indexing and conditionals**: Added post-increment and decrement indexing for X and Y registers, zero-offset indirect reads, inline colon conditionals and loop counters.
- **MADS tables and hardware shorthand**: Added sine-table generation in data directives, hardware-register address shorthand and quoted characters in hex byte tables.
- **Conditional directives**: Added support for `.elseif` branches and treated undefined symbols in MADS conditionals as false.

### Bug fixes

- **Case-insensitive include paths**: Fixed binary include lookup so mixed-case directory components resolve reliably on case-sensitive filesystems.
- **Anonymous labels and byte selectors**: Fixed UTF-8 slicing around anonymous labels and allowed full expressions inside low and high byte selectors.

## 0.13.14 — 2026-12-04

Adds MADS word moves, post-indexed increment modes, enum lookups and case-insensitive symbols, and fixes anonymous label scoping, accumulator shifts and colon-chained skips.

### New features

- **MADS moves and addressing**: Added 16-bit X and Y register word moves alongside post-increment and post-decrement indirect Y addressing and accumulator `@` shifts.
- **Enums and byte selectors**: Added scoped `.enum` expression lookups alongside low/high byte selectors and case-insensitive symbol resolution for Atari 8-bit dialects.

### Bug fixes

- **Anonymous labels and chains**: Fixed anonymous `@` labels across included files and inactive conditionals alongside consecutive skips and implied opcodes in colon chains.
- **Indexed moves and diagnostics**: Fixed single-argument indexed pseudo-opcodes, recorded file-size slice dependencies and prevented panics on non-ASCII opcodes.

## 0.13.13 — 2026-12-03

Expands MADS and XASM Atari 8-bit compatibility with colon-chained instructions, screen-code strings, anonymous labels and case-insensitive file lookup, and fixes cartridge sizing and XEX segment ordering.

### New features

- **MADS directives and expressions**: Added bracketed `.ds` space reservations, `.sb` screen-code strings, file-size include slicing and opcode-value literals.
- **Chained instructions and repeat loops**: Added colon-chained instruction sequences, repeat-until-condition branches and `.rept` loop counter bindings alongside anonymous `@` labels.
- **Case-insensitive include lookup**: Added case-insensitive filename fallback when resolving Atari 8-bit include and binary files on case-sensitive filesystems.

### Bug fixes

- **Cartridge sizing and XEX order**: Fixed Atari 800 cartridge emission to select larger XEGS cartridge types or reject oversized ROMs, and preserved `INITAD` execution order when merging segments.
- **ATASCII comments and macro repeats**: Fixed apostrophes in ATASCII comments so they no longer merge lines, preserved leading `:N` repeat prefixes in macros and trimmed commas from multi-pair MADS moves.

## 0.13.12 — 2026-12-03

Adds Atari 800 cartridge output, MADS variables, 32-bit pseudo-opcodes, compile-time buffers and vintage ATASCII source support, and fixes MADS skip conditions and indexed moves.

### New features

- **Atari 800 cartridge images**: Added `--format=car` and `--cart-type` to emit Atari 800 cartridge ROM images alongside Atari DOS executables.
- **MADS variables and data tables**: Added zero-page and RAM variable allocation alongside hex byte tables, mixed data specifiers and inverted strings.
- **MADS 32-bit pseudo-opcodes and macros**: Added 32-bit long-word moves and arithmetic, register stack helpers, chained multi-pair moves and positional macro arguments.
- **MADS blocks and buffers**: Added block comments and chained conditionals alongside inline statement separators, binary include slicing and compile-time byte buffers.
- **Vintage ATASCII source loading**: Added automatic ATASCII line-ending normalisation for Atari 8-bit dialects and expanded MADS compatibility flags including 65816 mode and label output.

### Bug fixes

- **MADS skip pseudo-opcodes**: Fixed `scc` through `svs` skips to branch on the stated condition instead of its inverse and preserved pending skips across standalone labels.
- **Indexed MADS word moves**: Fixed 16-bit word move, arithmetic and compare pseudo-opcodes on indexed operands so the high-byte offset applies to the base address before the index register.

## 0.13.11 — 2026-12-03

Adds MADS register move, arithmetic, compare, long branch and skip pseudo-opcodes, and fixes 65816 full-bank advancement and decimal jumps.

### New features

- **MADS pseudo-opcodes**: Added register move, arithmetic and 16-bit word compare pseudo-opcodes alongside long conditional branches and instruction skips.

### Bug fixes

- **65816 full-bank reservations**: Fixed 65536-byte and larger data or space-reservation directives to advance the active 65816 bank instead of wrapping.
- **65816 decimal jumps**: Fixed cross-bank decimal `JMP` and `JSR` operands in nonzero banks to promote to 24-bit long jumps.

## 0.13.10 — 2026-12-03

Fixes numeric 65816 jumps in nonzero banks and reduces memory allocations during object emission and macro expansion.

### Improvements

- **Faster object emission and macros**: Reduced heap allocations during ELF and a.out symbol lookup, forward-reference tracking and macro expansion.

### Bug fixes

- **65816 numeric jumps**: Fixed 16-bit numeric `JMP` and `JSR` targets in nonzero banks to stay local to the current bank instead of promoting to bank zero.

## 0.13.9 — 2026-12-03

Fixes 65816 multi-bank data and call edge cases alongside SpartaDOS X data pointer relocation and format preservation.

### Bug fixes

- **65816 bank-boundary and bank-zero calls**: Data directives now advance the current bank across boundaries, bank-zero calls from nonzero banks promote to long jumps, and current-location expressions preserve the active bank.
- **SDX data relocation and format selection**: Word and byte label data entries now emit SDX relocation records under `OPT r+` while flat binary and non-XEX formats keep their requested container.

## 0.13.8 — 2026-12-03

Adds 24-bit multi-bank tracking, MADS procedure parameters, SpartaDOS X relocation blocks and 65816 indexed indirect call fixes.

### New features

- **24-bit multi-bank and bank directives**: Added 24-bit origin bank tracking for labels and cross-bank calls alongside MADS LMB, NMB and SMB bank directives.
- **MADS procedure parameters and SDX relocation**: Added `.PROC` parameter bindings and `OPT r+` SpartaDOS X relocation fixup emission.

### Bug fixes

- **65816 indexed indirect subroutine calls**: Fixed `JSR` with X-indexed indirect operands to emit the 3-byte 65816 absolute indexed indirect form.
- **Forward REP and SEP masks**: Unresolved forward-defined masks on `REP` and `SEP` now report a pass-1 error instead of silently mis-sizing following immediate operands.

## 0.13.7 — 2026-12-03

Adds WDC 65816 16-bit and 24-bit assembly support, including 24-bit addressing, block moves and automatic M/X immediate-width tracking.

### New features

- **WDC 65816 16-bit and 24-bit ISA**: Added `--cpu=65816` assembly support with 24-bit long and stack-relative addressing, block moves and automatic accumulator and index width tracking.

## 0.13.6 — 2026-12-03

Adds MADS headerless binary output and RELOC or UPDATE block prefixes, and fixes CPU variant restoration during expansion.

### New features

- **MADS headerless output and block prefixes**: Added `OPT h-` and `OPT h+` headerless binary toggling alongside RELOC, UPDATE and NONE block prefixes.

### Bug fixes

- **Initial CPU variant restore during expansion**: `OPT c-` and `OPT NO ILL` now restore the configured initial CPU variant during macro and conditional expansion.

## 0.13.5 — 2026-12-03

Adds MADS block origin and print directives alongside stricter struct, array and MAC/65 vector diagnostics.

### New features

- **MADS block origins and print directives**: Added `BLK` origin prefixes and `.PRINT` output support.

### Bug fixes

- **MADS and MAC/65 diagnostics**: Case-insensitive MAC/65 vector lookup now works alongside diagnostics for unresolved `.struct` sizes and `.array` indices or terminators.

## 0.13.4 — 2026-12-02

Adds ATasm illegal-opcode and sparse alignment support alongside MADS structured data, loop and page-check parity.

### New features

- **ATasm illegal opcodes**: Added `.OPT ILL` and `.OPT NO ILL` toggling for undocumented 6502 instructions.
- **ATasm sparse alignment**: `.ALIGN` without a fill byte now advances the program counter as a sparse XEX segment.
- **MADS structs and enums**: Added `.struct` layout blocks alongside `.ende` enum terminators and dot-member names.
- **MADS repeat iterators**: Added loop-counter substitution inside `.rept` blocks.
- **MADS while loops and arrays**: Added `.while` conditional loops and `.array` indexed data tables with byte, word and long elements.
- **MADS page-crossing guards**: Added `.pages` and `.endpg` blocks to catch unintended 256-byte page boundary crossings during assembly.

### Bug fixes

- **SBYTE prefixes and Windows VICE hardlinks**: Additive prefixes on `.SBYTE` now apply after ANTIC screen-code conversion, and VICE label paths check Windows file identity.

## 0.13.3 — 2026-12-02

Fixes VICE label hardlink collisions, Atari 8-bit directive and branch edge cases, and XASM conditional keyword scoping.

### Bug fixes

- **VICE label hardlinks**: Refuses VICE label output paths that share an inode with the input source or primary output binary.
- **Forward SBYTE values**: Numeric `.SBYTE` expressions now convert forward-referenced symbols to ANTIC screen codes during emission.
- **ATasm math-table edge cases**: Trig table directives now accept the explicit word selector, and multi-element float tables advance the program counter per element.
- **XASM conditional scoping**: `ift` and `els` now act as conditionals only in XASM and MADS rather than shadowing bare labels in other dialects.
- **MAC/65 modulo branches**: Numeric branch operands using `%` modulo now stay raw 8-bit displacements.

## 0.13.2 — 2026-12-02

Brings Atari 8-bit XEX output, MAC/65 and ATasm syntax, and ATasm math-table directives into byte-identical parity with ATasm.

### New features

- **ATasm banks and vectors**: Added `.bank` switching alongside run and init vector directives with bank-ordered XEX segment output.
- **ATasm math-table directives**: Added `.sin` and `.cos` trig tables along with unsigned byte and word float-table generators.
- **MAC/65 and ATasm directives**: Added tilde binary literals, modulus arithmetic and uninitialised storage alongside notification guards and numeric screen-code conversion.
- **XASM conditionals**: Added `ift` and `els` conditional assembly directives.

### Bug fixes

- **MAC/65 symbol and equate scoping**: Fixed case-insensitive symbol lookup, local scoping and repeat-loop variable redefinitions.
- **MAC/65 literals and macros**: Fixed unclosed character literals, indirect macro variable expansion and raw 8-bit branch offsets.
- **XEX segment origin latching**: Origin changes before the first emitted byte no longer leave stale segment start addresses in XEX headers.

## 0.13.1 — 2026-12-02

Fixes section-boundary exports in 6502 o65 objects, symbol and VICE label output checks, and several Atari 8-bit dialect edge cases.

### Bug fixes

- **o65 data-end labels**: Labels placed at the end of a `.data` section now stay in the data segment rather than falling back to text.
- **64tass symbol dumps**: Assignment-style symbol files now omit internal lexical scope keys from `.block` scopes.
- **VICE label output**: Writing VICE label files now refuses paths that match the source input or primary output instead of overwriting them.
- **MADS and XASM dual ORG**: Supplying separate load and execution addresses in `ORG` now sets the physical segment origin to the load address and assembles labels and operands against the execution address.
- **Vector expression context**: MADS run and init vectors now evaluate the current address and local labels in the statement's own scope.
- **XASM implied-instruction comments**: Trailing whitespace comments on implied instructions such as `RTS` and `NOP` no longer fail as unexpected operands.
- **Atari 8-bit expansion PC**: Expansion-time address tracking now advances across SynAssembler and ATMAS II data directives before conditionals.
- **SynAssembler string handling**: Local-label rewriting now preserves UTF-8 characters inside quoted strings and skips arbitrary-delimiter `.AS` and `.AT` strings.

## 0.13.0 — 2026-12-02

Adds Atari 8-bit computer target support with multi-segment XEX output, ATasm CLI compatibility, and seven classic 400, 800, XL and XE assembler dialects.

### New features

- **Atari 8-bit XEX target**: Added `--target=atari800` with multi-segment XEX binary load output and run and init vector segments.
- **ATasm CLI compatibility**: Translating ATasm invocations now targets MAC/65 syntax and Atari 8-bit XEX or raw output.
- **Atari 8-bit legacy dialects**: Added dialect support for classic 400/800 and XL/XE assemblers across seven heritage syntaxes.

## 0.12.22 — 2026-12-02

Splits code and data segments in 6502 o65 objects, adds CBM load-address output to ACME compatibility mode, and emits assignment-style symbol files for ACME and 64tass.

### New features

- **Separate o65 data segments**: Relocatable 6502 object output now emits distinct text and data segments with per-segment relocations and exports.
- **ACME CBM output format**: Passing the CBM format option to the ACME compatibility driver now prepends the two-byte little-endian load address.
- **ACME VICE labels**: Passing the VICE label option to the ACME compatibility driver writes monitor label definitions.

### Bug fixes

- **ACME and 64tass symbol files**: Symbol dumps for ACME and 64tass now emit assignment syntax instead of DASM-style table rows.

## 0.12.21 — 2026-12-02

Fixes block-comment edge cases in 6502 sources and preserves output format, symbol, and listing options in 6502 compatibility drivers.

### Bug fixes

- **Block comments in dynamic includes**: C-style block comments inside dynamically included 6502 files are now stripped during expansion.
- **Star-prefixed line comments**: Leading `*` comment lines containing `/*` no longer start a block comment across subsequent lines.
- **ACME format validation**: Non-plain ACME output formats now fail with a clear error instead of silently emitting raw bytes.
- **Compatibility symbol and listing paths**: Symbol and listing output paths passed to the MADS, ACME or 64tass drivers are now forwarded instead of being dropped.

## 0.12.20 — 2026-12-02

Adds CLI compatibility drivers for MADS, ACME, and 64tass, supports C-style block comments in 6502 sources, and fixes lexical reference scoping and relocatable sizing bugs.

### New features

- **Additional 6502 CLI compatibility**: Invoking the assembler under heritage MADS, ACME or 64tass tool names now translates their command-line flags to the unified CLI.
- **C-style block comments**: MAC-65, Lynx, and lenient 6502 modes now strip single-line and multi-line block comments outside string literals.

### Bug fixes

- **Lexical scope reference isolation**: Symbols defined inside lexical scopes no longer leak into global `.REF` conditional checks.
- **MAC-65 long-branch relocations**: Out-of-range conditional long branches now record 16-bit relocations for relocatable and external targets.
- **Relocatable data zero-page sizing**: Relocatable code and data labels in object output are no longer narrowed to zero-page addressing.

## 0.12.19 — 2026-12-01

Fixes four 6502 dialect issues covering Atari 7800 header assembly, conditional reference tracking, and MAC-65 macro expansion.

### Bug fixes

- **DASM hash conditionals**: Added support for hash-prefixed conditional directives so Atari 7800 header includes assemble as expected.
- **Pre-segment origin preservation**: Switching into the first named DASM segment before any output now preserves the preceding origin address instead of resetting to zero.
- **Symbol reference checks**: Instructions without an accumulator addressing mode, such as `sta a`, now record the operand as referenced for `.REF` conditionals.
- **Quoted indirect macro arguments**: MAC-65 indirect parameter expansion no longer rewrites indirect syntax inside quoted string literals or comments.

## 0.12.18 — 2026-12-01

Fixes two 6502 dialect bugs in conditional reference tracking for indexed instructions and forward-referenced additive byte offsets.

### Bug fixes

- **Index registers in reference checks**: Indexed and accumulator 6502 operands such as `lda $2000,x` no longer count register names as symbol references in `.REF` conditionals.
- **Forward additive byte offsets**: MAC-65 byte data strings with a forward-referenced or undefined `+offset` modifier now resolve in pass two or report an undefined symbol error.

## 0.12.17 — 2026-12-01

Adds ATASM long-branch pseudo-instructions, MAC-65 additive byte offsets, and indirect macro arguments, and fixes conditional reference tracking inside lexical scopes.

### New features

- **ATASM long-branch pseudo-ops**: Conditional long jumps `jeq` through `jvs` now assemble as short branches when in range of a known target or a negated branch over a jump instruction otherwise.
- **Additive byte string offsets**: MAC-65 byte data directives now support a leading `+offset` modifier applied to each emitted byte.
- **Indirect macro argument indexing**: MAC-65 macros now resolve indirect parameter expressions against the active macro invocation arguments.

### Bug fixes

- **Global references in lexical scopes**: Conditional `.REF` checks now see global symbol references made inside lexical scopes without leaking local labels.

## 0.12.16 — 2026-12-01

Fixes three 6502 dialect bugs covering invalid enum expressions, local symbol reference scoping, and trailing empty strings in bit-7 terminated data.

### Bug fixes

- **Enum expression diagnostics**: Invalid or undefined `ca65` `.enum` member initialisers now report an assembly error instead of silently falling back to the next sequential value.
- **Scoped local reference checks**: Conditional `.REF` lookups on dot-prefixed local symbols now stay within the enclosing label scope instead of matching references from earlier scopes.
- **Trailing empty strings in cbyte**: The `.cbyte` directive now scans backwards for the final non-empty item so trailing empty strings still toggle bit 7 on the last emitted byte.

## 0.12.15 — 2026-12-01

Fixes five 6502 dialect compatibility issues and warns when Atari DOS or linker metadata directives are skipped in raw output.

### Bug fixes

- **Forward-referenced data operands**: Column-1 instructions referencing a symbol defined later now parse as instructions rather than labels, while `sta dw -1` still defines a label when `dw` is undefined.
- **Bit-7 string termination**: The `.cbyte` directive now toggles bit 7 on the final emitted byte for both string literals and numeric values.
- **Reference tracking in conditionals**: Conditional `.REF` checks now test whether a symbol was referenced earlier in the source rather than whether it was defined.
- **Lenient end directive**: The `.end` directive now stops assembly in default lenient 6502 mode just as in macro and `ca65` modes.
- **Metadata directive warnings**: Unsupported Atari DOS bank and `ld65` constructor directives now emit warnings instead of being silently ignored in flat binary output.

## 0.12.14 — 2026-12-01

Expanded DASM, ca65, and MAC/65 compatibility across Atari 2600, 5200, 7800, and Lynx sources, and fixed negative data literals on column-1 mnemonic labels.

### New features

- **DASM ORG fill and opcodes**: `ORG` in DASM mode accepts an optional fill-byte expression, `processor 6502` enables undocumented NMOS opcodes, and immediate indexed operands are accepted.
- **ca65 enums and linker segments**: ca65 mode now supports `.enum` blocks with scoped member lookups, constructor and destructor directives, and standard runtime segment names.
- **MAC/65 and ATASM syntax**: MAC/65 mode now supports line numbers, logical operators, and local labels alongside string macro parameters and listing directives.

### Bug fixes

- **Column-1 mnemonic labels**: Column-1 mnemonic names followed by a directive and an unspaced negative literal now parse as a label and directive when the directive is not a defined symbol.

## 0.12.13 — 2026-12-01

Fixed DASM expression, program-counter, and ORG padding behaviour for Atari 2600 and 7800 builds, plus column-1 subtraction parsing.

### Bug fixes

- **DASM unary expressions**: Leading `#` characters are now accepted inside DASM expressions and constant definitions.
- **DASM current-PC symbol**: Bare `.` in DASM expressions now resolves to the current program counter.
- **DASM ORG gap padding**: Advancing `ORG` in DASM mode now fills skipped bytes with 255 to match raw DASM binary output.
- **Column-1 subtraction operands**: Column-1 instructions with unspaced subtraction expressions now parse as instructions rather than a label and directive.

## 0.12.12 — 2026-12-01

Added lyxass symbol output for Atari Jaguar builds and fixed output collisions, include skipping, and column-1 parsing.

### New features

- **Jaguar symbol files**: Atari Jaguar builds in lyxass mode can now write `.equ` symbol files and dump global labels.

### Bug fixes

- **Symbol file collision guard**: Writing a symbol file to an output path already ending in `.equ` now reports an error instead of overwriting the binary.
- **Nested include END scoping**: `END` inside an included file now skips nested includes within that file while leaving sibling includes intact.
- **Column-1 directive-named operands**: Column-1 instructions using directive names as operands are no longer misread as labels.

## 0.12.11 — 2026-12-01

Added lyxass symbol-output support for Atari Lynx builds and fixed END include handling and column-1 top labels.

### New features

- **Lynx symbol output**: Lyxass compatibility mode now supports writing decimal or hexadecimal `.equ` symbol files and dumping global labels.

### Bug fixes

- **Consecutive lyxass includes**: Ending an included file with `END` in lyxass mode no longer skips later sibling includes in the caller.
- **Column-1 top labels**: On 6502 targets, a column-1 `top` label before data or assignment directives now parses as a label rather than an opcode.

## 0.12.10 — 2026-11-30

Fixed binary comparison EQM transforms and lexical scope preservation on labelled DV vector tables.

### Bug fixes

- **Binary DV comparison transforms**: `EQM` templates starting with less-than or greater-than and an operand now expand as binary comparisons rather than unary prefix operators.
- **Labelled DV lexical scopes**: Labelled `DV` directives inside scoped blocks no longer overwrite the active lexical scope, keeping local labels resolvable across the table.

## 0.12.9 — 2026-11-30

Added o65 relocatable object output for 6502 targets and fixed DV vector-table transforms and lyxass Jaguar CPU flags.

### New features

- **Relocatable o65 object output**: 6502 and Atari Lynx builds can now emit o65 relocatable object files via `--format=o65` or a `.o65` output extension for multi-file linking.

### Bug fixes

- **Labelled and unary DV transforms**: `DV` vector tables now accept a label prefix on the same line, and unary `EQM` comparison transforms expand as prefix operators.
- **Lyxass Jaguar CPU flags**: Tom and Jerry target options in lyxass compatibility mode now map to the matching Jaguar processor modes.

## 0.12.8 — 2026-11-30

Added lyxass and ca65 CLI compatibility drivers and refined Atari 2600 branch-over-WSYNC scanline tracking.

### New features

- **Lyxass CLI compatibility**: Invoking `rg-asm` as `lyxass` translates native lyxass options into Atari Lynx dialect mode with BLL or raw output.
- **ca65 CLI compatibility**: Invoking `rg-asm` as `ca65` translates ca65 command-line options into ca65 dialect mode for Atari console targets.

### Bug fixes

- **Branch-over-WSYNC scanline tracking**: Forward branches on Atari 2600 that jump past an intermediate `WSYNC` store now keep their accumulated scanline cycles at the target `WSYNC`.

## 0.12.7 — 2026-11-30

Improved Atari 2600 scanline budget and ROM bank-overflow diagnostics.

### Bug fixes

- **Scanline branch and loop accounting**: Page-crossing diagnostics now preserve fall-through cycle prefixes across branch targets and accumulate consecutive countdown loop costs when the zero flag is undisturbed.
- **Reserved and included ROM overflow**: Reserved space and included binary data crossing the 64 KB address boundary now emit ROM bank-overflow warnings alongside code and constant data.

## 0.12.6 — 2026-11-30

Completed DASM macro argument, local label, and diagnostic parity alongside Atari 2600 bank-overflow and loop-bound checks.

### New features

- **DASM macro arguments and locals**: Added macro argument-count substitution alongside macro name substitution and dollar-suffixed local labels.
- **Atari 2600 bank and loop checks**: Added 4K ROM overflow and vector-table collision warnings plus exact cycle bounds for constant `RESP0` positioning loops.
- **DASM error format options**: Added `--error-format` and wired DASM error verbosity and strict symbol options.

## 0.12.5 — 2026-11-30

Improved Atari 2600 DASM kernel compatibility and fixed ACME zone scoping and anonymous branches.

### New features

- **DASM kernel expression parity**: Added square-bracket expression grouping and `EQM` vector-table transforms alongside listing toggles, sorted symbol dumps, and 6502 Makefile dependencies.
- **Atari 2600 scanline diagnostics**: Added `--warn-page-cross` to flag page-crossing penalties and `WSYNC` scanlines over 76 cycles across bankswitched ROM layouts.

### Bug fixes

- **ACME zones and anonymous branches**: Ordinary labels inside `!zone` remain visible outside the zone while local labels stay isolated, and same-line anonymous branches now resolve their targets.

## 0.12.4 — 2026-11-30

Added DASM symbol-table dumps, logical operators, and constant redefinition in repeat loops, plus lexical scope isolation for 6502 procedures and ACME anonymous branches.

### New features

- **DASM symbol-table dumps**: Added `--sym-file` and DASM symbol-output compatibility to emit sorted DASM-style symbol tables.
- **DASM logical operators and loops**: Added logical AND and OR expression operators alongside spaceless constant redefinitions inside repeat loops.
- **Multi-bank Atari 2600 layouts**: Added verified 8K and 16K bankswitched Atari 2600 ROM layouts using multiple `RORG` banks.

### Bug fixes

- **Isolated 6502 procedure scopes**: Ordinary labels defined inside `.proc`, `.scope`, and local blocks no longer collide across separate procedures.
- **ACME labelled anonymous branches**: Instructions with a label prefix on the same line as an anonymous branch now resolve their relative targets.

## 0.12.3 — 2026-11-30

Added ca65, MADS, MAC/65, ACME, and 64tass 6502 dialect modes alongside DASM origin and forward-reference echo fixes.

### New features

- **6502 assembler dialects**: Added `--dialect` modes for five more 6502 assemblers including ca65 and MADS, with scoped blocks and dialect macro styles.
- **MADS pseudo-instructions**: Added automatic expansion for 8-bit and 16-bit move, increment, and arithmetic pseudo-ops.

### Bug fixes

- **Origin switches inside RORG**: `org` and `RUN` now exit relocation blocks and reset the physical address consistently across macro expansion and pass 1.
- **Forward-referenced echo expressions**: `echo` now evaluates in pass 2 so symbols defined later in the file resolve to their values.
- **DASM quoted arguments and segments**: Whitespace-separated DASM macro calls preserve quoted strings, and DASM origin-headered output emits separate records across non-contiguous origin blocks.
- **Included-file END caller tracking**: `END` inside an included file now returns to its true caller even after nested includes.

## 0.12.2 — 2026-11-29

Added Atari 2600, 5200, and 7800 cartridge outputs, a DASM compatibility mode, and several DASM relocation and directive fixes.

### New features

- **Console cartridge formats**: Added Atari 2600, 5200, and 7800 ROM outputs including the 128-byte `.a78` header alongside DASM origin-headered binaries.
- **DASM CLI compatibility**: Invoking `rg-asm` as `dasm` translates standard DASM flags into DASM dialect mode.
- **DASM directives**: Added listing control, abort, and expression-evaluating `echo` directives.

### Bug fixes

- **Relocation and segment tracking**: `org` inside `rorg` now exits relocation and pads from the physical address, and segment counters and include paths persist across conditionals and macros.
- **Align fill expressions**: Undefined or malformed `align` fill bytes now report an error instead of padding with zeroes.

## 0.12.1 — 2026-11-29

Added a dedicated DASM dialect mode for Atari 2600, 5200, and 7800 assembly, along with macro argument encoding and TOP/DOP width fixes.

### New features

- **DASM dialect mode**: Assemble DASM-style 6502 sources with named uninitialised segments, relocated ROM bank origins, and `subroutine` local scoping plus brace-indexed macros.

### Bug fixes

- **Mixed-encoding includes and macros**: Unconditional includes and cross-file macro calls between Latin-1 and UTF-8 sources now keep each string literal in its own file's encoding.
- **TOP and DOP operand width**: `TOP` stays three bytes wide on zero-page addresses, `DOP` rejects out-of-range 16-bit operands, and conflicting prefixes or missing operands report errors.

## 0.12.0 — 2026-11-29

Added Atari 2600, 5200, and 7800 support alongside 6507 and 6502c SALLY CPU modes with undocumented NMOS opcodes, plus 6502 and lyxass fixes.

### New features

- **Atari console targets and CPUs**: Added Atari 2600, 5200, and 7800 target presets alongside `6507` and `6502c` CPU selection on the command line and via source directives.
- **Undocumented NMOS 6502 opcodes**: 6507 and 6502c modes now assemble the full undocumented NMOS instruction set and common aliases, while standard 6502 stays strictly official-only.

### Bug fixes

- **Dynamic include provenance**: Conditional and macro-expanded includes now resolve relative binary includes against the included file and appear in dependency output.
- **END and nested REPT flow**: `END` now escapes `REPT` loops and skips nested includes until returning to the caller, while nested repeat blocks keep per-iteration local labels.
- **6502 and lyxass edge cases**: Fixed case-sensitive lyxass macro collisions, double-colon comment scoping, and pre-RUN padding alongside raw Latin-1 byte preservation.

## 0.11.6 — 2026-11-29

Added a dedicated lyxass dialect mode for Atari Lynx assembly and fixed several 6502 scoping, macro, and preprocessor edge cases.

### New features

- **Lyxass dialect mode**: Assemble Atari Lynx sources using lyxass syntax, comments, and macros alongside data directives and Rockwell bit instructions.
- **Conditional includes and repeat locals**: `include` directives inside conditionals and macros expand in place, and repeat loops isolate their own macro-local labels.

### Bug fixes

- **6502 scoping and variables**: Local labels and `SET` variables re-evaluate per statement, and legacy comments or Latin-1 files assemble without workarounds.
- **Included-file END cleanup**: `END` inside an included file closes any conditionals opened in that file before returning to the caller.

## 0.11.5 — 2026-11-28

Fixed GAS-mode macro definitions that end with a standalone numeric label.

### Bug fixes

- **GAS macro labels**: Fixed GNU-mode macros ending on a standalone numeric label so the trailing label is preserved.

## 0.11.4 — 2026-11-28

Expanded Atari Lynx lyxass and BLL assembly compatibility, and fixed 6502 label-difference relocations and coloured diagnostics on included files.

### New features

- **Atari Lynx BLL compatibility**: Existing BLL demos and headers now assemble with angle-bracket includes, `SWITCH` and `IFD` blocks, and macro-local labels.

### Bug fixes

- **6502 label-difference relocations**: Subtracting two local labels in the same section now encodes a section-relative constant instead of emitting a relocation.
- **Coloured diagnostics on included files**: Error and warning snippets now read from the included file named in the diagnostic rather than indexing the top-level source file.

## 0.11.3 — 2026-11-28

Added colourised terminal diagnostics with dumb-terminal detection, and fixed 6502 conditional expansion defaults, section tracking, instruction sizing, and symbolic relocation addends.

### New features

- **Colourised terminal diagnostics**: Interactive terminal diagnostics now highlight locations, severity tags, and carets while honouring `NO_COLOR` and `--color=never`.

### Bug fixes

- **6502 conditionals and symbolic addends**: `IF` expansion now honours target default origins and per-section counters, and local ELF relocations resolve symbolic `EQU` addends.

## 0.11.2 — 2026-11-28

Fixed 6502 conditional label visibility, exported offset padding, local ELF relocations, and non-emitting section data output.

### Bug fixes

- **6502 conditionals and section output**: `IF` expressions now see preceding labels, exported ELF offsets include alignment padding, and BSS sections suppress data bytes.

## 0.11.1 — 2026-11-28

Expanded Atari Lynx 65SC02 and 6502 support with multi-file linking, editor diagnostics, dependency files, and BLL directives, alongside 6502 assembler fixes.

### New features

- **6502 and Atari Lynx parity**: Added structure offsets, zero-page and BSS sections, and multi-file linking alongside dependency reporting and editor hover and completion.

### Bug fixes

- **6502 layout and conditionals**: Fixed indexed-indirect jump sizing and string origin padding, plus forward equate resolution and undefined conditional diagnostics.

## 0.11.0 — 2026-11-27

Added MOS 6502, WDC 65C02, and Atari Lynx 65SC02 assembly support, and fixed a non-terminating equate pre-pass loop on Atari Jaguar sources.

### New features

- **Atari Lynx and 6502 support**: Assemble standalone 6502, 65SC02, and 65C02 sources with zero-page narrowing and macro expansion plus Atari Lynx executable and ROM outputs.

### Bug fixes

- **Jaguar equate pre-pass termination**: Bounded the equate alias pre-pass so duplicate or cyclic equate definitions finish instead of spinning.

## 0.10.13 — 2026-11-27

Fixed forward equate relocation provenance in standalone Jaguar object files and removed the fixed 16-item repair cap in branch relaxation.

### Bug fixes

- **Forward Jaguar equate aliases**: Standalone Tom and Jerry ELF object files now preserve relocation provenance for equates referenced before their definition or chained through earlier aliases.
- **Unbounded branch-relaxation polish**: The local-minimality pass after alignment shrinking now scales with input length instead of stopping after 16 repairs.

## 0.10.12 — 2026-11-27

Fixed implicit BSS section alignment when linking with a separate data base address.

### Bug fixes

- **Split-section BSS alignment**: Implicit `.bss` placement now aligns against the data segment address plus size instead of file-offset padding for split ROM and RAM links.

## 0.10.11 — 2026-11-27

Fixed a branch-relaxation edge case after alignment shrinking and resolved linker segment-base, common-symbol relaxation, and Jaguar entry-address bugs.

### Bug fixes

- **Branch relaxation after alignment shrink**: Branch relaxation now runs a local-minimality pass when alignment padding shrinks so branch sizes converge to their shortest encoding.
- **Linker bases and common symbols**: Unset BSS bases now follow the data base, common symbol offsets update as text grows during relaxation, and Jaguar outputs honour custom entry symbols.

## 0.10.10 — 2026-11-27

Fixed Atari Jaguar relocation handling and repeat-block diagnostics in standalone object files.

### Bug fixes

- **Negative Jaguar equate offsets**: Standalone Jaguar ELF object files now format signed negative addends properly instead of emitting unsigned 32-bit values.
- **Relocatable Jaguar equate aliases**: Equates bound to a local label now relocate in `dc.l` and `movei`, label differences evaluate as constants, and invalid multi-base sums report an error.
- **Unresolved REPT counts**: Undefined or negative counts in Jaguar `REPT` directives now report an assembly error instead of expanding zero times.

## 0.10.9 — 2026-11-27

Fixed remaining local-label relocation edge cases in standalone Jaguar object files.

### Bug fixes

- **Dot labels in Jaguar objects**: Standalone Tom and Jerry ELF object files now relocate references to dot-prefixed local labels instead of treating them as external symbols.
- **Symbolic offsets on local labels**: Expressions combining a local label with an equate constant now resolve and relocate in standalone Jaguar `dc.l` and `movei` operands.

## 0.10.8 — 2026-11-27

Updated Atari Jaguar data and BSS base forwarding for independent absolute segment addresses.

### Bug fixes

- **Jaguar segment base overrides**: Custom data and BSS base addresses now forward directly as absolute segment addresses when linking Jaguar targets.

## 0.10.7 — 2026-11-27

Fixed Atari Jaguar preprocessing, local-label object relocations, and pipeline hazard warnings.

### Bug fixes

- **Local labels in Jaguar objects**: Standalone Tom and Jerry ELF object files now relocate references to local labels in the same file when linked.
- **Unresolved IF conditions**: Undefined symbols in active Jaguar `IF` directives now report an error instead of silently taking the `ELSE` branch.
- **Nested repeat blocks in macros**: Repeat loops inside a Jaguar macro no longer swallow the closing `ENDM`.
- **Relative incbin paths in includes**: `incbin` inside an included Jaguar file now resolves relative to that file rather than the top-level source.
- **Pipeline hazard warnings across labels**: Labels between adjacent Jaguar instructions no longer suppress delay-slot or hazard warnings.

## 0.10.6 — 2026-11-26

Expanded Atari Jaguar assembly, linking, and output format support.

### New features

- **Standalone Jaguar macros and includes**: Tom and Jerry source files now support `include` and `incbin` alongside macros, loops, and conditional blocks directly.
- **Jaguar executable formats**: `--target=jaguar` can now write JAG, ABS, and COF executables via `--format` alongside raw binaries.
- **Far branch widening**: `--jr-widen-reg` widens out-of-range short branches in Tom and Jerry code using a chosen scratch register.
- **Multi-file Jaguar linking**: `--obj=elf` now resolves external references across standalone Tom and Jerry object files.

### Bug fixes

- **Bitwise-NOT word masks**: Word masks using bitwise NOT no longer trigger false immediate range warnings.
- **Object label clashes**: Standalone Jaguar object output no longer clashes with user labels of the same name.

## 0.10.5 — 2026-11-26

Added common-symbol support in vasm syntax mode and fixed link-time section splitting and PC-relative relaxation for section-anchor relocations.

### Improvements

- **Common symbols in vasm mode**: Enabled `.comm` and `.lcomm` directives in vasm syntax mode with BSS allocation and alignment merging in the linker.

### Bug fixes

- **Section-anchor relaxation**: Rebound section-anchor relocations to their target virtual spans during link-time function splitting and shifted named section-anchor addends during PC-relative relaxation.

## 0.10.4 — 2026-11-26

Fixed standalone Jaguar object symbol exports and weak-alias branch relocations.

### Bug fixes

- **Standalone Jaguar entry labels**: Standalone Tom and Jerry object builds now export labels defined before any `org` directive as global section symbols so host objects can link against them.
- **Weak-alias branch relocation safety**: Relaxed word branches targeting a `SET` alias of a weak-only label keep a section-relative relocation so a strong symbol in another object cannot redirect them.

## 0.10.3 — 2026-11-26

Fixed Atari Jaguar RISC assembly and linker-relaxation edge cases.

### Bug fixes

- **Explicit 56001 CPU selection**: Selecting Motorola DSP 56001 on a Jaguar target now stays on 56001, while the generic DSP CPU alias continues to select Jerry.
- **Standalone Jaguar origins and fills**: Standalone Tom and Jerry assembly now honours object output, rejects backward `org` directives, and errors on unresolved `dcb` fill expressions.
- **Mixed-mode alignment and labels**: Host alignment now precedes trailing block labels, inactive conditional arms ignore mode directives, and pre-`org` labels resolve relative to the host block base.
- **Linker relaxation safety**: Word branches to weak-label aliases now widen during relaxation, and objects with folded same-section label differences opt out of size-changing link relaxation.

## 0.10.2 — 2026-11-26

Marked objects assembled with linker-relaxation support in the ELF header so separate-compilation links can safely relax PC-relative global references.

### Improvements

- **ELF relaxation capability flag**: Marked ELF objects assembled with relaxation enabled so downstream linkers can distinguish relax-safe object files from unrelaxed external objects.

## 0.10.1 — 2026-11-26

Improved Atari Jaguar Madmac compatibility in mixed-mode 68000 and Tom/Jerry source files.

### Bug fixes

- **Jaguar mode directives**: Jaguar targets now accept Tom GPU and Jerry DSP block directives and close open blocks at consecutive mode switches or end-of-file.
- **Mixed-mode labels and macros**: Pre-origin labels now export to the 68000 host, unresolved `movei` and `dc.l` host labels defer properly, and host macros and conditionals expand inside Jaguar blocks.
- **Longword-indexed offsets**: Indexed `load` and `store` instructions now accept 1 to 32 longword offsets and optimise zero offsets to register-indirect form.
- **Madmac syntax compatibility**: Added immediate arithmetic aliases, `dcb` fill values, and tab-preceded star comments for Madmac sources.

## 0.10.0 — 2026-11-26

Added Atari Jaguar Tom GPU and Jerry DSP RISC assembly in both standalone and mixed-mode source files.

### New features

- **Standalone Jaguar RISC assembly**: Assembles Tom GPU and Jerry DSP programs directly into flat binary images with register aliases, phrase alignment, and cycle listings.
- **Mixed-mode Tom and Jerry blocks**: Embeds Tom GPU and Jerry DSP kernels inline inside 68000 source files, forwarding host constants and emitting bytes into the active host section.
- **Jaguar pipeline hazard warnings**: Warns when `MOVEI` or a branch sits in a jump delay slot, when `MMULT` follows a load, or when two divides run back-to-back.

## 0.9.49 — 2026-11-25

Fixed weak-symbol handling during word-branch relaxation for SET aliases.

### Bug fixes

- **Weak-symbol branch relaxation**: Word branches through a `SET` alias now ignore coincident weak labels at the target offset so an unrelated strong override cannot redirect the branch.

## 0.9.48 — 2026-11-25

Fixed Jaguar section base address resolution, word-branch relaxation through SET aliases, and MiNT GNU as tool-name detection.

### Bug fixes

- **Absolute Jaguar section bases**: Custom data and BSS base addresses now resolve to the requested addresses rather than being offset from the text base, and bases below the text base are rejected.
- **Word-branch relaxation through SET**: Word branches targeting a `SET` equate under linker relaxation now resolve to the underlying label so the linker can widen them past 32 KB.
- **MiNT GNU as alias**: Invoking the assembler as `m68k-atari-mint-as` now selects GNU as compatibility mode.

## 0.9.47 — 2026-11-24

Added Atari Jaguar flat binary linking and custom section base addresses for linked output.

### New features

- **Atari Jaguar binary target**: Links multi-file 68000 assemblies directly into headerless `.BIN` images resolved at Jaguar RAM addresses with no GEMDOS executable header.
- **Section base overrides**: Allows linked text, data, and BSS segments to be placed at custom base addresses.

## 0.9.46 — 2026-11-24

Guarded macro and repeat-block diagnostic handling against capped diagnostic lists during recursive expansion.

### Bug fixes

- **Recursive macro diagnostic handling**: Macro and `IRP` expansion passes now bounds-check diagnostic range tracking when the diagnostic buffer is capped so deeply recursive inputs do not panic.

## 0.9.45 — 2026-11-24

Fixed same-section word branch relocations under linker relaxation so the linker can widen out-of-range word branches to long jumps.

### Bug fixes

- **Same-section word branch widening**: `bsr.w` and `bra.w` targeting a named symbol in the same section now emit a named-symbol relocation under relaxation so the linker can widen them past 32 KB.

## 0.9.44 — 2026-11-23

Fixed 68020+ full-format PC-relative base displacements so they relocate and stay accurate when linker relaxation shifts later code.

### Bug fixes

- **PC-relative full-extension relocations**: Full-format 68020+ PC-relative base displacements now emit relocations with the extension-word offset when relaxation is enabled, keeping target addresses exact across insertions.

## 0.9.43 — 2026-11-22

Fixed GNU as symlink detection and exposed the GNU as mnemonic suffix toggle on the command line.

### New features

- **GNU as mnemonic suffix toggle**: Added `--gas-mnemonic-suffixes` and `--no-gas-mnemonic-suffixes` to enable or reject suffixed forms from the command line.

### Bug fixes

- **GNU as program-name aliases**: Invoking the binary as `as`, `gas`, or standard GNU m68k assembler names now selects GNU as compatibility mode.

## 0.9.42 — 2026-11-21

Honoured explicit disabling of GNU as mnemonic suffix aliases when assembling in GNU as mode.

### Bug fixes

- **GNU as suffix override**: Disabling GNU as mnemonic size-suffix aliases now rejects suffixed forms such as `movl` even when GNU as directives are active.

## 0.9.41 — 2026-11-21

Honoured GAS addressing and dialect overrides and decoupled GAS mnemonic suffix parsing from the at-sign addressing flag.

### Bug fixes

- **GAS dialect overrides**: GNU as compatibility mode now honours explicit overrides for at-sign addressing, mnemonic suffixes, and strict dialect or register prefix settings.
- **Decoupled GAS mnemonic suffixes**: GNU as mnemonic suffix parsing is now controlled independently from at-sign addressing mode.

## 0.9.40 — 2026-11-21

Fixed missing end-of-file diagnostics and dropped trailing lines in repeat blocks containing listing directives.

### Bug fixes

- **Repeat-block listing handling**: Repeat blocks containing listing directives now continue parsing to their closing terminator or report an unterminated block at end-of-file.

## 0.9.39 — 2026-11-21

Text-matching cleanup for editor navigation and mixed-source scanning.

### Improvements

- **Text-matching cleanup**: Simplified case-insensitive text matching in editor navigation and mixed-source scanning.

## 0.9.38 — 2026-11-21

Reported unclosed block directives at end-of-file, fixed link-output progress reporting on write failures, and added CPU option parity in GNU as mode.

### Bug fixes

- **Unterminated block diagnostics**: Missing macro, repeat, or conditional terminators at end-of-file now emit a warning by default and an error in strict dialect mode.
- **Accurate link write progress**: Linking no longer prints a completion checkmark before writing the output executable or symbol file fails.

### Improvements

- **GNU as CPU option**: Accepted the standard GNU CPU selector form alongside short CPU flags when invoked as GNU as.

## 0.9.37 — 2026-11-20

Preserved user-defined macro invocations at column 1 when their names match non-GAS storage aliases.

### Bug fixes

- **Column-1 macro protection**: Bare column-1 invocations of user-defined macros named after GAS storage aliases in Motorola or vasm syntax now expand the macro rather than being forced to a label.

## 0.9.36 — 2026-11-20

Avoided unnecessary work during reserve-count evaluation in default-zero offset-mode BSS sections.

### Improvements

- **Offset-mode BSS reserve evaluation**: Skipped unused expression read tracking when an offset-mode BSS `dcb` directive defaults to zero-fill.

## 0.9.35 — 2026-11-20

Internal cleanup in mixed-mode scanning, language-server navigation, and command-line option handling.

### Improvements

- **Cleaner iteration**: Simplified loop traversal in mixed-mode scanning, language-server navigation, and option parsing with no change to assembly output or CLI behaviour.

## 0.9.34 — 2026-11-19

Fixed edge-case panics in assembler parsing, encoding, and JSON reporting.

### Bug fixes

- **Safer edge-case handling**: Replaced remaining unchecked assumptions in expression parsing, macro expansion, and JSON diagnostic reporting with fallible error checks.

## 0.9.33 — 2026-11-19

Fixed a layout-relaxation edge case when combining a section label with an absolute equate while PC-relative conversion is disabled.

### Bug fixes

- **Mixed label and equate sums**: Absolute expressions combining a section label with an absolute equate no longer fall through to PC-relative resolution when PC-relative conversion is disabled.

## 0.9.32 — 2026-11-19

Aligned column-1 macro-argument lookahead with standard mnemonic-size splitting.

### Bug fixes

- **Consistent macro-argument lookahead**: Column-1 macro calls followed by a single dotted identifier now split mnemonic size suffixes consistently so non-size dotted tokens are not misclassified as instructions.

## 0.9.31 — 2026-11-18

Added movql mnemonic alias support in GNU as mode.

### Improvements

- **GNU as movql alias**: `movql` is now accepted as an alias for `moveq` when assembling in GNU as dialect mode, matching historical 68k GNU as sources.

## 0.9.30 — 2026-11-16

Fixed edge-case panics in CLI option parsing and LSP diagnostics.

### Bug fixes

- **Safer edge-case handling**: Replaced unchecked assumptions in LSP register diagnostics and Metacomco option parsing with explicit fallible checks.

## 0.9.29 — 2026-11-15

Fixed an assembly error where optimised address-register adds and multi-register moves could fail when reserved buffers grew past a 32 KB boundary.

### Bug fixes

- **Growing buffer layout stability**: When reserved buffers expand and push a symbol past the 16-bit range, optimised `adda.l` and `movem.l` instructions now re-size instead of failing with a pass mismatch.

## 0.9.28 — 2026-11-14

Faster 680x0 parsing, branch relaxation, and LSP responsiveness on large projects.

### Improvements

- **Faster assembly throughput**: Sped up branch relaxation, parsing, and symbol-table tracking on large assembly sources with lower memory use and fewer allocations.
- **Standalone 68k fast path**: Standalone 68000 sources without `include` or DSP directives now skip the inline-DSP include pre-scan.
- **Responsive LSP**: Closed `INCLUDE` files are cached across completion and navigation requests instead of being re-read and re-parsed on every query.

## 0.9.27 — 2026-11-13

Fixed standalone DSP header diagnostic mapping and nested binary include directory precedence.

### Bug fixes

- **Standalone DSP header diagnostics**: Fixed line-offset calculation when a prepended header ends with a newline and clamped boundary diagnostics to the header's last line.
- **Nested INCBIN resolution**: Preserved declaring-subfile directory precedence before primary-source fallback when both directories contain a matching file.

## 0.9.26 — 2026-11-12

Fixed equate redefinition consistency, unspaced bitwise OR lexing, and diagnostic locations for conditional includes.

### Bug fixes

- **Equate redefinition**: Redefining a command-line define or `EQU` with a different value now keeps the first value across both passes and reports an already-defined error.
- **Unspaced bitwise OR**: Expressions without spaces around `!` now lex it as bitwise OR while trailing exclamation marks in symbol names still work.
- **Conditional include diagnostics**: Errors inside a conditionally guarded `include` now report the included file's path and line rather than a remapped root location.

## 0.9.25 — 2026-11-11

Added expression evaluation in command-line defines and automatic include fallback for out-of-tree builds.

### Improvements

- **Expressions in command-line defines**: Command-line symbol definitions now evaluate constant arithmetic, bitwise operators, and all standard radices across 68k and DSP modes.
- **Out-of-tree include fallback**: `include` and `incbin` directives in subfiles now fall back to the primary source file's directory when building out of tree.
- **Makefile dependencies**: Generated depfiles now list all nested includes and binary assets found via directory fallback and emit phony targets.

## 0.9.24 — 2026-11-10

Added quick-immediate range checking and fixed how the assembler scans for macros and DSP blocks.

### Bug fixes

- **ADDQ and SUBQ immediate range**: `ADDQ` and `SUBQ` now report an error for immediates outside 1 to 8 instead of silently wrapping them to another number.
- **Dialect-typed preprocessing**: The pre-scan for user macros and inline DSP blocks now uses each dialect's full comment and lexer settings rather than only star comments.

## 0.9.23 — 2026-11-10

Fixed four option-parity defects across standalone DSP and mixed-target assembly.

### Bug fixes

- **DSP define literals**: Standalone DSP command-line defines now accept the same binary, hexadecimal, and signed decimal literals as 68k assembly.
- **DSP header diagnostics**: When using a prepended header, body diagnostics keep their original line numbers and header errors name the header file.
- **Inline DSP path maps**: Embedded DSP56001 blocks now honour path mapping and list included files in terminal, depfile, and JSON dependency output.
- **Clustered short options**: Combined short options now preserve their command-line order so a later define overrides an earlier one.

## 0.9.22 — 2026-11-08

Fixed command-line flag ordering, added standalone DSP driver parity, and unified define parsing.

### Improvements

- **Flag ordering**: Mixing short and long warning, define, and include flags now preserves command-line order so later flags override earlier ones.
- **Standalone DSP driver parity**: Standalone DSP assembly now supports path mapping, headers, and equate files alongside dependency generation and terminal progress indicators.
- **Symbol define parsing**: Bare define flags now default to 1 across both 68k and DSP modes and accept hex, binary, and decimal integer literals.

## 0.9.21 — 2026-11-07

Aligned expression operator precedence for MADMAC, Lattice, Alcyon, and GST ASM dialects with authentic Atari assemblers.

### Improvements

- **MADMAC expression precedence**: Aligned expression evaluation in MADMAC mode to strict left-to-right order, matching authentic Atari Corp assembler behaviour.
- **Lattice and Alcyon precedence**: Updated Lattice C ASM, Alcyon AS68, and GST ASM dialects so shifts bind tighter than addition to match authentic Atari assembler output.

## 0.9.20 — 2026-11-06

Fixed a mixed 68k and DSP56001 assembly case where a conditional guard could be checked before an embedded DSP block's payload size was known.

### Bug fixes

- **Embedded DSP conditional guards**: Conditional guards depending on an embedded DSP56001 block's size now evaluate against the settled payload while still reporting invalid host instructions.

## 0.9.19 — 2026-11-05

Reduced memory allocations and improved assembly throughput across the core encoder, mixed-target 68k/DSP router, and Language Server Protocol server.

### Improvements

- **Mixed-target host condition tracking**: Replaced full-source conditional replay with incremental host-state tracking and single-pass fragment parsing for mixed 68k and DSP56001 files.
- **Parser and pass-2 encoding**: Stored common instruction operands inline without heap allocation, sped up string macro lookups, and streamed lowering directly when scheduling is off.
- **Pure-68k preprocessing and LSP speed**: Replaced per-line heap string allocations in the block scanner and LSP linter with stack buffers and buffered LSP output frames.

## 0.9.18 — 2026-11-05

Added peephole optimisation control under standard OPT O- directives.

### Improvements

- **Peephole optimisation under OPT O-**: In-source `OPT O-` in Vasm and Devpac dialects now suppresses statement-level peephole rewrites, matching disabled size optimisation without extra flags.

## 0.9.17 — 2026-11-04

Refined dialect auto-detection precision, ColdFire addressing diagnostics, and mixed-target 68k/DSP macro validation.

### Bug fixes

- **EasyRider dialect auto-detection**: Incidental comment mentions or string literals no longer trigger EasyRider mode under auto-detection unless authentic markers or directives are present.
- **ColdFire ISA addressing**: ColdFire brief extension-word index scales permit 1, 2, and 4 on all ISAs plus 8 on FPU targets and reject invalid scales as operand errors.
- **Mixed-target 68k macro validation**: Embedded DSP blocks inside 68k macro definitions now report a clear error instead of being silently hoisted.

## 0.9.16 — 2026-11-04

Improved terminal stream handling, mixed-target CPU stack management, and CLI option validation.

### New features

- **VASM dependency list output**: Added support for VASM-compatible `-depend=list` standard output dependency listing.

### Bug fixes

- **Stderr interactivity checks**: Standard error interactivity is now queried independently from standard output so colour and progress animations disable when stderr is redirected.
- **DSP block CPU stack balance**: Closing an inline `.56001` block with `.68000` now balances the host CPU stack without state leaks or underflows.
- **DSP option validation on 68k**: Target-specific DSP options now report an error when assembling 68k source files instead of being silently ignored.
- **Windows JSON diagnostic paths**: Windows drive letters and paths are preserved accurately in structured JSON diagnostic output.
- **Spaced label-prefixed directives**: Label prefixes separated from directives by whitespace and colons are now recognised across directive parsing and origin tracking.

## 0.9.15 — 2026-11-03

Improved 68k/DSP mixed-target assembly, origin tracking, and diagnostic accuracy.

### Bug fixes

- **68k branch and control mnemonics**: Statements starting with 68k branch or control mnemonics now assemble as host code rather than DSP block openers.
- **Mixed-target diagnostic coordinates**: Diagnostic line numbers and warnings across mixed 68k and DSP files now map accurately to the original source.
- **Labelled CPU stack directives**: DSP origin tracking now supports label-prefixed `pushcpu` and `popcpu` directives.
- **Structured mixed-target DSP JSON**: JSON output for mixed-target DSP warnings now includes structured diagnostic kind and location metadata.

## 0.9.14 — 2026-11-03

Added support for GAS-style fused address-register size suffixes.

### Improvements

- **GAS fused address-register mnemonics**: Normalised GAS fused address-register mnemonics with word and long size suffixes in GNU as compatibility mode.

## 0.9.13 — 2026-11-03

Improved push and pop instruction lowering, register validation, and common symbol handling.

### Bug fixes

- **PUSH and POP addressing**: `PUSH` and `POP` now support general addressing modes while rejecting invalid operands, immediate destinations, and register pairs.
- **Inactive conditional register aliases**: Inactive conditional register aliases in `PUSH`, `POP`, and 68020+ indexed modes are now diagnosed as unresolved.
- **Common symbol forward references**: Forward references to `.comm` and `.lcomm` symbols whose names match control registers now resolve properly.

## 0.9.12 — 2026-11-03

Improved dependency generation options and argument normalisation.

### Bug fixes

- **Detached dependency options**: Command-line argument normalisation now handles detached dependency and flag options supplied at the start of arguments.
- **Version and dependency short flags**: Short version and dependency mode flags now evaluate consistently across native and compatibility modes.

## 0.9.11 — 2026-11-02

Improved conditional assembly, branch handling, EasyRider text conversion, and Language Server Protocol support.

### Bug fixes

- **Inactive register alias errors**: Inactive conditional register aliases are now reported as undefined instead of assembling as a stale address register across macros and addressing modes.
- **Scoped SET branch targets**: Branches now keep the target that was in scope where they were written even if the same name is later reassigned with `SET`.
- **EasyRider character conversion**: EasyRider `SETSTR` strings and character literals now convert UTF-8 text to the Atari ST character set while leaving escape sequences intact.
- **Directive-named labels and macros**: Directive-like names can now be used as labels before conditionals, and macros can be named `MEND` or `ENDM` without breaking local label operands.

### Improvements

- **LSP open-include diagnostics**: Closing a parent file no longer clears diagnostics for an included file that remains open.
- **LSP document symbol filtering**: CPU-selection arguments such as `CPU 68000` no longer appear as document symbols.
- **LSP Unicode and include completion**: Completion now handles wide Unicode characters accurately and includes symbols from open included files.
- **LSP hover cycle accuracy**: Cycle counts are no longer shown on hover when the same source line appears more than once so the wrong occurrence is not reported.

## 0.9.10 — 2026-11-02

Improved compatibility flag handling and dependency generation.

### Bug fixes

- **Bare compatibility dependency flags**: Compatibility mode now rejects bare dependency flags invoked without an argument rather than treating them as empty symbol definitions.
- **Link-mode dependency files**: Dependency file generation in link mode now honours custom depfile paths when generating Makefile rules.
- **Detached dependency flag parsing**: Command-line argument normalisation now handles detached dependency options across the supported flag set.

## 0.9.9 — 2026-11-01

Improved mixed-target DSP diagnostics and editor assistance.

### Bug fixes

- **DSP warning controls**: DSP warnings now honour warning suppression and warnings-as-errors consistently across terminal, JSON, and error-file output.
- **Embedded DSP include resolution**: Embedded DSP includes now resolve relative to the host file that contributed each DSP source line.
- **LSP BCD and symbol fixes**: LSP hover now supports BCD instructions, completion includes `ELSEIF`, and document symbols no longer misclassify directives or instructions as labels.

## 0.9.8 — 2026-10-31

Improved mixed-target assembly, structured output accuracy, and editor path handling.

### Bug fixes

- **Exported constants in DSP blocks**: Defined constants marked for export now remain available inside embedded DSP assembly blocks.
- **JSON 680x0 artifact tagging**: JSON reports primary 680x0 artifacts by the selected output format even when a custom filename uses a DSP-looking extension.
- **Prepended header diagnostic lines**: Diagnostics after a prepended header now retain the original source file and line for transformed-source and end-of-file errors.
- **Windows editor URI conversion**: Windows file URIs preserve drive-letter, relative-path, and UNC forms during editor path conversion.

## 0.9.7 — 2026-10-30

Improved conditional assembly, dependency reporting, and editor navigation.

### Bug fixes

- **Legacy list and string conditionals**: Conditional expressions in EasyRider mode now handle `::` list indexing, and quoted string assignments inside macro definitions are recognised.
- **Loop file-size and include context**: File-size expressions in loop conditions and source-relative paths in included files retain their intended context.
- **Combined JSON and link dependencies**: Dependency output stays valid JSON when combined with JSON reporting, and linked depfiles include prerequisites from multiple sources.
- **Editor symbol and directive detection**: Editor symbol detection preserves dotted branch operands and recognises additional listing and source directives at line start.
- **Unified mixed-target timestamp**: Mixed-target assembly now uses one date and time for its routing and final output.

## 0.9.6 — 2026-10-27

Added OPSYN synonyms and Lattice and Metacomco directives, made unknown instructions fatal by default, and improved immediate, ColdFire, and scoping checks.

### New features

- **Opcode and directive synonyms**: Added `OPSYN` support for aliasing instructions and directives.
- **Heritage assembler directives**: Added `COMM` and `LCOMM` storage reservations in Lattice mode alongside source inclusion and listing control directives.

### Improvements

- **Unknown mnemonic enforcement**: Unrecognised instructions now stop assembly with an error by default, with lenient mode available for legacy code sweeps.
- **Immediate range validation**: Out-of-range byte, word, and long immediates now raise range errors with Devpac 1 and 2 truncation compatibility preserved.
- **Branch promotion controls**: Widened short branches now respect branch-range warning and warnings-as-errors controls.
- **EasyRider string expressions**: Added concatenation and character or list indexing to `SETSTR`.
- **Listing relocation markers**: Cycle listings now mark relocatable displacements with an apostrophe to distinguish placeholders from resolved offsets.

### Bug fixes

- **ColdFire addressing diagnostics**: Unsupported `*8` index scales on ColdFire now emit diagnostics and are rejected in strict mode, and `.cpu coldfire` enables FPU dispatch.
- **Conditional and repeat scoping**: Macros, register aliases, and local label checks now stay scoped across conditional branches and forward-referenced repeat blocks.
- **DSP multi-space truncation warning**: Flat single-space DSP outputs now warn when non-empty X or Y memory spaces are omitted.

## 0.9.5 — 2026-10-25

Added GNU Make dependency file generation and command-line compatibility, exposed dependencies in structured output, and added heritage path substitution with Atari TOS drive-letter fallback.

### New features

- **Make dependency tracking**: Added `-MD` and `-MF` dependency options plus VASM compatibility flags to generate Makefile dependency rules with phony targets and forward slashes.
- **Dependency inspection**: Added `--list-dependencies` and `-M` to list or print Makefile rules directly, and included per-file dependencies in JSON output.
- **Heritage path mapping**: Added `--path-map` for path substitution alongside automatic TOS drive-letter fallback when resolving legacy include directives.

## 0.9.4 — 2026-10-22

Improved branch and jump sizing across two-pass assembly, expanded EasyRider string expression support, and fixed mixed-mode DSP macro detection across includes and conditionals.

### Improvements

- **EasyRider string and list expressions**: Added parenthesised `SETSTR` sub-expressions, the colon byte and list index operator, and raw Atari ST characters inside list interpolations.

### Bug fixes

- **Branch and jump sizing**: Preserved word branch sizing when an external declaration resolves to an equate later in the file and kept word-sized absolute jumps stable for wide forward equates.
- **Mixed-mode DSP macro detection**: Tracked user macros across includes, conditionals, and `undefmac` so user macros named `dsp` are distinguished from DSP block openers.
- **DSP JSON output reporting**: Primary DSP binary outputs are now tagged as `dsp` in JSON mode when not assembling raw binary output.

## 0.9.3 — 2026-10-20

Fixed jump and subroutine sizing so branches optimise without leaving extra padding, and expanded EasyRider compatibility with string expressions and safer directive handling.

### New features

- **EasyRider string building**: `SETSTR` can now join multiple strings and expressions into a single symbol.

### Bug fixes

- **Branch sizing**: `jmp` and `jsr` instructions now shrink to short branches where possible without leaving gaps between passes.
- **Label safety**: EasyRider directives such as `MODUL` and `MAC_BUFFL` only activate in EasyRider mode so they do not clash with labels in Devpac or vasm code.
- **Dialect detection**: Source files written for EasyRider are now recognised automatically from their macro definitions.

## 0.9.2 — 2026-10-19

Added the EasyRider Macro Assembler dialect, recognised German Quelltext and macro source files, and fixed address-register clear handling and LSP accuracy.

### New features

- **EasyRider dialect**: Added full support for Andreas Borchard's EasyRider Macro Assembler targeting DRI object output.
- **Heritage file extensions**: Recognised `.q` and `.mac` source files across all assembly workflows.

### Bug fixes

- **Address-register clr gating**: Word and long `clr` on address registers warn on 68000 and fail in strict mode, while RMAC and MADMAC dialects synthesise `suba`.
- **DSP block detection**: Local labels like `.dsp` are no longer mistaken for mixed-mode DSP blocks.
- **Live editor diagnostics**: Diagnostics now lint unsaved open buffers and clear resolved errors when files are fixed or closed.
- **LSP position accuracy**: Fixed cursor, hover, and symbol offset alignment for tabs and multi-byte characters.
- **Autocompletion and navigation**: Local label suggestions now stay within the current subroutine, and find-references scans across included files.

## 0.9.1 — 2026-10-18

Fixed Language Server Protocol scope isolation, Atari ST calling convention register classification, and symbol outline parsing.

### Bug fixes

- **Atari ST calling convention registers**: Classified data register d2 and address register a2 as callee-saved in completion metadata to match the Atari ST fastcall ABI.
- **Fastcall and local label resolution**: Preserved global scope for single-at fastcall symbols and local label scoping for double-at PhxAss symbols.
- **Colonless dot-local labels**: Recognised colonless dot-local labels in document outlines and symbol navigation.
- **Local label scope isolation**: Isolated local label lookups strictly to their parent function scope without cross-function fallback.
- **Equate and macro scope boundaries**: Prevented column-zero equates and macros from interrupting local label scopes.

## 0.9.0 — 2026-10-18

Added Language Server Protocol mode for real-time editor integration, diagnostics, and code intelligence with 68000–68060 hover cycles and interactive navigation.

### New features

- **Language Server Protocol support**: Added `--lsp` and the `lsp` subcommand to run a Language Server Protocol server over stdio for live document synchronisation and diagnostics.
- **Hover cycle timing and CCR**: Hovering supported 680x0 instructions displays base execution cycle estimates across 68000 to 68060 along with condition code register effects.
- **Document symbols outline**: Provides hierarchical symbol trees in editors categorising sections, equates, and macros alongside entry points and local labels.
- **Definition and reference navigation**: Supports jump-to-definition and find-references across local symbols, equates, and included files.
- **Context-aware autocompletion**: Suggests 680x0 mnemonics, assembler directives, and active hardware or user symbols based on cursor context.
- **Real-time diagnostic linting**: Flags immediate value overflows for byte and word operations as well as register typos.

## 0.8.9 — 2026-10-12

Fixed handling of legacy end-of-file markers in included assembly sources so NUL and DOS EOF cases resume the including file.

### Bug fixes

- **Legacy include EOF markers**: End-of-file markers stop their own source file before includes expand, keeping subsequent instructions in the parent file intact.

## 0.8.8 — 2026-10-09

Updated mixed-mode assembly documentation, tooling branding, and DSP quality assurance coverage.

### Improvements

- **Mixed-mode assembly documentation**: Updated user guides and reference docs to standardise on mixed-mode assembly terminology for in-file 680x0 and DSP56001 code.
- **DSP quality assurance verification**: Added automated test suites covering DSP56001 arithmetic, parallel moves, and hardware loop nesting plus mixed-mode packaging.

## 0.8.7 — 2026-10-09

Routed DSP warnings and diagnostics to error log files and expanded CLI acceptance coverage.

### Bug fixes

- **DSP diagnostics file logging**: Warnings and errors during DSP assembly now append to configured diagnostic error log files, matching host 68k assembly diagnostics.

### Improvements

- **Command-line interface verification**: Added test coverage for option combinations across targets, processors, and dialects plus optimisation and warning controls.

## 0.8.6 — 2026-10-08

Added structured DSP parameters and diagnostics to JSON reports, paired CLI options, and schema validation alignment.

### New features

- **Structured DSP JSON reporting**: `--json` output now reports DSP output kinds and parameters, routing DSP diagnostics with source locations to JSON with stderr silent.
- **Paired CLI flags**: Added explicit enable and disable pairs for optimisation, relocation, and symbol or ColdFire code generation options.

### Bug fixes

- **JSON schema validation alignment**: Added `no_emit` and optional DSP fields to the documented schema definition so machine-readable output conforms to schema validation.

## 0.8.5 — 2026-10-07

Deprecated legacy DSP block directives and verified processor switching combinations.

### Breaking changes

- **Legacy DSP block deprecation**: `dsp` and `enddsp` directives now emit deprecation warnings in favour of numeric 56001 or CPU-stack blocks.

### Improvements

- **Multi-target directive verification**: Verified memory-space origin combinations and CPU stack state restoration across RMAC, VASM, and MADMAC dialects.

## 0.8.4 — 2026-10-07

Added scoped origin isolation and persistent location counters across mixed-target processor blocks.

### New features

- **Scoped multi-target origin isolation**: Host 68k `ORG` directives and coprocessor memory spaces stay isolated so coprocessor origins do not alter host section offsets.
- **Persistent DSP location counters**: Multi-block DSP assembly keeps persistent memory-space location counters across blocks in the same file when an explicit origin is omitted.
- **Scoped origin state stacking**: `pushcpu` and `popcpu` save and restore memory-space origins on an internal stack so nested blocks do not alter outer target layout.

## 0.8.3 — 2026-10-07

Added stack-based processor state switching and numeric CPU directives for mixed-target 680x0 and DSP56001 assembly.

### New features

- **Processor state push and pop**: Added `pushcpu` and `popcpu` directives to switch temporarily between 680x0, ColdFire, or DSP56001 targets and restore the previous CPU context.
- **Numeric CPU switching**: Added direct numeric processor directives such as `.56001` alongside `pushcpu 56001` for multi-target assembly.

## 0.8.2 — 2026-10-05

Added alignment control for inline DSP microkernels to support continuous multi-segment binary generation.

### Improvements

- **Heterogeneous DSP alignment suppression**: Added the `noeven` option to inline `dsp` blocks to suppress automatic 68k word alignment when emitting contiguous multi-segment DSP streams.

## 0.8.1 — 2026-10-05

Isolated 68000 and DSP assembly pipelines from global host state for repeatable in-memory builds.

### Improvements

- **Hermetic pipeline execution**: Assembly, macro definitions, and diagnostics now run through isolated filesystem and environment ports without global host interference.

## 0.8.0 — 2026-10-05

Added Motorola DSP56001 assembly alongside 680x0 with standalone builds, multiple output formats, inline Falcon DSP kernels, and cross-architecture symbol sharing.

### New features

- **Standalone DSP56001 assembly**: Added `--cpu=56001` with DSP aliases and automatic source detection for DSP56001 source extensions.
- **DSP output formats**: Added nine DSP output formats via `--format` covering Motorola LOD, Brainstorm P56, and COFF alongside raw binary and embeddable tables.
- **In-file heterogeneous assembly**: Embedded `dsp` blocks in 680x0 sources assemble inline DSP routines directly into 68k sections with packed, unpacked, or bootstrap wire formats.
- **Cross-architecture symbol sharing**: Host 68k constants and macros carry into DSP blocks, DSP labels export back to 68k equates, and word-addressed structure offsets scale for DSP code.

## 0.7.20 — 2026-10-03

Added support for numeric local labels in GNU as and compiler-generated inline assembly sources.

### New features

- **Numeric local labels**: Numeric labels and backward or forward local references are now supported in GNU as mode and compiler-generated inline assembly sources.

## 0.7.19 — 2026-10-03

Addresses written as a sum of two forward-defined names now take the compact PC-relative form instead of failing layout verification.

### Bug fixes

- **Forward two-symbol address sums**: Sums of two forward-defined names such as a structure offset plus a data label now size against the compact PC-relative form while imported sums keep the wide form.

## 0.7.18 — 2026-10-03

Data blocks sized by a variable reassigned further down the file now keep their assembled size instead of failing layout verification.

### Bug fixes

- **Reassigned-counter data blocks**: Data blocks sized by a counter that changes later in the file now keep the size they were assembled with instead of shrinking on re-measurement.

## 0.7.17 — 2026-10-03

Zero displacements written as a product with zero now fold to a constant in both sizing passes.

### Bug fixes

- **Zero-product displacements**: Displacements such as `stride*0` with an unresolved factor now fold to zero in both passes so sizing and final encoding agree.

## 0.7.16 — 2026-10-03

Closed two silent mis-sizing classes for imported names defined later in the same file and computed data reservations.

### Bug fixes

- **Locally defined imported names**: Names declared as imports and then defined later in the same source now size against their compact local form while true imports keep the wide form.
- **Computed data reservation updates**: Zero-length first-pass reservations whose size is computed from symbols no longer overwrite a neighbouring reservation sharing the same address.

## 0.7.15 — 2026-10-01

Fixed sizing for numeric local labels, FPU branches, and branches spanning origin or alignment padding, and expanded layout self-checks.

### Bug fixes

- **Numeric local label tracking**: Numeric labels now move with branch relaxation and participate in the final layout check so branches cannot land short of their target.
- **Forward numeric label branches**: Forward branches to numeric labels now size against the completed numeric-label table just like named targets.
- **FPU branch relaxation**: `FBcc` word and long sizing now participates in branch relaxation so lengthened spans stay consistent with the final layout.
- **Branches across origin padding**: Branches crossing `org` or `rorg` gaps now size against the actual padding rather than landing short or oversizing.
- **Branches across alignment padding**: `cnop` and alignment directives between a branch and its target now measure against the final grown pad and converge to the minimal encoding.
- **Post-origin section symbols**: Content placed before an initial `org` is no longer double-counted between the symbol table and emitted bytes.
- **Empty macro layout**: Empty macro invocations now contribute zero bytes to the layout instead of recording phantom length.
- **Span-measuring equates**: Equates measuring label differences or location-counter spans now re-derive at the relaxed layout instead of keeping pre-relaxation values.
- **Fixed-address branch relaxation**: Branches to literal addresses now re-size against the completed layout when earlier growth pushes them out of range.
- **Backward reference re-shrinking**: Backward jumps and indexed operands measured against an inflated early layout now re-shrink to the smallest form the final layout allows.
- **Undefined PC-indexed targets**: Unresolved PC-indexed targets now reserve the brief form that relocations can patch instead of mismatching during final emit.
- **Literal-target minimal sizing**: Forward branches to literal addresses now settle at the smallest form the final layout justifies when earlier growth narrows the distance.
- **Macro calls between branches**: Colon-free macro invocations between a call and its target are now treated as expanded code rather than mis-pinning the branch.
- **Cross-span RORG branch sizing**: Branches whose target sits across `rorg` padding in a later section span now apply padding compensation and stay minimal.

### Improvements

- **Section-size layout checks**: The final layout check now verifies section sizes alongside every label so length mismatches fail the build.
- **Padding layout self-checks**: Origin and alignment pads are now verified against the same proven-minimal layout as instructions.
- **Direct branch-form growth**: Internal branch sizing now walks directly to the fitting form for far backward references instead of stopping one form short.
- **Broader layout cross-check**: The randomised layout harness now spans numeric labels, FPU branches, and PC-indexed operands alongside padding and macros across CPU generations.

## 0.7.14 — 2026-09-30

Branch sizing now runs in one pass over a recorded layout with build-time layout invariant checks verified across the assembly corpus.

### Improvements

- **Executed layout post-conditions**: Every emitted branch displacement is read back after encoding and proven locally minimal so sizing inconsistencies fail the build.
- **Structural relaxation round limit**: The relaxation round limit derives from the input's own sizing range so converging sources finish under default settings in the relaxation test suite.
- **Forward-referenced equate resolution**: Equates reading symbols defined later in the source or across includes now resolve after the first pass instead of being skipped.
- **Offset absolute operand sizing**: Label-plus-constant and label-minus-constant absolute operands now size identically to bare labels.
- **Location-counter equate tracking**: Equates reading the location counter and label differences in immediates now track the final relaxed layout.
- **Zero-offset structure addressing**: Structure-offset addressing with a zero offset now sizes from the completed symbol table.
- **Far PC-relative indexed operands**: Far PC-relative indexed operands on 68020+ targets now size from the completed symbol table.
- **Cross-section branch handling**: Branches across a section switch reserve the form the linker needs while jump-to-next and call-to-next keep their required encodings.
- **Single-pass layout sizing**: The front end now runs once and relaxes over a recorded layout using logarithmic-time span-position updates, visiting only items that grew.
- **Derived round-limit bound**: An explicit round cap remains available and reports itself when exhausted, while the default bound adapts to the input.

## 0.7.13 — 2026-09-26

Fixed mis-assemblies of register aliases in addressing modes, branches to keyword-named symbols, and nondeterministic object output.

### Bug fixes

- **Register aliases in addressing modes**: Register equates used as address registers in pre-decrement and post-increment operands now resolve to the aliased register instead of negative-displacement expressions.
- **Branches to keyword-named symbols**: Branch instructions with offsets targeting symbols named after directives now assemble as branches rather than equate definitions.
- **Deterministic object output**: Symbol table ordering in DRI and Pure C object file generation is now deterministic across build runs.

## 0.7.12 — 2026-09-23

Added strict literal MOVEM preservation when size optimisation is disabled.

### Improvements

- **Strict literal MOVEM assembly**: Gated the single-register `MOVEM` to `MOVE` peephole behind size optimisation so disabling size optimisation emits literal long MOVEM instructions for exact disassembly round-trips.

## 0.7.11 — 2026-09-23

Fixed the glued Devpac define flag so the symbol name keeps the case you typed.

### Bug fixes

- **Glued Devpac define casing**: Glued Devpac define flags now preserve the typed case of the symbol name, matching the separated flag form.

## 0.7.10 — 2026-09-20

Fixed memory-indirect addressing parsing when PC is used as base with an index register.

### Bug fixes

- **Memory-indirect PC-base addressing**: Memory-indirect addressing forms using `PC` as base with an index register now parse accurately.

## 0.7.9 — 2026-09-20

Allowed PC-relative destination operands on CMPI and clarified the TST address-register diagnostic.

### Bug fixes

- **CMPI with PC-relative destinations**: Legal `CMPI` instructions reading PC-relative memory destinations no longer emit a spurious warning.
- **TST address-register diagnostic**: Clarified that only byte-sized `TST` on an address register is unencodable while word and long sizes work on 68020+.

## 0.7.8 — 2026-09-17

Expanded the branch relaxation pass budget for large files and improved diagnostic messaging.

### Bug fixes

- **Branch relaxation budget**: Increased the default relaxation pass limit so large listings assemble without manual pass-limit overrides.
- **Relaxation pass-limit diagnostic**: Relaxation exhaustion now clearly reports the active pass limit and how to raise it.
- **Zero-pass relaxation refusal**: Passing a zero relaxation pass limit now fails with a diagnostic instead of emitting unverified layouts.

## 0.7.7 — 2026-09-17

Refined TST address-register checks against the declared target CPU architecture.

### Bug fixes

- **CPU-aware TST validation**: Silenced 68000-only warnings when assembling for 68020+ targets with `.cpu 68020`.

## 0.7.6 — 2026-09-13

Rejected shift and rotate counts that have no immediate encoding instead of silently assembling wrong bytes.

### Bug fixes

- **Shift and rotate immediate bounds**: Immediate counts outside 1 to 8 are now rejected with an error instead of silently truncating to 3 bits.

## 0.7.5 — 2026-09-12

Added a summary table toggle with summary tables off by default, display control flags, and graceful broken-pipe handling on stdout.

### New features

- **Opt-in summary tables**: Section size and cycle total tables are now omitted unless `--summary` is passed on interactive stderr, while `--functions` enables the per-function breakdown.
- **Display control flags**: Added `--color` and `--ascii` plus banner selection flags, keeping ANSI colour when piped to pagers and honouring NO_COLOR.

### Bug fixes

- **Broken stdout pipe**: Exits with status 0 instead of panicking when stdout is piped into tools like `head` or `less`.

## 0.7.4 — 2026-09-09

Added PRG flags directive support for Atari TOS executables.

### New features

- **PRG flags directive**: Added `.prgflags` directive support so assembly source can set the PRG flags in generated TOS executable headers.

## 0.7.3 — 2026-08-26

Test-infrastructure cleanup only; the shipped assembler is unchanged.

### Improvements

- **Test scratch directory cleanup**: Test scratch directories now remove themselves automatically with no change to assembler behaviour.

## 0.7.2 — 2026-08-25

Improved test suite determinism for non-terminal output resolution.

### Improvements

- **Deterministic terminal test resolution**: Summary display precedence tests now resolve terminal capabilities explicitly.

## 0.7.1 — 2026-08-21

Expanded floating-point coverage, fixed a size-optimisation bug, and resolved linker and section edge cases with default dialect output unchanged.

### New features

- **Complete FPU condition predicates**: Floating-point set, decrement-branch, and trap instructions now recognise and encode all 32 condition predicates.
- **Configurable library instruction alignment**: Added a library option so callers re-assembling listings can control instruction alignment independently of the dialect.
- **Packed raw FPU immediates**: Raw floating-point immediates now accept the 12-byte packed `.p` form for round-trip verification.

### Bug fixes

- **Invalid raw FPU immediates**: Malformed raw floating-point immediates are now rejected instead of silently dropped so trailing bytes stay aligned.
- **Preserved long CMPA without opt**: Disabling size optimisation now keeps long `cmpa.l` instructions as written instead of folding them.
- **Relaxed same-section PC-relative links**: Same-section PC-relative references are now recomputed during linker relaxation so functions resolve accurately.
- **Symbol-difference displacements**: Expressions used as displacements now relocate properly instead of turning into zero when involving a symbol difference.
- **BSS external reference errors**: A BSS section referencing an external symbol now reports an error instead of dropping the reference.
- **Unknown named section types**: Unknown named section types now report an error instead of assembling into the current section.
- **Preserved typed section names**: Named typed sections now retain their names where the output format supports placing small-data sections by name.

### Improvements

- **Explicit long absolute note**: With size optimisation enabled, explicitly sized long absolute addresses are currently treated as size hints and may still shorten to word form.

## 0.7.0 — 2026-07-29

Added GenPC dialect support for Ziggy/OVR's PC cross-assembler and as68 sources.

### New features

- **GenPC dialect support**: Added `--dialect=genpc` with brace macros, conditional and loop blocks, and octal literals alongside Devpac-style sections.
- **Flat binary and reloc trailers**: Added flat binary output via `--raw` with optional `--reloc` relocation trailers and BSS tail trimming.
- **GenPC symbol files and overlays**: Added `LS` and `LST` symbol-file loading plus SY2 overlay values when assembling with relocations.

### Improvements

- **Default Motorola dialect**: Restored `vasm` as the default dialect for Motorola-syntax sources.

### Bug fixes

- **GenPC overlays and sizing defaults**: Fixed `.SY2` overlay relocation values and nested loop depth alongside word-sized forward branches and unsized `MOVE` defaults.

## 0.6.0 — 2026-07-27

Expanded dialect coverage and byte-level checks against classic Atari assemblers, with stricter foreign-syntax detection across dialects.

### New features

- **TurboAss and DevpacST corpora**: Added full-syntax verification corpora for TurboAss and DevpacST 1.01 TOS programs.
- **Expanded classic dialect packs**: Expanded MADMAC, Alcyon AS68, and Lattice dialect packs alongside SEKA and GST-ASM with host oracles.
- **Additional heritage assembler dialects**: Added dialects and smoke harnesses for six more classic Atari assemblers including Sozobon, Brainstorm, and GFA.
- **LLVM-flavoured GAS ingestion**: Added an LLVM-flavoured GNU as ingestion path and matching verification corpus.
- **Aztec C Motorola ingestion**: Added Aztec C Motorola syntax ingestion with a pinned DRI golden reference.

### Improvements

- **Classic PRG trailer compatibility**: GenST and TurboAss program output now matches classic empty-DATA and relocation trailers more closely.
- **Strict dialect enforcement**: Strict dialect mode now promotes foreign-syntax heuristics to hard errors across all 22 dialects.

### Bug fixes

- **GenST empty-DATA padding**: Fixed empty-DATA padding when text length was 2 mod 4 for GenST-family and TurboAss programs.
- **GenST 1.01 comments and ENDC**: GenST 1.01 mode now treats `|` as a line comment and matches era-accurate `ENDC` handling.

## 0.5.6 — 2026-07-24

Expanded vasm Mot and Pure C dialect coverage, fixed a macro expansion crash, and removed the CoreFoundation requirement on macOS builds.

### New features

- **Broader vasm Mot syntax**: Added nested unique-label stacks and `-allmp` for arguments 10 to 35 alongside include sections, data aliases, and conditionals.
- **Pure C sized macros**: Added Pure C sized-macro expansion alongside full macro, repeat, and CPU directive coverage.
- **Pure C object fidelity**: Aligned Pure C object symbol names and fixup tables more closely with PASM.

### Bug fixes

- **Macro size expansion crash**: Expanding macro size suffixes and argument queries no longer panics.
- **macOS cross-build dependencies**: Dropped the `chrono` dependency so macOS cross-builds no longer require CoreFoundation.

## 0.5.5 — 2026-07-22

Expanded RMAC syntax support, improved the size optimiser to produce tighter code, and aligned Devpac object file layout more closely.

### New features

- **Broader RMAC syntax support**: Expanded support for RMAC-style source including its higher optimisation levels.
- **Tighter PC-relative size optimisation**: Size optimisation now converts eligible absolute memory accesses into shorter PC-relative forms.
- **Devpac object and listing fidelity**: Improved Devpac-compatible object output and listing formatting.

### Bug fixes

- **Indexed PC-relative forward references**: Fixed a false error on forward references in indexed PC-relative addressing.
- **Immediate arithmetic cycle timing**: Corrected instruction timing estimates for immediate-to-register arithmetic.
- **Object-file layout interoperability**: Corrected object-file layout details for better interoperability with other toolchains.

## 0.5.1 — 2026-07-20

Added machine-readable JSON output and a per-function size and timing table, and fixed linker bugs that could emit subtly wrong programs.

### New features

- **Machine-readable JSON output**: Added `--json` mode printing one structured document suitable for downstream tools.
- **Per-function size and timing table**: Added an optional `--functions` table showing the size and cycle cost of each function.

### Bug fixes

- **Linker correctness fixes**: Fixed several linking bugs that could silently produce incorrect programs.
- **Strict jump and image checks**: Out-of-range jumps, bad relocations, and malformed flat images now stop with a clear error instead of emitting wrong bytes.

### Breaking changes

- **Input-derived default output names**: Without `-o`, output files are now named after the input instead of always `out.tos`.
- **Replaced summary flags**: Replaced summary options with `--functions` for the per-function table plus quiet mode and `--json` for structured output.
- **Consistent CLI flag names**: Renamed a few command-line flags for consistency; see the README for current names.
- **Consolidated documentation**: Folded the separate manual and man page into the README shipped with the download.

## 0.1.0 — 2026-06-01

First public release of a self-contained assembler and linker for Atari ST and Falcon running natively on Linux, macOS, and Windows under MIT or Apache-2.0.

### New features

- **Multi-dialect assembly**: Assembles Motorola syntax plus seven classic assembler dialects detected automatically per file.
- **Direct Atari program linking**: Links directly to ready-to-run Atari `.TOS` and `.PRG` programs.
- **Full 680x0 and ColdFire support**: Supports the 68000 through 68060 and ColdFire instruction sets, floating-point targets, and a size optimiser.
- **Six Atari object formats**: Reads and writes six common Atari object-file formats including DRI, Pure C, and ELF for toolchain interoperability.

### Improvements

- **Unassembled 68030 MMU instructions**: A handful of 68030 memory-management instructions are recognised and report an error rather than risking wrong code.
