Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797581397;
	b=437NzX4IwsCTH5UVQt8VfmiXnSS9mDabCgRNov8GTDwTm8KYM270RFwS/haJMABtJwAV
	 7fnNegs6R8CQ+d4W2JuwS1cIgLsoD4C3TdFJTpSlNys3daR9B3aolCqRo9jtu4KMgU/ui
	 6ANsd4rDobDjwLY7b09KXsJgSeIyHzzQVlX8UMocliuzmTOI1lNqHeGeB0AuZIW3w++E0
	 k0WcUtTwwNMibxhrfFyP6570QonV+iN9/XwutVX+TQcIVrO5m6hSQuCgJ25yK8U5/vtHq
	 Y3sbAkrovj1NJsLB5h5QBwAL+EaP0ce3XRt2cIQZmM0VD1UU0AjrvubPyEat2ul94cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581397;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:WDCIPOUTBOUND:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=nBpTHR9BAvEQTcjIHoi80dAfXhGFNKKbRB1gs27IYg0=;
	b=fbwivja5OrX7wX8IJvFJvRd4BjgKnIk7QTb+c1bKTHTNC3FGd5JJzVYNWLWztuZyGL1U
	 43VD1dfJwaysu+bYzTzWPDx9JzLYc22zawdyfEHV4lvtBz3tJ0Ip3XbsG2K+MAwhAuwr7
	 ZYNnNIFanLBF6PZuerFeNACl0S8W54jXDQZDL6RKERNECUuBbPSC6unTSpOFYK4hcvmOp
	 KDdtT7lldOuXh5DH7m9hYYK7SFzavl9K1H/bP/bTaIulQqgQrCtfxdhzF0dBOu945k4aR
	 RdLFE/PZSHUD4fXi3ODmbtMIfs394Z6+4DEU/X2i8I1B6XJpwlKkctw2x6XqXaMUgQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=p8zPnZGL;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=sfNljWrr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A5BE606A32D
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 08:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A5BE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=p8zPnZGL;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=sfNljWrr
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797581396; x=1829117396;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=IsJbyMKBVPMezk0xUVrbrSNP8oCY3A5hbN1v5qVEuig=;
  b=p8zPnZGLbrmLgETJwDCSCD9cSlelQaBnzFsH8JMkEr/ieb5oFam064ib
   s5V3V6YeUI9Ld1b0VIbmKwVTKqZBiPUJuMBIsdgX3605sh9AFlgqrd2Wk
   p+akRQYzTmEubwCCeg+cBYacBvtXnY+//Y+pVsGrfc9uyetZilzK3k+X2
   lj4gioMURDPd5aAgLfYhJkfs/bT1xbdg26v3DEr/obtXwy8pj2maNLfo3
   SdjKIjd4W35KHhfkMzVmDSenId2YSUK74qJPLkE1sBsXH5qBzp+cbDxz7
   eNHXmMtZGJO3kyDyImLNgLhwVNUk8WzoRElVj3cvNPWMc+VxTEZxi6tFg
   w==;
X-CSE-ConnectionGUID: Ls71PxJGQk6auhwevgtgcA==
X-CSE-MsgGUID: o/Z0LMc2T92VL2vb6Vjn3w==
X-IronPort-AV: E=Sophos;i="6.29,107,1794844800"; 
   d="scan'208";a="159427265"
Received: from mail-eastusazon11011044.outbound.protection.outlook.com (HELO BL2PR02CU003.outbound.protection.outlook.com) ([52.101.52.44])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 18 Dec 2026 16:09:52 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YYr3DxZMGY+c2ZuhUCiL9BV3FGTfrw79oG4NgI+9ZiWpkLMoRlnT868pg9PvspVBKHig6siRHg/+WepusdlIlJvN0V8U8qmbz22B4kBEK2QnWzW/bpyJ6lqxuokePWJdZsi01imOmiHZa7MBRoy+fuLcaUepomvgJpLDZzOFDn8qvhIlSS4dvqFyRAYsy8Hr16RvlFRR8wzNgKVEei92xwWaiTDNh1XhCvx2GDgZuWQLIBPMCKpPCfhb396zw8pYkKfh2axDyIBzb7G/lCuHIPW8fEz0236In14Su/e5ELmLt23vHT0SyUpiGvye2GcweRAEWrcgm2KNKB3su6QaSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nBpTHR9BAvEQTcjIHoi80dAfXhGFNKKbRB1gs27IYg0=;
 b=Fk5vYM9Ruq3+V01cv8ZANYShglp+pXBjz6/cEqP+MhhkYQ48s2pjztwTQSJ2Okrdk+NDpGRYDtr/uUH/9VhkrFFT7LvZuuUqPnp8SGjhqeN59Yhkt+h+PB8OgsO0MrAnmKX+0WIg1Hy3s/p4eDiPCl9PSS45hX8vqfliCI93qHPEGUG+MA6gdtDKCemRspwzAeUspeEP80Q9QMbo50mhAUfnnyILQdozxxGquUwzPqkU1DRzCXrhXKFLGoblKLv+NX++KvwTbSrBCEMwIDO1H7g1mzeuGts70h6LJAIsMWG9OB8sgtTcKXHTyZJ//egtFQ8YHW5ExZHmla5z+6srbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nBpTHR9BAvEQTcjIHoi80dAfXhGFNKKbRB1gs27IYg0=;
 b=sfNljWrrHqWqbEL3FOjH3B2fDFwUr3nLJ4wr0sFiat1XsYPM7IAwC5NdgHm36p9VT6ZG6H/oTbFf7xtilQq0j4HsFJgKkyqMIassk6fbeLPMboLMd4Fg8R6/3sySdS+jGMH0nLYX6DE3iXlUg7yk1/AFT77qapMG9UoQPZMZfvc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by IA3PR04MB9229.namprd04.prod.outlook.com (2603:10b6:208:529::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 08:09:50 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 08:09:50 +0000
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
To: Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	linux-block@vger.kernel.org,
	Christoph Hellwig <hch@lst.de>,
	Damien Le Moal <dlemoal@kernel.org>,
	Chaitanya Kulkarni <chaitanyak@nvidia.com>,
	Niklas Cassel <cassel@kernel.org>,
	Hannes Reinecke <hare@suse.de>
Subject: [PATCH blktests v2 3/5] blktrace: check that ioprio tracing is opt-in only
Date: Fri, 18 Dec 2026 09:09:24 +0100
Message-ID: <20261218080932.582125-4-johannes.thumshirn@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218080932.582125-1-johannes.thumshirn@wdc.com>
References: <20261218080932.582125-1-johannes.thumshirn@wdc.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0121.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9d::12) To SA6PR04MB9447.namprd04.prod.outlook.com
 (2603:10b6:806:436::21)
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|IA3PR04MB9229:EE_
X-MS-Office365-Filtering-Correlation-Id: cb796dbc-675b-498c-23b4-08df5cde4a1a
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10070799003|19092799006|22082099003|18002099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261022113327099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	xUZf0nH2fW5/CYQ9lcqRJ9YZFSfGeVs21za2uJy06RtxP5seNXt7Sf/UwZKX8APes6vZjrlHfuFnE4Cv1MQxp7+zNgcDvypZrimVEznJwgZ2x+SleomEynFIoXqaZNXmq4gKXqKc/pwF6ONI/AwMCfQLn96vbxFVgEGBiM4jzfvUWyG8WIAOORQ9RNEH/1Oty9wMT93gWA38avrtx0uBfvT/shQHb5JcxDCkn5MB2w6/1OgAcJO4v5VaaT2Y7HEpu815gjyInAtt7FJJp6LeFbPCj6+ZLKStRxRQtCU0Iw5k6aehPx6pRd5x3Ah3E+wQO5tkrTF5dnN7t0YIAMqKPsVaEO1+qXQ8iHyP0uzFNfpHKURH6SOoy+WO/pYfiBtl3sY2U7MZx+ZyjuNUxoNOmRT7DytH8Q50IDht+DK9fTVOR0MynW5F8hq/FqQB7QoOtZV4O66FnFjWEnFTqkBwCjCOq4Jqz+0t+Oj4njt8PosmF06cXipQcrvgXcuJo7ev91yQCsmSv3lOMHOxDg/HEMEgldencOBvLpICp4lkhESHen/8GKRQ76/JXUYDKHlWCrdIBlg7AA/p5LVbCIqYmaVjQUjAIJiZoH3Ixzwg895jJo5TBdyprQKscul/FUzRziiwNV8+kXC+2XQQm+AH4OSYGn0M2v8ieI6qp9mOvi8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10070799003)(19092799006)(22082099003)(18002099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?jaml1T0nNyR+u8OCv+tvKoBoYshbj82qumiasQg7VFuBBWGwha+ZFTOvPDNw?=
 =?us-ascii?Q?bbDockIKXkzzvSz+TY7KYnSXIzSz+D/qtSCBeS5Fpu9pQgCWuO1MeHXDgolm?=
 =?us-ascii?Q?r46voXHNXLoGduAsLj6cHQ/286EeJTHZm31rqLoakHy/8zYt4v9bLuaeUMKo?=
 =?us-ascii?Q?tP9vliTLttIgobh9n12FbsXP8dVZb+drONWNuGx35DVHvEPheYc23tt0JB0H?=
 =?us-ascii?Q?NVZnmBdlg7NNk2GpcV/mC1jx3zQtqgCpIpoXyTqolWkKnoqlrw2yriWcqfbc?=
 =?us-ascii?Q?lFijDhCETgYOfBhKQHRlxsWhb5YxQEFqVF4tpdupLaJ/nxw4OQKYOU/TSG+r?=
 =?us-ascii?Q?gWNM9/0XP7lU1Hx3kpbyBzcizKuweqMfdgt5ZAT54X8XMBQ4EPaxLbN/2TGM?=
 =?us-ascii?Q?Wfjmt/CADN58CxZJVDRd+/WXRQGeoPCijlpOSmzpnHt/YOBDJd1w2PQ4eMDl?=
 =?us-ascii?Q?Re6UzsvQHDpu+YSS6S958mY/hkHHVACMkz4TggRgbeCyxV6rTY9q3GZMJdki?=
 =?us-ascii?Q?gvl5YtvFQZYAOFwkBlDhzTuJUXQ6kGYEQrB1i91Vv+2ZbrmeQ/UyEmNjur/T?=
 =?us-ascii?Q?FrYY8EOob97q+dR/CO2ihN0aCgDmJkhKJg53oVBmEzIasBrfAbF4AnNcmPgE?=
 =?us-ascii?Q?wAfT8mcSCsZJdSfrEUtWbGB05sCWYSb6oKkR2JlByudUXm4fIsvd5E46PtcU?=
 =?us-ascii?Q?9SUJzypHt014UdToBex15qx9HT/YbdAxSLuzGK6EGbF45APGrbNRXGkOh0Zc?=
 =?us-ascii?Q?qcJy/URwq2XNVFpRTeKjv11trfPq0zd/RKJIv0R0npu3vL70js6IIALAsyuZ?=
 =?us-ascii?Q?ExHkZ/h0Wbqsuq17xfD+33n+TequJuaKqSxSh4OTh+HFEp5PPMJmGE/bNZg4?=
 =?us-ascii?Q?ElzkOtw1IYJx9AQDBioCns/vGALychxr6d5avQ/zrM2uk2izANbcEpEkH6nE?=
 =?us-ascii?Q?UowJSf13/K09juJ5ZsNJW+NmxI0RN1HrrXDczmPZZrDii5px2ps4XNhMAtK3?=
 =?us-ascii?Q?PYkHC1QUMdG9CuYlsIx+CsaArmeWTTkZ+97m01zBtXudU/hWTrtqCE6q1orS?=
 =?us-ascii?Q?eVx2RojYKTv5UfpjiQoawLvAZcLTi2hhvHUR7u0/O7wwBRA2Xd4zUdG0WAnh?=
 =?us-ascii?Q?ap1FFudfwfVMCTpTb6TJfZyF7ZZcedIpo2euZtvqCDk7jaHSNYNjNsDnL3NB?=
 =?us-ascii?Q?ozrl4IrGVdBH6aqp2Fq3rxh8r5iEkhKyYO9K8kI/WIfDI1uPE29BTwenWsSG?=
 =?us-ascii?Q?hfAy0sFiLywh8sdBEC+qLYj4sYuHmiuZrBPCkFhFfHifIOG4blHM/Udnu0x0?=
 =?us-ascii?Q?1hpVRUFUVhNkXscIB2WngZCwC/23kqxUJCKsHmMqwDa3zkdSnl6zjFLZ5m7U?=
 =?us-ascii?Q?Sc4rQSH+n6Rhpqprm/aBWfpzDbCC/VvhkB345uNxIlJam4rvp8xGvF2Pe5cw?=
 =?us-ascii?Q?2i6n5ly7iksg1r9nwqn/ef2phuKz3sSfo0qc3APGU8lnk4HebtmutE7rOXnW?=
 =?us-ascii?Q?tJrA1wOtv7XQ0fTr/4/nLAxp/XFpw1s6gVDiZAe2ouqCRWRhIFQeJX+OsF8w?=
 =?us-ascii?Q?JikhnH5Pb6OMxNJmKSp2QSR7wogQuti7am9a6leYXJ7j845rBpSnpkae888D?=
 =?us-ascii?Q?HCCAV2pmY6WUXmukz75V2w1Elqxzsp2ITVX1Q4m1/Laf4sMeWxcgNqfr4I3W?=
 =?us-ascii?Q?lkz21U5hgC99eYfFn49yJuYs9BLYJ8TRidoWH1hu1gSjzTWBbttYItQ8NSkB?=
 =?us-ascii?Q?pkVCK3iqTcb575SYSxpBT5Kf0xLiZQ40zIEK4aj/qhOsjq0bhlogrEWnX7++?=
X-MS-Exchange-AntiSpam-MessageData-1: OxzagxAEkSquzHWfOuJku3SruL8PdWAX4aM=
X-Exchange-RoutingPolicyChecked:
	J5YTV9LKkYRJ+6Fo/SGQsleLFGkX/FOVlMGp4kc0+Kew66ppRVaUbxuXGTgDYPZtnTblOFomaKSpyKoMcUUu/cAqtKs53h9CA5S6s/JA2TUDZk8xWsxQYwclvfH4axJhdK6sG8NU99JOEk/RCAcLM7GWQxmdsX10oWmjtHfmFQCTIeiNXTkY0Wa6tsAefMfv/OeQu28tzIayv0DFcc6XsouriIixizAWK539LfAQ5A0WKb4FraL1sG/kwJFlJGyD5Kxx/nJBMVQPmkr0izN/4Cj0do0CAXDt+S1JOCEnn8knX2l5ZUKazhCcV6fKloaJqeZBbnGUArTs2m0Hnd8LyA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	eRSFP0i0Z94ejjBIOCoHVTA2WzZCcgjNs359L+4uW5Ct0lShxkFPcV5EcAf6w0HzKIzZDnk0qMJfO2dSXzSQVpQ83ssZaH0fbplte2aGiQ3AsYyWQ2PC+0tv4sFAxe2Qk7QUx5T/pbxCPdH+NfUPe/kLKQPHUKDEyS32GFP8UAMDaxZn0/sed7+QtXqGzcVRR7ZSKwrWt8mPKRL6zrmxOJdNSkMsGaNMBUX1bTzTjRxu+/aaR2DV+IWcBoLdNFdgjRk3QKh8I+IlBGIzzhwVrnJazu+1QI4pDoIe3B7UoLW3qMOmDkfNaxax8x5j1BA0QzvD+cGn3EPscid2ptavX+ZSd2jDO+NTkL3OoHjgEVQ+ZYeVUiPce1kVFJXFqyfNiXx1p1Nllsx+5vsk8jf9+CETFJs9uDit+g+t1jZtb1+eBdSBgWosDbLcgKIfwVHnFE2ICIQYaPPAAIY/dwPI1yM6tWNYvsIdiDq6cscLxaxWbwNZtQoBI9Ez/ANeSY1lG5yB7Qx1H+NQMXA4blqIoxn3NPJAK/RizXK6Yvj5dafTMO5nFARHm7m38SS89LtB1ljTK13bnqUTKKeWg1hHh2WkQG80kgr1vySk8mrPHW4pwiX7NWbsKi4Jn5Gb8SCz
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cb796dbc-675b-498c-23b4-08df5cde4a1a
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:09:50.6388
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 61O9pAohSpoENV8HUleaXoJ6j+TjnHwNeD5AtnwFm8O6w9i820NAzBVmoYexwKZqzmv6pDmSahHJWDG72rCwSB6aHiM+P6gjatvePl07Ae4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR04MB9229

I/O priority tracing is opt-in. Check that traces taken without
--ioprio, with both the v1 and the v2 trace protocol, carry no I/O
priority and that the default blkparse output keeps its old layout. Also
check that --ioprio is refused together with the v1 protocol, which
cannot carry it.

Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
---
 tests/blktrace/005     | 80 ++++++++++++++++++++++++++++++++++++++++++
 tests/blktrace/005.out |  4 +++
 2 files changed, 84 insertions(+)
 create mode 100755 tests/blktrace/005
 create mode 100644 tests/blktrace/005.out

diff --git a/tests/blktrace/005 b/tests/blktrace/005
new file mode 100755
index 0000000..9c0ada7
--- /dev/null
+++ b/tests/blktrace/005
@@ -0,0 +1,80 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-3.0+
+# Copyright (C) 2026 Western Digital Corporation or its affiliates.
+#
+# I/O priority tracing is opt-in. Check that traces taken without --ioprio,
+# with both the v1 and the v2 trace protocol, carry no I/O priority and that
+# the default blkparse output keeps its old layout. Also check that --ioprio
+# is refused together with the v1 protocol, which cannot carry it.
+
+. tests/blktrace/rc
+. common/null_blk
+. common/fio
+
+DESCRIPTION="blktrace output without --ioprio is unchanged"
+QUICK=1
+
+requires() {
+	_have_null_blk
+	_have_blktrace_ioprio_userspace
+	_have_fio_ver 3 36
+}
+
+# $1: trace name, remaining arguments are passed to blktrace
+trace_without_ioprio() {
+	local name=$1
+	shift
+
+	_blktrace_start "$dev" "$name" "$@" || return 1
+	_ioprio_read_job "$dev" be 4 5 1 || echo "fio failed"
+	_blktrace_stop
+
+	_blkparse "$name" --format="%a %S %i\n" > "$TMPDIR/${name}.fmt"
+	_blkparse "$name" > "$TMPDIR/${name}.default"
+	cat "$TMPDIR/${name}.default" >> "$FULL"
+
+	awk -v name="$name" '
+	FNR == NR {
+		if ($1 ~ /^[QGIDC]$/) {
+			events++
+			if ($3 != "-")
+				bad++
+		}
+		next
+	}
+	# Old layout: "maj,min cpu seq time pid act rwbs sector + n [comm]"
+	$6 ~ /^[QDC]$/ && / \+ / {
+		if ($8 ~ /^[0-9]+$/ && $9 == "+")
+			dflt++
+		else
+			bad++
+	}
+	END {
+		printf "%s: events=%d default=%d mismatch=%d\n", name,
+		       (events > 0), (dflt > 0), bad
+	}' "$TMPDIR/${name}.fmt" "$TMPDIR/${name}.default"
+}
+
+test() {
+	echo "Running ${TEST_NAME}"
+
+	local dev=/dev/nullb1
+
+	if ! _configure_null_blk nullb1 size=1024 power=1; then
+		return 1
+	fi
+	echo none > /sys/block/nullb1/queue/scheduler
+
+	trace_without_ioprio v2 --trace-version=2
+	trace_without_ioprio v1 --trace-version=1
+
+	if timeout 10 blktrace --dev="$dev" --output-dir="$TMPDIR" \
+		--output=v1ioprio --stopwatch=1 --trace-version=1 --ioprio \
+		>> "$FULL" 2>&1; then
+		echo "--ioprio with --trace-version=1 was accepted"
+	fi
+
+	_exit_null_blk
+
+	echo "Test complete"
+}
diff --git a/tests/blktrace/005.out b/tests/blktrace/005.out
new file mode 100644
index 0000000..ffcd687
--- /dev/null
+++ b/tests/blktrace/005.out
@@ -0,0 +1,4 @@
+Running blktrace/005
+v2: events=1 default=1 mismatch=0
+v1: events=1 default=1 mismatch=0
+Test complete
-- 
2.56.1

