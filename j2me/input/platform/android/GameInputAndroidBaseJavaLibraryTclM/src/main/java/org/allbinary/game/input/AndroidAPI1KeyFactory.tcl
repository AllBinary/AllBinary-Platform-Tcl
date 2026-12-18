# Generated Code Do Not Modify
# package org.allbinary.game.input
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AndroidKeyFactory}

if {[info object isa class ::AndroidAPI1KeyFactory]} {
    oo::define ::AndroidAPI1KeyFactory superclass ::AndroidKeyFactory
} else {
oo::class create ::AndroidAPI1KeyFactory {
    superclass ::AndroidKeyFactory
}
}

oo::define ::AndroidAPI1KeyFactory {
    method initDefaults_AndroidAPI1KeyFactory {} {
    }
    method initFields_AndroidAPI1KeyFactory {} {
        return
    }
    
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.game.input.AndroidAPI1KeyFactory} ::AndroidAPI1KeyFactory

namespace eval ::AndroidAPI1KeyFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [[::NullUtil::getInstance] jget NULL_OBJECT]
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
        if {[expr {[::AndroidAPI1KeyFactory::staticGet_instance] eq [[::NullUtil::getInstance] jget NULL_OBJECT]}]} {
            ::AndroidAPI1KeyFactory::staticSet_instance [::AndroidAPI1KeyFactory new]
        }
        return [::AndroidAPI1KeyFactory::staticGet_instance]
    }
}


