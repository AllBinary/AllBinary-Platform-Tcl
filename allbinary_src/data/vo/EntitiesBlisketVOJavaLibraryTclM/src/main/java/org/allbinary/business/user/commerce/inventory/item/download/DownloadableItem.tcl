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

if {[info object isa class ::DownloadableItem]} {
    oo::define ::DownloadableItem superclass ::JObject
} else {
oo::class create ::DownloadableItem {
    superclass ::JObject
}
}

oo::define ::DownloadableItem {
    method initDefaults_DownloadableItem {} {
        my variable id basicItemId enabled system platform specialName version changes licenseFile file size validTime retries
        set id {}
        set basicItemId {}
        set enabled {}
        set system {}
        set platform {}
        set specialName {}
        set version {}
        set changes {}
        set licenseFile {}
        set file {}
        set size {}
        set validTime {}
        set retries {}
    }
    method initFields_DownloadableItem {} {
        
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_DownloadableItem
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {String}]} {
                lassign $jctorArgs id
                lappend jctorCalls [list jctor_DownloadableItem_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HashMap}]} {
                lassign $jctorArgs hashMap
                lappend jctorCalls [list jctor_DownloadableItem_2 {*}$jctorArgs]
                next 
                break
            }
            ::error "No matching DownloadableItem constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_DownloadableItem_1 {id} {
        set EMPTY_STRING [[::StringUtil::getInstance] jget EMPTY_STRING]
        my jset id [[::ProductIdGenerator new] getNext]
        my jset basicItemId $id
        my jset enabled [[::EntryData::getInstance] jget YES]
        my jset system "Java"
        my jset platform "Android"
        my jset specialName $EMPTY_STRING
        my jset version $EMPTY_STRING
        my jset changes $EMPTY_STRING
        my jset licenseFile $EMPTY_STRING
        my jset file $EMPTY_STRING
        my jset size [jstr 0]
        my jset validTime [jstr 0]
        my jset retries $EMPTY_STRING
    }
    
    method jctor_DownloadableItem_2 {hashMap} {
        my jset id [$hashMap get [::DownloadItemData::staticGet_ID]]
        my jset basicItemId [$hashMap get [[::BasicItemData::getInstance] jget ID]]
        my jset enabled [$hashMap get [[::EntryData::getInstance] jget ENABLE]]
        my jset system [$hashMap get [::DownloadItemData::staticGet_SYSTEM]]
        my jset platform [$hashMap get [::DownloadItemData::staticGet_PLATFORM]]
        my jset specialName [$hashMap get [::DownloadItemData::staticGet_SPECIAL_NAME]]
        my jset version [$hashMap get [::DownloadItemData::staticGet_VERSION]]
        my jset changes [$hashMap get [::DownloadItemData::staticGet_CHANGES]]
        my jset licenseFile [$hashMap get [::DownloadItemData::staticGet_LICENSE_FILE]]
        my jset file [$hashMap get [::DownloadItemData::staticGet_FILE]]
        set value [$hashMap get [::DownloadItemData::staticGet_SIZE]]
        if {[expr {![[::StringValidationUtil::getInstance] isEmpty $value]}]} {
            my jset size [jstr $value]
        } else {
            my jset size 0
        }
        set validTime [$hashMap get [::DownloadItemData::staticGet_VALID_TIME]]
        if {[expr {![[::StringValidationUtil::getInstance] isEmpty $validTime]}]} {
            my jset validTime [jstr $validTime]
        } else {
            set totalYears [$hashMap get [::DownloadItemData::staticGet_VALID_TIME_YEARS]]
            set totalMonths [$hashMap get [::DownloadItemData::staticGet_VALID_TIME_MONTHS]]
            set totalDays [$hashMap get [::DownloadItemData::staticGet_VALID_TIME_DAYS]]
            set totalHours [$hashMap get [::DownloadItemData::staticGet_VALID_TIME_HOURS]]
            set totalMinutes [$hashMap get [::DownloadItemData::staticGet_VALID_TIME_MINUTES]]
            set totalSeconds [$hashMap get [::DownloadItemData::staticGet_VALID_TIME_SECONDS]]
            set totalTime [[::TimeUtil::getInstance] getTotalTime $totalYears $totalMonths $totalDays $totalHours $totalMinutes $totalSeconds]
            my jset validTime $totalTime
        }
        my jset retries [$hashMap get [::DownloadItemData::staticGet_RETRIES]]
    }
    

    method toVector {} {
        set calendar [::Calendar::getInstance]
        set time [jstr [$calendar getTimeInMillis]]
        set values [::BasicArrayListD new]
        $values add [my getId]
        $values add [my jget basicItemId]
        $values add [my jget enabled]
        $values add [my getSpecialName]
        $values add [my getVersion]
        $values add [my getChanges]
        $values add [my getSystem]
        $values add [my getPlatform]
        $values add [my getLicenseFile]
        $values add [my getFile]
        $values add [jstr [my getSize]]
        $values add [jstr [my getValidTime]]
        $values add [my getRetries]
        $values add $time
        $values add $time
        return $values
    }
    

    method toHashMap {} {
        set values [[::StdUtil::getInstance] createHashMap]
        $values put [::DownloadItemData::staticGet_ID] [my getId]
        $values put [[::BasicItemData::getInstance] jget ID] [my jget basicItemId]
        $values put [[::EntryData::getInstance] jget ENABLE] [my jget enabled]
        $values put [::DownloadItemData::staticGet_SYSTEM] [my getSystem]
        $values put [::DownloadItemData::staticGet_PLATFORM] [my getPlatform]
        $values put [::DownloadItemData::staticGet_SPECIAL_NAME] [my getSpecialName]
        $values put [::DownloadItemData::staticGet_VERSION] [my getVersion]
        $values put [::DownloadItemData::staticGet_CHANGES] [my getChanges]
        $values put [::DownloadItemData::staticGet_LICENSE_FILE] [my getLicenseFile]
        $values put [::DownloadItemData::staticGet_FILE] [my getFile]
        $values put [::DownloadItemData::staticGet_SIZE] [jstr [my getSize]]
        $values put [::DownloadItemData::staticGet_VALID_TIME] [jstr [my getValidTime]]
        $values put [::DownloadItemData::staticGet_RETRIES] [my getRetries]
        set calendar [::Calendar::getInstance]
        set time [jstringfrom [jstr [$calendar getTimeInMillis]]]
        $values put [[::EntryData::getInstance] jget LASTMODIFIED] $time
        return $values
    }
    

    method getId {} {
        return [my jget id]
    }
    

    method getSystem {} {
        return [my jget system]
    }
    

    method getPlatform {} {
        return [my jget platform]
    }
    

    method getSpecialName {} {
        return [my jget specialName]
    }
    

    method getVersion {} {
        return [my jget version]
    }
    

    method getChanges {} {
        return [my jget changes]
    }
    

    method getLicenseFile {} {
        return [my jget licenseFile]
    }
    

    method getFile {} {
        return [my jget file]
    }
    

    method getSize {} {
        return [my jget size]
    }
    

    method getValidTime {} {
        return [my jget validTime]
    }
    

    method getRetries {} {
        return [my jget retries]
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem} ::DownloadableItem

namespace eval ::DownloadableItem {
}


