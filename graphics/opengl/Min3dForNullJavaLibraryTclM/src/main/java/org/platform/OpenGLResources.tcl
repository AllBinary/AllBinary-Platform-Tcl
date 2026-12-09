# Generated Code Do Not Modify
# package org.platform

if {[info object isa class ::OpenGLResources]} {
    oo::define ::OpenGLResources superclass ::JObject
} else {
oo::class create ::OpenGLResources {
    superclass ::JObject
}
}

oo::define ::OpenGLResources {
    method initDefaults_OpenGLResources {} {
    }
    method initFields_OpenGLResources {} {
        return
    }

    constructor {} {
        my initDefaults_OpenGLResources
        next
        my initFields_OpenGLResources
    }
    
    

    method init {} {
    }
    

    method isExcluded {name} {
        ::error [jexception RuntimeException {}]
    }
    

    method getIdentifier {name defType defPackage} {
        ::error [jexception RuntimeException {}]
    }
    

    method openRawResource {id} {
        ::error [jexception RuntimeException {}]
    }
    

    method openRawResourceFromName {resourceName} {
        ::error [jexception RuntimeException {}]
    }
    

    method getResourceAsStream {resourceName} {
        ::error [jexception RuntimeException {}]
    }
    

    method getPackageName {} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.platform.OpenGLResources} ::OpenGLResources

namespace eval ::OpenGLResources {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::OpenGLResources new]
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
        return [::OpenGLResources::staticGet_instance]
    }
}


