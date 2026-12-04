lexer grammar LitmusAmdLexer;

Newline :   '\n';
Dollar  :   '$' -> pushMode(NameMode);
Colon   :   ':';
Slash   :   '/';
Dot     :   '.';
Num     :   '#';

Comment
    :   Slash{2} ~[\r\n]* -> skip
    ;

// Memory orderings
Unordered   : 'unordered';
Monotonic   : 'monotonic';
Acquire     : 'acquire';
Release     : 'release';
Acq_rel     : 'acq_rel';
Seq_cst     : 'seq_cst';

Unsat   :   'unsat';
Sat     :   'sat';

// Directives
Check   :   'check';
Assert  :   'assert';
Push    :   'push';
Pop     :   'pop';

// Instruction opcodes
Fence   :   'fence';
Rmv     :   'rmw';
Load    :   'load';
Store   :   'store';

// Scopes
Agent       :   'agent'     -> pushMode(IdMode);
Cluster     :   'cluster'   -> pushMode(IdMode);
Workgroup   :   'workgroup' -> pushMode(IdMode);
Wave        :   'wave'      -> pushMode(IdMode);
Thread      :   'thread'    -> pushMode(IdMode);

Whitespace
    :   [ \t]+
        -> skip
    ;

N   : [0-9]+;

Any : . ;

mode IdMode;
    ScopeId
        :   [A-Za-z0-9][A-Za-z0-9_]* -> popMode
        ;

mode NameMode;
    Name
        :   [A-Za-z][A-Za-z0-9_]* -> popMode
        ;

mode AlloyMode;
    Alloy
        :   ~[\n]
        ;