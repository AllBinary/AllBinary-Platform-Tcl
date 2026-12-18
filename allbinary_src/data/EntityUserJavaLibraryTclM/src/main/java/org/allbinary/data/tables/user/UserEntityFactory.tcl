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
# package org.allbinary.data.tables.user

if {[info object isa class ::UserEntityFactory]} {
    oo::define ::UserEntityFactory superclass ::JObject
} else {
oo::class create ::UserEntityFactory {
    superclass ::JObject
}
}

oo::define ::UserEntityFactory {
    method initDefaults_UserEntityFactory {} {
    }
    method initFields_UserEntityFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.data.tables.user.UserEntityFactory} ::UserEntityFactory

namespace eval ::UserEntityFactory {
    proc getInstance {} {
        set logUtil [::LogUtil::getInstance]
        try {
            return [::UserEntity new]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                $logUtil put [$commonStrings jget EXCEPTION] "UserEntityFactory" [$commonStrings jget GET_INSTANCE] $e
            }
            return {}
        }
    }
}


