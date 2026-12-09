# Generated Code Do Not Modify
# package org.allbinary

if {[info object isa class ::KotlinUtil]} {
    oo::define ::KotlinUtil superclass ::JObject
} else {
oo::class create ::KotlinUtil {
    superclass ::JObject
}
}

oo::define ::KotlinUtil {
    method initDefaults_KotlinUtil {} {
    }
    method initFields_KotlinUtil {} {
        return
    }

    constructor {} {
        my initDefaults_KotlinUtil
        next
        my initFields_KotlinUtil
    }
    
    
}
jregisterclass {org.allbinary.KotlinUtil} ::KotlinUtil

namespace eval ::KotlinUtil {
    proc isKotlin {} {
        return false
    }
    proc getShortName {} {
        return [[::StringUtil::getInstance] jget EMPTY_STRING]
    }
}


