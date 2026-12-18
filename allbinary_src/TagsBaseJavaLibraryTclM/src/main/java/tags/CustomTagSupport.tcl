# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package tags
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TagSupport}

if {[info object isa class ::CustomTagSupport]} {
    oo::define ::CustomTagSupport superclass ::TagSupport
} else {
oo::class create ::CustomTagSupport {
    superclass ::TagSupport
}
}

oo::define ::CustomTagSupport {
    method initDefaults_CustomTagSupport {} {
        my variable commonStrings tagStrings
        set commonStrings {}
        set tagStrings {}
    }
    method initFields_CustomTagSupport {} {
        my jset commonStrings [::CommonStrings::getInstance]
        my jset tagStrings [::TagStrings::getInstance]
        return
    }

    constructor {} {
        my initDefaults_CustomTagSupport
        next
        my initFields_CustomTagSupport
    }
}
jregisterclass {tags.CustomTagSupport} ::CustomTagSupport

namespace eval ::CustomTagSupport {
}


