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
# package org.allbinary.input.motion.button

if {[info object isa class ::TouchButtonFactory]} {
    oo::define ::TouchButtonFactory superclass ::JObject
} else {
oo::class create ::TouchButtonFactory {
    superclass ::JObject
}
}

oo::define ::TouchButtonFactory {
    method initDefaults_TouchButtonFactory {} {
        my variable LIST list savedList saved
        set LIST {}
        set list {}
        set savedList {}
        set saved false
    }
    method initFields_TouchButtonFactory {} {
        my jset LIST [[::BasicArrayListUtil::getInstance] getImmutableInstance]
        my jset list [my jget LIST]
        my jset savedList [my jget LIST]
        my jset saved false
        return
    }
    
    
    constructor {} {
        my initDefaults_TouchButtonFactory
        next
        my initFields_TouchButtonFactory
    }
    

    method defaultList {} {
        my variable LIST
        my jset list $LIST
        my toggle false $LIST
    }
    

    method toggle {save list} {
        my variable savedList saved
        if {[expr {$list ne [[::BasicArrayListUtil::getInstance] getImmutableInstance]}]} {
            my jset savedList $list
            if {[expr {!$saved}]} {
                my jset list $savedList
            }
        } else {
            if {$save} {
                if {[expr {!$saved}]} {
                    my jset saved true
                    my jset savedList [my jget list]
                    my jset list [my jget LIST]
                } else {
                }
            } else {
                my jset list $savedList
                my jset saved false
            }
        }
    }
    

    method setList {list} {
        if {[expr {$list eq {}}]} {
            ::error [jexception Exception "Null List"]
        }
        my jset list $list
    }
    

    method getList {} {
        return [my jget list]
    }
}
jregisterclass {org.allbinary.input.motion.button.TouchButtonFactory} ::TouchButtonFactory

namespace eval ::TouchButtonFactory {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::TouchButtonFactory new]
        }
        return $SINGLETONValue
    }
    proc staticSet_SINGLETON {value} {
        variable SINGLETONValue
        variable SINGLETONSet
        set SINGLETONSet 1
        set SINGLETONValue $value
    }
    proc getInstance {} {
        return [::TouchButtonFactory::staticGet_SINGLETON]
    }
}


