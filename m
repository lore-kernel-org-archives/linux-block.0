Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796290106;
	b=1uC1/Tvo+yXNM/rO5zFIfj9fLxDtk91nxYKmrwynCqyD3wdq0s7cnqOkpkmmucc95x2o
	 VHsUHOiB96GIN5GgzSEkgl0jIXsz4/arG1kUsTDEz5LpRVXTvWr9N7NqSSV5p8C3Fyn45
	 V3IAKNNFODDJRexkmagfUlHZb+CHP0PZBdBBQ5yVQdGfvjNMO5Pe6Og7ax5LF2xUvjj/H
	 PTO4uljCZNXEfa2axHQHlVXuHgiRavr0EPHImTMsy+C0K8YjhGBFzvnq+VX77pqHW3Y4u
	 haL2AdKzMW0e3PjOFbZdH4p8RetRnVOx/1jGUQzkhknF69euwgIAqqWIwK7TwYmq0mw==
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
	bh=KZ5jiKsViobN4Ra73mZsTlobWcp+ux+RA8PVcIugcCg=;
	b=cmBNR2lQeGuilxAnHxw0SnWHJXu8xot11rP0zRv8zTkyJciqaw/cjW9kO9c0xQKH3B9V
	 dRZAmZElpgQ8Dlw0VuPPjGOjBMZ9BV0nOrgto2QT6YWwkS1lh4KXDWoEFP22Ue0fkMsR2
	 85CeXbgV+7xe6ujXskHegIfc8onOh6hler7LxD1WgJ04hQyA6WrgfyZlJk8iw5qCxtm+j
	 jqUQjNqKOA9ct143WO5x5uAXzR25wwDYhCYQVCpaeIeDNCpQO87WrDMUD6rug8jMMLbfB
	 2epG5fareihKrzhEF3xd1g5FE680rfzCw0J87qXc9th+MtbzceDZMSko4DFDKXGV7bQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=oDOUMCcZ;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=o42+ORgm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A75B8606A335;
	Thu,  3 Dec 2026 09:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A75B8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=oDOUMCcZ;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=o42+ORgm
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796290105; x=1827826105;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=qi2GSTvSp1VQl0TBNFuEWceJ/KAzkQw196vAOrFhxZw=;
  b=oDOUMCcZt5wm0MQ8jomQqINTlAaAchfVYSqIeKGXNsgRwczVqhBF5NjZ
   zSJP579nWjbjOcwV8Io8OfXBxR7wSgFfpdwJRVItw1ZuK8t13ZWT+TjAF
   YCN2qzJEEvbj2LcO4FBtyjzvu4ogI3IYT00PkRveY587qdcKZ2VTu2Hkx
   pnqgJdsrhKvszGcxo/p41aTbGgC8VoO7JzPwGWTnhgnC9U+1/TY8EvZRQ
   ZEMNE94onJmcwnNNvLdE/Kbx4i83e9COyUxxnAacuEYnlCKe5bIhwNY91
   /emqizw0gIXlCEltlghlXMB71dhUO2oHAKluzM/zEAqR2psByLog4PuEZ
   w==;
X-CSE-ConnectionGUID: fbuI5uBqTLu+xXzzymzKKw==
X-CSE-MsgGUID: v6+r4A5RQdK2gHUNifdFxg==
X-IronPort-AV: E=Sophos;i="6.27,248,1786982400"; 
   d="scan'208";a="163374554"
Received: from mail-southcentralusazon11012009.outbound.protection.outlook.com (HELO SN4PR2101CU001.outbound.protection.outlook.com) ([40.93.195.9])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 03 Dec 2026 17:28:22 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SCd4xn7vjruuNjYyejU4vW/ouu4UvN8WnyVPGxtMEXbdR8714AlZcM7iNeMavs/bAxxWUWwOmBSlVR2YiKVKIGVNjyrBvbom/fpR9c7+YFbmy8KXspBS2YNqWlACh569+za7dyHSh2RfqkETXX3noLWwgS2hDV0aMLMRaMUUsSyoWR0FvD0YqUVNX5l4HMC2etXLe2ei5lxap81hns82EqLHVtB0NfPh7+4CMVMc+NNKx6zBTGyUkTvhAl95G0kQmKxWTFRY5eIGjskB+O8KkDyg7PEwgYpR4PZB3u3Hf+xasZyOwEAWoDW3cfweHpNQZkNL4FZSCDPBCAfF6WsQAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KZ5jiKsViobN4Ra73mZsTlobWcp+ux+RA8PVcIugcCg=;
 b=d4n5UeKRP+8zm95i4zej53b8fphmHSX1zQ4UpyyVH7AEhVwtv8UbBfeSSd1hW3IUu24PckLgWh4heAnHjWdk4p1Do8PIXHyfQ2/KOca+LWTZiRIthlNsJuZVEpOeDvEnY6yeegvmwGdvPfes+7QtBkDcNNg/Cwbj+ltMTyFX4e6qaOtqiyEzu8pFgM7shR3CvDB5rJX9zLJxBYBQ4//uZ9jgC1fx+caQvfwVUqdblvqW4uKSW7PgNMyFD4Uv9Kbxw3MGpGWq9x62P1pWZRyCDgxiGYxidv/pDNWPfpHorWpFLKxw2xGgSE8DXOFcu+Soas7pcQ8UhmJN1ax0ZKvgIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KZ5jiKsViobN4Ra73mZsTlobWcp+ux+RA8PVcIugcCg=;
 b=o42+ORgmuC5TGZZSGccXzyvNNC+kiPrLTRRxw5F3QjZ+G5GgqtG7ncPJxhcLxiKpdrCnpobpOr9IEwzoeGn+WbzDDFSAZID/WB83JQS7R6LZZLNMezM1TW2FwNucBZ/UbChb4qOtItoq87Y/0kkfGUjNO0/ec7sqIS+KaQMAoFY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by DS6PR04MB9917.namprd04.prod.outlook.com (2603:10b6:8:368::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 09:28:21 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 09:28:21 +0000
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
Subject: [PATCH v2 2/5] blktrace: pass ioprio to tracing data
Date: Thu,  3 Dec 2026 10:27:45 +0100
Message-ID: <20261203092748.1960101-3-johannes.thumshirn@wdc.com>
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
X-MS-Office365-Filtering-Correlation-Id: c063dd05-009e-4849-e02e-08df511fc5b2
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|10070799003|23010399003|19092799006|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261102130727099003|261022115727099003|261022113327099003|261022075727099003|261022105027099003|261021135927099003|261021133027099003|261021130227099003|261021121427099003|261021123027099003|261026140227099003|261026130827099003|261026121527099003|261026135527099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	xONx3Lhzj6wgH0rQfIXijNj4+VsU48sf9O/UtaUXgazkHc9xAadc3Jy5X51PvTnzfh7lE2FVckoHGHpMx+ugTscWLbkU/QrXMDBd9Nl90W+y/Y4Tk94pz6jmz9a1vuWKLSpsEWeq/0EgLXLr0Rc1Dj8RaNWi689xrzvdM5AXvIvzkiwIbW9FzAyrv3oWn/0+Auud9DYNL5ZhGLjzw01odpSFpwrArFFgtN1tNJeXLpxYv3UZkxKgzHlTmAEPBEF+qszuekVWsjHftzVYo0xb98ZuB9PxLIJLEaNCDNfWRfDB5iItwnom0GOMY1DazLSpt0ffUY5eRuaCa/XWniLeMYlBO1bjh2uBWf+px5s59wcYvPXQgnlXrqFi2OhC8cfVoaSjpvbwVlYWGgFa/39CEvxiWkWSkRV+tnVfdq61oXPdtuoJQ0V0ZDxe5owL8zBiuqkpNgVlTtRj1gy/Ed4uTQqEbndtk5s62uJPxEKNbpdwhezcBaL9DvyCPI37pHWtImz+EZlHfUiuGz2kQVXDPqe+TMuAYkAG2hmrkFc4CE+mSedxnTB0QYDB0aVf+9sjuTn3S+F6woeWNiZMDWD4WTr8kehr2q6SifcbGnSdJMGLJrqL+n72GG1HhC3T9lgOUyGehs/KmnSvh8YYq7148aa35sC5N5foJQi39YCKrP8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(10070799003)(23010399003)(19092799006)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261102130727099003)(261022115727099003)(261022113327099003)(261022075727099003)(261022105027099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026130827099003)(261026121527099003)(261026135527099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Z/xGSns/YVD6i1oVClPFI+2NgRChuu6d7SYtzbAtCQE2Kxw7lER+gGiYKp+m?=
 =?us-ascii?Q?M0rF5eyO9eLMKtUEcHcGArtt+ag/pbgfpQ7p+fZwa///FzrmGzP0Y3dvMMY7?=
 =?us-ascii?Q?U1lX9vdk3VrMFId2szrkG+VGAPrpjHFAdEEhCKDEy9pGFRb/abjFvElh2e/B?=
 =?us-ascii?Q?v5jaR7y48wlp7jGdcPsVhBNwiTe9BSJG/cedb0clhfeTwqtHl1O99VBpeZhv?=
 =?us-ascii?Q?NHYYYCMiaBfCC66j2tGVMD/JaPFZNv/RrZsTSS94466xBMyAM0UjQkV1iVnH?=
 =?us-ascii?Q?nl1PesQ5ZqRVizjy6BSA3VM6eFkY5OwFkS3HzAx3LTqUX5NRItqta8sECqkG?=
 =?us-ascii?Q?0MxXr33x3Zl7uYuQt1/TSzeK/o1yT6KCE7wIkO7LJM6q0fYc7pwvSHUA/AF3?=
 =?us-ascii?Q?2wz2oH5qwk1sZXYqg6x5keoq/1At2YzyRyGuezj03t2XMGMAz8CVZ7yc/3q7?=
 =?us-ascii?Q?q8YZwLzxFAx2w/92a6V7ZWVJDzM3AQ4AOZQq+q8Lz51f0sft6RePtJBkILfw?=
 =?us-ascii?Q?l8t5MWefWdwahUB5SwLU0rMyiEbcpK7GwenCtu2Q5G3+hzgwj3zbVLYIZYUe?=
 =?us-ascii?Q?qcv+MpSFzDm+c4k63JxwNqHtTD47PRxndWJWrdF7BobqGBy7Y+IIGyQLbM5B?=
 =?us-ascii?Q?PQvRmytsmKyw3boySFUUvDuObHv67vM1Xk5/t2Uj7hP386g60z2Y6FpgVjE1?=
 =?us-ascii?Q?0xeZSvj78Oq2jmFW0aoHkhTIfrLmR9XjSgoxwnqczg2D2N8dDGdiFHI18KOy?=
 =?us-ascii?Q?+dmSlnM7p61Lqxk7r6AtpdrHFLDOpQO47slrLG9b7oY795dkCUUHsVSG07PX?=
 =?us-ascii?Q?5+iYn845TThywDX3eqg0QlsLZfrmliLEL8jvPHO4kLtihAqqVDyLsYSGCJpI?=
 =?us-ascii?Q?GtwBj0CyHQ5Xh8QdtZxbLn7+bfln2VVkj5MfiAj5G7hL22lX1bDxFn1ex1Ih?=
 =?us-ascii?Q?E1tTfHZw1pgpzvAjR142SOJjvsBXt12wuD9QOYmKHOXNPLu4Hbp3CStaTi0j?=
 =?us-ascii?Q?ahEafKqPZyk4m2sVsCExbFjEb9B1VqKcY7qSo1OCokpWKXXp4Ejh66zjjSLv?=
 =?us-ascii?Q?2FTi9UkVfUUUPbetRRKj+8yKN53NvQWX3RxcJCMOUGAe6/NP8yRy62zzjyVC?=
 =?us-ascii?Q?IJgBopiO4u6zk/ZiWG0vYGrL49PKyEgaOU2/Q8VvsENrChUktBr3ynMMPHEc?=
 =?us-ascii?Q?hUiiFcNRRO+b0/o89q5PF+Vlv2isRFeFzT/PYVXjcB3Lbj52AF9LwoHmoKiO?=
 =?us-ascii?Q?P0Y2strWicStPxxyrKqdoOkn53MtOnjnm5ork+j4CWWD/fLj9vRm+4O+tUVB?=
 =?us-ascii?Q?ZQ96RBx576DRG0ZgJb5cxj3IBIIKPaACXXG0oAK2wfh70BUrkGcupqMMsMjF?=
 =?us-ascii?Q?oXEWcIiBWOxbPGtP5yTu9UUBRmL9LDxj1RpODp3W67w6Y2DJfQsirKrV/V68?=
 =?us-ascii?Q?QwLmFP4+opDaoMrB5Gqlk7ofV+nX0YW2cF/FmZZ1Akh6IbA7ax83NLqaXamw?=
 =?us-ascii?Q?QByKK96xywUnwissjQd1YVT6QhhQZx4ZHLpkOwzeh+pGkFBtkycnIoraCwR1?=
 =?us-ascii?Q?2GMv2AlLIjZPTeyAzJS3Q/QA6/QG3DQZHLu1eyiEo0EtHqwCaKP0vtqstM6B?=
 =?us-ascii?Q?4uAT6JEkURugKvbsS579DlhuIP4Iv0+Dk9mIu/Z2W3bJ2fB79c+EesJgCWv1?=
 =?us-ascii?Q?J+wcJXPgck77Hri5YSRW5c0B8jub5s/Cr4ekjkLvF1p6mx/+6NIueoIV337Y?=
 =?us-ascii?Q?iX8/iIKQiafXpbuTRTL5wEGgoowfkZyxqE1L05WZYLMRbtKtnbW5MMLcHqQR?=
X-MS-Exchange-AntiSpam-MessageData-1: 3ulseYkWDvCXhROy4a3yATTN5ktbeM604Wg=
X-Exchange-RoutingPolicyChecked:
	R7vsfGD2aITVQfz885D2QAp3E4iND3aIBmAy1VK/Mwz1EoQn7qwpxvVpTHi1h7hTArrCQEnbCs0l7N0muSxtlP4WFJN0+b7o3uiNhl84nczYXi31HALAaZbsLGjdXg2bF4ZXi0PElioyW0npXdfrK0FdfmRjsULf4YmWFGVoqJ0VKlL2K8s8B6+cGmeGGR8MvYuAh2/N6zAJwVBV+RATG627AXDZ3N9wfg035HysCMAfF6DjEmChBANsIWdjA9uNCslIUSrCE0aD3CNdKzAmUfCd3T80f3nbr9R/fp4W/+2sXn5NpkkPKWYcMVAzIma70OGIdT+BxI3iSCR+0oCJqw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	fWK9gN5TXy3D/Q0bUtHNzV7QkbqTLPqSbXyRts+W3IoguTD2XObLis3Telqiqc/7K8Iv6M2Tg7t75YHG/7oogVolZTLonwe/HECGQLrVtdioZUUx1WcYnKHNgghyX/gXycJtIlRWU7S4Q5dwA88TTJ1b8n3UTQyNKwmi9zWEbTGBEpTj/m+5kvargAT7D/EJweH952IjSXVVKMcvbvIP2Z6SvsTue1swrxp/0Y9BiMko2i5RbrBm/MQLrq/UUnbu6wRsJHcfWLG8NsCFL2HF+Jx943B01/onPGOFV+kC7T1QE0oMD4DHZu1iXBPd3ndJV8lPKAyREGGJ8idU/N4Y9sEzNVj1dS+oY3xn8pylgPm1+NB8csMQjw5YVAcLFcgGF0QdXbX6vDtEAhEPGIqXfw/13DHc/f8usGYfuKoAGRWy4Ft5hUqnmiFUjZ8SawUkINLkamHZwUaqqEf/j1QTReXCJtPQHa+xfrGC1Z2Rl3zo4XIkrm4Yujskkw4rX2FQqfx9lz2R3TJN94UeWjl9raR0TUvQr1Fdfyc+cjpanVG2KjPkMcPoT82H/lsC0cbRpwfyEVUA1g+xd6Q+uptV8qZyv/tHg7+TrRvzcg9IGNyouchn2Zw44YGeVPQNouVQ
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c063dd05-009e-4849-e02e-08df511fc5b2
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 09:28:21.4551
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: InHxMDaA5j6pcUVFWTE7IagKljYsgQDmtDBKfqnw0VAaeW7HLoOUasac2e4vuOHwXzJLN0TxMmSRNgqU096LBKb7U3YKuUtOKdv9jdoeqQ8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR04MB9917

Pass the I/O priority of the bio or request down to the recording
functions and store it in struct blk_io_trace2. Events without a bio or
request (plug, unplug and the zone write plug events) pass -1, so that
they can later be told apart from requests with an I/O priority of 0.

No user visible change yet, as __BLK_TA_IOPRIO is not set on any event.

Reviewed-by: Chaitanya Kulkarni <kch@nvidia.com>
Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
---
 kernel/trace/blktrace.c | 50 ++++++++++++++++++++++++-----------------
 1 file changed, 30 insertions(+), 20 deletions(-)

diff --git a/kernel/trace/blktrace.c b/kernel/trace/blktrace.c
index 4d39edc6730d..c57df30750e9 100644
--- a/kernel/trace/blktrace.c
+++ b/kernel/trace/blktrace.c
@@ -95,7 +95,7 @@ static void record_blktrace_event2(struct blk_io_trace2 *t2, pid_t pid, int cpu,
 				   sector_t sector, int bytes, u64 what,
 				   dev_t dev, int error, u64 cgid,
 				   ssize_t cgid_len, void *pdu_data,
-				   int pdu_len)
+				   int pdu_len, u16 ioprio)
 {
 	t2->pid = pid;
 	t2->cpu = cpu;
@@ -108,6 +108,7 @@ static void record_blktrace_event2(struct blk_io_trace2 *t2, pid_t pid, int cpu,
 	t2->pdu_len = pdu_len + cgid_len;
 
 	memset(t2->pad, 0, sizeof(t2->pad));
+	t2->ioprio = ioprio;
 
 	if (cgid_len)
 		memcpy((void *)t2 + sizeof(*t2), &cgid, cgid_len);
@@ -138,7 +139,8 @@ static void relay_blktrace_event1(struct blk_trace *bt, unsigned long sequence,
 static void relay_blktrace_event2(struct blk_trace *bt, unsigned long sequence,
 				  pid_t pid, int cpu, sector_t sector,
 				  int bytes, u64 what, int error, u64 cgid,
-				  ssize_t cgid_len, void *pdu_data, int pdu_len)
+				  ssize_t cgid_len, void *pdu_data, int pdu_len,
+				  u16 ioprio)
 {
 	struct blk_io_trace2 *t;
 	size_t trace_len = sizeof(struct blk_io_trace2) + pdu_len + cgid_len;
@@ -152,18 +154,19 @@ static void relay_blktrace_event2(struct blk_trace *bt, unsigned long sequence,
 	t->time = ktime_to_ns(ktime_get());
 
 	record_blktrace_event2(t, pid, cpu, sector, bytes, what, bt->dev, error,
-			       cgid, cgid_len, pdu_data, pdu_len);
+			       cgid, cgid_len, pdu_data, pdu_len, ioprio);
 }
 
 static void relay_blktrace_event(struct blk_trace *bt, unsigned long sequence,
 				 pid_t pid, int cpu, sector_t sector, int bytes,
 				 u64 what, int error, u64 cgid,
-				 ssize_t cgid_len, void *pdu_data, int pdu_len)
+				 ssize_t cgid_len, void *pdu_data, int pdu_len,
+				 u16 ioprio)
 {
 	if (bt->version == 2)
 		return relay_blktrace_event2(bt, sequence, pid, cpu, sector,
 					     bytes, what, error, cgid, cgid_len,
-					     pdu_data, pdu_len);
+					     pdu_data, pdu_len, ioprio);
 	return relay_blktrace_event1(bt, sequence, pid, cpu, sector, bytes,
 				     what, error, cgid, cgid_len, pdu_data,
 				     pdu_len);
@@ -196,7 +199,7 @@ static void trace_note(struct blk_trace *bt, pid_t pid, u64 action,
 		t = ring_buffer_event_data(event);
 		record_blktrace_event2(t, pid, cpu, 0, 0,
 				       action, bt->dev, 0, cgid, cgid_len,
-				       (void *)data, len);
+				       (void *)data, len, 0);
 		trace_buffer_unlock_commit(blk_tr, buffer, event, trace_ctx);
 		return;
 	}
@@ -205,7 +208,7 @@ static void trace_note(struct blk_trace *bt, pid_t pid, u64 action,
 		return;
 
 	relay_blktrace_event(bt, 0, pid, cpu, 0, 0, action, 0, cgid,
-			     cgid_len, (void *)data, len);
+			     cgid_len, (void *)data, len, 0);
 }
 
 /*
@@ -311,7 +314,7 @@ static const u32 ddir_act[2] = { BLK_TC_ACT(BLK_TC_READ),
  */
 static void __blk_add_trace(struct blk_trace *bt, sector_t sector, int bytes,
 			    const blk_opf_t opf, u64 what, int error,
-			    int pdu_len, void *pdu_data, u64 cgid)
+			    int pdu_len, void *pdu_data, u64 cgid, int ioprio)
 {
 	struct task_struct *tsk = current;
 	struct ring_buffer_event *event = NULL;
@@ -444,7 +447,7 @@ static void __blk_add_trace(struct blk_trace *bt, sector_t sector, int bytes,
 			record_blktrace_event2(ring_buffer_event_data(event),
 					       pid, cpu, sector, bytes,
 					       what, bt->dev, error, cgid, cgid_len,
-					       pdu_data, pdu_len);
+					       pdu_data, pdu_len, max(ioprio, 0));
 			break;
 		}
 
@@ -464,7 +467,8 @@ static void __blk_add_trace(struct blk_trace *bt, sector_t sector, int bytes,
 	sequence = per_cpu_ptr(bt->sequence, cpu);
 	(*sequence)++;
 	relay_blktrace_event(bt, *sequence, pid, cpu, sector, bytes,
-			     what, error, cgid, cgid_len, pdu_data, pdu_len);
+			     what, error, cgid, cgid_len, pdu_data, pdu_len,
+			     max(ioprio, 0));
 	local_irq_restore(flags);
 }
 
@@ -1038,7 +1042,8 @@ static void blk_add_trace_rq(struct request *rq, blk_status_t error,
 		what |= BLK_TC_ACT(BLK_TC_FS);
 
 	__blk_add_trace(bt, blk_rq_trace_sector(rq), nr_bytes, rq->cmd_flags,
-			what, blk_status_to_errno(error), 0, NULL, cgid);
+			what, blk_status_to_errno(error), 0, NULL, cgid,
+			req_get_ioprio(rq));
 	rcu_read_unlock();
 }
 
@@ -1114,7 +1119,7 @@ static void blk_add_trace_bio(struct request_queue *q, struct bio *bio,
 
 	__blk_add_trace(bt, bio->bi_iter.bi_sector, bio->bi_iter.bi_size,
 			bio->bi_opf, what, error, 0, NULL,
-			blk_trace_bio_get_cgid(q, bio));
+			blk_trace_bio_get_cgid(q, bio), bio->bi_ioprio);
 	rcu_read_unlock();
 }
 
@@ -1154,7 +1159,7 @@ static void blk_add_trace_plug(void *ignore, struct request_queue *q)
 	rcu_read_lock();
 	bt = rcu_dereference(q->blk_trace);
 	if (bt)
-		__blk_add_trace(bt, 0, 0, 0, BLK_TA_PLUG, 0, 0, NULL, 0);
+		__blk_add_trace(bt, 0, 0, 0, BLK_TA_PLUG, 0, 0, NULL, 0, -1);
 	rcu_read_unlock();
 }
 
@@ -1174,7 +1179,8 @@ static void blk_add_trace_unplug(void *ignore, struct request_queue *q,
 		else
 			what = BLK_TA_UNPLUG_TIMER;
 
-		__blk_add_trace(bt, 0, 0, 0, what, 0, sizeof(rpdu), &rpdu, 0);
+		__blk_add_trace(bt, 0, 0, 0, what, 0, sizeof(rpdu), &rpdu, 0,
+				-1);
 	}
 	rcu_read_unlock();
 }
@@ -1189,7 +1195,7 @@ static void blk_add_trace_zone_plug(void *ignore, struct request_queue *q,
 	bt = rcu_dereference(q->blk_trace);
 	if (bt && bt->version >= 2)
 		__blk_add_trace(bt, sector, sectors << SECTOR_SHIFT, 0,
-				BLK_TA_ZONE_PLUG, 0, 0, NULL, 0);
+				BLK_TA_ZONE_PLUG, 0, 0, NULL, 0, -1);
 	rcu_read_unlock();
 
 	return;
@@ -1205,7 +1211,7 @@ static void blk_add_trace_zone_unplug(void *ignore, struct request_queue *q,
 	bt = rcu_dereference(q->blk_trace);
 	if (bt && bt->version >= 2)
 		__blk_add_trace(bt, sector, sectors << SECTOR_SHIFT, 0,
-				BLK_TA_ZONE_UNPLUG, 0, 0, NULL, 0);
+				BLK_TA_ZONE_UNPLUG, 0, 0, NULL, 0, -1);
 	rcu_read_unlock();
 	return;
 }
@@ -1224,7 +1230,8 @@ static void blk_add_trace_split(void *ignore, struct bio *bio, unsigned int pdu)
 				bio->bi_iter.bi_size, bio->bi_opf, BLK_TA_SPLIT,
 				blk_status_to_errno(bio->bi_status),
 				sizeof(rpdu), &rpdu,
-				blk_trace_bio_get_cgid(q, bio));
+				blk_trace_bio_get_cgid(q, bio),
+				bio->bi_ioprio);
 	}
 	rcu_read_unlock();
 }
@@ -1259,7 +1266,8 @@ static void blk_add_trace_bio_remap(void *ignore, struct bio *bio, dev_t dev,
 	__blk_add_trace(bt, bio->bi_iter.bi_sector, bio->bi_iter.bi_size,
 			bio->bi_opf, BLK_TA_REMAP,
 			blk_status_to_errno(bio->bi_status),
-			sizeof(r), &r, blk_trace_bio_get_cgid(q, bio));
+			sizeof(r), &r, blk_trace_bio_get_cgid(q, bio),
+			bio->bi_ioprio);
 	rcu_read_unlock();
 }
 
@@ -1294,7 +1302,8 @@ static void blk_add_trace_rq_remap(void *ignore, struct request *rq, dev_t dev,
 
 	__blk_add_trace(bt, blk_rq_pos(rq), blk_rq_bytes(rq),
 			rq->cmd_flags, BLK_TA_REMAP, 0,
-			sizeof(r), &r, blk_trace_request_get_cgid(rq));
+			sizeof(r), &r, blk_trace_request_get_cgid(rq),
+			req_get_ioprio(rq));
 	rcu_read_unlock();
 }
 
@@ -1321,7 +1330,8 @@ void blk_add_driver_data(struct request *rq, void *data, size_t len)
 
 	__blk_add_trace(bt, blk_rq_trace_sector(rq), blk_rq_bytes(rq), 0,
 				BLK_TA_DRV_DATA, 0, len, data,
-				blk_trace_request_get_cgid(rq));
+				blk_trace_request_get_cgid(rq),
+				req_get_ioprio(rq));
 	rcu_read_unlock();
 }
 EXPORT_SYMBOL_GPL(blk_add_driver_data);
-- 
2.56.1

