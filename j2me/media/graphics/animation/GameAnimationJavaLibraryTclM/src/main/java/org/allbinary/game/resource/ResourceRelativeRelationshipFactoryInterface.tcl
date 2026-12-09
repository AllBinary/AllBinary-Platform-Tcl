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

if {[info object isa class ::ResourceRelativeRelationshipFactoryInterface]} {
    oo::define ::ResourceRelativeRelationshipFactoryInterface superclass ::JObject
} else {
oo::class create ::ResourceRelativeRelationshipFactoryInterface {
    superclass ::JObject
}
}

oo::define ::ResourceRelativeRelationshipFactoryInterface {
    method initDefaults_ResourceRelativeRelationshipFactoryInterface {} {
    }
    method initFields_ResourceRelativeRelationshipFactoryInterface {} {
        return
    }
    

    method getResourceRelativeRelationshipList {resource} {
        ::error [jexception AbstractMethodError getResourceRelativeRelationshipList]
    }
    

    method addResourceRelativeRelationship {resource relativeRelationship} {
        ::error [jexception AbstractMethodError addResourceRelativeRelationship]
    }
}
jregisterclass {org.allbinary.game.resource.ResourceRelativeRelationshipFactoryInterface} ::ResourceRelativeRelationshipFactoryInterface {::GameFeatureControlledInterface}

namespace eval ::ResourceRelativeRelationshipFactoryInterface {
}


