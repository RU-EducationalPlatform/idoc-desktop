" Vim syntax file
" Language: IDoc (.idoc, .style, .course)
" Generated from the IDoc editor's own catalog: 346 directives, 30 question kinds.
" Do not edit by hand.

if exists("b:current_syntax")
  finish
endif

syn case ignore

" Any @name is a directive-shaped word; the known ones are matched after it, so they win.
syn match idocUnknown "@\h\w*"

" Known directives (one alternation per group keeps the file readable).
syn match idocDirective "@\%(accessibility\|bibliography\|audioeditor\|audioplayer\|appendices\|centertext\|anonymous\|author_cr\|automaton\|benchmark\|abstract\|appendix\|attempts\|boxstyle\|algoviz\|authors\|braille\|callout\|assign\|author\|branch\|button\|center\|choice\|align\|audio\|check\|algo\|calc\|cell\|chem\|cite\|ans\|bin\|box\|cad\|cbm\|cd\|ce\|b\)\>"
syn match idocDirective "@\%(confidence\|definition\|discussion\|codeblock\|corollary\|colbreak\|datepick\|defmacro\|dragdrop\|dropdown\|codebox\|codegen\|codepre\|columns\|connect\|diagram\|discuss\|dropcap\|column\|course\|emerge\|codex\|color\|dicom\|eecad\|code\|cols\|data\|date\|deck\|demo\|dict\|draw\|drop\|else\|col\|def\|doc\|dl\|em\)\>"
syn match idocDirective "@\%(exceptionset\|formularand\|flashcards\|enumerate\|factorial\|fixedpage\|feedback\|fillsize\|footnote\|formulaq\|fragment\|frompool\|glossary\|example\|gencode\|enable\|eqinfo\|eqnnum\|figure\|footer\|getvar\|eqnin\|eqref\|eqsrc\|gloss\|emph\|enum\|eqns\|eval\|exam\|file\|film\|font\|form\|gate\|eqi\|eqn\|exp\|geo\|eq\)\>"
syn match idocDirective "@\%(interlinear\|indexterms\|inlinecode\|incsyntax\|inherits\|initials\|grading\|heading\|hotspot\|include\|itemize\|jupyter\|grader\|groups\|header\|hspace\|jackal\|grade\|graph\|hfill\|hours\|input\|hint\|icon\|item\|gpu\|hex\|idx\|img\|inc\|h1\|h2\|h3\|h4\|h5\|h6\|hl\|if\|it\|i\)\>"
syn match idocDirective "@\%(keywords\|livecode\|makescan\|modelans\|multicol\|nohyphen\|notebook\|justify\|likert5\|listing\|newline\|newpage\|noprint\|lesson\|margin\|matlab\|matrix\|module\|newthm\|nocite\|label\|lemma\|logic\|model\|music\|notes\|lang\|late\|left\|link\|list\|meet\|mesh\|next\|noai\|note\|lab\|let\|num\|nl\)\>"
syn match idocDirective "@\%(printglossary\|questionblock\|proposition\|printindex\|observers\|pagesetup\|octavius\|outcome\|parsons\|problem\|profile\|provide\|quantum\|number\|octave\|optset\|points\|qblock\|param\|photo\|place\|print\|proof\|octo\|over\|pack\|page\|path\|pick\|pool\|qref\|quiz\|oct\|par\|pdf\|pre\|qty\|ol\|qc\|q\)\>"
syn match idocDirective "@\%(script_generate\|selectquestion\|references\|signcheck\|signfield\|scanform\|settings\|shellbox\|signdate\|randsym\|section\|shuffle\|remark\|repeat\|reveal\|roster\|rotate\|rubric\|shader\|radio\|range\|right\|scale\|shape\|since\|rand\|read\|repl\|rept\|rule\|sign\|size\|ref\|row\|say\|set\|sim\|sc\|si\|s\)\>"
syn match idocDirective "@\%(subsubsection\|spreadsheet\|subsection\|titleslide\|textstyle\|titlepage\|tolerance\|smartart\|solution\|subtitle\|syllabus\|teacher\|theorem\|sketch\|slider\|strong\|studio\|tabbed\|toggle\|slide\|staff\|style\|table\|tests\|theme\|timed\|timer\|title\|topic\|snip\|step\|text\|todo\|tool\|sub\|sup\|tab\|toc\|tol\|ta\)\>"
syn match idocDirective "@\%(variantlabel\|visual_debug\|visualdebug\|watermark\|verbatim\|var_noc\|version\|weights\|vdebug\|vspace\|widget\|value\|vfill\|video\|unit\|verb\|view\|week\|wide\|use\|val\|var\|ui\|ul\|up\|u\)\>"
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
