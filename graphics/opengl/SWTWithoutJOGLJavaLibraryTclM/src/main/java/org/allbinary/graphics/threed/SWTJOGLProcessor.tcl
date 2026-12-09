# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.graphics.threed
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GLHolder}

#SWTWithoutJOGL
if {[info object isa class ::SWTJOGLProcessor]} {
    oo::define ::SWTJOGLProcessor superclass ::JObject
} else {
oo::class create ::SWTJOGLProcessor {
    superclass ::JObject
}
}

oo::define ::SWTJOGLProcessor {
    method initDefaults_SWTJOGLProcessor {} {
        my jset glHolder {}
    }
    method initFields_SWTJOGLProcessor {} {
        my jset glHolder [::SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1 new]
        return
    }

    constructor {} {
        my initDefaults_SWTJOGLProcessor
        next
        my initFields_SWTJOGLProcessor
    }
    
    

    method init {display comp} {
    }
    

    method isHolderCreated {} {
        return [[my jget glHolder] jget isCreated]
    }
    

    method setRenderer {renderer} {
    }
    

    method isJOGL {} {
        return false
    }
    

    method createSurface {} {
    }
    

    method onSurfaceCreated {} {
    }
    

    method onSurfaceChangedForEvent {event} {
    }
    

    method onSurfaceChanged {} {
    }
    

    method onSurfaceChangedWH {width height} {
    }
    

    method addListener {} {
    }
    

    method addListeners {midlet} {
    }
    

    method run {} {
    }
    

    method clear {} {
    }
    

    method setCustom {width height ratio} {
    }
    

    method setRatioProcessor {ratioProcessor} {
    }
    

    method charWidth {font ch} {
        ::error [jexception RuntimeException {}]
    }
    

    method charsWidth {font ch offset length} {
        ::error [jexception RuntimeException {}]
    }
    

    method stringWidth {font str} {
        ::error [jexception RuntimeException {}]
    }
    

    method substringWidth {font str offset len} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.graphics.threed.SWTJOGLProcessor} ::SWTJOGLProcessor {::Runnable}

namespace eval ::SWTJOGLProcessor {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::SWTJOGLProcessor new]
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
        return [::SWTJOGLProcessor::staticGet_instance]
    }
}

if {[info object isa class ::SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1]} {
    oo::define ::SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1 superclass ::GLHolder
} else {
oo::class create ::SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1 {
    superclass ::GLHolder
}
}

oo::define ::SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1 {
    method initDefaults_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1 {} {
    }
    method initFields_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1 {} {
        return
    }
        
    constructor {} {
        my initDefaults_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1
            next
            my initFields_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1
        }
        
        method run {args} {
        if {[llength $args] == 1} {
            lassign $args renderer
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.threed.SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1} ::SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1

namespace eval ::SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1 {
}


