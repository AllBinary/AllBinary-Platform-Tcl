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
# package org.allbinary.business.user.commerce.inventory.item.download

if {[info object isa class ::DownloadableItemView]} {
    oo::define ::DownloadableItemView superclass ::JObject
} else {
oo::class create ::DownloadableItemView {
    superclass ::JObject
}
}

oo::define ::DownloadableItemView {
    method initDefaults_DownloadableItemView {} {
        my variable logUtil commonStrings downloadableItem
        set logUtil {}
        set commonStrings {}
        set downloadableItem {}
    }
    method initFields_DownloadableItemView {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        return
    }
    
    constructor {downloadableItem} {
        my initDefaults_DownloadableItemView
        next
        my initFields_DownloadableItemView
        my jset downloadableItem $downloadableItem
    }
    

    method toXmlNode {document} {
        my variable downloadableItem
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRODUCTSEARCHLOGGING]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "toXmlNode"
        }
        set hashMap [$downloadableItem toHashMap]
        set totalTime [junbox [$downloadableItem getValidTime] longValue]
        set calendar [::Calendar::getInstance]
        set year [$calendar get [::Calendar::staticGet_YEAR]]
        set month [$calendar get [::Calendar::staticGet_MONTH]]
        set day [$calendar get [::Calendar::staticGet_DAY_OF_MONTH]]
        set hour [$calendar get [::Calendar::staticGet_HOUR]]
        set minute [$calendar get [::Calendar::staticGet_MINUTE]]
        set second [$calendar get [::Calendar::staticGet_SECOND]]
        $calendar setTimeInMillis [jlong [expr {[$calendar getTimeInMillis] + $totalTime}]]
        set yearDelta [$calendar get [::Calendar::staticGet_YEAR]]
        set monthDelta [$calendar get [::Calendar::staticGet_MONTH]]
        set dayDelta [$calendar get [::Calendar::staticGet_DAY_OF_MONTH]]
        set hourDelta [$calendar get [::Calendar::staticGet_HOUR]]
        set minuteDelta [$calendar get [::Calendar::staticGet_MINUTE]]
        set secondDelta [$calendar get [::Calendar::staticGet_SECOND]]
        $hashMap put [::DownloadItemData::staticGet_VALID_TIME_YEARS] [jstr [jint [expr {$yearDelta - $year}]]]
        $hashMap put [::DownloadItemData::staticGet_VALID_TIME_MONTHS] [jstr [jint [expr {$monthDelta - $month}]]]
        $hashMap put [::DownloadItemData::staticGet_VALID_TIME_DAYS] [jstr [jint [expr {$dayDelta - $day}]]]
        $hashMap put [::DownloadItemData::staticGet_VALID_TIME_HOURS] [jstr [jint [expr {$hourDelta - $hour}]]]
        $hashMap put [::DownloadItemData::staticGet_VALID_TIME_MINUTES] [jstr [jint [expr {$minuteDelta - $minute}]]]
        $hashMap put [::DownloadItemData::staticGet_VALID_TIME_SECONDS] [jstr [jint [expr {$secondDelta - $second}]]]
        set keySet [$hashMap keySet]
        set node [$document createElement [::DownloadItemData::staticGet_NAME]]
        set stringUtil [::StringUtil::getInstance]
        set nameArray [$keySet toArray]
        set size [$nameArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set name [$nameArray get $index]
            set value [$hashMap get $name]
            set value [$stringUtil getNonNull $value]
            $node appendChild [::ModDomHelper::createNameValueNodes $document $name $value]
        }
        return $node
    }
    

    method toXmlDoc {} {
        return {}
    }
    

    method view {} {
        return {}
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemView} ::DownloadableItemView {::DomNodeInterface}

namespace eval ::DownloadableItemView {
}


