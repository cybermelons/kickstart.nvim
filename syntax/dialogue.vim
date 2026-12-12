" Dialogue Manager (.dialogue) syntax.
if exists('b:current_syntax') | finish | endif

syn match dlgComment   /^\s*#.*$/
syn match dlgTitle     /^\~ \S\+/
syn match dlgJump      /=><\?\s*\w\+/ contains=dlgJumpOp,dlgEnd
syn match dlgJumpOp    /=><\?/ contained
syn keyword dlgEnd     END contained
syn match dlgCond      /^\s*\zs\(if\|elif\|else\|while\|match\|when\)\>/
syn match dlgMutation  /^\s*\zs\(\$>>\?\|do\|set\)\s.*$/ contains=dlgString,dlgMutOp
syn match dlgMutOp     /\$>>\?/ contained
syn match dlgResponse  /^\s*\zs-\s/
syn match dlgRandom    /^\s*\zs%\d*/
syn match dlgSpeaker   /^\s*\(%\d*\s*\|-\s*\)\?\zs[A-Za-z0-9_{} ]\{-1,}\ze:\s/
syn region dlgTag      start=/\[/ end=/\]/ oneline contains=dlgString
syn region dlgInterp   start=/{{/ end=/}}/ oneline contains=dlgString
syn region dlgString   start=/"/ skip=/\\"/ end=/"/ oneline contained

hi def link dlgComment  Comment
hi def link dlgTitle    Title
hi def link dlgJumpOp   Operator
hi def link dlgJump     Label
hi def link dlgEnd      Special
hi def link dlgCond     Keyword
hi def link dlgMutation PreProc
hi def link dlgMutOp    Operator
hi def link dlgResponse Operator
hi def link dlgRandom   Operator
hi def link dlgSpeaker  Identifier
hi def link dlgTag      Tag
hi def link dlgInterp   Special
hi def link dlgString   String

let b:current_syntax = 'dialogue'
