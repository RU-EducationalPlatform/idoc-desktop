" Vim syntax file
" Language: IDoc (.idoc, .style, .course)
" Generated from the IDoc editor's own catalog: 338 directives, 30 question kinds.
" Do not edit by hand.

if exists("b:current_syntax")
  finish
endif

syn case ignore

" Any @name is a directive-shaped word; the known ones are matched after it, so they win.
syn match idocUnknown "@\h\w*"

" Known directives (one alternation per group keeps the file readable).
syn match idocDirective "@\%(accessibility\|bibliography\|audioeditor\|audioplayer\|appendices\|centertext\|anonymous\|author_cr\|automaton\|benchmark\|abstract\|appendix\|boxstyle\|algoviz\|authors\|braille\|callout\|assign\|author\|branch\|button\|center\|choice\|align\|audio\|check\|algo\|calc\|cell\|chem\|cite\|code\|ans\|bin\|box\|cad\|cbm\|cd\|ce\|b\)\>"
syn match idocDirective "@\%(confidence\|definition\|discussion\|codeblock\|corollary\|colbreak\|datepick\|defmacro\|dragdrop\|dropdown\|codebox\|codegen\|codepre\|columns\|connect\|diagram\|discuss\|dropcap\|course\|emerge\|enable\|codex\|color\|dicom\|eecad\|cols\|data\|date\|deck\|demo\|dict\|draw\|drop\|else\|emph\|col\|def\|doc\|dl\|em\)\>"
syn match idocDirective "@\%(exceptionset\|formularand\|flashcards\|enumerate\|factorial\|fixedpage\|feedback\|fillsize\|footnote\|formulaq\|fragment\|frompool\|glossary\|example\|gencode\|eqinfo\|eqnnum\|figure\|footer\|getvar\|eqnin\|eqref\|eqsrc\|gloss\|grade\|enum\|eqns\|eval\|exam\|file\|film\|font\|form\|gate\|eqi\|eqn\|exp\|geo\|gpu\|eq\)\>"
syn match idocDirective "@\%(interlinear\|indexterms\|inlinecode\|incsyntax\|inherits\|initials\|keywords\|grading\|heading\|hotspot\|include\|itemize\|jupyter\|justify\|grader\|groups\|header\|hspace\|jackal\|graph\|hfill\|hours\|input\|hint\|icon\|item\|hex\|idx\|img\|inc\|h1\|h2\|h3\|h4\|h5\|h6\|hl\|if\|it\|i\)\>"
syn match idocDirective "@\%(observers\|livecode\|makescan\|modelans\|multicol\|nohyphen\|notebook\|likert5\|listing\|newline\|newpage\|noprint\|margin\|matlab\|matrix\|module\|newthm\|nocite\|number\|label\|lemma\|logic\|model\|music\|notes\|lang\|late\|left\|link\|list\|meet\|mesh\|next\|noai\|note\|lab\|let\|num\|oct\|nl\)\>"
syn match idocDirective "@\%(printglossary\|questionblock\|proposition\|printindex\|pagesetup\|octavius\|outcome\|parsons\|problem\|profile\|provide\|quantum\|randsym\|octave\|optset\|qblock\|param\|photo\|print\|proof\|radio\|range\|octo\|over\|pack\|page\|path\|pick\|pool\|qref\|quiz\|rand\|read\|par\|pdf\|pre\|qty\|ol\|qc\|q\)\>"
syn match idocDirective "@\%(script_generate\|selectquestion\|references\|signcheck\|signfield\|scanform\|settings\|shellbox\|signdate\|smartart\|solution\|section\|shuffle\|remark\|repeat\|reveal\|rotate\|rubric\|shader\|sketch\|slider\|right\|scale\|shape\|since\|slide\|repl\|rept\|rule\|sign\|size\|snip\|ref\|row\|say\|set\|sim\|sc\|si\|s\)\>"
syn match idocDirective "@\%(subsubsection\|spreadsheet\|subsection\|titleslide\|textstyle\|titlepage\|tolerance\|subtitle\|teacher\|theorem\|strong\|studio\|tabbed\|toggle\|staff\|style\|table\|tests\|theme\|timed\|timer\|title\|topic\|value\|step\|text\|todo\|tool\|unit\|sub\|sup\|tab\|toc\|tol\|use\|val\|ta\|ul\|up\|u\)\>"
syn match idocDirective "@\%(variantlabel\|visual_debug\|visualdebug\|watermark\|verbatim\|var_noc\|version\|weights\|vdebug\|vspace\|widget\|vfill\|video\|verb\|view\|week\|wide\|var\)\>"
syn match idocStructural "@\%(subsubsection\|subsection\|titleslide\|abstract\|section\|slide\|title\|deck\)\>"
syn match idocCloser "@\%(endlikert5\|endshuffle\|endblock\|endtable\|endcell\|endpage\|endpick\|endpool\|endquiz\|endsnip\|enddef\|endrow\|endqc\|end\|e\)\>"

" Question kinds, right after @q(
syn match idocQKind "\%(@q(\s*\)\@<=\%(unordered\|markdraw\|formula\|likert5\|moddraw\|slider\|essay\|match\|order\|range\|draw\|kmap\|hmc\|mad\|mah\|mav\|mcd\|mch\|mcv\|vmc\|eq\|fc\|fn\|fr\|uo\|c\|e\|f\|m\|n\)\>"

" Arguments: key= inside a directive head, and quoted strings.
syn match idocArgKey "\<\h\w*\ze\s*=" contained
syn region idocString start=+"+ skip=+\\"+ end=+"+ oneline contained
syn match idocMarker "[*~]\ze\S" contained
syn region idocArgs matchgroup=idocParen start="\%(@\h\w*\)\@<=(" end=")" oneline contains=idocArgKey,idocString,idocMarker,idocMath,idocUnknown,idocDirective,idocQKind

" Inline math between dollars.
syn region idocMath start="\$\ze\S" end="\S\zs\$" oneline

" @@ is a literal @. Comments last so they win.
syn match idocEscape "@@"
syn match idocComment "@[ \t].*$" contains=@Spell
syn region idocBlockComment start="@\*" end="\*@" contains=@Spell

hi def link idocUnknown Identifier
hi def link idocDirective Keyword
hi def link idocStructural Title
hi def link idocCloser Statement
hi def link idocQKind Type
hi def link idocArgKey Special
hi def link idocString String
hi def link idocMarker Operator
hi def link idocParen Delimiter
hi def link idocMath Constant
hi def link idocEscape SpecialChar
hi def link idocComment Comment
hi def link idocBlockComment Comment

let b:current_syntax = "idoc"
