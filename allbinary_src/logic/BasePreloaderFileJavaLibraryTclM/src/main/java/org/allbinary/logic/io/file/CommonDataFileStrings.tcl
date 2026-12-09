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
        my jset XML {}
        my jset _XML {}
        my jset JSON {}
        my jset _JSON {}
        my jset XSL {}
        my jset _XSL {}
        my jset JAVA {}
        my jset _JAVA {}
        my jset KT {}
        my jset _KT {}
        my jset TS {}
        my jset _TS {}
        my jset JS {}
        my jset _JS {}
        my jset CPP {}
        my jset _CPP {}
        my jset H {}
        my jset _H {}
        my jset PY {}
        my jset _PY {}
        my jset GO {}
        my jset _GO {}
        my jset CS {}
        my jset _CS {}
        my jset ADB {}
        my jset _ADB {}
        my jset ADS {}
        my jset _ADS {}
        my jset ADA {}
        my jset _ADA {}
        my jset RUST {}
        my jset _RUST {}
        my jset C {}
        my jset _C {}
        my jset CSHARP {}
        my jset _CSHARP {}
        my jset ERL {}
        my jset _ERL {}
        my jset HS {}
        my jset _HS {}
        my jset HX {}
        my jset _HX {}
        my jset LUA {}
        my jset _LUA {}
        my jset PAS {}
        my jset _PAS {}
        my jset ML {}
        my jset _ML {}
        my jset PL {}
        my jset _PL {}
        my jset RB {}
        my jset _RB {}
        my jset ZIG {}
        my jset _ZIG {}
        my jset PM {}
        my jset _PM {}
        my jset KTS {}
        my jset _KTS {}
        my jset CBL {}
        my jset _CBL {}
        my jset COB {}
        my jset _COB {}
        my jset F90 {}
        my jset _F90 {}
        my jset F {}
        my jset _F {}
        my jset DART {}
        my jset _DART {}
        my jset EX {}
        my jset _EX {}
        my jset EXS {}
        my jset _EXS {}
        my jset M {}
        my jset _M {}
        my jset SWIFT {}
        my jset _SWIFT {}
        my jset ASM {}
        my jset _ASM {}
        my jset S {}
        my jset _S {}
        my jset NIM {}
        my jset _NIM {}
        my jset VALA {}
        my jset _VALA {}
        my jset LISP {}
        my jset _LISP {}
        my jset RKT {}
        my jset _RKT {}
        my jset SCM {}
        my jset _SCM {}
        my jset AS {}
        my jset _AS {}
        my jset OBX {}
        my jset _OBX {}
        my jset SCALA {}
        my jset _SCALA {}
        my jset GROOVY {}
        my jset _GROOVY {}
        my jset JL {}
        my jset _JL {}
        my jset TCL {}
        my jset _TCL {}
        my jset WREN {}
        my jset _WREN {}
        my jset JANET {}
        my jset _JANET {}
        my jset GR {}
        my jset _GR {}
        my jset ELM {}
        my jset _ELM {}
        my jset KOTLIN {}
        my jset TYPESCRIPT {}
        my jset JAVASCRIPT {}
        my jset C_PLUS_PLUS {}
        my jset PYTHON {}
        my jset C_SHARP {}
        my jset RUST_NAME {}
        my jset RUBY {}
        my jset PERL {}
        my jset OBJECT_PASCAL {}
        my jset OCAML {}
        my jset HASKELL {}
        my jset HAXE {}
        my jset ERLANG {}
        my jset COBOL {}
        my jset FORTRAN {}
        my jset ELIXIR {}
        my jset OBJECTIVE_C {}
        my jset RACKET {}
        my jset SCHEME {}
        my jset ACTIONSCRIPT {}
        my jset OBERON_PLUS {}
        my jset JULIA {}
        my jset GRAIN {}
        my jset CPLUSPLUS {}
        my jset GOLANG {}
        my jset CSHARP_ALIAS {}
        my jset C23 {}
        my jset PASCAL {}
        my jset OBJECT_PASCAL_ALIAS {}
        my jset OBJC {}
        my jset OBJECTIVE_C_ALIAS {}
        my jset ASSEMBLY {}
        my jset COMMON_LISP {}
        my jset OBERON {}
        my jset OBERON_PLUS_ALIAS {}
        my jset KT_SHORT_NAME {}
        my jset TS_SHORT_NAME {}
        my jset JS_SHORT_NAME {}
        my jset CPP_SHORT_NAME {}
        my jset PY_SHORT_NAME {}
        my jset GO_SHORT_NAME {}
        my jset CS_SHORT_NAME {}
        my jset ADA_SHORT_NAME {}
        my jset RUST_SHORT_NAME {}
        my jset LUA_SHORT_NAME {}
        my jset C_SHORT_NAME {}
        my jset ZIG_SHORT_NAME {}
        my jset RB_SHORT_NAME {}
        my jset PL_SHORT_NAME {}
        my jset PAS_SHORT_NAME {}
        my jset ML_SHORT_NAME {}
        my jset HS_SHORT_NAME {}
        my jset HX_SHORT_NAME {}
        my jset ERL_SHORT_NAME {}
        my jset CBL_SHORT_NAME {}
        my jset F90_SHORT_NAME {}
        my jset DART_SHORT_NAME {}
        my jset EX_SHORT_NAME {}
        my jset OBJC_SHORT_NAME {}
        my jset SWIFT_SHORT_NAME {}
        my jset ASM_SHORT_NAME {}
        my jset NIM_SHORT_NAME {}
        my jset VALA_SHORT_NAME {}
        my jset LISP_SHORT_NAME {}
        my jset RKT_SHORT_NAME {}
        my jset SCM_SHORT_NAME {}
        my jset AS_SHORT_NAME {}
        my jset OBX_SHORT_NAME {}
        my jset SCALA_SHORT_NAME {}
        my jset GROOVY_SHORT_NAME {}
        my jset JL_SHORT_NAME {}
        my jset TCL_SHORT_NAME {}
        my jset WREN_SHORT_NAME {}
        my jset JANET_SHORT_NAME {}
        my jset GR_SHORT_NAME {}
        my jset ELM_SHORT_NAME {}
        my jset UNCRYPTED_EXTENSION {}
        my jset ENCRYPTED_EXTENSION {}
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


