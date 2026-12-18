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
# package views.admin.inventory
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::InventoryItemView]} {
    oo::define ::InventoryItemView superclass ::HttpStoreComponentView
} else {
oo::class create ::InventoryItemView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::InventoryItemView {
    method initDefaults_InventoryItemView {} {
        my variable logUtil basicItemData request imageFileName mediaData itemInterface downloadableItemVector requestHashMap
        set logUtil {}
        set basicItemData {}
        set request {}
        set imageFileName {}
        set mediaData {}
        set itemInterface {}
        set downloadableItemVector {}
        set requestHashMap {}
    }
    method initFields_InventoryItemView {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset basicItemData [::BasicItemData::getInstance]
        
        
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_InventoryItemView
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs transformInfoInterface
                lappend jctorCalls [list jctor_InventoryItemView_1 {*}$jctorArgs]
                next $transformInfoInterface
                my initFields_InventoryItemView
                break
            }
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs transformInfoInterface empty
                lappend jctorCalls [list jctor_InventoryItemView_2 {*}$jctorArgs]
                next $transformInfoInterface
                my initFields_InventoryItemView
                break
            }
            ::error "No matching InventoryItemView constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_InventoryItemView_1 {transformInfoInterface} {
        
        my jset request [[my getPageContext] getRequest]
        my getFormData
    }
    
    method jctor_InventoryItemView_2 {transformInfoInterface empty} {
        
        my jset request [[my getPageContext] getRequest]
    }
    

    method getTypeId {} {
        return [::InventoryItemView::staticGet_TYPE_ID]
    }
    
    method getFormData {args} {
        if {[llength $args] == 0} {
        my variable imageFileName mediaData
        my setRequestHashMap [[::MultipartRequestParams new [my jget request]] toHashMap]
        set imageFileItemObject [[my getRequestHashMap] get [[my jget basicItemData] jget IMAGE]]
        if {[[::HttpFileUploadUtil::getInstance] isValid $imageFileItemObject]} {
            set fileItem $imageFileItemObject
            if {[expr {[expr {$fileItem ne {}}] && [expr {[$fileItem getSize] > 1}]}]} {
                my jset imageFileName [[::HttpRequestUtil::getInstance] generateFileName [$fileItem getName]]
                set pathData [::AbPathData::getInstance]
                set pathUtil [::PathUtil::getInstance]
                my jset mediaData [::MediaData::get [$pathData getExtension $imageFileName]]
                my jset imageFileName [$pathUtil getWithoutExtension $imageFileName]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                    set stringBuffer [::StringMaker new]
                    $stringBuffer append "Uploaded File Data: "
                    $stringBuffer append $imageFileName
                    $stringBuffer append " Extension: "
                    $stringBuffer append [$mediaData getName]
                    [my jget logUtil] putF [jstr $stringBuffer] [self] "getFormData()"
                }
            }
        }
        my jset itemInterface [::BasicItem new [my getRequestHashMap]]
            return
        }
        return [next {*}$args]
    }
    

    method addDomNodeInterfaces {} {
        my variable downloadableItemVector
        set vector [::BasicArrayListD new]
        set downloadableItem {}
        set size [$downloadableItemVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set downloadableItem [$downloadableItemVector get $index]
            $vector add [::DownloadableItemView new $downloadableItem]
        }
        my addDomNodeInterface [::BasicItemView new [my jget itemInterface] $vector]
    }
    

    method getItemInterface {} {
        return [my jget itemInterface]
    }
    

    method view {} {
        try {
            my addDomNodeInterfaces
            return [my [jsupermethod [self class] view]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            ::error $e
        }
    }
    

    method processImageFiles {} {
        my variable basicItemData itemInterface
        set set [[my getRequestHashMap] keySet]
        set fieldNameArray [$set toArray]
        set size [$fieldNameArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set fieldName [$fieldNameArray get $index]
            if {[expr {[jcompareto $fieldName [$basicItemData jget IMAGE]] == 0}]} {
                set storeFrontInterface [::StoreFrontFactory::getInstance [[my getWeblisketSession] getStoreName]]
                set inventoryUploadMediaUtil [::InventoryUploadMediaUtil new $storeFrontInterface $itemInterface]
                set fileItem [[my getRequestHashMap] get [$basicItemData jget IMAGE]]
                my jset itemInterface [$inventoryUploadMediaUtil saveFiles [$fileItem get] [my jget imageFileName] [my jget mediaData]]
            }
        }
    }
    

    method setRequestHashMap {requestHashMap} {
        my jset requestHashMap $requestHashMap
    }
    

    method getRequestHashMap {} {
        return [my jget requestHashMap]
    }
}
jregisterclass {views.admin.inventory.InventoryItemView} ::InventoryItemView {::RequestMapInterface}

namespace eval ::InventoryItemView {
    variable TYPE_IDValue {}
    variable TYPE_IDSet 0
    proc staticGet_TYPE_ID {} {
        variable TYPE_IDValue
        variable TYPE_IDSet
        if {!$TYPE_IDSet} {
            set TYPE_IDSet 1
            set TYPE_IDValue 10
        }
        return $TYPE_IDValue
    }
    proc staticSet_TYPE_ID {value} {
        variable TYPE_IDValue
        variable TYPE_IDSet
        set TYPE_IDSet 1
        set TYPE_IDValue $value
    }
}


