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
# package tags
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CustomTagSupport}

if {[info object isa class ::CommandTag]} {
    oo::define ::CommandTag superclass ::CustomTagSupport
} else {
oo::class create ::CommandTag {
    superclass ::CustomTagSupport
}
}

oo::define ::CommandTag {
    method initDefaults_CommandTag {} {
        my variable tagStrings command
        set tagStrings {}
        set command {}
    }
    method initFields_CommandTag {} {
        my jset tagStrings [::TagStrings::getInstance]
        
        return
    }
    
    constructor {} {
        my initDefaults_CommandTag
        next
        my initFields_CommandTag
    }
    

    method setCommand {command} {
        my jset command $command
    }
    

    method getCommand {} {
        return [my jget command]
    }
}
jregisterclass {tags.CommandTag} ::CommandTag

namespace eval ::CommandTag {
}


