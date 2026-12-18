# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# package org.allbinary.logic.io.file

if {[info object isa class ::CommonDataFileStrings]} {
    oo::define ::CommonDataFileStrings superclass ::JObject
} else {
oo::class create ::CommonDataFileStrings {
    superclass ::JObject
}
}

oo::define ::CommonDataFileStrings {
    method initDefaults_CommonDataFileStrings {} {
        my variable XML _XML JSON _JSON XSL _XSL JAVA _JAVA KT _KT TS _TS JS _JS CPP _CPP H _H PY _PY GO _GO CS _CS ADB _ADB ADS _ADS ADA _ADA RUST _RUST C _C CSHARP _CSHARP ERL _ERL HS _HS HX _HX LUA _LUA PAS _PAS ML _ML PL _PL RB _RB ZIG _ZIG PM _PM KTS _KTS CBL _CBL COB _COB F90 _F90 F _F DART _DART EX _EX EXS _EXS M _M SWIFT _SWIFT ASM _ASM S _S NIM _NIM VALA _VALA LISP _LISP RKT _RKT SCM _SCM AS _AS OBX _OBX SCALA _SCALA GROOVY _GROOVY JL _JL TCL _TCL WREN _WREN JANET _JANET GR _GR ELM _ELM KOTLIN TYPESCRIPT JAVASCRIPT C_PLUS_PLUS PYTHON C_SHARP RUST_NAME RUBY PERL OBJECT_PASCAL OCAML HASKELL HAXE ERLANG COBOL FORTRAN ELIXIR OBJECTIVE_C RACKET SCHEME ACTIONSCRIPT OBERON_PLUS JULIA GRAIN CPLUSPLUS GOLANG CSHARP_ALIAS C23 PASCAL OBJECT_PASCAL_ALIAS OBJC OBJECTIVE_C_ALIAS ASSEMBLY COMMON_LISP OBERON OBERON_PLUS_ALIAS KT_SHORT_NAME TS_SHORT_NAME JS_SHORT_NAME CPP_SHORT_NAME PY_SHORT_NAME GO_SHORT_NAME CS_SHORT_NAME ADA_SHORT_NAME RUST_SHORT_NAME LUA_SHORT_NAME C_SHORT_NAME ZIG_SHORT_NAME RB_SHORT_NAME PL_SHORT_NAME PAS_SHORT_NAME ML_SHORT_NAME HS_SHORT_NAME HX_SHORT_NAME ERL_SHORT_NAME CBL_SHORT_NAME F90_SHORT_NAME DART_SHORT_NAME EX_SHORT_NAME OBJC_SHORT_NAME SWIFT_SHORT_NAME ASM_SHORT_NAME NIM_SHORT_NAME VALA_SHORT_NAME LISP_SHORT_NAME RKT_SHORT_NAME SCM_SHORT_NAME AS_SHORT_NAME OBX_SHORT_NAME SCALA_SHORT_NAME GROOVY_SHORT_NAME JL_SHORT_NAME TCL_SHORT_NAME WREN_SHORT_NAME JANET_SHORT_NAME GR_SHORT_NAME ELM_SHORT_NAME UNCRYPTED_EXTENSION ENCRYPTED_EXTENSION
        set XML {}
        set _XML {}
        set JSON {}
        set _JSON {}
        set XSL {}
        set _XSL {}
        set JAVA {}
        set _JAVA {}
        set KT {}
        set _KT {}
        set TS {}
        set _TS {}
        set JS {}
        set _JS {}
        set CPP {}
        set _CPP {}
        set H {}
        set _H {}
        set PY {}
        set _PY {}
        set GO {}
        set _GO {}
        set CS {}
        set _CS {}
        set ADB {}
        set _ADB {}
        set ADS {}
        set _ADS {}
        set ADA {}
        set _ADA {}
        set RUST {}
        set _RUST {}
        set C {}
        set _C {}
        set CSHARP {}
        set _CSHARP {}
        set ERL {}
        set _ERL {}
        set HS {}
        set _HS {}
        set HX {}
        set _HX {}
        set LUA {}
        set _LUA {}
        set PAS {}
        set _PAS {}
        set ML {}
        set _ML {}
        set PL {}
        set _PL {}
        set RB {}
        set _RB {}
        set ZIG {}
        set _ZIG {}
        set PM {}
        set _PM {}
        set KTS {}
        set _KTS {}
        set CBL {}
        set _CBL {}
        set COB {}
        set _COB {}
        set F90 {}
        set _F90 {}
        set F {}
        set _F {}
        set DART {}
        set _DART {}
        set EX {}
        set _EX {}
        set EXS {}
        set _EXS {}
        set M {}
        set _M {}
        set SWIFT {}
        set _SWIFT {}
        set ASM {}
        set _ASM {}
        set S {}
        set _S {}
        set NIM {}
        set _NIM {}
        set VALA {}
        set _VALA {}
        set LISP {}
        set _LISP {}
        set RKT {}
        set _RKT {}
        set SCM {}
        set _SCM {}
        set AS {}
        set _AS {}
        set OBX {}
        set _OBX {}
        set SCALA {}
        set _SCALA {}
        set GROOVY {}
        set _GROOVY {}
        set JL {}
        set _JL {}
        set TCL {}
        set _TCL {}
        set WREN {}
        set _WREN {}
        set JANET {}
        set _JANET {}
        set GR {}
        set _GR {}
        set ELM {}
        set _ELM {}
        set KOTLIN {}
        set TYPESCRIPT {}
        set JAVASCRIPT {}
        set C_PLUS_PLUS {}
        set PYTHON {}
        set C_SHARP {}
        set RUST_NAME {}
        set RUBY {}
        set PERL {}
        set OBJECT_PASCAL {}
        set OCAML {}
        set HASKELL {}
        set HAXE {}
        set ERLANG {}
        set COBOL {}
        set FORTRAN {}
        set ELIXIR {}
        set OBJECTIVE_C {}
        set RACKET {}
        set SCHEME {}
        set ACTIONSCRIPT {}
        set OBERON_PLUS {}
        set JULIA {}
        set GRAIN {}
        set CPLUSPLUS {}
        set GOLANG {}
        set CSHARP_ALIAS {}
        set C23 {}
        set PASCAL {}
        set OBJECT_PASCAL_ALIAS {}
        set OBJC {}
        set OBJECTIVE_C_ALIAS {}
        set ASSEMBLY {}
        set COMMON_LISP {}
        set OBERON {}
        set OBERON_PLUS_ALIAS {}
        set KT_SHORT_NAME {}
        set TS_SHORT_NAME {}
        set JS_SHORT_NAME {}
        set CPP_SHORT_NAME {}
        set PY_SHORT_NAME {}
        set GO_SHORT_NAME {}
        set CS_SHORT_NAME {}
        set ADA_SHORT_NAME {}
        set RUST_SHORT_NAME {}
        set LUA_SHORT_NAME {}
        set C_SHORT_NAME {}
        set ZIG_SHORT_NAME {}
        set RB_SHORT_NAME {}
        set PL_SHORT_NAME {}
        set PAS_SHORT_NAME {}
        set ML_SHORT_NAME {}
        set HS_SHORT_NAME {}
        set HX_SHORT_NAME {}
        set ERL_SHORT_NAME {}
        set CBL_SHORT_NAME {}
        set F90_SHORT_NAME {}
        set DART_SHORT_NAME {}
        set EX_SHORT_NAME {}
        set OBJC_SHORT_NAME {}
        set SWIFT_SHORT_NAME {}
        set ASM_SHORT_NAME {}
        set NIM_SHORT_NAME {}
        set VALA_SHORT_NAME {}
        set LISP_SHORT_NAME {}
        set RKT_SHORT_NAME {}
        set SCM_SHORT_NAME {}
        set AS_SHORT_NAME {}
        set OBX_SHORT_NAME {}
        set SCALA_SHORT_NAME {}
        set GROOVY_SHORT_NAME {}
        set JL_SHORT_NAME {}
        set TCL_SHORT_NAME {}
        set WREN_SHORT_NAME {}
        set JANET_SHORT_NAME {}
        set GR_SHORT_NAME {}
        set ELM_SHORT_NAME {}
        set UNCRYPTED_EXTENSION {}
        set ENCRYPTED_EXTENSION {}
    }
    method initFields_CommonDataFileStrings {} {
        my jset XML "xml"
        my jset _XML ".xml"
        my jset JSON "json"
        my jset _JSON ".json"
        my jset XSL "xsl"
        my jset _XSL ".xsl"
        my jset JAVA "java"
        my jset _JAVA ".java"
        my jset KT "kt"
        my jset _KT ".kt"
        my jset TS "ts"
        my jset _TS ".ts"
        my jset JS "js"
        my jset _JS ".js"
        my jset CPP "cpp"
        my jset _CPP ".cpp"
        my jset H "h"
        my jset _H ".h"
        my jset PY "py"
        my jset _PY ".py"
        my jset GO "go"
        my jset _GO ".go"
        my jset CS "cs"
        my jset _CS ".cs"
        my jset ADB "adb"
        my jset _ADB ".adb"
        my jset ADS "ads"
        my jset _ADS ".ads"
        my jset ADA "ada"
        my jset _ADA ".ada"
        my jset RUST "rs"
        my jset _RUST ".rs"
        my jset C "c"
        my jset _C ".c"
        my jset CSHARP "cs"
        my jset _CSHARP ".cs"
        my jset ERL "erl"
        my jset _ERL ".erl"
        my jset HS "hs"
        my jset _HS ".hs"
        my jset HX "hx"
        my jset _HX ".hx"
        my jset LUA "lua"
        my jset _LUA ".lua"
        my jset PAS "pas"
        my jset _PAS ".pas"
        my jset ML "ml"
        my jset _ML ".ml"
        my jset PL "pl"
        my jset _PL ".pl"
        my jset RB "rb"
        my jset _RB ".rb"
        my jset ZIG "zig"
        my jset _ZIG ".zig"
        my jset PM "pm"
        my jset _PM ".pm"
        my jset KTS "kts"
        my jset _KTS ".kts"
        my jset CBL "cbl"
        my jset _CBL ".cbl"
        my jset COB "cob"
        my jset _COB ".cob"
        my jset F90 "f90"
        my jset _F90 ".f90"
        my jset F "f"
        my jset _F ".f"
        my jset DART "dart"
        my jset _DART ".dart"
        my jset EX "ex"
        my jset _EX ".ex"
        my jset EXS "exs"
        my jset _EXS ".exs"
        my jset M "m"
        my jset _M ".m"
        my jset SWIFT "swift"
        my jset _SWIFT ".swift"
        my jset ASM "asm"
        my jset _ASM ".asm"
        my jset S "s"
        my jset _S ".s"
        my jset NIM "nim"
        my jset _NIM ".nim"
        my jset VALA "vala"
        my jset _VALA ".vala"
        my jset LISP "lisp"
        my jset _LISP ".lisp"
        my jset RKT "rkt"
        my jset _RKT ".rkt"
        my jset SCM "scm"
        my jset _SCM ".scm"
        my jset AS "as"
        my jset _AS ".as"
        my jset OBX "obx"
        my jset _OBX ".obx"
        my jset SCALA "scala"
        my jset _SCALA ".scala"
        my jset GROOVY "groovy"
        my jset _GROOVY ".groovy"
        my jset JL "jl"
        my jset _JL ".jl"
        my jset TCL "tcl"
        my jset _TCL ".tcl"
        my jset WREN "wren"
        my jset _WREN ".wren"
        my jset JANET "janet"
        my jset _JANET ".janet"
        my jset GR "gr"
        my jset _GR ".gr"
        my jset ELM "elm"
        my jset _ELM ".elm"
        my jset KOTLIN "kotlin"
        my jset TYPESCRIPT "typescript"
        my jset JAVASCRIPT "javascript"
        my jset C_PLUS_PLUS "c++"
        my jset PYTHON "python"
        my jset C_SHARP "c#"
        my jset RUST_NAME "rust"
        my jset RUBY "ruby"
        my jset PERL "perl"
        my jset OBJECT_PASCAL "objectpascal"
        my jset OCAML "ocaml"
        my jset HASKELL "haskell"
        my jset HAXE "haxe"
        my jset ERLANG "erlang"
        my jset COBOL "cobol"
        my jset FORTRAN "fortran"
        my jset ELIXIR "elixir"
        my jset OBJECTIVE_C "objective-c"
        my jset RACKET "racket"
        my jset SCHEME "scheme"
        my jset ACTIONSCRIPT "actionscript"
        my jset OBERON_PLUS "oberon+"
        my jset JULIA "julia"
        my jset GRAIN "grain"
        my jset CPLUSPLUS "cplusplus"
        my jset GOLANG "golang"
        my jset CSHARP_ALIAS "csharp"
        my jset C23 "c23"
        my jset PASCAL "pascal"
        my jset OBJECT_PASCAL_ALIAS "object pascal"
        my jset OBJC "objc"
        my jset OBJECTIVE_C_ALIAS "objectivec"
        my jset ASSEMBLY "assembly"
        my jset COMMON_LISP "common lisp"
        my jset OBERON "oberon"
        my jset OBERON_PLUS_ALIAS "oberonplus"
        my jset KT_SHORT_NAME "Kt"
        my jset TS_SHORT_NAME "Ts"
        my jset JS_SHORT_NAME "Js"
        my jset CPP_SHORT_NAME "Cpp"
        my jset PY_SHORT_NAME "Py"
        my jset GO_SHORT_NAME "Go"
        my jset CS_SHORT_NAME "Cs"
        my jset ADA_SHORT_NAME "Ada"
        my jset RUST_SHORT_NAME "Rust"
        my jset LUA_SHORT_NAME "Lua"
        my jset C_SHORT_NAME "C"
        my jset ZIG_SHORT_NAME "Zig"
        my jset RB_SHORT_NAME "Rb"
        my jset PL_SHORT_NAME "Pl"
        my jset PAS_SHORT_NAME "Pas"
        my jset ML_SHORT_NAME "Ml"
        my jset HS_SHORT_NAME "Hs"
        my jset HX_SHORT_NAME "Hx"
        my jset ERL_SHORT_NAME "Erl"
        my jset CBL_SHORT_NAME "Cbl"
        my jset F90_SHORT_NAME "F90"
        my jset DART_SHORT_NAME "Dart"
        my jset EX_SHORT_NAME "Ex"
        my jset OBJC_SHORT_NAME "ObjC"
        my jset SWIFT_SHORT_NAME "Swift"
        my jset ASM_SHORT_NAME "Asm"
        my jset NIM_SHORT_NAME "Nim"
        my jset VALA_SHORT_NAME "Vala"
        my jset LISP_SHORT_NAME "Lisp"
        my jset RKT_SHORT_NAME "Rkt"
        my jset SCM_SHORT_NAME "Scm"
        my jset AS_SHORT_NAME "As"
        my jset OBX_SHORT_NAME "Obx"
        my jset SCALA_SHORT_NAME "Scala"
        my jset GROOVY_SHORT_NAME "Groovy"
        my jset JL_SHORT_NAME "Jl"
        my jset TCL_SHORT_NAME "Tcl"
        my jset WREN_SHORT_NAME "Wren"
        my jset JANET_SHORT_NAME "Janet"
        my jset GR_SHORT_NAME "Gr"
        my jset ELM_SHORT_NAME "Elm"
        my jset UNCRYPTED_EXTENSION [my jget XML]
        my jset ENCRYPTED_EXTENSION "abd"
        return
    }

    constructor {} {
        my initDefaults_CommonDataFileStrings
        next
        my initFields_CommonDataFileStrings
    }
    
}
jregisterclass {org.allbinary.logic.io.file.CommonDataFileStrings} ::CommonDataFileStrings

namespace eval ::CommonDataFileStrings {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::CommonDataFileStrings new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::CommonDataFileStrings::staticGet_instance]
    }
}


