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
# package org.allbinary.business.user.commerce.money.payment.gateway

if {[info object isa class ::PaymentGateway]} {
    oo::define ::PaymentGateway superclass ::JObject
} else {
oo::class create ::PaymentGateway {
    superclass ::JObject
}
}

oo::define ::PaymentGateway {
    method initDefaults_PaymentGateway {} {
        my variable storeName name enable paymentMethod mode testProtocol testServer testPort testPath serverProtocol server serverPort serverPath timeout userName password proxyProtocol proxyServer proxyPort proxyPath proxyUserName proxyPassword proxyTimeout special1 special2 special3 special4 special5 special6 special7 special8 special9 lastModified timeEntered
        set storeName {}
        set name {}
        set enable {}
        set paymentMethod {}
        set mode {}
        set testProtocol {}
        set testServer {}
        set testPort {}
        set testPath {}
        set serverProtocol {}
        set server {}
        set serverPort {}
        set serverPath {}
        set timeout {}
        set userName {}
        set password {}
        set proxyProtocol {}
        set proxyServer {}
        set proxyPort {}
        set proxyPath {}
        set proxyUserName {}
        set proxyPassword {}
        set proxyTimeout {}
        set special1 {}
        set special2 {}
        set special3 {}
        set special4 {}
        set special5 {}
        set special6 {}
        set special7 {}
        set special8 {}
        set special9 {}
        set lastModified {}
        set timeEntered {}
    }
    method initFields_PaymentGateway {} {
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {hashMap} {
        my initDefaults_PaymentGateway
        next
        my getFormData $hashMap
    }
    

    method getFormData {hashMap} {
        my variable testPath serverProtocol server serverPort serverPath timeout userName password proxyProtocol proxyServer proxyPort proxyPath proxyUserName proxyPassword proxyTimeout special1 special2 special3 special4 special5 special6 special7 special8 special9 lastModified timeEntered
        set stringUtil [::StringUtil::getInstance]
        set empty [$stringUtil jget EMPTY_STRING]
        my jset storeName [$hashMap get [jstr [[::StoreFrontData::getInstance] jget NAME]]]
        my jset name [$hashMap get [jstr [::PaymentGatewayData::staticGet_NAME]]]
        my jset enable [$stringUtil getNonNull [$hashMap get [jstr [[::EntryData::getInstance] jget ENABLE]]]]
        my jset paymentMethod [$stringUtil getNonNull [$hashMap get [jstr [::PaymentData::staticGet_METHOD]]]]
        my jset mode [$stringUtil getNonNull [$hashMap get [jstr [::PaymentGatewayData::staticGet_MODE]]]]
        my jset testProtocol [$stringUtil getNonNull [$hashMap get [jstr [::PaymentGatewayData::staticGet_TESTPROTOCOL]]]]
        my jset testServer [$stringUtil getNonNull [$hashMap get [jstr [::PaymentGatewayData::staticGet_TESTSERVER]]]]
        my jset testPort [$stringUtil getNonNull [$hashMap get [jstr [::PaymentGatewayData::staticGet_TESTPORT]]]]
        my jset testPath [$hashMap get [jstr [::PaymentGatewayData::staticGet_TESTPATH]]]
        if {[expr {$testPath eq {}}]} {
            my jset testPath $empty
        }
        my jset serverProtocol [$hashMap get [jstr [::PaymentGatewayData::staticGet_SERVERPROTOCOL]]]
        if {[expr {$serverProtocol eq {}}]} {
            my jset serverProtocol $empty
        }
        my jset server [$hashMap get [jstr [::PaymentGatewayData::staticGet_SERVER]]]
        if {[expr {$server eq {}}]} {
            my jset server $empty
        }
        my jset serverPort [$hashMap get [jstr [::PaymentGatewayData::staticGet_SERVERPORT]]]
        if {[expr {$serverPort eq {}}]} {
            my jset serverPort $empty
        }
        my jset serverPath [$hashMap get [jstr [::PaymentGatewayData::staticGet_SERVERPATH]]]
        if {[expr {$serverPath eq {}}]} {
            my jset serverPath $empty
        }
        my jset userName [$hashMap get [jstr [::UserData::staticGet_USERNAME]]]
        if {[expr {$userName eq {}}]} {
            my jset userName $empty
        }
        my jset password [$hashMap get [jstr [::UserData::staticGet_PASSWORD]]]
        if {[expr {$password eq {}}]} {
            my jset password $empty
        }
        my jset timeout [$hashMap get [jstr [::PaymentGatewayData::staticGet_TIMEOUT]]]
        if {[expr {$timeout eq {}}]} {
            my jset timeout $empty
        }
        my jset proxyProtocol [$hashMap get [jstr [::PaymentGatewayData::staticGet_PROXYPROTOCOL]]]
        if {[expr {$proxyProtocol eq {}}]} {
            my jset proxyProtocol $empty
        }
        my jset proxyServer [$hashMap get [jstr [::PaymentGatewayData::staticGet_PROXYSERVER]]]
        if {[expr {$proxyServer eq {}}]} {
            my jset proxyServer $empty
        }
        my jset proxyPort [$hashMap get [jstr [::PaymentGatewayData::staticGet_PROXYPORT]]]
        if {[expr {$proxyPort eq {}}]} {
            my jset proxyPort $empty
        }
        my jset proxyPath [$hashMap get [jstr [::PaymentGatewayData::staticGet_PROXYPATH]]]
        if {[expr {$proxyPath eq {}}]} {
            my jset proxyPath $empty
        }
        my jset proxyUserName [$hashMap get [jstr [::PaymentGatewayData::staticGet_PROXYUSERNAME]]]
        if {[expr {$proxyUserName eq {}}]} {
            my jset proxyUserName $empty
        }
        my jset proxyPassword [$hashMap get [jstr [::PaymentGatewayData::staticGet_PROXYPASSWORD]]]
        if {[expr {$proxyPassword eq {}}]} {
            my jset proxyPassword $empty
        }
        my jset proxyTimeout [$hashMap get [jstr [::PaymentGatewayData::staticGet_PROXYTIMEOUT]]]
        if {[expr {$proxyTimeout eq {}}]} {
            my jset proxyTimeout $empty
        }
        my jset special1 [$hashMap get [jstr [::PaymentGatewayData::staticGet_SPECIAL1]]]
        if {[expr {$special1 eq {}}]} {
            my jset special1 $empty
        }
        my jset special2 [$hashMap get [jstr [::PaymentGatewayData::staticGet_SPECIAL2]]]
        if {[expr {$special2 eq {}}]} {
            my jset special2 $empty
        }
        my jset special3 [$hashMap get [jstr [::PaymentGatewayData::staticGet_SPECIAL3]]]
        if {[expr {$special3 eq {}}]} {
            my jset special3 $empty
        }
        my jset special4 [$hashMap get [jstr [::PaymentGatewayData::staticGet_SPECIAL4]]]
        if {[expr {$special4 eq {}}]} {
            my jset special4 $empty
        }
        my jset special5 [$hashMap get [jstr [::PaymentGatewayData::staticGet_SPECIAL5]]]
        if {[expr {$special5 eq {}}]} {
            my jset special5 $empty
        }
        my jset special6 [$hashMap get [jstr [::PaymentGatewayData::staticGet_SPECIAL6]]]
        if {[expr {$special6 eq {}}]} {
            my jset special6 $empty
        }
        my jset special7 [$hashMap get [jstr [::PaymentGatewayData::staticGet_SPECIAL7]]]
        if {[expr {$special7 eq {}}]} {
            my jset special7 $empty
        }
        my jset special8 [$hashMap get [jstr [::PaymentGatewayData::staticGet_SPECIAL8]]]
        if {[expr {$special8 eq {}}]} {
            my jset special8 $empty
        }
        my jset special9 [$hashMap get [jstr [::PaymentGatewayData::staticGet_SPECIAL9]]]
        if {[expr {$special9 eq {}}]} {
            my jset special9 $empty
        }
        my jset lastModified [$hashMap get [jstr [[::EntryData::getInstance] jget LASTMODIFIED]]]
        if {[expr {$lastModified eq {}}]} {
            my jset lastModified $empty
        }
        my jset timeEntered [$hashMap get [jstr [[::EntryData::getInstance] jget TIMECREATED]]]
        if {[expr {$timeEntered eq {}}]} {
            my jset timeEntered $empty
        }
    }
    

    method getStoreName {} {
        return [my jget storeName]
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method getEnable {} {
        return [my jget enable]
    }
    

    method getPaymentMethod {} {
        return [my jget paymentMethod]
    }
    

    method getMode {} {
        return [my jget mode]
    }
    

    method getTestProtocol {} {
        return [my jget testProtocol]
    }
    

    method getTestServer {} {
        return [my jget testServer]
    }
    

    method getTestPort {} {
        return [my jget testPort]
    }
    

    method getTestPath {} {
        return [my jget testPath]
    }
    

    method getServerProtocol {} {
        return [my jget serverProtocol]
    }
    

    method getServer {} {
        return [my jget server]
    }
    

    method getServerPort {} {
        return [my jget serverPort]
    }
    

    method getServerPath {} {
        return [my jget serverPath]
    }
    

    method getUserName {} {
        return [my jget userName]
    }
    

    method getPassword {} {
        return [my jget password]
    }
    

    method getProxyProtocol {} {
        return [my jget proxyProtocol]
    }
    

    method getProxyServer {} {
        return [my jget proxyServer]
    }
    

    method getProxyPath {} {
        return [my jget proxyPath]
    }
    

    method getProxyPort {} {
        return [my jget proxyPort]
    }
    

    method getProxyUserName {} {
        return [my jget proxyUserName]
    }
    

    method getProxyPassword {} {
        return [my jget proxyPassword]
    }
    

    method getTimeout {} {
        return [my jget timeout]
    }
    

    method getProxyTimeout {} {
        return [my jget proxyTimeout]
    }
    

    method getSpecial1 {} {
        return [my jget special1]
    }
    

    method getSpecial2 {} {
        return [my jget special2]
    }
    

    method getSpecial3 {} {
        return [my jget special3]
    }
    

    method getSpecial4 {} {
        return [my jget special4]
    }
    

    method getSpecial5 {} {
        return [my jget special5]
    }
    

    method getSpecial6 {} {
        return [my jget special6]
    }
    

    method getSpecial7 {} {
        return [my jget special7]
    }
    

    method getSpecial8 {} {
        return [my jget special8]
    }
    

    method getSpecial9 {} {
        return [my jget special9]
    }
    

    method getLastModified {} {
        return [my jget lastModified]
    }
    

    method getTimeEntered {} {
        return [my jget timeEntered]
    }
    

    method setEnable {value} {
        my jset enable $value
    }
    

    method setStoreName {value} {
        my jset storeName $value
    }
    

    method setName {value} {
        my jset name $value
    }
    

    method setPaymentMethod {value} {
        my jset paymentMethod $value
    }
    

    method setMode {value} {
        my jset mode $value
    }
    

    method setTestProtocol {value} {
        my jset testProtocol $value
    }
    

    method setTestServer {value} {
        my jset testServer $value
    }
    

    method setTestPort {value} {
        my jset testPort $value
    }
    

    method setTestPath {value} {
        my jset testPath $value
    }
    

    method setServerProtocol {value} {
        my jset serverProtocol $value
    }
    

    method setServer {value} {
        my jset server $value
    }
    

    method setServerPort {value} {
        my jset serverPort $value
    }
    

    method setServerPath {value} {
        my jset serverPath $value
    }
    

    method setTimeout {value} {
        my jset timeout $value
    }
    

    method setUserName {value} {
        my jset userName $value
    }
    

    method setPassword {value} {
        my jset password $value
    }
    

    method setProxyProtocol {value} {
        my jset proxyProtocol $value
    }
    

    method setProxyServer {value} {
        my jset proxyServer $value
    }
    

    method setProxyPort {value} {
        my jset proxyPort $value
    }
    

    method setProxyPath {value} {
        my jset proxyPath $value
    }
    

    method setProxyUserName {value} {
        my jset proxyUserName $value
    }
    

    method setProxyPassword {value} {
        my jset proxyPassword $value
    }
    

    method setProxyTimeout {value} {
        my jset proxyTimeout $value
    }
    

    method setSpecial1 {value} {
        my jset special1 $value
    }
    

    method setSpecial2 {value} {
        my jset special2 $value
    }
    

    method setSpecial3 {value} {
        my jset special3 $value
    }
    

    method setSpecial4 {value} {
        my jset special4 $value
    }
    

    method setSpecial5 {value} {
        my jset special5 $value
    }
    

    method setSpecial6 {value} {
        my jset special6 $value
    }
    

    method setSpecial7 {value} {
        my jset special7 $value
    }
    

    method setSpecial8 {value} {
        my jset special8 $value
    }
    

    method setSpecial9 {value} {
        my jset special9 $value
    }
    

    method setLastModified {value} {
        my jset lastModified $value
    }
    

    method setTimeEntered {value} {
        my jset timeEntered $value
    }
    
    method toHashMap {args} {
        if {[llength $args] == 0} {
        return [my toHashMap true]
            return
        }
        if {[llength $args] == 1} {
            lassign $args isEncrypted
        my variable userName password special1 special2 special3 special4 special5 special6 special7 special8
        set paymentGatewayHashMap [[::StdUtil::getInstance] createHashMap]
        $paymentGatewayHashMap put [[::EntryData::getInstance] jget ENABLE] [my jget enable]
        $paymentGatewayHashMap put [jstr [[::StoreFrontData::getInstance] jget NAME]] [my jget storeName]
        $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_NAME]] [my getName]
        $paymentGatewayHashMap put [jstr [::PaymentData::staticGet_METHOD]] [my jget paymentMethod]
        $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_MODE]] [my jget mode]
        $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_TESTPROTOCOL]] [my jget testProtocol]
        $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_TESTSERVER]] [my jget testServer]
        $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_TESTPORT]] [my jget testPort]
        $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_TESTPATH]] [my jget testPath]
        $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SERVERPROTOCOL]] [my jget serverProtocol]
        $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SERVER]] [my jget server]
        $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SERVERPORT]] [my jget serverPort]
        $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SERVERPATH]] [my jget serverPath]
        if {$isEncrypted} {
            set superCrypt [::SuperCrypt new [::PaymentGatewayData::staticGet_CRYPTNUM]]
            $paymentGatewayHashMap put [jstr [::UserData::staticGet_USERNAME]] [$superCrypt encrypt $userName]
            $paymentGatewayHashMap put [jstr [::UserData::staticGet_PASSWORD]] [$superCrypt encrypt $password]
        } else {
            $paymentGatewayHashMap put [jstr [::UserData::staticGet_USERNAME]] $userName
            $paymentGatewayHashMap put [jstr [::UserData::staticGet_PASSWORD]] $password
        }
        $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_TIMEOUT]] [my jget timeout]
        $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_PROXYPROTOCOL]] [my jget proxyProtocol]
        $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_PROXYSERVER]] [my jget proxyServer]
        $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_PROXYPORT]] [my jget proxyPort]
        $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_PROXYPATH]] [my jget proxyPath]
        $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_PROXYUSERNAME]] [my jget proxyUserName]
        $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_PROXYPASSWORD]] [my jget proxyPassword]
        $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_PROXYTIMEOUT]] [my jget proxyTimeout]
        if {$isEncrypted} {
            set superCrypt [::SuperCrypt new [::PaymentGatewayData::staticGet_CRYPTNUM]]
            $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SPECIAL1]] [$superCrypt encrypt $special1]
            $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SPECIAL2]] [$superCrypt encrypt $special2]
            $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SPECIAL3]] [$superCrypt encrypt $special3]
            $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SPECIAL4]] [$superCrypt encrypt $special4]
            $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SPECIAL5]] [$superCrypt encrypt $special5]
            $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SPECIAL6]] [$superCrypt encrypt $special6]
            $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SPECIAL7]] [$superCrypt encrypt $special7]
            $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SPECIAL8]] [$superCrypt encrypt $special8]
        } else {
            $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SPECIAL1]] $special1
            $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SPECIAL2]] $special2
            $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SPECIAL3]] $special3
            $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SPECIAL4]] $special4
            $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SPECIAL5]] $special5
            $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SPECIAL6]] $special6
            $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SPECIAL7]] $special7
            $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SPECIAL8]] $special8
            $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SPECIAL9]] [my jget special9]
        }
        $paymentGatewayHashMap put [jstr [[::EntryData::getInstance] jget LASTMODIFIED]] [my jget lastModified]
        return $paymentGatewayHashMap
            return
        }
        return [next {*}$args]
    }
    
    
    method toVector {args} {
        if {[llength $args] == 0} {
        return [my toVector true]
            return
        }
        if {[llength $args] == 1} {
            lassign $args isEncrypted
        my variable userName password special1 special2 special3 special4 special5 special6 special7 special8 special9
        set updateVector [::BasicArrayListD new]
        $updateVector add [my jget enable]
        $updateVector add [my jget storeName]
        $updateVector add [my getName]
        $updateVector add [my jget paymentMethod]
        $updateVector add [my jget mode]
        $updateVector add [my jget testProtocol]
        $updateVector add [my jget testServer]
        $updateVector add [my jget testPort]
        $updateVector add [my jget testPath]
        $updateVector add [my jget serverProtocol]
        $updateVector add [my jget server]
        $updateVector add [my jget serverPort]
        $updateVector add [my jget serverPath]
        if {$isEncrypted} {
            set superCrypt [::SuperCrypt new [::PaymentGatewayData::staticGet_CRYPTNUM]]
            $updateVector add [$superCrypt encrypt $userName]
            $updateVector add [$superCrypt encrypt $password]
        } else {
            $updateVector add $userName
            $updateVector add $password
        }
        $updateVector add [my jget timeout]
        $updateVector add [my jget proxyProtocol]
        $updateVector add [my jget proxyServer]
        $updateVector add [my jget proxyPort]
        $updateVector add [my jget proxyPath]
        $updateVector add [my jget proxyUserName]
        $updateVector add [my jget proxyPassword]
        $updateVector add [my jget proxyTimeout]
        if {$isEncrypted} {
            set superCrypt [::SuperCrypt new [::PaymentGatewayData::staticGet_CRYPTNUM]]
            $updateVector add [$superCrypt encrypt $special1]
            $updateVector add [$superCrypt encrypt $special2]
            $updateVector add [$superCrypt encrypt $special3]
            $updateVector add [$superCrypt encrypt $special4]
            $updateVector add [$superCrypt encrypt $special5]
            $updateVector add [$superCrypt encrypt $special6]
            $updateVector add [$superCrypt encrypt $special7]
            $updateVector add [$superCrypt encrypt $special8]
            $updateVector add [$superCrypt encrypt $special9]
        } else {
            $updateVector add $special1
            $updateVector add $special2
            $updateVector add $special3
            $updateVector add $special4
            $updateVector add $special5
            $updateVector add $special6
            $updateVector add $special7
            $updateVector add $special8
            $updateVector add $special9
        }
        return $updateVector
            return
        }
        return [next {*}$args]
    }
    
    

    method getKey {} {
        return [::PaymentGatewayPrimaryKey new [my getStoreName] [my getName]]
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.gateway.PaymentGateway} ::PaymentGateway {::PaymentGatewayInterface}

namespace eval ::PaymentGateway {
}


