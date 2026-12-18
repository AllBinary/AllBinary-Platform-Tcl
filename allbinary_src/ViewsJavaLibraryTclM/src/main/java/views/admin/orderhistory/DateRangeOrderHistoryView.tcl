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
# package views.admin.orderhistory
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::DateRangeOrderHistoryView]} {
    oo::define ::DateRangeOrderHistoryView superclass ::HttpStoreComponentView
} else {
oo::class create ::DateRangeOrderHistoryView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::DateRangeOrderHistoryView {
    method initDefaults_DateRangeOrderHistoryView {} {
        my variable logUtil VIEWALLORDERS VIEWORDERSINLASTHOUR VIEWORDERSINLASTDAY VIEWORDERSINLASTWEEK VIEWORDERSINLAST30DAYS request shipped partiallyShipped processing preprocessing cancelled dateType toDate fromDate fromYear fromMonth fromDay fromHour toYear toMonth toDay toHour command ON MAXLEN
        set logUtil {}
        set VIEWALLORDERS {}
        set VIEWORDERSINLASTHOUR {}
        set VIEWORDERSINLASTDAY {}
        set VIEWORDERSINLASTWEEK {}
        set VIEWORDERSINLAST30DAYS {}
        set request {}
        set shipped {}
        set partiallyShipped {}
        set processing {}
        set preprocessing {}
        set cancelled {}
        set dateType {}
        set toDate {}
        set fromDate {}
        set fromYear {}
        set fromMonth {}
        set fromDay {}
        set fromHour {}
        set toYear {}
        set toMonth {}
        set toDay {}
        set toHour {}
        set command {}
        set ON {}
        set MAXLEN 0
    }
    method initFields_DateRangeOrderHistoryView {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset VIEWALLORDERS "View All"
        my jset VIEWORDERSINLASTHOUR "Last Hour"
        my jset VIEWORDERSINLASTDAY "Last Day"
        my jset VIEWORDERSINLASTWEEK "Last Week"
        my jset VIEWORDERSINLAST30DAYS "30 Days"
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        my jset ON "on"
        my jset MAXLEN 15
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_DateRangeOrderHistoryView
        next $transformInfoInterface
        my initFields_DateRangeOrderHistoryView
        my jset request [[my getPageContext] getRequest]
        my getFormData
    }
    

    method getFormData {} {
        my variable request
        my jset dateType [$request getParameter [::OrderHistoryData::staticGet_DATETYPE]]
        my jset preprocessing [$request getParameter [::OrderHistoryData::staticGet_PREPROCESSINGNAME]]
        my jset shipped [$request getParameter [::OrderHistoryData::staticGet_SHIPPEDNAME]]
        my jset partiallyShipped [$request getParameter [::OrderHistoryData::staticGet_PARTIALLYSHIPPEDNAME]]
        my jset processing [$request getParameter [::OrderHistoryData::staticGet_PROCESSINGNAME]]
        my jset cancelled [$request getParameter [::OrderHistoryData::staticGet_CANCELLEDNAME]]
        my jset fromYear [$request getParameter [::OrderHistoryData::staticGet_FROMYEAR]]
        my jset fromMonth [$request getParameter [::OrderHistoryData::staticGet_FROMMONTH]]
        my jset fromDay [$request getParameter [::OrderHistoryData::staticGet_FROMDAY]]
        my jset fromHour [$request getParameter [::OrderHistoryData::staticGet_FROMHOUR]]
        my jset toYear [$request getParameter [::OrderHistoryData::staticGet_TOYEAR]]
        my jset toMonth [$request getParameter [::OrderHistoryData::staticGet_TOMONTH]]
        my jset toDay [$request getParameter [::OrderHistoryData::staticGet_TODAY]]
        my jset toHour [$request getParameter [::OrderHistoryData::staticGet_TOHOUR]]
        my jset command [$request getParameter [::GLOBALS2::staticGet_ADMINCOMMAND]]
    }
    

    method addDomNodeInterfaces {} {
        my addDomNodeInterface [self]
    }
    

    method view {} {
        try {
            my addDomNodeInterfaces
            return [my [jsupermethod [self class] view]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            ::error $e
        }
    }
    

    method toXmlNode {document} {
        my variable logUtil shipped partiallyShipped processing preprocessing cancelled toDate fromDate ON
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Attempt to View orders in (fromDate="
                $stringBuffer append $fromDate
                $stringBuffer append ",toDate="
                $stringBuffer append $toDate
                $stringBuffer append ") and status"
                $logUtil putF [jstr $stringBuffer] [self] "view"
            }
            set node [$document createElement [::OrderData::staticGet_ORDERS]]
            if {[expr {[expr {$preprocessing ne {}}] && [expr {[jcompareto $preprocessing $ON] == 0}]}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF "Adding Preprocessing Orders" [self] "toXmlNode"
                }
                set orderHistoryVector [[::OrderHistoryEntityFactory::getInstance] getOrders [::OrderHistoryData::staticGet_PREPROCESSING] $fromDate $toDate]
                set size [$orderHistoryVector size]
                for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                    set orderHistory [$orderHistoryVector get $index]
                    $node appendChild [$orderHistory toXmlNode $document]
                }
            }
            if {[expr {[expr {$shipped ne {}}] && [expr {[jcompareto $shipped $ON] == 0}]}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF "Adding Shipped Orders" [self] "toXmlNode"
                }
                set orderHistoryVector [[::OrderHistoryEntityFactory::getInstance] getOrders [::OrderHistoryData::staticGet_SHIPPED] $fromDate $toDate]
                set size [$orderHistoryVector size]
                for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                    set orderHistory [$orderHistoryVector get $index]
                    $node appendChild [$orderHistory toXmlNode $document]
                }
            }
            if {[expr {[expr {$partiallyShipped ne {}}] && [expr {[jcompareto $partiallyShipped $ON] == 0}]}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF "Adding Partially Shipped Orders" [self] "toDomNode"
                }
                set orderHistoryVector [[::OrderHistoryEntityFactory::getInstance] getOrders [::OrderHistoryData::staticGet_PARTIALLYSHIPPED] $fromDate $toDate]
                set size [$orderHistoryVector size]
                for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                    set orderHistory [$orderHistoryVector get $index]
                    $node appendChild [$orderHistory toXmlNode $document]
                }
            }
            if {[expr {[expr {$processing ne {}}] && [expr {[jcompareto $processing $ON] == 0}]}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF "Adding Processing Orders" [self] "toXmlNode"
                }
                set orderHistoryVector [[::OrderHistoryEntityFactory::getInstance] getOrders [::OrderHistoryData::staticGet_PROCESSING] $fromDate $toDate]
                set size [$orderHistoryVector size]
                for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                    set orderHistory [$orderHistoryVector get $index]
                    $node appendChild [$orderHistory toXmlNode $document]
                }
            }
            if {[expr {[expr {$cancelled ne {}}] && [expr {[jcompareto $cancelled $ON] == 0}]}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF "Adding Cancelled Orders" [self] "view"
                }
                set orderHistoryVector [[::OrderHistoryEntityFactory::getInstance] getOrders [::OrderHistoryData::staticGet_CANCELLED] $fromDate $toDate]
                set size [$orderHistoryVector size]
                for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                    set orderHistory [$orderHistoryVector get $index]
                    $node appendChild [$orderHistory toXmlNode $document]
                }
            }
            $node appendChild [::ModDomHelper::createNameValueNodes $document [::OrderHistoryData::staticGet_PREPROCESSINGNAME] [::OrderHistoryData::staticGet_PREPROCESSING]]
            $node appendChild [::ModDomHelper::createNameValueNodes $document [::OrderHistoryData::staticGet_PROCESSINGNAME] [::OrderHistoryData::staticGet_PROCESSING]]
            $node appendChild [::ModDomHelper::createNameValueNodes $document [::OrderHistoryData::staticGet_CANCELLEDNAME] [::OrderHistoryData::staticGet_CANCELLED]]
            $node appendChild [::ModDomHelper::createNameValueNodes $document [::OrderHistoryData::staticGet_PARTIALLYSHIPPEDNAME] [::OrderHistoryData::staticGet_PARTIALLYSHIPPED]]
            $node appendChild [::ModDomHelper::createNameValueNodes $document [::OrderHistoryData::staticGet_SHIPPEDNAME] [::OrderHistoryData::staticGet_SHIPPED]]
            $node appendChild [::ModDomHelper::createNameValueNodes $document [::GLOBALS2::staticGet_VIEWNAME] [::GLOBALS2::staticGet_VIEW]]
            return $node
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget XSLLOGGINGERROR]]} {
                $logUtil put [[my jget commonStrings] jget FAILURE] [self] "toXmlNode" $e
            }
            return {}
        }
    }
    

    method isValid {} {
        my variable logUtil dateType toDate fromDate command MAXLEN
        try {
            set isValid true
            if {[expr {[expr {$dateType eq {}}] || [expr {[expr {[jcompareto $dateType [::OrderHistoryData::staticGet_TYPELONG]] != 0}] && [expr {[jcompareto $dateType [::OrderHistoryData::staticGet_TYPECAESAR]] != 0}]}]}]} {
                set isValid false
            }
            if {[expr {$dateType ne {}}]} {
                if {[expr {[jcompareto $dateType [::OrderHistoryData::staticGet_TYPELONG]] == 0}]} {
                    set calendar [::Calendar::getInstance]
                    set currentTime [$calendar getTimeInMillis]
                    set rangeDate [[::StringUtil::getInstance] jget EMPTY_STRING]
                    if {[expr {[jcompareto $command [my jget VIEWORDERSINLASTHOUR]] == 0}]} {
                        set oneHour [jlong [expr {[jlong [expr {60 * 60}]] * 1000}]]
                        set rangeDate [jstr $oneHour]
                    } elseif {[expr {[jcompareto $command [my jget VIEWORDERSINLASTDAY]] == 0}]} {
                        set oneDay [jlong [expr {[jlong [expr {[jlong [expr {24 * 60}]] * 60}]] * 1000}]]
                        set rangeDate [jstr $oneDay]
                    } elseif {[expr {[jcompareto $command [my jget VIEWORDERSINLASTWEEK]] == 0}]} {
                        set oneWeek [jlong [expr {[jlong [expr {[jlong [expr {[jlong [expr {7 * 24}]] * 60}]] * 60}]] * 1000}]]
                        set rangeDate [jstr $oneWeek]
                    } elseif {[expr {[jcompareto $command [my jget VIEWORDERSINLAST30DAYS]] == 0}]} {
                        set thirtyDays [jlong [expr {[jlong [expr {[jlong [expr {[jlong [expr {30 * 24}]] * 60}]] * 60}]] * 1000}]]
                        set rangeDate [jstr $thirtyDays]
                    } elseif {[expr {[jcompareto $command [my jget VIEWALLORDERS]] == 0}]} {
                        set rangeDate [jstr $currentTime]
                    }
                    set rangeDateLong [junbox $rangeDate longValue]
                    my jset fromDate [jstr [jlong [expr {$currentTime - $rangeDateLong}]]]
                    set time [jstringfrom [jstr $currentTime]]
                    my jset toDate $time
                } elseif {[expr {[jcompareto $dateType [::OrderHistoryData::staticGet_TYPECAESAR]] == 0}]} {
                    set calendar [::Calendar::getInstance]
                    [::TimeUtil::getInstance] setCalendar $calendar [my jget fromYear] [my jget fromMonth] [my jget fromDay] [my jget fromHour]
                    my jset fromDate [jstr [$calendar getTimeInMillis]]
                    [::TimeUtil::getInstance] setCalendar $calendar [my jget toYear] [my jget toMonth] [my jget toDay] [my jget toHour]
                    my jset toDate [jstr [$calendar getTimeInMillis]]
                }
                if {[expr {[[::StringValidationUtil::getInstance] isEmpty $toDate] || [expr {[string length $toDate] > $MAXLEN}]}]} {
                    set isValid false
                }
                if {[expr {[[::StringValidationUtil::getInstance] isEmpty $fromDate] || [expr {[string length $fromDate] > $MAXLEN}]}]} {
                    set isValid false
                }
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Attempt to View orders in (fromDate="
                $stringBuffer append $fromDate
                $stringBuffer append ",toDate="
                $stringBuffer append $toDate
                $stringBuffer append ")"
                $logUtil putF [jstr $stringBuffer] [self] [[my jget commonStrings] jget IS_VALID]
            }
            return $isValid
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil put "Exception in validation" [self] [[my jget commonStrings] jget IS_VALID] $e
            }
            return false
        }
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
    

    method validationInfo {} {
        my variable dateType toDate fromDate MAXLEN
        try {
            set result [::StringMaker new]
            if {[expr {[expr {$dateType eq {}}] || [expr {[expr {[jcompareto $dateType [::OrderHistoryData::staticGet_TYPELONG]] != 0}] && [expr {[jcompareto $dateType [::OrderHistoryData::staticGet_TYPECAESAR]] != 0}]}]}]} {
                $result append "DATETYPE not recognized"
            }
            if {[expr {[[::StringValidationUtil::getInstance] isEmpty $toDate] || [expr {[string length $toDate] > $MAXLEN}]}]} {
                $result append "Invalid To Date"
            }
            if {[expr {[[::StringValidationUtil::getInstance] isEmpty $fromDate] || [expr {[string length $fromDate] > $MAXLEN}]}]} {
                $result append "Invalid From Date"
            }
            return [jstr $result]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put "Failed to generate validation error info" [self] "validationInfo()" $e
            }
            return "Error Getting Validation Info"
        }
    }
    

    method getTransformInfoInterface {} {
        return [my [jsupermethod [self class] getTransformInfoInterface]]
    }
}
jregisterclass {views.admin.orderhistory.DateRangeOrderHistoryView} ::DateRangeOrderHistoryView {::ValidationComponentInterface ::DomNodeInterface}

namespace eval ::DateRangeOrderHistoryView {
}


