Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798077765;
	b=flOtcD/KoiXySdufxOg+Y/qiJTfjJSMEoAKjJjd+RkWkDXKkRK3wFtBwCXolHC1qAeW/
	 7TV7lUH3LsezH1RzMbVBN6r4SVAaxs6fdPch+2Cnv+ZITH864gTziTOQhUFupd93VPYWu
	 pAf7a+ILQtzCmGvoYxDoYUD9Fqr1ZOfYicKo4ZmxaWE9USjcskqRziv2UXQ00lwL9piTH
	 KsPpTeYFzEcP9x+o7GkhCPZUqkpCmX3sB3/EK5mrXRYzVscNgG08pN75N4d3fWdkU+Sl+
	 YyxELGxBG2jprUWjtbVXclYGGfLzU5ZVzB8dbstpRT1vIznPsksc7VOfaDAwjJi+R5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077765;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 WDCIPOUTBOUND:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=iWnrs1zuGf/sMpk35KlBBh1xMSQIwI5WQuhLr3MYSLQ=;
	b=AOXgtmqArsQmJZU68/z9q9Deq0MyOTQRyZhVkyU0CSEVhQKnr1iA4iuKB/3fJUTgyDcJ
	 aeIZxAAx7hAQhh4Ykpsb2b7OWQofspaFD1PLNtlY7t08WuRv1GcK/9jfjrVnzHCu4LZ+Q
	 Pz9Smcc6lBeEZ5Nbjyllfn+V87PkL2Qx+SCelHIoahkacbkxuk8GoSyViVwza8W34TzXw
	 xjTA4BPVONmwaSUI9bMCnZUL0GXytP3ndTTa89CSta3MN6oR4b9Gxgi28tk9gUg25mBBP
	 s62ntHS6oG8jB+9UjPjVS+9cEu/iuQDjUf70An2BkURp1iyyW93BIaHWWEwMWqF4Omg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=FJW4aHq3;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=nZznAc4w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
Received: from esa6.hgst.iphmx.com (esa6.hgst.iphmx.com [216.71.154.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F69606A31A
	for <linux-block@vger.kernel.org>; Thu, 24 Dec 2026 02:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F69606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=FJW4aHq3;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=nZznAc4w
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1798077765; x=1829613765;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=XlSFOo1DIy121F/9ASafGOMCzsqwOWTAFAD8E73bQuo=;
  b=FJW4aHq3Yb7vPieJBjDdVyw4ZQJ24SdRxQK+Ripu6y+J2ltmTXPGW4xK
   tP+njyXYnaI4MRc0c2R+QYzOYXUXxP5AbX1d1CWPWF0/egouxJ1czY95u
   pWpdP1I5o4k3TgrTHv5hJnuZqNFrF+Tx+FYWw0jHTfKsfDe+pdaJA1hI/
   j5HgexT5AZ1gEbcluEcVLrQlv5B6NEFzZ9umC5Q5dCY7YCg1YeJ7H+C+E
   Ao63xLUxZ4S2ttdK/NRJzFtiw9yPMYonLojBBd0Qo8qKa1O0dJVGRm7XV
   YnHJE2lVNCSfI3hlNizO1dXmtAghkXD4r8LLCVpkw90nZVon9W3q1t2g8
   g==;
X-CSE-ConnectionGUID: AhhHVnbkQeOZPv8O4pfD0g==
X-CSE-MsgGUID: he82QhvKTx6dnyhDig3O3A==
X-IronPort-AV: E=Sophos;i="6.29,123,1794844800"; 
   d="scan'208";a="162504557"
Received: from mail-westcentralusazon11010004.outbound.protection.outlook.com (HELO CY7PR03CU001.outbound.protection.outlook.com) ([40.93.198.4])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 24 Dec 2026 10:02:37 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=alMuKFh4uh6RA1aMFFS3VVmK/aHP/UXUzYAIgEVJEEgPZFLRQIbayvGAtY9L1V1zfouSQKugo1DYgn966U0vTM9bGGqO3KxDkTzZwRde5gtFMhrHsbGsrWaiQFevvcY06/aMp+9T0ZofAvPZbePFRNTHpTVlUw+TQ65GZ/fszqFf0CuRBayycWTvMkWBcLRCEP9C6L6iou4FOgRV2FyiTZ4LyJMlxt7J+3K7hIiDeQd88EJCv/FREuixEFWftXGIV0icJi0OXBbacP0NQ9M3tPPirmVvGCTbPQ1jK899kEVjD8P2UY6GnzFJrEQ4QrJmgLCwJ7sVJzezo55tGJEPxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iWnrs1zuGf/sMpk35KlBBh1xMSQIwI5WQuhLr3MYSLQ=;
 b=c8BhLS5ocJutM2MnK3zZBcubilrNnR7+XV3g1g+/u3c4TxuaCXP7cXCW8QCrUsIZtqeVTMbG8xjkfUZG3nx0XjMemeD48uxuBrk5AJV8Zt9HtpG5D+JcRkXaudDB+MP8nrMbUQrrVqX3RHvmeA6BDwUIE4Vift1DM2rZ2W6Vy+5YwvSCRA6WLz8QHJ58BKozZ6NDOgDECQuTRoWuINramPCNW94hAnkLL5RTA3E/yE1aTd9J0sz7VE5sZNXs8VujnrYDrZCRI2rwwh/LILhvcUbMwldf1WT/N/x2bXBC3iuWIXAQTyk5+1qVPIKLk3H3xyMt7r0fol1fk4l87hnl9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iWnrs1zuGf/sMpk35KlBBh1xMSQIwI5WQuhLr3MYSLQ=;
 b=nZznAc4wfWY0Q1aYIcsSSQ4vRwfZYQH95cEl7L3nneSa/GqQAMx0JslJYZyrLN5Bi54ML6FIKD1CAlNCfcr/70J6lp4Zn5zX4nIkkxtcuA1owEkInn+mD2omAARYwkI13kcPdLGQAH1RhfmIFVdRmX4RIqS0fEq1xy2pRjkcBlw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by BY1PR04MB8752.namprd04.prod.outlook.com
 (2603:10b6:a03:535::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 02:02:34 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%5]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 02:02:34 +0000
Date: Thu, 24 Dec 2026 11:02:28 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: Chung-Wei Lan <zwwe1f@gmail.com>
Cc: linux-block@vger.kernel.org, Keith Busch <kbusch@kernel.org>, 
	Chaitanya Kulkarni <chaitanyak@nvidia.com>
Subject: Re: [PATCH blktests 0/3] src/dio-offsets.c: fix false failures in
 block/042
Message-ID: <ayx8ypO2N6vF9fXH@shinmob>
References: <20261217155859.403492-1-zwwe1f@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217155859.403492-1-zwwe1f@gmail.com>
X-ClientProxiedBy: TYZPR06CA0032.apcprd06.prod.outlook.com
 (2603:1096:405:1a5::32) To SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR04MB10065:EE_|BY1PR04MB8752:EE_
X-MS-Office365-Filtering-Correlation-Id: 26641bdd-8b6c-44b6-5b84-08df6161f9ea
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|376014|366016|23010399003|261009223027099003|10067099003|56012099006|261021121427099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|11063799006|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	fyCNGd1PmrKIpvNuRqWdRlNoYhLy3GIPEYZrBpdsdYTOetsyDK/IAnUsGAh7exiRgdKWJzInZTl27tq10fsFop3HdkwewjwEb8lZvDkOl6jZ9TkqanAltXwBGhZ6JD7DnLP24hohyTQsn8nvTHplQjvH2GMyfaZObm/raAQ2vaQxoAll2p8AYPl0xzcsBhEE1h6JXNQQ0sYvEiPzYylFce1QNO+U8nVAr9UwEtjTAp+vcgZsAjSTCc0oSSK9+isMUAI6mnkXJNx9tTq7fMQppA56zmKURZtlChRADU4vzzX6Qc9O+CEPRaUyIEoQQUdHPL/aix4qL8RZjHtvLrW2gfGsNjwcABd2Uln5zjOvCEAOIOYrdoQgUbvu9aHnVnxbSY2nNVkL/h+KHg6b0w4GkWlQ1r7fZQgHT8ljmWPIWxIEJF3mGhJ5uMgeh7wni8izr6wjK8Y5bH9q39RDlbkyAW5cs4MKIrXgpzl9JUe51u23Bj/xamJQbInz8UdyNoDNu6RRk/EBF3Dsd/f4G3mKXDPTASR6+QY5++MGszXxvnIKZzzQba4ixs2BbBq7uqcUls41ea6VJpJTL4v2RdM+dwuGRb2/jNQFP6JEIdgFk/mkque5K/DtrOmzBar0k5bnkJ93UdE5McgROedwLR0E0pXhmT4fnv4yvK//kO2QjPA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(376014)(366016)(23010399003)(261009223027099003)(10067099003)(56012099006)(261021121427099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(11063799006)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?DzQRrFarKx1b1syfXkaO/8mzdGU/pL3qAObsoX+QSVkXeMrACherPtbVAh4B?=
 =?us-ascii?Q?Vyc+CH/fDCkkdBGSaQBSF5nQpyceIAFFlfzaYreE+bGS2RtprEkgCQZn9f9g?=
 =?us-ascii?Q?L3yqVHgwaI+SR3Z7E/HL0tf+nIxSSXbmXIaWNo8Wewb0bz4TRb641ppQAtK6?=
 =?us-ascii?Q?twe8Q0l5rD0aw954aX74Uh4AycuaZawYDP+WefK62oauKZAJvBNjpLM9yY1Z?=
 =?us-ascii?Q?GIUPSlFMl/IucKT+ko+Vkaxgagxi5Mz0y9HHq1SDNwIHVrBlsmzW8gOEVVT6?=
 =?us-ascii?Q?z2ryjNAJOUGx1c4+q+YAvM49Q+haMPuTJIDs2S7kfRjFhB63uhbgD8Z8tbV0?=
 =?us-ascii?Q?6cjH1r8DfK5sjT56Gl10hblDy34VhZY0aL7KhC8Tz0aMmxOHEC7h7LjBtmkL?=
 =?us-ascii?Q?G4fT19dBB1+iXiRdkTgdTCoHaE1kDjyoPwA5xM+wgF+k8UmokjoSmpI5TnCX?=
 =?us-ascii?Q?7LEG1aVOZKwpzGkzx0ttOPfGazazTZo4f5Qiyb3xDFkAbqbwUn3GU88f2Qlo?=
 =?us-ascii?Q?A4V+XY+Tzy/NZ7Lzzs6TnbivDIgac5qD4pzRGTFZIonth+DR/pMQASAZdSZv?=
 =?us-ascii?Q?652bsR9LQUM2LrbKyb/S4dgNl/XsULj4n6uxJNeFqiAd04xrop96OiR/G6Sn?=
 =?us-ascii?Q?IhVtnsfOqtx2U/8MfqvJTPNZlIu1NEU8rB1iszUoml9ukI6JuTvVNB+S1KE6?=
 =?us-ascii?Q?kt1VsOMzGpTO3DYX3DAU6PuewQQb9CdrgvNFyZqFfwWa9TruJ4L7BkEqq5rU?=
 =?us-ascii?Q?iMIgRluGw1YBYh2WlDZbjU4KyBXRYH1iRX3cthNEkrIiQzTalGCczh7hF9J1?=
 =?us-ascii?Q?U5QCU0ZIukP11BUHjhgLVYnEGcBCdUgvy80hR+PgSqgVUePQUUMWFWKDza0+?=
 =?us-ascii?Q?8CLLVKgubpBs9chs1ratxKQDIEeZjeC+1ziEqBfA8klevDd3bP7zWSgtAo4a?=
 =?us-ascii?Q?GUHD0tG5T7AY40f5hvsLjy2YEelKTs/y4c2U89p6Zpz3Wv4xZjjwz7ylr2gK?=
 =?us-ascii?Q?k7d+emT2tlcXFdiXpGhZV9bOApJabB/vv99qhLTson60jyrugy6fD0vVMOFO?=
 =?us-ascii?Q?nd+4H5fdj9tXK/wGM4KqFxzX5NIFVzrVJuEqefa01N2cjoRcAxmGquurrCKD?=
 =?us-ascii?Q?TA3r41nEFM7tAt+7yD/izive2tit0txZiyTsgveGi3P0Gy3uv2naog37f7VQ?=
 =?us-ascii?Q?aDdgHqQ6cJwDaas2MyQvz0JML7XgYzMXX+mupIxSCNDyAVwr9NibqiuAjOnf?=
 =?us-ascii?Q?YP1rOZvdv23LmkVWVzC9EcUZjl6HtJBzy3z9MKdDvVmKMWLzkj9QdjN2jlAC?=
 =?us-ascii?Q?HjprKINVtWD1mfmPHykFSfIA3sevfTDR9VpzKxjxnSFySUz2CSvVJL/WxAZc?=
 =?us-ascii?Q?Lg1VPA43oDbNtLs56N9pEzKhRsWF/f7PbobuoHbpzCyaqHSmr8uTrD/8PZ43?=
 =?us-ascii?Q?uXPAC6lle9O3C/Vr4pRukXMg+MQyaumKEWG56Nn34pcpf7foPrvc6ONwt9uG?=
 =?us-ascii?Q?SVTIfGdrwAtHS3FK2HUnZaF8YGIgSsMiRLu18+gyNtgkbE6mTdB7A8bHH+nA?=
 =?us-ascii?Q?4DXycHf3aIFvo8LgUEVqc3utQ6SaPEeVcnbo9x2g8CNlxun2990wY25kIX7c?=
 =?us-ascii?Q?C+R4QJIhxP4kwEDbX8B6LQWegU/DO12rn2GmTEZcHbchibH+PXpv/lTsIWwj?=
 =?us-ascii?Q?ALg+ioOSYtVE156cGtBxD0WvMUJ5/SwPrInpOKXBTVQ34NSit9wxzU/p76X0?=
 =?us-ascii?Q?HusOkw/vsTLSiwTeT7tHun1JDZC8w1c=3D?=
X-Exchange-RoutingPolicyChecked:
	oyxclrTkhpHmpPbe6ISfOxVyRkOK4AlJVVTDzdgnD0WQcn/Yu/HpX+x57hmcGBQU66sOmVLdFzI1yadkcRAF3gSy8joTAwcUhKfCS7k8oatrdwwaVgvVYtB5eaUZj+ZPS6HRg/vwoA7zQtQGf9Nz5mX1fWxgBe4Wteqcl2BXpZBhrcmsEby0imBg/Z+c3HomDAHdKOuM8Gnab4JH7wxTGV/XeBGDtZM+KNQRoM7koaeTLCX99ZaWH75sffrlJ118ACKgXx9QE7pzf61M2Ut40fsoeUfUez1rN47obSnVMI9nhW+rV3SCJvZvtSuSjMD6P7GclBunwOfyjxPPuwsZnw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	yLe2BMNexICXMPQjBZuYC0lT3ovQSQcegn5k4lkCMvVMEjCdym+52bWkIlulOcLM/qtL6QYTyeeRw9DVwUxrpd4HjQ/JKsH7LdZs70+lZHrwG97pio6Q6Unhgarw2/KjxVL0Y70faxuxr1J/0/z35ki329OQdrjPwQyiFq8H9b0gNswG5oTQJIU0dVvAZH3wgD6tRt82UcxtUXluDEt1SJTwyGIH56LwidVNWWwMeo9DrGzFGQGCA9n6KSB3buMja567WdkFsNkPt/GlLuKy9g4/UYGKO6At0pFKMjXc5VKEn+OR90Ohc/A73fVcQU3tOnn+99u2TE14Lr3rBXNm9QJp7vTNgn9FY/PnfUibSW7T6MlcQG2WRU2iJ2ZH8k2s8sQ8X6q/cZ2kwJmJBvnCH4x5GkcBbi1U938evTk+ekyRYCe2K0FlWkWBsSIi9zJ1+h6oz6C3nZI7RNqIS2tat1q262Ou9P4zXTCMuD6xFHKVgIiOqqWg7oYPIUAnHTD/Al2cwNNAbNfFEURTaAXLRSrFnsr8OSaa9xOnbBP9hqdW0mnycr6WlhdYkcpM4zD3XEVeSP1NfxrL+OwMY+Xxxy6E/85MGMMwKl1zfbVuDf1vJI3RErDqKu2HOV4GpE97
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 26641bdd-8b6c-44b6-5b84-08df6161f9ea
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 02:02:34.3315
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MdB/BM2LK0crc36Oi/Uu+fKuOLMSWj9PMBEHL1o0RAzK+zWB4hhbNnp24T3KbvaH+f0cHFTyoH1Lib6R19w0vfCV4LN180AgUgdbKjab9Nk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY1PR04MB8752

On Dec 17, 2026 / 23:58, Chung-Wei Lan wrote:
> Two checks of block/042 fail on devices where the I/O works, and a
> third would:
> 
> 1. test_max_vector_limits() compares half a logical block at each
>    vector, so it runs past vectors shorter than that. block/042 fails
>    this way with scsi_debug on arm64 (dma_alignment 63), also with
>    sector_size=4096, and with a loop device with direct I/O and
>    4096-byte sectors.
> 2. test_max_vector_limits() expects a write of vectors smaller than
>    the virt_boundary to fail, also when each vector is a whole logical
>    block. Such a write is valid. block/042 fails this way on nvme-loop
>    namespaces backed by brd or a loop device, with "nvme-loop: set
>    dma_alignment from the namespace backend" [1].
> 3. test_invalid_dma_vector_length() reads back with pwritev(), as
>    Chaitanya noticed in review [2]. No device reaches that code yet.

[...]

> Chung-Wei Lan (3):
>   src/dio-offsets.c: compare iov_size bytes in test_max_vector_limits()
>   src/dio-offsets.c: expect a write of whole-block vectors to succeed
>   src/dio-offsets.c: read back with preadv(), not pwritev()

Thanks for catching these. The three changes look valid and good to me.
I have applied them.

