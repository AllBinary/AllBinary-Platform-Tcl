# Generated Code Do Not Modify
# package org.allbinary.game.input
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Input}

if {[info object isa class ::AndroidGameKey]} {
    oo::define ::AndroidGameKey superclass ::Input
} else {
oo::class create ::AndroidGameKey {
    superclass ::Input
}
}

oo::define ::AndroidGameKey {
    method initDefaults_AndroidGameKey {} {
    }
    method initFields_AndroidGameKey {} {
        return
    }
    
    constructor {keyCode name} {
        next $keyCode $name
        set inputFactory [::InputFactory::getInstance]
        [$inputFactory jget inputIntegerArray] set [my getId] [self]
    }
    

    method toString {} {
        return [string cat "AndroidGameKey: " [my [jsupermethod [self class] toString]]]
    }
    
}
jregisterclass {org.allbinary.game.input.AndroidGameKey} ::AndroidGameKey

namespace eval ::AndroidGameKey {
    proc getString {keyCode} {
        set input [[::InputFactory::getInstance] getInstanceById $keyCode]
        if {[expr {$input ne {}}]} {
            return [$input getName]
        } else {
            return [[::StringUtil::getInstance] jget EMPTY_STRING]
        }
    }
}


