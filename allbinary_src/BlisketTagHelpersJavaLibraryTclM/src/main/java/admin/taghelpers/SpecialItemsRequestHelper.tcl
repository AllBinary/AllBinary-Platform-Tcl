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

if {[info object isa class ::SpecialItemsRequestHelper]} {
    oo::define ::SpecialItemsRequestHelper superclass ::ModifyTable
} else {
oo::class create ::SpecialItemsRequestHelper {
    superclass ::ModifyTable
}
}

oo::define ::SpecialItemsRequestHelper {
    method initDefaults_SpecialItemsRequestHelper {} {
        my variable logUtil basicItemData request id enabled number startTime endTime price timeEntered lastModified
        set logUtil {}
        set basicItemData {}
        set request {}
        set id {}
        set enabled {}
        set number {}
        set startTime {}
        set endTime {}
        set price {}
        set timeEntered {}
        set lastModified {}
    }
    method initFields_SpecialItemsRequestHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset basicItemData [::BasicItemData::getInstance]
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_SpecialItemsRequestHelper
        next
        my initFields_SpecialItemsRequestHelper
        my jset request [$pageContext getRequest]
        my getFormData
    }
    

    method getFormData {} {
        my variable basicItemData request
        my jset id [$request getParameter [$basicItemData jget ID]]
        my jset number [$request getParameter [$basicItemData jget NUMBER]]
        my jset enabled [$request getParameter [[::EntryData::getInstance] jget ENABLE]]
        my jset startTime [$request getParameter [::SpecialItemData::staticGet_START_TIME]]
        my jset endTime [$request getParameter [::SpecialItemData::staticGet_END_TIME]]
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
        $values put [::SpecialItemData::staticGet_START_TIME] [my jget startTime]
        $values put [::SpecialItemData::staticGet_END_TIME] [my jget endTime]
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
            $values add [my jget startTime]
            $values add [my jget endTime]
            $values add [my jget price]
            $values add $time
            $values add $time
            [[::SpecialItemsEntityFactory::getInstance] getSpecialItemsEntityInstance] insert $values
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
            [[::SpecialItemsEntityFactory::getInstance] getSpecialItemsEntityInstance] delete [my jget id]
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
            set success "Update Successful"
            set values [my getHashMap]
            [[::SpecialItemsEntityFactory::getInstance] getSpecialItemsEntityInstance] update $values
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
jregisterclass {admin.taghelpers.SpecialItemsRequestHelper} ::SpecialItemsRequestHelper

namespace eval ::SpecialItemsRequestHelper {
}


