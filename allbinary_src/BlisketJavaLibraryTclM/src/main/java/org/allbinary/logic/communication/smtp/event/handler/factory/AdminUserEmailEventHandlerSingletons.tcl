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
# package org.allbinary.logic.communication.smtp.event.handler.factory

if {[info object isa class ::AdminUserEmailEventHandlerSingletons]} {
    oo::define ::AdminUserEmailEventHandlerSingletons superclass ::JObject
} else {
oo::class create ::AdminUserEmailEventHandlerSingletons {
    superclass ::JObject
}
}

oo::define ::AdminUserEmailEventHandlerSingletons {
    method initDefaults_AdminUserEmailEventHandlerSingletons {} {
        my variable logUtil commonStrings userEmailEventHandlerHashMap
        set logUtil {}
        set commonStrings {}
        set userEmailEventHandlerHashMap {}
    }
    method initFields_AdminUserEmailEventHandlerSingletons {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset userEmailEventHandlerHashMap [[::StdUtil::getInstance] createHashMap]
        return
    }
    
    
    constructor {} {
        my initDefaults_AdminUserEmailEventHandlerSingletons
        next
        my initFields_AdminUserEmailEventHandlerSingletons
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
    }
    

    method getInstance {abeClientInformation userEmailEventNameData} {
        my variable logUtil commonStrings userEmailEventHandlerHashMap
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
            $logUtil putF [$commonStrings jget START] [self] [$commonStrings jget GET_INSTANCE]
        }
        set userEmailEventHandler [$userEmailEventHandlerHashMap get $userEmailEventNameData]
        if {[expr {$userEmailEventHandler eq {}}]} {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
                $logUtil putF "Creating New Named UserEmailEventHandler" [self] [$commonStrings jget GET_INSTANCE]
            }
            set userVector [[::UserEntityFactory::getInstance] getAdministrators]
            set newUserEmailEventHandler [[::EmailEventHandlerUtil::getInstance] getEventHandler $abeClientInformation $userEmailEventNameData $userVector]
            $userEmailEventHandlerHashMap put $userEmailEventNameData $newUserEmailEventHandler
            return $newUserEmailEventHandler
        } else {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
                $logUtil putF "Returning existing UserEmailEventHandler" [self] [$commonStrings jget GET_INSTANCE]
            }
            return $userEmailEventHandler
        }
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons} ::AdminUserEmailEventHandlerSingletons

namespace eval ::AdminUserEmailEventHandlerSingletons {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AdminUserEmailEventHandlerSingletons new]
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
        return [::AdminUserEmailEventHandlerSingletons::staticGet_instance]
    }
}


