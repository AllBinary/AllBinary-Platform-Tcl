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
# package org.allbinary.logic.visual.transform.template.customizer.widgets.title

if {[info object isa class ::TitleData]} {
    oo::define ::TitleData superclass ::JObject
} else {
oo::class create ::TitleData {
    superclass ::JObject
}
}

oo::define ::TitleData {
    method initDefaults_TitleData {} {
        my variable NAME TEXT VIEWNAMEKEY MAXLEN
        set NAME {}
        set TEXT {}
        set VIEWNAMEKEY {}
        set MAXLEN 0
    }
    method initFields_TitleData {} {
        my jset NAME "TITLE_NAME"
        my jset TEXT "TITLE_TEXT"
        my jset VIEWNAMEKEY "Title"
        my jset MAXLEN 255
        return
    }
    
    
    constructor {} {
        my initDefaults_TitleData
        next
        my initFields_TitleData
    }
}
jregisterclass {org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData} ::TitleData

namespace eval ::TitleData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TitleData new]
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
        return [::TitleData::staticGet_instance]
    }
}


