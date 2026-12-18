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
# package views.admin.inventory.download
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::DownloadableInventoryItemView]} {
    oo::define ::DownloadableInventoryItemView superclass ::HttpStoreComponentView
} else {
oo::class create ::DownloadableInventoryItemView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::DownloadableInventoryItemView {
    method initDefaults_DownloadableInventoryItemView {} {
        my variable logUtil basicItemData request id itemInterface downloadableItem requestHashMap
        set logUtil {}
        set basicItemData {}
        set request {}
        set id {}
        set itemInterface {}
        set downloadableItem {}
        set requestHashMap {}
    }
    method initFields_DownloadableInventoryItemView {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset basicItemData [::BasicItemData::getInstance]
        
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_DownloadableInventoryItemView
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs transformInfoInterface
                lappend jctorCalls [list jctor_DownloadableInventoryItemView_1 {*}$jctorArgs]
                next $transformInfoInterface
                my initFields_DownloadableInventoryItemView
                break
            }
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs transformInfoInterface empty
                lappend jctorCalls [list jctor_DownloadableInventoryItemView_2 {*}$jctorArgs]
                next $transformInfoInterface
                my initFields_DownloadableInventoryItemView
                break
            }
            ::error "No matching DownloadableInventoryItemView constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_DownloadableInventoryItemView_1 {transformInfoInterface} {
        
        my jset request [[my getPageContext] getRequest]
        my getFormData
    }
    
    method jctor_DownloadableInventoryItemView_2 {transformInfoInterface empty} {
        
        my jset request [[my getPageContext] getRequest]
    }
    

    method getTypeId {} {
        return [::DownloadableInventoryItemView::staticGet_TYPE_ID]
    }
    
    method getFormData {args} {
        if {[llength $args] == 0} {
        my setRequestHashMap [[::MultipartRequestParams new [my jget request]] toHashMap]
        my jset id [[my getRequestHashMap] get [[my jget basicItemData] jget ID]]
            return
        }
        return [next {*}$args]
    }
    

    method addDomNodeInterfaces {} {
        my variable downloadableItem
        set vector [::BasicArrayListD new]
        if {[expr {$downloadableItem ne {}}]} {
            $vector add [::DownloadableItemView new $downloadableItem]
        }
        my addDomNodeInterface [::BasicItemView new [my jget itemInterface] $vector]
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
    

    method processFile {fileItem} {
        my variable logUtil
        set fileName [$fileItem getName]
        set fullPath [my getItemFilePath]
        set itemResourceFile [::AbFile::createAbFile $fullPath]
        $itemResourceFile mkdir
        set stringBuffer [::StringMaker new]
        $stringBuffer append $fullPath
        $stringBuffer append $fileName
        $logUtil putF [string cat "FileName: " $fileName] [self] "processFile()"
        set file [::AbFile::createAbFile [jstr $stringBuffer]]
        $logUtil putF [$file getPath] [self] "processFiles()"
        $file createNewFile
        set byteArray [$fileItem get]
        [::FileUtil::getInstance] write [::ByteArrayInputStream new $byteArray] $file
    }
    
    method unzip {args} {
        if {[llength $args] == 1} {
            lassign $args fileItem
        my variable logUtil
        set fileName [$fileItem getName]
        set fullPath [my getItemFilePath]
        set stringBuffer [::StringMaker new]
        $stringBuffer append $fullPath
        $stringBuffer append $fileName
        $logUtil putF [string cat "FileName: " $fileName] [self] "unzip()"
        set file [::AbFile::createAbFile [jstr $stringBuffer]]
        $logUtil putF [$file getPath] [self] "unzip()"
        [::ZipFileUtil::getInstance] unzip $fullPath $file $fileName
            return
        }
        return [next {*}$args]
    }
    

    method getItemFilePath {} {
        my variable itemInterface
        set storeFrontInterface [::StoreFrontFactory::getInstance [[my getWeblisketSession] getStoreName]]
        set filePathData [::FilePathData::getInstance]
        set stringBuffer [::StringMaker new]
        $stringBuffer append [::URLGLOBALS::getWebappPath]
        $stringBuffer append [$storeFrontInterface getCurrentHostNamePath]
        $stringBuffer append [$itemInterface getCategory]
        $stringBuffer appendchar [$filePathData jget SEPARATORCHAR]
        $stringBuffer append [$itemInterface getId]
        $stringBuffer appendchar [$filePathData jget SEPARATORCHAR]
        $stringBuffer append [[my jget downloadableItem] getId]
        $stringBuffer appendchar [$filePathData jget SEPARATORCHAR]
        return [jstr $stringBuffer]
    }
    

    method setRequestHashMap {requestHashMap} {
        my jset requestHashMap $requestHashMap
    }
    

    method getRequestHashMap {} {
        return [my jget requestHashMap]
    }
    

    method getDownloadableItem {} {
        return [my jget downloadableItem]
    }
}
jregisterclass {views.admin.inventory.download.DownloadableInventoryItemView} ::DownloadableInventoryItemView {::RequestMapInterface}

namespace eval ::DownloadableInventoryItemView {
    variable TYPE_IDValue {}
    variable TYPE_IDSet 0
    proc staticGet_TYPE_ID {} {
        variable TYPE_IDValue
        variable TYPE_IDSet
        if {!$TYPE_IDSet} {
            set TYPE_IDSet 1
            set TYPE_IDValue 11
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


