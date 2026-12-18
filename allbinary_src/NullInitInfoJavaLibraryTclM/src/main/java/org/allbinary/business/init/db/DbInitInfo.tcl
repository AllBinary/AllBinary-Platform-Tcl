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
# package org.allbinary.business.init.db
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::DbConnectionInfo}

#import org.allbinary.logic.communication.log.config.type.LogConfigTypes;
if {[info object isa class ::DbInitInfo]} {
    oo::define ::DbInitInfo superclass ::DbConnectionInfo
} else {
oo::class create ::DbInitInfo {
    superclass ::DbConnectionInfo
}
}

oo::define ::DbInitInfo {
    method initDefaults_DbInitInfo {} {
    }
    method initFields_DbInitInfo {} {
        return
    }
    
    constructor {initFileName read} {
        next
    }
    

    method getUrl {} {
        set url [my [jsupermethod [self class] getUrl]]
        ::PreLogUtil::put [string cat "Url: " $url] [self] "getUrl"
        return $url
    }
    

    method write {} {
    }
    

    method load {} {
    }
    

    method setHasRead {value} {
    }
}
jregisterclass {org.allbinary.business.init.db.DbInitInfo} ::DbInitInfo

namespace eval ::DbInitInfo {
}


