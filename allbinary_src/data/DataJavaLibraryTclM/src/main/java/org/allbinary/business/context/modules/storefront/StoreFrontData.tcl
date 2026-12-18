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
# package org.allbinary.business.context.modules.storefront

if {[info object isa class ::StoreFrontData]} {
    oo::define ::StoreFrontData superclass ::JObject
} else {
oo::class create ::StoreFrontData {
    superclass ::JObject
}
}

oo::define ::StoreFrontData {
    method initDefaults_StoreFrontData {} {
        my variable CANCEL SELECT INSTALL INSTALL_COMPLETE NAME CURRENTHOSTNAME CURRENTHOSTNAMEPATH CURRENTHOMEHOSTNAME CURRENTHOMEHOSTNAMEPATH HOMEHOSTNAME HOMEHOSTNAMEPATH HOSTNAME HOSTNAMEPATH TESTHOMEHOSTNAME TESTHOMEHOSTNAMEPATH TESTHOSTNAME TESTHOSTNAMEPATH IMAGEPATH STATICPATH CATEGORYPATH INVENTORYCONTROL CONFIGURATION SUBSTORES TAGLOCATION PACKAGELOCATION FTP FTPPATH FTPUSERNAME FTPPASSWORD TESTFTP TESTFTPPATH TESTFTPUSERNAME TESTFTPPASSWORD SELECTSTORENAME
        set CANCEL {}
        set SELECT {}
        set INSTALL {}
        set INSTALL_COMPLETE {}
        set NAME {}
        set CURRENTHOSTNAME {}
        set CURRENTHOSTNAMEPATH {}
        set CURRENTHOMEHOSTNAME {}
        set CURRENTHOMEHOSTNAMEPATH {}
        set HOMEHOSTNAME {}
        set HOMEHOSTNAMEPATH {}
        set HOSTNAME {}
        set HOSTNAMEPATH {}
        set TESTHOMEHOSTNAME {}
        set TESTHOMEHOSTNAMEPATH {}
        set TESTHOSTNAME {}
        set TESTHOSTNAMEPATH {}
        set IMAGEPATH {}
        set STATICPATH {}
        set CATEGORYPATH {}
        set INVENTORYCONTROL {}
        set CONFIGURATION {}
        set SUBSTORES {}
        set TAGLOCATION {}
        set PACKAGELOCATION {}
        set FTP {}
        set FTPPATH {}
        set FTPUSERNAME {}
        set FTPPASSWORD {}
        set TESTFTP {}
        set TESTFTPPATH {}
        set TESTFTPUSERNAME {}
        set TESTFTPPASSWORD {}
        set SELECTSTORENAME {}
    }
    method initFields_StoreFrontData {} {
        my jset CANCEL "Cancel Store Front"
        my jset SELECT "Select Store Front"
        my jset INSTALL "Install Store Front"
        my jset INSTALL_COMPLETE "Install Store Front Complete"
        my jset NAME "STOREFRONT_NAME"
        my jset CURRENTHOSTNAME "STOREFRONT_CURRENTHOSTNAME"
        my jset CURRENTHOSTNAMEPATH "STOREFRONT_CURRENTHOSTNAMEPATH"
        my jset CURRENTHOMEHOSTNAME "STOREFRONT_CURRENTHOMEHOSTNAME"
        my jset CURRENTHOMEHOSTNAMEPATH "STOREFRONT_CURRENTHOMEHOSTNAMEPATH"
        my jset HOMEHOSTNAME "STOREFRONT_HOMEHOSTNAME"
        my jset HOMEHOSTNAMEPATH "STOREFRONT_HOMEHOSTNAMEPATH"
        my jset HOSTNAME "STOREFRONT_HOSTNAME"
        my jset HOSTNAMEPATH "STOREFRONT_HOSTNAMEPATH"
        my jset TESTHOMEHOSTNAME "STOREFRONT_TESTHOMEHOSTNAME"
        my jset TESTHOMEHOSTNAMEPATH "STOREFRONT_TESTHOMEHOSTNAMEPATH"
        my jset TESTHOSTNAME "STOREFRONT_TESTHOSTNAME"
        my jset TESTHOSTNAMEPATH "STOREFRONT_TESTHOSTNAMEPATH"
        my jset IMAGEPATH "STOREFRONT_IMAGEPATH"
        my jset STATICPATH "STOREFRONT_STATICPATH"
        my jset CATEGORYPATH "STOREFRONT_CATEGORYPATH"
        my jset INVENTORYCONTROL "STOREFRONT_INVENTORYCONTROL"
        my jset CONFIGURATION "STOREFRONT_CONFIGURATION"
        my jset SUBSTORES "STOREFRONT_SUBSTORES"
        my jset TAGLOCATION "STOREFRONT_TAGLOCATION"
        my jset PACKAGELOCATION "STOREFRONT_PACKAGELOCATION"
        my jset FTP "STOREFRONT_FTP"
        my jset FTPPATH "STOREFRONT_FTPPATH"
        my jset FTPUSERNAME "STOREFRONT_FTPUSERNAME"
        my jset FTPPASSWORD "STOREFRONT_FTPPASSWORD"
        my jset TESTFTP "STOREFRONT_TESTFTP"
        my jset TESTFTPPATH "STOREFRONT_TESTFTPPATH"
        my jset TESTFTPUSERNAME "STOREFRONT_TESTFTPUSERNAME"
        my jset TESTFTPPASSWORD "STOREFRONT_TESTFTPPASSWORD"
        my jset SELECTSTORENAME "STOREFRONT_SELECTSTORENAME"
        return
    }

    constructor {} {
        my initDefaults_StoreFrontData
        next
        my initFields_StoreFrontData
    }
    
}
jregisterclass {org.allbinary.business.context.modules.storefront.StoreFrontData} ::StoreFrontData

namespace eval ::StoreFrontData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::StoreFrontData new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::StoreFrontData::staticGet_instance]
    }
}


