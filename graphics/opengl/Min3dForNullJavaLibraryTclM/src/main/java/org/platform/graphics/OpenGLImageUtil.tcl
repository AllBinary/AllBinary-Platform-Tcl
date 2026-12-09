# Generated Code Do Not Modify
# package org.platform.graphics
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::OpenGLImageUtilBase}

if {[info object isa class ::OpenGLImageUtil]} {
    oo::define ::OpenGLImageUtil superclass ::OpenGLImageUtilBase
} else {
oo::class create ::OpenGLImageUtil {
    superclass ::OpenGLImageUtilBase
}
}

oo::define ::OpenGLImageUtil {
    method initDefaults_OpenGLImageUtil {} {
    }
    method initFields_OpenGLImageUtil {} {
        return
    }

    constructor {} {
        my initDefaults_OpenGLImageUtil
        next
        my initFields_OpenGLImageUtil
    }
    
}
jregisterclass {org.platform.graphics.OpenGLImageUtil} ::OpenGLImageUtil

namespace eval ::OpenGLImageUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::OpenGLImageUtil new]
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
        return [::OpenGLImageUtil::staticGet_instance]
    }
}


