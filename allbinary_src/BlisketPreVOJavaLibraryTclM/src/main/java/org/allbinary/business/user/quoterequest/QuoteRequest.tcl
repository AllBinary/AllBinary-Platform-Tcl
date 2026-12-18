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
# package org.allbinary.business.user.quoterequest

if {[info object isa class ::QuoteRequest]} {
    oo::define ::QuoteRequest superclass ::JObject
} else {
oo::class create ::QuoteRequest {
    superclass ::JObject
}
}

oo::define ::QuoteRequest {
    method initDefaults_QuoteRequest {} {
        my variable logUtil commonStrings id userName projectInfo userComments budget timeFrame comments
        set logUtil {}
        set commonStrings {}
        set id {}
        set userName {}
        set projectInfo {}
        set userComments {}
        set budget {}
        set timeFrame {}
        set comments {}
    }
    method initFields_QuoteRequest {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_QuoteRequest
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs userName request
                lappend jctorCalls [list jctor_QuoteRequest_1 {*}$jctorArgs]
                next 
                my initFields_QuoteRequest
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs hashMap
                lappend jctorCalls [list jctor_QuoteRequest_2 {*}$jctorArgs]
                next 
                my initFields_QuoteRequest
                break
            }
            ::error "No matching QuoteRequest constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_QuoteRequest_1 {userName request} {
        set quoteRequestData [::QuoteRequestData::getInstance]
        my jset id [[::QuoteRequestIdGenerator new] getNext]
        my setUserName $userName
        my setProjectInfo [$request getParameter [$quoteRequestData jget PROJECT_INFO]]
        my setUserComments [$request getParameter [$quoteRequestData jget CUSTOMER_COMMENTS]]
        my setBudget [$request getParameter [$quoteRequestData jget BUDGET]]
        my setTimeFrame [$request getParameter [$quoteRequestData jget TIMEFRAME]]
        my setComments [$request getParameter [$quoteRequestData jget COMMENTS]]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPER]]} {
            [my jget logUtil] putF [string cat "Created with: " [jstr [my toHashMap]]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
    }
    
    method jctor_QuoteRequest_2 {hashMap} {
        set quoteRequestData [::QuoteRequestData::getInstance]
        my jset id [$hashMap get [$quoteRequestData jget ID]]
        my setUserName [$hashMap get [::UserData::staticGet_USERNAME]]
        my setProjectInfo [$hashMap get [$quoteRequestData jget PROJECT_INFO]]
        my setUserComments [$hashMap get [$quoteRequestData jget CUSTOMER_COMMENTS]]
        my setBudget [$hashMap get [$quoteRequestData jget BUDGET]]
        my setTimeFrame [$hashMap get [$quoteRequestData jget TIMEFRAME]]
        my setComments [$hashMap get [$quoteRequestData jget COMMENTS]]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPER]]} {
            [my jget logUtil] putF [string cat "Created with: " [jstr [my toHashMap]]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
    }
    

    method isValid {} {
        my variable userName projectInfo userComments budget timeFrame comments
        try {
            set valid true
            if {[expr {[expr {[expr {$userName eq {}}] || [expr {[string length $userName] < 4}]}] || [expr {[string length $userName] > 250}]}]} {
                set valid false
            }
            if {[expr {[expr {[expr {$projectInfo eq {}}] || [expr {[string length $projectInfo] < 0}]}] || [expr {[string length $projectInfo] > [::AbSqlData::staticGet_MAXBLOB]}]}]} {
                set valid false
            }
            if {[expr {[expr {[expr {$userComments eq {}}] || [expr {[string length $userComments] < 0}]}] || [expr {[string length $userComments] > [::AbSqlData::staticGet_MAXBLOB]}]}]} {
                set valid false
            }
            if {[expr {[expr {[expr {$budget eq {}}] || [expr {[string length $budget] < 0}]}] || [expr {[string length $budget] > [::AbSqlData::staticGet_MAXBLOB]}]}]} {
                set valid false
            }
            if {[expr {[expr {[expr {$timeFrame eq {}}] || [expr {[string length $timeFrame] < 0}]}] || [expr {[string length $timeFrame] > [::AbSqlData::staticGet_MAXBLOB]}]}]} {
                set valid false
            }
            if {[expr {[expr {[expr {$comments eq {}}] || [expr {[string length $comments] < 0}]}] || [expr {[string length $comments] > [::AbSqlData::staticGet_MAXBLOB]}]}]} {
                set valid false
            }
            return $valid
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put "Failed to validate form" [self] [[my jget commonStrings] jget IS_VALID] $e
            }
            return false
        }
    }
    

    method validationInfo {} {
        my variable userName projectInfo userComments budget timeFrame comments
        try {
            set stringBuffer [::StringMaker new]
            if {[expr {[expr {[expr {$userName eq {}}] || [expr {[string length $userName] < 4}]}] || [expr {[string length $userName] > 250}]}]} {
                $stringBuffer append "Please enter a User Name with more than 4 characters.<br>"
            }
            if {[expr {[expr {[expr {$projectInfo eq {}}] || [expr {[string length $projectInfo] < 0}]}] || [expr {[string length $projectInfo] > [::AbSqlData::staticGet_MAXBLOB]}]}]} {
                $stringBuffer append [string cat [string cat "Please enter Project Info with less than " [jstr [::AbSqlData::staticGet_MAXBLOB]]] " characters.<br>"]
            }
            if {[expr {[expr {[expr {$userComments eq {}}] || [expr {[string length $userComments] < 0}]}] || [expr {[string length $userComments] > [::AbSqlData::staticGet_MAXBLOB]}]}]} {
                $stringBuffer append [string cat [string cat "Please enter User Comments with less than " [jstr [::AbSqlData::staticGet_MAXBLOB]]] " characters.<br>"]
            }
            if {[expr {[expr {[expr {$budget eq {}}] || [expr {[string length $budget] < 0}]}] || [expr {[string length $budget] > [::AbSqlData::staticGet_MAXBLOB]}]}]} {
                $stringBuffer append [string cat [string cat "Please enter Budget with less than " [jstr [::AbSqlData::staticGet_MAXBLOB]]] " characters.<br>"]
            }
            if {[expr {[expr {[expr {$timeFrame eq {}}] || [expr {[string length $timeFrame] < 0}]}] || [expr {[string length $timeFrame] > [::AbSqlData::staticGet_MAXBLOB]}]}]} {
                $stringBuffer append [string cat [string cat "Please enter time frame with less than " [jstr [::AbSqlData::staticGet_MAXBLOB]]] " characters.<br>"]
            }
            if {[expr {[expr {[expr {$comments eq {}}] || [expr {[string length $comments] < 0}]}] || [expr {[string length $comments] > [::AbSqlData::staticGet_MAXBLOB]}]}]} {
                $stringBuffer append [string cat [string cat "Please enter comments with less than " [jstr [::AbSqlData::staticGet_MAXBLOB]]] " characters.<br>"]
            }
            return [jstr $stringBuffer]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put "Failed to generate validation error info" [self] "validationInfo()" $e
            }
            return "Error Validating Form"
        }
    }
    

    method toVector {} {
        set values [::BasicArrayListD new]
        $values add [my jget id]
        $values add [my jget userName]
        $values add [my jget projectInfo]
        $values add [my jget userComments]
        $values add [my jget budget]
        $values add [my jget timeFrame]
        $values add [my jget comments]
        set calendar [::Calendar::getInstance]
        set time [jstringfrom [jstr [$calendar getTimeInMillis]]]
        $values add $time
        $values add $time
        return $values
    }
    

    method toHashMap {} {
        set quoteRequestData [::QuoteRequestData::getInstance]
        set values [[::StdUtil::getInstance] createHashMap]
        $values put [::UserData::staticGet_USERNAME] [my jget userName]
        $values put [$quoteRequestData jget PROJECT_INFO] [my jget projectInfo]
        $values put [$quoteRequestData jget CUSTOMER_COMMENTS] [my jget userComments]
        $values put [$quoteRequestData jget BUDGET] [my jget budget]
        $values put [$quoteRequestData jget TIMEFRAME] [my jget timeFrame]
        $values put [$quoteRequestData jget COMMENTS] [my jget comments]
        set calendar [::Calendar::getInstance]
        set time [jstringfrom [jstr [$calendar getTimeInMillis]]]
        $values put [[::EntryData::getInstance] jget LASTMODIFIED] $time
        return $values
    }
    

    method setUserName {value} {
        my jset userName $value
    }
    

    method setProjectInfo {value} {
        my jset projectInfo $value
    }
    

    method setUserComments {value} {
        my jset userComments $value
    }
    

    method setBudget {value} {
        my jset budget $value
    }
    

    method setTimeFrame {value} {
        my jset timeFrame $value
    }
    

    method setComments {value} {
        my variable comments
        my jset comments $value
        set stringUtil [::StringUtil::getInstance]
        if {[expr {$comments eq {}}]} {
            my jset comments [$stringUtil jget EMPTY_STRING]
        }
    }
    

    method getUserName {} {
        return [my jget userName]
    }
    

    method getProjectInfo {} {
        return [my jget projectInfo]
    }
    

    method getUserComments {} {
        return [my jget userComments]
    }
    

    method getBudget {} {
        return [my jget budget]
    }
    

    method getTimeFrame {} {
        return [my jget timeFrame]
    }
    

    method getComments {} {
        return [my jget comments]
    }
}
jregisterclass {org.allbinary.business.user.quoterequest.QuoteRequest} ::QuoteRequest

namespace eval ::QuoteRequest {
}


