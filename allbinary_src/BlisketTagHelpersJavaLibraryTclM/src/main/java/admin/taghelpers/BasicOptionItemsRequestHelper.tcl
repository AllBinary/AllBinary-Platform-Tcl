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

if {[info object isa class ::BasicOptionItemsRequestHelper]} {
    oo::define ::BasicOptionItemsRequestHelper superclass ::ModifyTable
} else {
oo::class create ::BasicOptionItemsRequestHelper {
    superclass ::ModifyTable
}
}

oo::define ::BasicOptionItemsRequestHelper {
    method initDefaults_BasicOptionItemsRequestHelper {} {
        my variable logUtil basicItemData request id optionOneTitle defaultOptionItem defaultOptionValue optionItem optionValue timeEntered lastModified
        set logUtil {}
        set basicItemData {}
        set request {}
        set id {}
        set optionOneTitle {}
        set defaultOptionItem {}
        set defaultOptionValue {}
        set optionItem {}
        set optionValue {}
        set timeEntered {}
        set lastModified {}
    }
    method initFields_BasicOptionItemsRequestHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset basicItemData [::BasicItemData::getInstance]
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_BasicOptionItemsRequestHelper
        next
        my initFields_BasicOptionItemsRequestHelper
        my jset request [$pageContext getRequest]
        my getFormData
    }
    

    method getFormData {} {
        my variable request optionItem optionValue
        my jset optionItem [::BasicArrayListD new]
        my jset optionValue [::BasicArrayListD new]
        my jset id [$request getParameter [[my jget basicItemData] jget ID]]
        my jset optionOneTitle [$request getParameter [::BasicOptionItemData::staticGet_OPTION_ONE_TITLE]]
        my jset defaultOptionItem [$request getParameter [::BasicOptionItemData::staticGet_DEFAULT_OPTION_ITEM]]
        my jset defaultOptionValue [$request getParameter [::BasicOptionItemData::staticGet_DEFAULT_OPTION_VALUE]]
        $optionItem add [$request getParameter [::BasicOptionItemData::staticGet_OPTION_ONE_ONE_ITEM]]
        $optionValue add [$request getParameter [::BasicOptionItemData::staticGet_OPTION_ONE_ONE_VALUE]]
        $optionItem add [$request getParameter [::BasicOptionItemData::staticGet_OPTION_ONE_TWO_ITEM]]
        $optionValue add [$request getParameter [::BasicOptionItemData::staticGet_OPTION_ONE_TWO_VALUE]]
        $optionItem add [$request getParameter [::BasicOptionItemData::staticGet_OPTION_ONE_THREE_ITEM]]
        $optionValue add [$request getParameter [::BasicOptionItemData::staticGet_OPTION_ONE_THREE_VALUE]]
        $optionItem add [$request getParameter [::BasicOptionItemData::staticGet_OPTION_ONE_FOUR_ITEM]]
        $optionValue add [$request getParameter [::BasicOptionItemData::staticGet_OPTION_ONE_FOUR_VALUE]]
        $optionItem add [$request getParameter [::BasicOptionItemData::staticGet_OPTION_ONE_FIVE_ITEM]]
        $optionValue add [$request getParameter [::BasicOptionItemData::staticGet_OPTION_ONE_FIVE_VALUE]]
        $optionItem add [$request getParameter [::BasicOptionItemData::staticGet_OPTION_ONE_SIX_ITEM]]
        $optionValue add [$request getParameter [::BasicOptionItemData::staticGet_OPTION_ONE_SIX_VALUE]]
        $optionItem add [$request getParameter [::BasicOptionItemData::staticGet_OPTION_ONE_SEVEN_ITEM]]
        $optionValue add [$request getParameter [::BasicOptionItemData::staticGet_OPTION_ONE_SEVEN_VALUE]]
        $optionItem add [$request getParameter [::BasicOptionItemData::staticGet_OPTION_ONE_EIGHT_ITEM]]
        $optionValue add [$request getParameter [::BasicOptionItemData::staticGet_OPTION_ONE_EIGHT_VALUE]]
        $optionItem add [$request getParameter [::BasicOptionItemData::staticGet_OPTION_ONE_NINE_ITEM]]
        $optionValue add [$request getParameter [::BasicOptionItemData::staticGet_OPTION_ONE_NINE_VALUE]]
        my jset timeEntered [$request getParameter [[::EntryData::getInstance] jget TIMECREATED]]
        my jset lastModified [$request getParameter [[::EntryData::getInstance] jget LASTMODIFIED]]
    }
    

    method getHashMap {} {
        my variable optionItem optionValue
        set values [[::StdUtil::getInstance] createHashMap]
        $values put [[my jget basicItemData] jget ID] [my jget id]
        $values put [::BasicOptionItemData::staticGet_OPTION_ONE_ONE_ITEM] [$optionItem get 0]
        $values put [::BasicOptionItemData::staticGet_OPTION_ONE_ONE_VALUE] [$optionValue get 0]
        $values put [::BasicOptionItemData::staticGet_OPTION_ONE_TWO_ITEM] [$optionItem get 1]
        $values put [::BasicOptionItemData::staticGet_OPTION_ONE_TWO_VALUE] [$optionValue get 1]
        $values put [::BasicOptionItemData::staticGet_OPTION_ONE_THREE_ITEM] [$optionItem get 2]
        $values put [::BasicOptionItemData::staticGet_OPTION_ONE_THREE_VALUE] [$optionValue get 2]
        $values put [::BasicOptionItemData::staticGet_OPTION_ONE_FOUR_ITEM] [$optionItem get 3]
        $values put [::BasicOptionItemData::staticGet_OPTION_ONE_FOUR_VALUE] [$optionValue get 3]
        $values put [::BasicOptionItemData::staticGet_OPTION_ONE_FIVE_ITEM] [$optionItem get 4]
        $values put [::BasicOptionItemData::staticGet_OPTION_ONE_FIVE_VALUE] [$optionValue get 4]
        $values put [::BasicOptionItemData::staticGet_OPTION_ONE_SIX_ITEM] [$optionItem get 5]
        $values put [::BasicOptionItemData::staticGet_OPTION_ONE_SIX_VALUE] [$optionValue get 5]
        $values put [::BasicOptionItemData::staticGet_OPTION_ONE_SEVEN_ITEM] [$optionItem get 6]
        $values put [::BasicOptionItemData::staticGet_OPTION_ONE_SEVEN_VALUE] [$optionValue get 6]
        $values put [::BasicOptionItemData::staticGet_OPTION_ONE_EIGHT_ITEM] [$optionItem get 7]
        $values put [::BasicOptionItemData::staticGet_OPTION_ONE_EIGHT_VALUE] [$optionValue get 7]
        $values put [::BasicOptionItemData::staticGet_OPTION_ONE_NINE_ITEM] [$optionItem get 8]
        $values put [::BasicOptionItemData::staticGet_OPTION_ONE_NINE_VALUE] [$optionValue get 8]
        set calendar [::Calendar::getInstance]
        set time [jstringfrom [jstr [$calendar getTimeInMillis]]]
        $values put [[::EntryData::getInstance] jget LASTMODIFIED] $time
        return $values
    }
    
    method insert {args} {
        if {[llength $args] == 0} {
        my variable logUtil id optionValue
        try {
            set calendar [::Calendar::getInstance]
            set time [jstringfrom [jstr [$calendar getTimeInMillis]]]
            set values [::BasicArrayListD new]
            $values add $id
            set size [$optionValue size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                $values add [$optionValue get $index]
                $values add [[my jget optionItem] get $index]
            }
            $values add $time
            $values add $time
            [[::BasicOptionItemsEntityFactory::getInstance] getBasicOptionItemsEntityInstance] insert $values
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
            [[::BasicOptionItemsEntityFactory::getInstance] getBasicOptionItemsEntityInstance] delete [my jget id]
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
            [[::BasicOptionItemsEntityFactory::getInstance] getBasicOptionItemsEntityInstance] update $values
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
jregisterclass {admin.taghelpers.BasicOptionItemsRequestHelper} ::BasicOptionItemsRequestHelper

namespace eval ::BasicOptionItemsRequestHelper {
}


