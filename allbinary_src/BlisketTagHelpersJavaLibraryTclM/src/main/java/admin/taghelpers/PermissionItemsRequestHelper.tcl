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

if {[info object isa class ::PermissionItemsRequestHelper]} {
    oo::define ::PermissionItemsRequestHelper superclass ::ModifyTable
} else {
oo::class create ::PermissionItemsRequestHelper {
    superclass ::ModifyTable
}
}

oo::define ::PermissionItemsRequestHelper {
    method initDefaults_PermissionItemsRequestHelper {} {
        my variable logUtil basicItemData request id enabled number who what type remoteAddr startTime endTime price timeEntered lastModified
        set logUtil {}
        set basicItemData {}
        set request {}
        set id {}
        set enabled {}
        set number {}
        set who {}
        set what {}
        set type {}
        set remoteAddr {}
        set startTime {}
        set endTime {}
        set price {}
        set timeEntered {}
        set lastModified {}
    }
    method initFields_PermissionItemsRequestHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset basicItemData [::BasicItemData::getInstance]
        
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_PermissionItemsRequestHelper
        next
        my initFields_PermissionItemsRequestHelper
        my jset request [$pageContext getRequest]
        my getFormData
    }
    

    method getFormData {} {
        my variable basicItemData request
        my jset id [$request getParameter [$basicItemData jget ID]]
        my jset number [$request getParameter [$basicItemData jget NUMBER]]
        my jset enabled [$request getParameter [[::EntryData::getInstance] jget ENABLE]]
        my jset who [$request getParameter [::PermissionItemData::staticGet_WHO]]
        my jset what [$request getParameter [::PermissionItemData::staticGet_WHAT]]
        my jset type [$request getParameter [::PermissionItemData::staticGet_TYPE]]
        my jset remoteAddr [$request getParameter [::PermissionItemData::staticGet_REMOTE_ADDR]]
        my jset startTime [$request getParameter [::PermissionItemData::staticGet_START_TIME]]
        my jset endTime [$request getParameter [::PermissionItemData::staticGet_END_TIME]]
        my jset price [$request getParameter [$basicItemData jget PRICE]]
        my jset timeEntered [$request getParameter [[::EntryData::getInstance] jget TIMECREATED]]
        my jset lastModified [$request getParameter [[::EntryData::getInstance] jget LASTMODIFIED]]
    }
    

    method getHashMap {} {
        my variable basicItemData
        set values [[::StdUtil::getInstance] createHashMap]
        $values put [$basicItemData jget ID] [my jget id]
        $values put [$basicItemData jget NUMBER] [my jget number]
        $values put [[::EntryData::getInstance] jget ENABLE] [my jget enabled]
        $values put [::PermissionItemData::staticGet_WHO] [my jget who]
        $values put [::PermissionItemData::staticGet_WHAT] [my jget what]
        $values put [::PermissionItemData::staticGet_TYPE] [my jget type]
        $values put [::PermissionItemData::staticGet_REMOTE_ADDR] [my jget remoteAddr]
        $values put [::PermissionItemData::staticGet_START_TIME] [my jget startTime]
        $values put [::PermissionItemData::staticGet_END_TIME] [my jget endTime]
        $values put [$basicItemData jget PRICE] [my jget price]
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
            $values add [my jget number]
            $values add [my jget enabled]
            $values add [my jget who]
            $values add [my jget what]
            $values add [my jget type]
            $values add [my jget remoteAddr]
            $values add [my jget startTime]
            $values add [my jget endTime]
            $values add [my jget price]
            $values add $time
            $values add $time
            [[::PermissionItemsEntityFactory::getInstance] getPermissionItemsEntityInstance] insert $values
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
            [[::PermissionItemsEntityFactory::getInstance] getPermissionItemsEntityInstance] delete [my jget id]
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
            [[::PermissionItemsEntityFactory::getInstance] getPermissionItemsEntityInstance] update $values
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
jregisterclass {admin.taghelpers.PermissionItemsRequestHelper} ::PermissionItemsRequestHelper

namespace eval ::PermissionItemsRequestHelper {
}


