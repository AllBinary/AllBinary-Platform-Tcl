# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.input.form

if {[info object isa class ::NullRTSFormInputFactory]} {
    oo::define ::NullRTSFormInputFactory superclass ::JObject
} else {
oo::class create ::NullRTSFormInputFactory {
    superclass ::JObject
}
}

oo::define ::NullRTSFormInputFactory {
    method initDefaults_NullRTSFormInputFactory {} {
    }
    method initFields_NullRTSFormInputFactory {} {
        return
    }

    constructor {} {
        my initDefaults_NullRTSFormInputFactory
        next
        my initFields_NullRTSFormInputFactory
    }
    
}
jregisterclass {org.allbinary.game.input.form.NullRTSFormInputFactory} ::NullRTSFormInputFactory

namespace eval ::NullRTSFormInputFactory {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::RTSFormInput new [[::BasicGroupFactory::getInstance] jget NONE_ARRAY]]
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
        return [::NullRTSFormInputFactory::staticGet_SINGLETON]
    }
}


