parser grammar LitmusAmdParser;

options { tokenVocab = LitmusAmdLexer; }

main
    :   (line? Newline)* line? EOF
    ;

line
    :   directiveLine
    |   instructionLine
    ;

directiveLine
    :   Num scope ScopeId
    |   Num Check (Sat | Unsat) alloyCode?
    |   Num Assert alloyCode
    |   Num Push alloyCode
    |   Num Pop N?
    ;

alloyCode
    : Alloy
    ;

instructionLine
    :   (Dollar Name Colon)? memop attributes? Address
    |   (Dollar Name Colon)? Fence attributes?
    ;

memop
    :   Load
    |   Store
    |   Rmv
    ;

scope
    :   Agent
    |   Cluster
    |   Workgroup
    |   Wave
    |   Thread
    ;

attributes
    :   Dot mem_order (Dot syncscope)?
    |   Dot syncscope Dot mem_order
    ;

syncscope
    :   Ss_system
    |   Ss_agent
    |   Ss_cluster
    |   Ss_workgroup
    |   Ss_wave
    |   Ss_thread
    ;


mem_order
    :   Unordered
    |   Monotonic
    |   Acquire
    |   Release
    |   Acq_rel
    |   Seq_cst
    ;
