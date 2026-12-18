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
# package admin.taghelpers
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ModifyTable}

if {[info object isa class ::CustomItemsRequestHelper]} {
    oo::define ::CustomItemsRequestHelper superclass ::ModifyTable
} else {
oo::class create ::CustomItemsRequestHelper {
    superclass ::ModifyTable
}
}

oo::define ::CustomItemsRequestHelper {
    method initDefaults_CustomItemsRequestHelper {} {
        my variable logUtil basicItemData request id className packageName timeEntered lastModified
        set logUtil {}
        set basicItemData {}
        set request {}
        set id {}
        set className {}
        set packageName {}
        set timeEntered {}
        set lastModified {}
    }
    method initFields_CustomItemsRequestHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset basicItemData [::BasicItemData::getInstance]
        
        
        
        
        
        
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_CustomItemsRequestHelper
        next
        my initFields_CustomItemsRequestHelper
        my jset request [$pageContext getRequest]
        my getFormData
    }
    

    method getFormData {} {
        my variable request
        my jset id [$request getParameter [[my jget basicItemData] jget ID]]
        my jset className [$request getParameter [::DynamicObjectData::staticGet_NAME]]
        my jset packageName [$request getParameter [::CustomItemData::staticGet_PACKAGE]]
        my jset timeEntered [$request getParameter [[::EntryData::getInstance] jget TIMECREATED]]
        my jset lastModified [$request getParameter [[::EntryData::getInstance] jget LASTMODIFIED]]
    }
    

    method getHashMap {} {
        set values [[::StdUtil::getInstance] createHashMap]
        $values put [[my jget basicItemData] jget ID] [my jget id]
        $values put [::DynamicObjectData::staticGet_NAME] [my jget className]
        $values put [::CustomItemData::staticGet_PACKAGE] [my jget packageName]
        set calendar [::Calendar::getInstance]
        set time [jstringfrom [jstr [$calendar getTimeInMillis]]]
        $values put [[::EntryData::getInstance] jget LASTMODIFIED] $time
        return $values
    }
    
    method insert {args} {
        if {[llength $args] == 0} {
        my variable logUtil id
        try {
            set calendar [::Calendar::getInstance]
            set time [jstringfrom [jstr [$calendar getTimeInMillis]]]
            set values [::BasicArrayListD new]
            $values add $id
            $values add [my jget className]
            $values add [my jget packageName]
            $values add $time
            $values add $time
            [[::CustomItemsEntityFactory::getInstance] getCustomItemsEntityInstance] insert $values
            set success [string cat [string cat "Successfully inserted " $id] " into items table"]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "insert()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error [string cat [string cat "Failed to insert " $id] " into items table"]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "inserts()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
    
    method delete {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            [[::CustomItemsEntityFactory::getInstance] getCustomItemsEntityInstance] delete [my jget id]
            set success "Successfully deleted"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "delete()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to delete"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "delete()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
    
    method update {args} {
        if {[llength $args] == 0} {
        my variable logUtil id
        try {
            set success "Update Pricing Successful"
            set values [my getHashMap]
            [[::CustomItemsEntityFactory::getInstance] getCustomItemsEntityInstance] update $values
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF [jstr [[[[::StringMaker new] append $id] append [[::CommonSeps::getInstance] jget SPACE]] append $success]] [self] "update()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error [string cat "Failed to update: " $id]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "update()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {admin.taghelpers.CustomItemsRequestHelper} ::CustomItemsRequestHelper

namespace eval ::CustomItemsRequestHelper {
}


