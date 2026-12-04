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
    method initFields_KotlinUtil {} {
        return
    }

    constructor {} {
        next
        my initFields_KotlinUtil
    }
    
    
}

namespace eval ::KotlinUtil {
    proc isKotlin {} {
        return false
    }
    proc getShortName {} {
        return [[::StringUtil::getInstance] jget EMPTY_STRING]
    }
}


