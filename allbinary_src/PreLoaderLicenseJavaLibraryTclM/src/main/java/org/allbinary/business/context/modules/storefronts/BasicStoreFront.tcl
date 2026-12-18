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
# package org.allbinary.business.context.modules.storefronts

if {[info object isa class ::BasicStoreFront]} {
    oo::define ::BasicStoreFront superclass ::JObject
} else {
oo::class create ::BasicStoreFront {
    superclass ::JObject
}
}

oo::define ::BasicStoreFront {
    method initDefaults_BasicStoreFront {} {
        my variable name userName basketName homeHostName homeHostNamePath hostName hostNamePath testHomeHostName testHomeHostNamePath testHostName testHostNamePath imagePath staticPath categoryPath inventoryControl subStores tagLocation packageLocation ftp ftpPath ftpUserName ftpPassword testFtp testFtpPath testFtpUserName testFtpPassword timeCreated lastModified
        set name {}
        set userName {}
        set basketName {}
        set homeHostName {}
        set homeHostNamePath {}
        set hostName {}
        set hostNamePath {}
        set testHomeHostName {}
        set testHomeHostNamePath {}
        set testHostName {}
        set testHostNamePath {}
        set imagePath {}
        set staticPath {}
        set categoryPath {}
        set inventoryControl {}
        set subStores {}
        set tagLocation {}
        set packageLocation {}
        set ftp {}
        set ftpPath {}
        set ftpUserName {}
        set ftpPassword {}
        set testFtp {}
        set testFtpPath {}
        set testFtpUserName {}
        set testFtpPassword {}
        set timeCreated {}
        set lastModified {}
    }
    method initFields_BasicStoreFront {} {
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_BasicStoreFront
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_BasicStoreFront_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs storeHashMap
                lappend jctorCalls [list jctor_BasicStoreFront_2 {*}$jctorArgs]
                next 
                break
            }
            ::error "No matching BasicStoreFront constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_BasicStoreFront_1 {} {
    }
    
    method jctor_BasicStoreFront_2 {storeHashMap} {
        set storeFrontData [::StoreFrontData::getInstance]
        my jset name [$storeHashMap get [$storeFrontData jget NAME]]
        my jset userName [$storeHashMap get [::UserData::staticGet_USERNAME]]
        my jset basketName [$storeHashMap get [$storeFrontData jget NAME]]
        my jset homeHostName [$storeHashMap get [$storeFrontData jget HOMEHOSTNAME]]
        my jset homeHostNamePath [$storeHashMap get [$storeFrontData jget HOMEHOSTNAMEPATH]]
        my jset hostName [$storeHashMap get [$storeFrontData jget HOSTNAME]]
        my jset hostNamePath [$storeHashMap get [$storeFrontData jget HOSTNAMEPATH]]
        my jset testHomeHostName [$storeHashMap get [$storeFrontData jget TESTHOMEHOSTNAME]]
        my jset testHomeHostNamePath [$storeHashMap get [$storeFrontData jget TESTHOMEHOSTNAMEPATH]]
        my jset testHostName [$storeHashMap get [$storeFrontData jget TESTHOSTNAME]]
        my jset testHostNamePath [$storeHashMap get [$storeFrontData jget TESTHOSTNAMEPATH]]
        my jset imagePath [$storeHashMap get [$storeFrontData jget IMAGEPATH]]
        my jset staticPath [$storeHashMap get [$storeFrontData jget STATICPATH]]
        my jset categoryPath [$storeHashMap get [$storeFrontData jget CATEGORYPATH]]
        my jset inventoryControl [$storeHashMap get [$storeFrontData jget INVENTORYCONTROL]]
        my jset subStores [$storeHashMap get [$storeFrontData jget SUBSTORES]]
        my jset tagLocation [$storeHashMap get [$storeFrontData jget TAGLOCATION]]
        my jset packageLocation [$storeHashMap get [$storeFrontData jget PACKAGELOCATION]]
        my jset ftp [$storeHashMap get [$storeFrontData jget FTP]]
        my jset ftpPath [$storeHashMap get [$storeFrontData jget FTPPATH]]
        my jset ftpUserName [$storeHashMap get [$storeFrontData jget FTPUSERNAME]]
        my jset ftpPassword [$storeHashMap get [$storeFrontData jget FTPPASSWORD]]
        my jset testFtp [$storeHashMap get [$storeFrontData jget TESTFTP]]
        my jset testFtpPath [$storeHashMap get [$storeFrontData jget TESTFTPPATH]]
        my jset testFtpUserName [$storeHashMap get [$storeFrontData jget TESTFTPUSERNAME]]
        my jset testFtpPassword [$storeHashMap get [$storeFrontData jget TESTFTPPASSWORD]]
        my jset timeCreated [$storeHashMap get [[::EntryData::getInstance] jget TIMECREATED]]
        my jset lastModified [$storeHashMap get [[::EntryData::getInstance] jget LASTMODIFIED]]
    }
    

    method getTestHtmlPath {} {
        return [expr {[::URLGLOBALS::getTestHtmlPath] + [my getCurrentHostNamePath]}]
    }
    

    method getCurrentHostName {} {
        set location {}
        if {[::URLGLOBALS::isTestingMode]} {
            set location [my getTestHostName]
        } else {
            set location [my getHostName]
        }
        return $location
    }
    

    method getCurrentHostNamePath {} {
        set location {}
        if {[::URLGLOBALS::isTestingMode]} {
            set location [my getTestHostNamePath]
        } else {
            set location [my getHostNamePath]
        }
        return $location
    }
    

    method getCurrentHomeHostName {} {
        set location {}
        if {[::URLGLOBALS::isTestingMode]} {
            set location [my getTestHomeHostName]
        } else {
            set location [my getHomeHostName]
        }
        return $location
    }
    

    method getCurrentHomeHostNamePath {} {
        set location {}
        if {[::URLGLOBALS::isTestingMode]} {
            set location [my getTestHomeHostNamePath]
        } else {
            set location [my getHomeHostNamePath]
        }
        return $location
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method getUserName {} {
        return [my jget userName]
    }
    

    method getBasketName {} {
        return [my jget basketName]
    }
    

    method getHomeHostName {} {
        return [my jget homeHostName]
    }
    

    method getHomeHostNamePath {} {
        return [my jget homeHostNamePath]
    }
    

    method getHostName {} {
        return [my jget hostName]
    }
    

    method getHostNamePath {} {
        return [my jget hostNamePath]
    }
    

    method getTestHomeHostName {} {
        return [my jget testHomeHostName]
    }
    

    method getTestHomeHostNamePath {} {
        return [my jget testHomeHostNamePath]
    }
    

    method getTestHostName {} {
        return [my jget testHostName]
    }
    

    method getTestHostNamePath {} {
        return [my jget testHostNamePath]
    }
    

    method getStaticPath {} {
        return [my jget staticPath]
    }
    

    method getCategoryPath {} {
        return [my jget categoryPath]
    }
    

    method getInventoryControl {} {
        return [my jget inventoryControl]
    }
    

    method getSubStores {} {
        try {
            set tokenizer [::Tokenizer new [[::CommonSeps::getInstance] jget SEMICOLON]]
            set subStoreVector [$tokenizer getTokensFromString [my jget subStores] [::BasicArrayListD new]]
            return $subStoreVector
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method getTagLocation {} {
        return [my jget tagLocation]
    }
    

    method getPackageLocation {} {
        return [my jget packageLocation]
    }
    

    method getFtp {} {
        return [my jget ftp]
    }
    

    method getFtpUserName {} {
        return [my jget ftpUserName]
    }
    

    method getFtpPassword {} {
        return [my jget ftpPassword]
    }
    

    method getTestFtp {} {
        return [my jget testFtp]
    }
    

    method getTestFtpUserName {} {
        return [my jget testFtpUserName]
    }
    

    method getTestFtpPassword {} {
        return [my jget testFtpPassword]
    }
    

    method getFtpPath {} {
        return [my jget ftpPath]
    }
    

    method getTestFtpPath {} {
        return [my jget testFtpPath]
    }
    

    method getTimeCreated {} {
        return [my jget timeCreated]
    }
    

    method getLastModified {} {
        return [my jget lastModified]
    }
}
jregisterclass {org.allbinary.business.context.modules.storefronts.BasicStoreFront} ::BasicStoreFront {::BasicStoreFrontInterface}

namespace eval ::BasicStoreFront {
}


