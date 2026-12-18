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
# package org.allbinary.logic.java.help

if {[info object isa class ::JavaHelpSetNotifier]} {
    oo::define ::JavaHelpSetNotifier superclass ::JObject
} else {
oo::class create ::JavaHelpSetNotifier {
    superclass ::JObject
}
}

oo::define ::JavaHelpSetNotifier {
    method initDefaults_JavaHelpSetNotifier {} {
    }
    method initFields_JavaHelpSetNotifier {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
}
jregisterclass {org.allbinary.logic.java.help.JavaHelpSetNotifier} ::JavaHelpSetNotifier

namespace eval ::JavaHelpSetNotifier {
    variable vectorValue {}
    variable vectorSet 0
    proc staticGet_vector {} {
        variable vectorValue
        variable vectorSet
        if {!$vectorSet} {
            set vectorSet 1
            set vectorValue [::BasicArrayListD new]
        }
        return $vectorValue
    }
    proc staticSet_vector {value} {
        variable vectorValue
        variable vectorSet
        set vectorSet 1
        set vectorValue $value
    }
    proc get {} {
        return [::JavaHelpSetNotifier::staticGet_vector]
    }
    proc isNotified {helpSet} {
        set isNotified false
        set url [$helpSet getHelpSetURL]
        set size [[::JavaHelpSetNotifier::staticGet_vector] size]
        set urlArray [[::JavaHelpSetNotifier::staticGet_vector] toArray]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            set nextURL [$urlArray get $i]
            if {[expr {[jcompareto [jstr $url] [jstr $nextURL]] == 0}]} {
                set isNotified true
            }
        }
        [::JavaHelpSetNotifier::staticGet_vector] add $url
        return $isNotified
    }
}


