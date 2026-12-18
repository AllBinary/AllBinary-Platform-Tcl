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

if {[info object isa class ::BasicGroupItemsRequestHelper]} {
    oo::define ::BasicGroupItemsRequestHelper superclass ::ModifyTable
} else {
oo::class create ::BasicGroupItemsRequestHelper {
    superclass ::ModifyTable
}
}

oo::define ::BasicGroupItemsRequestHelper {
    method initDefaults_BasicGroupItemsRequestHelper {} {
        my variable logUtil basicItemData request id itemOne itemTwo itemThree itemFour itemFive itemSix itemSeven itemEight itemNine itemTen timeEntered lastModified
        set logUtil {}
        set basicItemData {}
        set request {}
        set id {}
        set itemOne {}
        set itemTwo {}
        set itemThree {}
        set itemFour {}
        set itemFive {}
        set itemSix {}
        set itemSeven {}
        set itemEight {}
        set itemNine {}
        set itemTen {}
        set timeEntered {}
        set lastModified {}
    }
    method initFields_BasicGroupItemsRequestHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset basicItemData [::BasicItemData::getInstance]
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_BasicGroupItemsRequestHelper
        next
        my initFields_BasicGroupItemsRequestHelper
        my jset request [$pageContext getRequest]
        my getFormData
    }
    

    method getFormData {} {
        my variable request
        my jset id [$request getParameter [[my jget basicItemData] jget ID]]
        my jset itemOne [$request getParameter [::BasicGroupItemData::staticGet_ITEM_ONE]]
        my jset itemTwo [$request getParameter [::BasicGroupItemData::staticGet_ITEM_TWO]]
        my jset itemThree [$request getParameter [::BasicGroupItemData::staticGet_ITEM_THREE]]
        my jset itemFour [$request getParameter [::BasicGroupItemData::staticGet_ITEM_FOUR]]
        my jset itemFive [$request getParameter [::BasicGroupItemData::staticGet_ITEM_FIVE]]
        my jset itemSix [$request getParameter [::BasicGroupItemData::staticGet_ITEM_SIX]]
        my jset itemSeven [$request getParameter [::BasicGroupItemData::staticGet_ITEM_SEVEN]]
        my jset itemEight [$request getParameter [::BasicGroupItemData::staticGet_ITEM_EIGHT]]
        my jset itemNine [$request getParameter [::BasicGroupItemData::staticGet_ITEM_NINE]]
        my jset itemTen [$request getParameter [::BasicGroupItemData::staticGet_ITEM_TEN]]
        my jset timeEntered [$request getParameter [[::EntryData::getInstance] jget TIMECREATED]]
        my jset lastModified [$request getParameter [[::EntryData::getInstance] jget LASTMODIFIED]]
    }
    

    method getHashMap {} {
        set values [[::StdUtil::getInstance] createHashMap]
        $values put [[my jget basicItemData] jget ID] [my jget id]
        $values put [::BasicGroupItemData::staticGet_ITEM_ONE] [my jget itemOne]
        $values put [::BasicGroupItemData::staticGet_ITEM_TWO] [my jget itemTwo]
        $values put [::BasicGroupItemData::staticGet_ITEM_THREE] [my jget itemThree]
        $values put [::BasicGroupItemData::staticGet_ITEM_FOUR] [my jget itemFour]
        $values put [::BasicGroupItemData::staticGet_ITEM_FIVE] [my jget itemFive]
        $values put [::BasicGroupItemData::staticGet_ITEM_SIX] [my jget itemSix]
        $values put [::BasicGroupItemData::staticGet_ITEM_SEVEN] [my jget itemSeven]
        $values put [::BasicGroupItemData::staticGet_ITEM_EIGHT] [my jget itemEight]
        $values put [::BasicGroupItemData::staticGet_ITEM_NINE] [my jget itemNine]
        $values put [::BasicGroupItemData::staticGet_ITEM_TEN] [my jget itemTen]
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
            $values add [my jget itemOne]
            $values add [my jget itemTwo]
            $values add [my jget itemThree]
            $values add [my jget itemFour]
            $values add [my jget itemFive]
            $values add [my jget itemSix]
            $values add [my jget itemSeven]
            $values add [my jget itemEight]
            $values add [my jget itemNine]
            $values add [my jget itemTen]
            $values add $time
            $values add $time
            [[::BasicGroupItemsEntityFactory::getInstance] getBasicGroupItemsEntityInstance] insert $values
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
            [[::BasicGroupItemsEntityFactory::getInstance] getBasicGroupItemsEntityInstance] delete [my jget id]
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
            [[::BasicGroupItemsEntityFactory::getInstance] getBasicGroupItemsEntityInstance] update $values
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
jregisterclass {admin.taghelpers.BasicGroupItemsRequestHelper} ::BasicGroupItemsRequestHelper

namespace eval ::BasicGroupItemsRequestHelper {
}


