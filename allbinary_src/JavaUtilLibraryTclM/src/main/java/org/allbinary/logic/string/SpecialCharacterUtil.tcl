#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.logic.string

if {[info object isa class ::SpecialCharacterUtil]} {
    oo::define ::SpecialCharacterUtil superclass ::JObject
} else {
oo::class create ::SpecialCharacterUtil {
    superclass ::JObject
}
}

oo::define ::SpecialCharacterUtil {
    method initDefaults_SpecialCharacterUtil {} {
    }
    method initFields_SpecialCharacterUtil {} {
        return
    }

    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.logic.string.SpecialCharacterUtil} ::SpecialCharacterUtil

namespace eval ::SpecialCharacterUtil {
    proc getHashMap {} {
        set commonSeps [::CommonSeps::getInstance]
        set commonPhoneStrings [::CommonPhoneStrings::getInstance]
        set stringUtil [::StringUtil::getInstance]
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put "!" [$stringUtil jget EMPTY_STRING]
        $hashMap put "@" [$stringUtil jget EMPTY_STRING]
        $hashMap put [$commonPhoneStrings jget POUND] [$stringUtil jget EMPTY_STRING]
        $hashMap put "\$" [$stringUtil jget EMPTY_STRING]
        $hashMap put "%" [$stringUtil jget EMPTY_STRING]
        $hashMap put "^" [$stringUtil jget EMPTY_STRING]
        $hashMap put [$commonSeps jget AMPERSAND] [$stringUtil jget EMPTY_STRING]
        $hashMap put [$commonPhoneStrings jget STAR] [$stringUtil jget EMPTY_STRING]
        $hashMap put [$commonSeps jget PARENTHESIS_OPEN] [$stringUtil jget EMPTY_STRING]
        $hashMap put [$commonSeps jget PARENTHESIS_CLOSE] [$stringUtil jget EMPTY_STRING]
        $hashMap put [$commonSeps jget DASH] [$stringUtil jget EMPTY_STRING]
        $hashMap put [$commonSeps jget UNDERSCORE] [$stringUtil jget EMPTY_STRING]
        $hashMap put [[::MathData::getInstance] jget PLUS] [$stringUtil jget EMPTY_STRING]
        $hashMap put [$commonSeps jget EQUALS] [$stringUtil jget EMPTY_STRING]
        $hashMap put "\\" [$stringUtil jget EMPTY_STRING]
        $hashMap put "|" [$stringUtil jget EMPTY_STRING]
        $hashMap put [[::AbPathData::getInstance] jget EXTENSION_SEP] [$stringUtil jget EMPTY_STRING]
        $hashMap put "," [$stringUtil jget EMPTY_STRING]
        $hashMap put "<" [$stringUtil jget EMPTY_STRING]
        $hashMap put ">" [$stringUtil jget EMPTY_STRING]
        $hashMap put "?" [$stringUtil jget EMPTY_STRING]
        $hashMap put [[::AbPathData::getInstance] jget SEPARATOR] [$stringUtil jget EMPTY_STRING]
        $hashMap put "~" [$stringUtil jget EMPTY_STRING]
        $hashMap put "`" [$stringUtil jget EMPTY_STRING]
        return $hashMap
    }
}


