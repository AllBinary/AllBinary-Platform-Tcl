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
# package org.allbinary.game.identification

if {[info object isa class ::Group]} {
    oo::define ::Group superclass ::JObject
} else {
oo::class create ::Group {
    superclass ::JObject
}
}

oo::define ::Group {
    method initDefaults_Group {} {
        my variable name teamId string
        set name {}
        set teamId 0
        set string {}
    }
    method initFields_Group {} {
        my jset name [[::StringUtil::getInstance] jget EMPTY_STRING]
        
        my jset string [[::StringUtil::getInstance] jget EMPTY_STRING]
        return
    }
    
    constructor {teamName teamId} {
        my initDefaults_Group
        next
        my initFields_Group
        my jset teamId $teamId
        my setName $teamName
    }
    

    method getGroupName {} {
        return [my jget name]
    }
    

    method setName {name} {
        my jset name $name
        set groupCommonFactory [::GroupCommonFactory::getInstance]
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$groupCommonFactory jget GROUP_NAME_LABEL]
        $stringBuffer append [my jget name]
        $stringBuffer append [$groupCommonFactory jget ID_LABEL]
        $stringBuffer appendshort [my jget teamId]
        my jset string [jstr $stringBuffer]
    }
    

    method getGroupId {} {
        return [my jget teamId]
    }
    

    method toString {} {
        return [my jget string]
    }
}
jregisterclass {org.allbinary.game.identification.Group} ::Group {::GroupInterface}

namespace eval ::Group {
}


