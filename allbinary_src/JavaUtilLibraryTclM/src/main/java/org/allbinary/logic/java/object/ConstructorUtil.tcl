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
# package org.allbinary.logic.java.anyType

if {[info object isa class ::ConstructorUtil]} {
    oo::define ::ConstructorUtil superclass ::JObject
} else {
oo::class create ::ConstructorUtil {
    superclass ::JObject
}
}

oo::define ::ConstructorUtil {
    method initDefaults_ConstructorUtil {} {
    }
    method initFields_ConstructorUtil {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
}
jregisterclass {org.allbinary.logic.java.anyType.ConstructorUtil} ::ConstructorUtil

namespace eval ::ConstructorUtil {
    proc viewAll {myClass lineBreak} {
        set stringBuffer [::StringMaker new]
        set constructor [$myClass getConstructors]
        $stringBuffer append "Constructors: "
        $stringBuffer append $lineBreak
        for {set index 0} {[expr {$index < [$constructor length]}]} {jpostincr index 1} {
            $stringBuffer append [::ConstructorUtil::view [$constructor get $index] $lineBreak]
        }
        return [jstr $stringBuffer]
    }
    proc view {constructor lineBreak} {
        if {[expr {$constructor ne {}}]} {
            set commonSeps [::CommonSeps::getInstance]
            set stringBuffer [::StringMaker new]
            $stringBuffer append [$constructor getName]
            set classes [$constructor getParameterTypes]
            for {set index 0} {[expr {$index < [$classes length]}]} {jpostincr index 1} {
                $stringBuffer append [$commonSeps jget SPACE]
                $stringBuffer append [[$classes get $index] getName]
                $stringBuffer append [$commonSeps jget COLON]
                $stringBuffer appendint $index
            }
            $stringBuffer append $lineBreak
            return [jstr $stringBuffer]
        } else {
            return "Constructor Null"
        }
    }
}


