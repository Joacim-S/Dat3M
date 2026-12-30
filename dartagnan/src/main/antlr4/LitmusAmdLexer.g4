lexer grammar LitmusAmdLexer;

fragment F_WS       : [ \t]+ ;
fragment F_string   : ( ~[\r\n/] | '/' ~[\r\n/] )+ ; // Accept anything until comment or newline.
fragment F_NL         : [\n\r] ;
fragment F_Comment    : '//' ~[\r\n]* ;

Newline :   F_NL ;
Dollar  :   '$' -> pushMode(NameMode);
Colon   :   ':';
Slash   :   '/';
Num     :   '#';

Whitespace
    :   F_WS -> skip
    ;

Comment
    :   F_Comment -> skip
    ;

Unsat   :   'unsat' -> pushMode(AlloyMode);
Sat     :   'sat' -> pushMode(AlloyMode);

// Directives
Check   :   'check';
Assert  :   'assert' -> pushMode(AlloyMode);
Push    :   'push' -> pushMode(AlloyMode);
Pop     :   'pop';

// Instruction opcodes
Fence   :   'fence' -> pushMode(InstructionMode);
Rmv     :   'rmw' -> pushMode(InstructionMode);
Load    :   'load' -> pushMode(InstructionMode);
Store   :   'store' -> pushMode(InstructionMode);

// Scopes
Agent       :   'agent'     -> pushMode(IdMode);
Cluster     :   'cluster'   -> pushMode(IdMode);
Workgroup   :   'workgroup' -> pushMode(IdMode);
Wave        :   'wave'      -> pushMode(IdMode);
Thread      :   'thread'    -> pushMode(IdMode);

N : [0-9]+ ;

mode IdMode;
    Id_WS
        :   F_WS -> skip
        ;

    ScopeId
        :   [A-Za-z0-9][A-Za-z0-9_]* -> popMode
        ;

mode NameMode;
    Name
        :   [A-Za-z][A-Za-z0-9_]* -> popMode
        ;

mode AlloyMode;
    Alloy_WS
        :   F_WS -> skip
        ;

    Alloy
        :   F_string -> popMode
        ;

    AlloyNL
        :   F_NL -> type(Newline), popMode
        ;

    AlloyComment
        :   F_Comment -> skip, popMode
        ;

mode InstructionMode;

    Dot     :   '.';

    // Memory orderings
    Unordered   : 'unordered';
    Monotonic   : 'monotonic';
    Acquire     : 'acquire';
    Release     : 'release';
    Acq_rel     : 'acq_rel';
    Seq_cst     : 'seq_cst';

    // Syncscopes
    Ss_system    :   'ss=system';
    Ss_agent     :   'ss=agent' | 'ss=ag';
    Ss_cluster   :   'ss=cluster' | 'ss=cl';   
    Ss_workgroup :   'ss=workgroup' | 'ss=wg';
    Ss_wave      :   'ss=wavefront' | 'ss=wave' | 'ss=wf';
    Ss_thread    :   'ss=singlethread' | 'ss=thread' | 'ss=st';

    Inst_ws   
    :   F_WS -> skip, pushMode(AddressMode)
    ;

    Inst_NL
    :   F_NL -> type(Newline), popMode
    ;

mode AddressMode;
    Address
        // Anything until space, comment or newline.
        : ( ~[ \r\n/] | '/' ~[ \r\n/] )+ -> popMode, popMode ;

    AddrComment
        :   F_Comment -> skip, popMode, popMode
        ;

    AddrNL
        :   F_NL -> type(Newline), popMode, popMode
        ;
