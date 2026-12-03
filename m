Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796290106;
	b=WbhuOVoFMY2qoKh8Zdg8j2sUlZvCVAyHb7ltbxwrOrf9CZ44yRZ+j2oPIISZqXnnnfSV
	 7C1PTMtd4OuJQMK7z1eZpSjZfZnutrptUG3qvRaIpBJTlgWFf1wNIMGHdW/IbY5kq9nG6
	 pbFOJIrHAduMocQPic/14dTyHCduhlNcxhMYnbBXj1ceX0hADklMjjYnhfgMhAUU1tKeG
	 DWCW5TRYwENJZK4oEBDi3MIsFvB/CWHWPsALBgPmZyK2l5n1qWcrLpkjQBja35iW+xNH+
	 f8pO88EkYMk3qAjxDHKIWJ7S5TMrpEY+v9LcZ6CJUHb6x9GHtw8mTEq36gnRqq1vYJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290106;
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
	bh=L+rQVqNCJk3iIZHhouVXLoCnlIEMdq4Sn+gR46TSTQo=;
	b=BykuNCiLFPG3MZ3irWBtnLbXIawWJRdmoBMdBe2Sjonp+aIumVU1UXgtMEFpvkWmPztf
	 W7BUku6l4gKK0s4BGL+aM7fMK6SFaABLmxhYPVwH9/j8GjQm8TCt+kaoMu7aEvEDVszFT
	 BY2syjYrdkFFIbWtQeS5gGrjpfUBHoPniazhgnXB3yhytpApui7hNjTqaYYC9jMHCPtjt
	 DzeOoi3v75W61oYaSCleYPAvgDGw6be8NkOm+NTMc/pq3zTwJrJymHisfFBY9ZJkYB9tx
	 PCv3dXbnKiEhkVBxZ4XgJRnf1cVTkYoRGDnX+XZQRQjfUEYF1i7yMqjM/JLUOCjE78w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b="KS1c/QxL";
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=d9dgVQsG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3676D606A336;
	Thu,  3 Dec 2026 09:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3676D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=KS1c/QxL;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=d9dgVQsG
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796290106; x=1827826106;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=uKopTkjkXRk+oUZBvYjbk7OhYlUs0aXaMBgdHjrc1Ew=;
  b=KS1c/QxLkccr5LgSQ1V7fXv0tn+5lMuFhhPJjQNRolzcapfseljiZE40
   3vt96KQt6OCsDEHAhUgG4olmIJuPwdZteBMgm4JGBzG+xNH2+S708b3uz
   G3/vaUS0/4ZZ0j3BtmnIaTW+GlH8vw+TH0YPop4WkI6QNf+YfVfQOyC+2
   XbYZ/xjVO/GG487OPmbpubYQ7P+vmErNBf22lde7Zx6HL+Wc3rgHMq8ag
   01Ux828Fl1KbdZ4g4ZxB/urCkj+5ZWRrTORa8A+pRj7fxVe9wdxt2KYBo
   JLwHKV/p7e/RRIJRMnGh3mzPk/R6s3ORBIFHUuOgpNWqRtr6zxQ/aINCp
   g==;
X-CSE-ConnectionGUID: dDCvbNS9S7qHsghu3HZpTA==
X-CSE-MsgGUID: +sd28m/PS7CCozqPR+kxrA==
X-IronPort-AV: E=Sophos;i="6.27,248,1786982400"; 
   d="scan'208";a="163374557"
Received: from mail-southcentralusazon11012002.outbound.protection.outlook.com (HELO SN4PR2101CU001.outbound.protection.outlook.com) ([40.93.195.2])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 03 Dec 2026 17:28:25 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cqhzAeLKysf0VQ3i5hnFm4KH0oo9qxVKvZGdWVIwA14ao3cllR22OmSqPHWJYVdgvH2TtLrn6pXySO6y5heZLBGX3ydLY9Ldjdxstg+/KPz5q3LVxcbcWbnPZkkFSi0Fs3RrVo2cXVZ+s0Og9eJks/PF4gSr3LnoXX7WgubWq57TnmUbL34OUyxjPILaiAkbKzqB+tyMPqP73qHBNn5xONj4ZJBXYtDOGFYFLLInZsLPNm6sk1qR+AWwdWYMF2CI2hRGeIPlLJeHCSxFCSJTorv13SE2WWDHq7ZfeJEf036X32k7ELhykB7msSGexCHwbhUtmVl0DDorlPdDCLsr/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L+rQVqNCJk3iIZHhouVXLoCnlIEMdq4Sn+gR46TSTQo=;
 b=iTMnlGHwUChsd6ZxOziKR65VsfeLI+WZVduKUqfV93mX0mHRkJqYbCvA3knwccdW/yL4CKOU24qlM/OKuVE2lgGYi8svZtdqc0omnh/cLDju8GbtgClclwlUZTp/9zvMf1G5h51VaZQu22o55wTG/Aygrrsh6U05CgavjPts+c7vbiaKqYoAHW6GJyz+yfQuOMlqya0S4K+YJwhEc/CdszHkc+7PrY16aWwfGOkay4PlaZ5lMVi3woCAl4+qSz1rkxSVZ+6R02DHp12aVibdjHwTt4KwgWh1UGzMWrYUbHLC/QBeRrI10Lw+okuyEBSVDp15R+JuTi21eUC3phXmlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L+rQVqNCJk3iIZHhouVXLoCnlIEMdq4Sn+gR46TSTQo=;
 b=d9dgVQsGkG4tS1URgUmWiu8I0RegfGoDtGjKCyLPquaxBfj3ZXFa5xp/NBRCUCq1WWko69kz0KLFsmtv1DeXWfT6BylUlGs4aFW+ng5YyPKuLLAFsOI9b1pqU8PfPiKg2PKmg64b9Y4klNNpWzlmAdS1a4DPw5X27e79jRjNQPY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by DS6PR04MB9917.namprd04.prod.outlook.com (2603:10b6:8:368::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 09:28:23 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 09:28:23 +0000
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
To: "axboe@kernel.dk" <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
	Chaitanya Kulkarni <chaitanyak@nvidia.com>,
	Christoph Hellwig <hch@lst.de>,
	linux-btrace@vger.kernel.org,
	Hannes Reinecke <hare@suse.de>,
	"Martin K. Petersen" <martin.petersen@oracle.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Chaitanya Kulkarni <kch@nvidia.com>
Subject: [PATCH v2 3/5] blktrace: record I/O priorities if requested
Date: Thu,  3 Dec 2026 10:27:46 +0100
Message-ID: <20261203092748.1960101-4-johannes.thumshirn@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203092748.1960101-1-johannes.thumshirn@wdc.com>
References: <20261203092748.1960101-1-johannes.thumshirn@wdc.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR3P281CA0074.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1f::12) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|DS6PR04MB9917:EE_
X-MS-Office365-Filtering-Correlation-Id: 199dc258-ac2b-4d9b-2225-08df511fc729
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|10070799003|23010399003|19092799006|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	cGkc195JDKzZ0JDcy62V8dcIGJCbAxtGTHbu6rNpnsNv9zxxLkXcZKu6190MrS+qBTvMEgrc+NEJBYxCyfQZexLCd1wv6FeCw/4NehRXOYYNWQph+Qz+AYOPlx/a6bSpfsTnXYYcuHsBpdrBuuD+IS7OX6EkoDDS296089txRk+VvSPLNv6SObDYGyc4eWh4wErbKGcDMZKtqnQN7o26EnkKjdu6zOBz3eDs4M/a1TBQFtzFoXNTgitCZWOpzB5V0PGUy6SXpNaluaQnkdZJqdNWeqBNcSzWJG7Lr9tmDtzjRSt2odJQK8dd1+B4Dkavo/5hLz+Yw1eyl2q7vjk2NolrN5J7d+0azJQC4ZonQedSf3u+libBbIlr/KsG24Pbn8/k0ZpAlWwIFd7/XzRmdIDJWb6ZCo/dRXVS/8l0JVnnlqhQsAQkYjqI0MbRBTdeTzXg5t/nhWAA3+ARpeYYQT96e2KdV2BZUwh0Nvax3IxWV/DHFyNPtGy6SDHR4D6oqI1qq4CJkKHXBt0kz7BYEg+k8vx9eN/ANsGixaGzz4P0E/fwd4FEDiCGv1CMnKxHSd7AIrt8f1O4ApYyiPyAY/Torp81RbRAcrpAzMOKDtq6dg2XYMYgY7OkuOFNthMMyENdduQgypOT+LSGz8x5bLemqntB75K7NP6VES/btBs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(10070799003)(23010399003)(19092799006)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?QBnaYog+DZDdkiGFQWi0ZgZDgmYVrVjN89pK0QEdXQL/HCwmj5+aF5yqNGyP?=
 =?us-ascii?Q?NxTQN2r0ABDfbWwAJDQIs/D58Cs3dPkMfUk7zbVkwNxZPU9mb91CjgNyNmVy?=
 =?us-ascii?Q?dtrmMEYNAkx1xgWSo5r0x8nZ3ysvVb9tXiafgbNM3Np3/OVkfMWoOjPombU8?=
 =?us-ascii?Q?hD3oLx3g65dqE+d0EhuaKflhiosc/ZETuTgA8NRFFiiR0eC731ALCoHLOVBT?=
 =?us-ascii?Q?FLQz4tEN2XQ2Yg0gPFZu9khCfHThPbxkHwRZ2FAUPCAjZboiCdelGPCaNnJ2?=
 =?us-ascii?Q?dYzoHouHbIVaGGKojvH9bN4pZqlMOC2JhwSfDBXkROjbPb8DTCi/CZzobvPS?=
 =?us-ascii?Q?Vpdl9s8AON/jhm0/lJ8q8PxpJGapZ9YbiJFpGV3Jgk7s46gQ58CMIIZr8nWD?=
 =?us-ascii?Q?BZ3TfsddoJglaTrynkHmD2aXLcD4EEdTNl+QuMzvsGTeg1UlTNHMxlghs9MH?=
 =?us-ascii?Q?a6vUer6gdUjTNmr6N6mrNRg6Ytgtd7BR58TsqmnkZXEU/xEC6UpUkAgvAGQ+?=
 =?us-ascii?Q?yjHgsI0ADJ2iNaRXThx43g1PzKrCrvQ94wlZDg3fvuLQZYffUW3LKsVsaMnp?=
 =?us-ascii?Q?LuN5BDhrIAlGNBZRBrc1A4bA2ZpK8fftBezmZhl8iMGpUu27fXsngcJ2f1Hk?=
 =?us-ascii?Q?KpsJ4ipVcVzDNqDLOuabXNdYMPN0JpqMSVimPIEw4U470yNFnGb/b/7xEVCX?=
 =?us-ascii?Q?/5bvmbvalQQ8Y/MAcIq7iTLoERm5xnQLqxeJK3UMWxbuGzXxAUv5rzD8B8z5?=
 =?us-ascii?Q?C1mAMPGC/fz70FzXzLnKI9KtCUcpIEYdC1FL+SmH3rP/wtQZYs1iOKcybha1?=
 =?us-ascii?Q?rEUR1hwHbKLb44Y49iT7xXnRSSQ42L5Ieln4OAYcpUBJoeU+yjbz6LRqhedq?=
 =?us-ascii?Q?6n03OGaIqdaw3tx44BQQzLznMP//ShXGKjWt0+iM6hMY21iEPnFVeiTkqJbT?=
 =?us-ascii?Q?MoHFAo7yK2XCLnQUf4hxvh/c3GJYYW3m6mkVdRmo5+nhzJWm6rieYAIMUp+P?=
 =?us-ascii?Q?zRIiUmi3eN6IQG20Rx60ky+jLqxQYbKAeMT+hM1DOJ3yGFvKJ4FVtMf9REIZ?=
 =?us-ascii?Q?6txQK9FQESUX8ZKh1fqNNGe1UK0LUlISOdNk5254sraUh+0JVQfHBi984acy?=
 =?us-ascii?Q?KeIwOf837p/GtcLjxy8JFied+5njZoiX+0T+7ks25puWikmP56oSLUFAVual?=
 =?us-ascii?Q?802Fc9h8q6qUYMhkU4YlBv/fQAKUQm90+IK35/vvjis5Kn9+pP6IxmgXqQ+4?=
 =?us-ascii?Q?jCqshmebF5osTy18OCJcTJoUBhSxfm47+HuXnVfimbYGbo1154xo5UsoedY1?=
 =?us-ascii?Q?lDnfMfG5J4jpvKFzxk1JKy8sejGTNZlc74BSoci60cYkxpkSSr1ZT4HPo0nz?=
 =?us-ascii?Q?GwVpUCiylc0hA2igUbceM2EiAalVx4+498ew9uw8lxN87efCPx0+B9+lwyXX?=
 =?us-ascii?Q?BsVFQHt4cQlO/r49HRpU4vyOSq0lIfMSmJ2/+K9hepGgm4RwRsn0k9dzBbhX?=
 =?us-ascii?Q?xKb54JmmAllQJb32MCeqAmyCsLO1Y0ALo0cmmHLi4JIU5OsLq2lK3KCbNCSe?=
 =?us-ascii?Q?EL9x4I9BQ2/HjVvW/QZdpFH7/31+IPDP4AYHITZ/hDcIAfqncQ6OYR9Ilw50?=
 =?us-ascii?Q?7KYWPWASqy/+1+5m8rO6zNkV3Ap3C9iA1KcJV3Wozfo9KtcetHLG5yWEq8Ow?=
 =?us-ascii?Q?IfcGYU5ptpQ667h1ZV0Qrod7QXn+2HZ3Cr4zzA/Op9mVIQ7e4RVLj+VNe73b?=
 =?us-ascii?Q?XSmpzOkkPfbX0RU4XkFLG2XlSCg4KNWfIlRaJrS7EYVv5+ECBw3HsEmQmBnK?=
X-MS-Exchange-AntiSpam-MessageData-1: DoTWLD/ovjzL1kbCayQy9FHbKolfSt4mcTE=
X-Exchange-RoutingPolicyChecked:
	KssxOju+f2PzDdVVsD0APaQCS5hIq2q6/WRsjgYnsr4uR0dmBW+XsHugOyyocOlPbJecEe8tHBAcfKyxC80qg+dvef+xyXpUyIwj/fR7VHHipq3TjX2Mo/LrigiaDUttKtP67uJMvx4FkkOb8rwt3nvIdUtEhE5zjHynHzp5TCpkUfVXjYobN/lK9+3r+Md6ecBF2okO/uATp61CZa8/pPzJb82PDTg1GX8yAvroEC5PCn0vD1iXfVFF0lWF+WEx+iwQtE0YKG3d/RAgCqBNzPeUIDMiLgkDy+LGTLYxy3Wl+V+INVFQeAHwPNLF/9uaEvWyqEa44bBixQkwfiZSNQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	vcKLvqtgzWH0MV6baKxgMsyPg4akiVe/lrQ0i9jm+nNpoiPbi9HEBsiylLnxMgvmiCLHZx7KfAqwkDUtidg5Di5h9T4vBX7ZaUR6Kh9fY0LOsFunTB3KP83vqyEE0nljO7PHFE6fzkfBGwWBjV0aGCMo+kLktHo07hMAqW/OuVziemCIIRz9PM/nGoQQN+N1+VlBxi8JeAfm0JNfQtHFvq226yk41dj4Pl/+OJ8qpbWlpvQCaroVH5EVHwJx7qiRsd4hwFCSC7ngId6REozLhQfgMRTzVamDvmh9AbOVlQsXCow6gMk7S1OdWpAbj4beb2fmRx0avdZ1iF2NMfpG0WNlcL+lM+836LgNctkChdf+L8oL6iVf77rLxaMuw8EIrTonAdUgpeqLD4PvjoS2jmwJRWRlqNlfXrpZq/6ToVDsq6GEiDwRgrowfRQdWj7RDOEdUwkNBvkv7HqENv5SYW7+OUelUg6durwRauA2/YWbE9oxcxK6RXTt8ifRv8Qwm+AaQA14QKuuYhAGQeZwuGhCpUmxPAwGNrAL88zIhFQu9OH3wJBw0m6moey0XFu/xsK9lMRMfW4uDUfrfehsA422lfimWhDLYysB1XhD8j0xeiKLMe1h8GIl+U3MiYl3
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 199dc258-ac2b-4d9b-2225-08df511fc729
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 09:28:23.7950
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 40fpXpkT6qYGTyoQZsIJ/v4AXy7aky2qqyzzQ0CUPCDcY0AIqbPDPpY4l+7QMxSQISSOclKbTUUk4pAfCAzVEbTMXfL5Vlffwcy8/cd5n/8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR04MB9917

Accept BLKTRACE_FLAG_IOPRIO in BLKTRACESETUP2 and, if it is set, mark all
events that belong to a bio or request with __BLK_TA_IOPRIO, so user space
knows that blk_io_trace2::ioprio is valid. Old kernels reject the flag
with -EINVAL, so user space can detect the support. BLKTRACESETUP (v1)
has no flags and therefore never gets I/O priorities.

For the ftrace blk tracer the TRACE_BLK_OPT_IOPRIO flag is checked
instead, the corresponding tracer option is added together with the
decoding of the I/O priority in the next patch.

Reviewed-by: Chaitanya Kulkarni <kch@nvidia.com>
Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
---
 include/linux/blktrace_api.h |  1 +
 kernel/trace/blktrace.c      | 13 ++++++++++++-
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/include/linux/blktrace_api.h b/include/linux/blktrace_api.h
index 05c8754456aa..63d76a176e9a 100644
--- a/include/linux/blktrace_api.h
+++ b/include/linux/blktrace_api.h
@@ -27,6 +27,7 @@ struct blk_trace {
 	struct dentry *dir;
 	struct list_head running_list;
 	atomic_t dropped;
+	u32 flags;
 };
 
 extern int blk_trace_ioctl(struct block_device *, unsigned, char __user *);
diff --git a/kernel/trace/blktrace.c b/kernel/trace/blktrace.c
index c57df30750e9..f1a3407d36c9 100644
--- a/kernel/trace/blktrace.c
+++ b/kernel/trace/blktrace.c
@@ -40,6 +40,7 @@ static __cacheline_aligned_in_smp DEFINE_RAW_SPINLOCK(running_trace_lock);
 #define TRACE_BLK_OPT_CLASSIC	0x1
 #define TRACE_BLK_OPT_CGROUP	0x2
 #define TRACE_BLK_OPT_CGNAME	0x4
+#define TRACE_BLK_OPT_IOPRIO	0x8
 
 static struct tracer_opt blk_tracer_opts[] = {
 	/* Default disable the minimalistic output */
@@ -308,6 +309,13 @@ static const u32 ddir_act[2] = { BLK_TC_ACT(BLK_TC_READ),
 #define MASK_TC_BIT(rw, __name) ((__force u32)(rw & REQ_ ## __name) <<	\
 	  (ilog2(BLK_TC_ ## __name) + BLK_TC_SHIFT - __REQ_ ## __name))
 
+static bool blk_trace_want_ioprio(struct blk_trace *bt, bool blk_tracer)
+{
+	if (blk_tracer)
+		return blk_tracer_flags.val & TRACE_BLK_OPT_IOPRIO;
+	return bt->version == 2 && (bt->flags & BLKTRACE_FLAG_IOPRIO);
+}
+
 /*
  * The worker for the various blk_add_trace*() types. Fills out a
  * blk_io_trace structure and places it in a per-cpu subbuffer.
@@ -381,6 +389,8 @@ static void __blk_add_trace(struct blk_trace *bt, sector_t sector, int bytes,
 
 	if (cgid)
 		what |= __BLK_TA_CGROUP;
+	if (ioprio >= 0 && blk_trace_want_ioprio(bt, blk_tracer))
+		what |= __BLK_TA_IOPRIO;
 
 	pid = tsk->pid;
 	if (act_log_check(bt, what, sector, pid))
@@ -760,6 +770,7 @@ static void blk_trace_setup_finalize(struct request_queue *q,
 
 	bt->pid = buts->pid;
 	bt->trace_state = Blktrace_setup;
+	bt->flags = buts->flags;
 
 	rcu_assign_pointer(q->blk_trace, bt);
 	get_probe_ref();
@@ -823,7 +834,7 @@ static int blk_trace_setup2(struct request_queue *q, char *name, dev_t dev,
 	if (!buts2.buf_size || !buts2.buf_nr)
 		return -EINVAL;
 
-	if (buts2.flags != 0)
+	if (buts2.flags & ~BLKTRACE_FLAGS_MASK)
 		return -EINVAL;
 
 	memflags = blk_debugfs_lock(q);
-- 
2.56.1

