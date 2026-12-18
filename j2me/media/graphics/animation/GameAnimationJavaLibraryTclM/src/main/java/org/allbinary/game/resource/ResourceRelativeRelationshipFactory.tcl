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
# package org.allbinary.game.resource

if {[info object isa class ::ResourceRelativeRelationshipFactory]} {
    oo::define ::ResourceRelativeRelationshipFactory superclass ::JObject
} else {
oo::class create ::ResourceRelativeRelationshipFactory {
    superclass ::JObject
}
}

oo::define ::ResourceRelativeRelationshipFactory {
    method initDefaults_ResourceRelativeRelationshipFactory {} {
        my variable basicArrayListUtil hashtable initialized
        set basicArrayListUtil {}
        set hashtable {}
        set initialized false
    }
    method initFields_ResourceRelativeRelationshipFactory {} {
        my jset basicArrayListUtil [::BasicArrayListUtil::getInstance]
        my jset hashtable [[::StdUtil::getInstance] createHashtable]
        
        return
    }

    constructor {} {
        my initDefaults_ResourceRelativeRelationshipFactory
        next
        my initFields_ResourceRelativeRelationshipFactory
    }
    

    method init {level} {
        my setInitialized true
    }
    

    method getResourceRelativeRelationshipList {resource} {
        set listCanBeNull [[my jget hashtable] get $resource]
        if {[expr {$listCanBeNull eq {}}]} {
            return [[my jget basicArrayListUtil] getImmutableInstance]
        }
        return $listCanBeNull
    }
    

    method addResourceRelativeRelationship {resource hardPoint} {
        set list [my getResourceRelativeRelationshipList $resource]
        if {[expr {$list eq [[my jget basicArrayListUtil] getImmutableInstance]}]} {
            set list [::BasicArrayListD new]
        }
        $list add $hardPoint
        [my jget hashtable] put $resource $list
    }
    

    method isLoadingLevel {level} {
        return false
    }
    

    method isFeature {} {
        return false
    }
    

    method setInitialized {initialized} {
        my jset initialized $initialized
    }
    

    method isInitialized {} {
        return [my jget initialized]
    }
}
jregisterclass {org.allbinary.game.resource.ResourceRelativeRelationshipFactory} ::ResourceRelativeRelationshipFactory {::ResourceRelativeRelationshipFactoryInterface}

namespace eval ::ResourceRelativeRelationshipFactory {
}


