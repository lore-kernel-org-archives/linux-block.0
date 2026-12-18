Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797581398;
	b=t5Hnk1+vaZKnhYtMMTH6XvlJUgvuntlY586R3i9oaavoOIShOZZAh22sC/kCRsgSt0EH
	 HNa7/n6OirEtXI+LhGwzT2Bg4wH38w98p+8yK/y4TdrIlb42UajWeKH2gLx+CFH5l6o+J
	 boRiXlPnDHLKPaAniiykgQm4nhK2Dl9yNdhdVBp9cvC0lm6P6pt8P3ULbv0GcVLlBi/Lb
	 N1m0g2BavAZs104KC/AMZPcBkgCbdS53JhDxd9pnRKDEZb2uYgH2Lx3kX6WhPLn4hj0Gu
	 QNbAyb9g9gikvtVMwTbxqfPpKw3A7ZenQ0IH/1/A3YRpAkAfoqV6gXT27/hMZnP80qQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581398;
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
	bh=Xt47htvxUqLZWFsqPawh+DWIVOZht5U70IvUyviFFv4=;
	b=ttOl3v6RVzep3NMbqRvG/s8FFFlVrh9m1ml0v/uRJ/ud24YwPZf22TcEcN9Qe/TkUIem
	 3LwfSCdhTVRvcCWCKVzYosjaS7UNb3lA7AOxembZEuz0SnJUSJ053408Wj+6i3OMGOLp6
	 vo8WrX2xwIevHWDDq4GKLyQhq3zrQXqIS9aUErFYi+v1cvUqGisCgcM5eZ1Peknzu/27D
	 6AcwMwC3L2Tw9y31+dqkpZkE3obksurUQQGoMl2M278oTGyggpP4WcCs4F/HbJC3VWosm
	 5SjoXNS6qpGd84lNxr2rhauXqkWIFfP0byqLsgM9q172CUaBGriLHBkMzcTftdS3aNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b="do/Jz8hE";
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=CH0AagVX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E449606A339
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 08:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E449606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=do/Jz8hE;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=CH0AagVX
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797581397; x=1829117397;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=Y1AGRRJiJlUfKvyLMbUzDFddGuNEYnvT0DJhdqW0Lok=;
  b=do/Jz8hEkQOHTc5RDYTYZxNfL/U7EyiTAaIBi+jR2U7r6/YjM4TAe1od
   PzbTiYopLpagu1ynrs2bXQuD+uHusdzyS8GL4/QYHVprpDdCopI78ZnKB
   ssEQzV6CgFhr2t8FHNkbtTHjeeQZbryfkLJHPsIItdnA82Hu70mpu9PPd
   6cEXiRL8UDsBdD9s4usE24LzW1mJd/6ChW3oNF/v6x5UUY42mR7pmngGk
   5jHa4P7EUb6vaRtXr0yduTIDYLp8B6Lyi1peOah/TRr8Q0u0EU/MbPea9
   GEZC9j12qYZ8O5OtEkStw9MSmjiO/TTOyCo9s3gNcDq8ccBm4TQuaMomn
   A==;
X-CSE-ConnectionGUID: r4VfaTOJRH6Pk7jWpDdGpQ==
X-CSE-MsgGUID: PCL6x1deReydagyyACLHPg==
X-IronPort-AV: E=Sophos;i="6.29,107,1794844800"; 
   d="scan'208";a="159427273"
Received: from mail-eastusazon11011043.outbound.protection.outlook.com (HELO BL2PR02CU003.outbound.protection.outlook.com) ([52.101.52.43])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 18 Dec 2026 16:09:55 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YqdA67ngklmlwwW80KQrWavG4j3A+wFAdkwGWQiULIuBeb1XxdAyYbek7xOu3XOvuq98e0nMJKXkPsJLM0bMeSwEWf7di20jVU/0HfjvbA/GqQI8OFuhnpNXKoLds/q9ElXT8O0YBlDr3d2oNRhPYnEIOsEWVWk8kA3pk+GCli5DlyH4/rBNNahLanoxNku5PS1MToiyTUkeR/24S6CnSbSDBtSeIB4yTbgKA46lSZoNuEUABVx3xF0iNjsc4W44UdAivlqlRUoXUQrAkLRdDCyQd9VPwjMVJROyMBx946vgBU9mp9igJKYDSVxvk5qrKA9wJ20XLYe5uTCwdQ6q0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xt47htvxUqLZWFsqPawh+DWIVOZht5U70IvUyviFFv4=;
 b=dikHrXzRNn7lbnBPeIzUR+XCfhV6CS1Mx/aG+vLjwpvIhZMjfLwQIq+OHqbkp3hRKNvtmldkRdM7+BBbecWtcxCGzU95Bqu2DFEafcOuQF9Mq/f6CA/7XZqDgC//H5tk9I0vRM94w2DqzIISXco1udh25aqyFYjgnv2UPX8Jl5LYPykNIG7+kHsYIEpbR5YusvPhFmUPrT+DM83GvkyKrF5cLFAmBsMMPKM/vtBSLtJMLGLUXvzQbCznhaxrx7QeL9Bek+T7WgIWrJJbsahXEwqUIy1QJUJZccIpNw1B6BGmaGqLcBb/LyFm52uJk1uFdNMWTVij43hm9BXSMoWZyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xt47htvxUqLZWFsqPawh+DWIVOZht5U70IvUyviFFv4=;
 b=CH0AagVXhNRi0qG37ngv/+BUpcNjP2mWLDnWGauIx/gIZahm0RxcrPRBCSEWV3dt1XtP3r72jkeRLTFY9ksWgwYkfvArt030MhK14S9rPIoryiGX+WhSqoyMnkt7bx+Bnu9ihlv0V9E6F5lD19n8BmsIa9nPAIehDiidWmqAH9Q=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by IA3PR04MB9229.namprd04.prod.outlook.com (2603:10b6:208:529::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 08:09:54 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 08:09:54 +0000
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
To: Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	linux-block@vger.kernel.org,
	Christoph Hellwig <hch@lst.de>,
	Damien Le Moal <dlemoal@kernel.org>,
	Chaitanya Kulkarni <chaitanyak@nvidia.com>,
	Niklas Cassel <cassel@kernel.org>,
	Hannes Reinecke <hare@suse.de>,
	Chaitanya Kulkarni <kch@nvidia.com>
Subject: [PATCH blktests v2 5/5] blktrace: test bio and request tracepoints record ioprio
Date: Fri, 18 Dec 2026 09:09:26 +0100
Message-ID: <20261218080932.582125-6-johannes.thumshirn@wdc.com>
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
X-MS-Office365-Filtering-Correlation-Id: a5e97da1-0014-45ee-8396-08df5cde4c28
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10070799003|19092799006|22082099003|18002099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261022113327099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	nXqkf+UBpkjkHd0/I0zMrX7pjOT+u7WcOWlS8vq48oFYfuyqQP3s+salQhXzblTeK1HKmJVkjtLJqZPs1Qf/6sv6r5+3PmdPiRKjxCAUMjc2EeNiuLy0U0ZSewa1lUYBf8zICpNB+tfLH3fwdQPCkwGyuvhIspT48ly2bkLV6t6823XmDupEhcCMoULGPeyFGV6mBXDF6FU3bSLf6Luf7MKTD4KyyIXdoDHtQHN4HOAMcC5QU1LTJphhrw4QGQ44yOZgf/yi/lrVk6oV95FWO89quYXEkaobaq0S8pdOP1YoJHv1WOD0LGJxpvSTEPU7iM8ni57NK0QHWY1KC/fVZo2IK1TywtG1c/0Bd1iWV4BtlMV0HU2btexttm8hCZkB+/X2NLC3ekmz+iJeuGofPmSjhotofnBTIotPrGR/IVJI1YpBPVHs7NEvEymnGqQlDObVNI4z/m7gOsxSnIxaytD2zParOmQGoE4PFItmPbuUAVPVIyb4EEh7YnwSO1RDtqaxX6F1Bw+pUTa+dcjyboQvMHR0u8GvOZfCcRR9tawblufvokYcJEtEfBtTGozyFlJfuB8NNf+nRTfREfcjsaaxQW7FHqqei7GqasB4Nxg3t8xMAnQqcmDEifDcAvcOQgu0aS7kG7g4mkAaFga4/D7GDx+yJpZRkAARuk/6IrE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10070799003)(19092799006)(22082099003)(18002099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?7Du6Km2vyn6Hh6DWv3QUrnifoeLsyCC8vjhtWxo6Wp5wv4VK5q7Cv3nXIquT?=
 =?us-ascii?Q?qDvXycfgyIeNX3pZC37jZ/rYQEv8MNxW1ZhkKk+l6svEzSBHZ7YllmQyYERL?=
 =?us-ascii?Q?VLXoPYbEe6w18TYlne6X/SqYjpI6e7G5HRaXc3qsIAM8HZZJFmcrs0vPANYk?=
 =?us-ascii?Q?IMyHONE8fOsxB+doZN01HpsDYm3bZETWHqK8JtJ2CdGMPrfZX+l9IQ/UvGuY?=
 =?us-ascii?Q?HhjfmE3mLh+QolgRQZMm0n+JX/C//Od9PdMcOuiTyjArzSCehMCmstg/CwaL?=
 =?us-ascii?Q?YzQgGQaAThkkhw65tPM8NOC9wz1yA0XRishMtgT8t7EmTXMj5z4y5d6wfvaN?=
 =?us-ascii?Q?dIGpRebWUSXUNVoJiH0zgWLmMJmdED/Ytk3V91m8ImecJPuZRr2x1GJ7trFN?=
 =?us-ascii?Q?/BAaRxXRKIyrCwLxsvdrh2I09e9XaYXb4tscouEtmOIYIXLH/z3QimuHww+G?=
 =?us-ascii?Q?uzkrt4u3h8oMrUuFNlfrEHNS2AbMNoT8v6HcnXTfw+y6wYMA7Ait7DobNFtQ?=
 =?us-ascii?Q?5vHxKUB56o71Xajve2rhTCzwvHQwrbrQ+520PphNJv9B4iOy0Fhsu6i6g9+H?=
 =?us-ascii?Q?P2MXT4NKSq8zJpdfcOu5+Sf4fdCH/5dv9i6B7Pj1FznW54NQCrPLQOYyEw8O?=
 =?us-ascii?Q?ke+4vY8hyCaHCXN6I1rTzQe5QZmRXBP5BvrUyWKNYZUfoVAFOHBLLznKYoQI?=
 =?us-ascii?Q?UN10bLL+5UXZeLAfQhnQ9SS2rJUd+3oqVg+6JJE5c6lPd9PWHHa6PdXLSIog?=
 =?us-ascii?Q?syT5frtnZcJIOe82iDB9GsYkwfbjIbP//gj9xB+pP3u9MEuqYIpf8D9oh9oE?=
 =?us-ascii?Q?xubbUnzz+DHu1et+YCYIzMD+Ld6SdR3kNdgtGIgMCVBdOLUUnJP/PlaEJDud?=
 =?us-ascii?Q?LmOUi4mOxlRTX2bavnA7YWY0PzA+w2WT0JX6qrEtntspjpog3DI8FGfzis8K?=
 =?us-ascii?Q?E1H+5crdz83X5PPBUL20bpWm3p/102GNeU01VCdD2RKlwEoYqwRFz7XVGxcm?=
 =?us-ascii?Q?T9FgPRSpW5aeMkfVLLoWBryNx8D2HDKvZvwD8YjZJV/7gnPWXa+Rf7IPW/cS?=
 =?us-ascii?Q?bXyayD9LUVZFjMerIqze7tfMTSpbtTF6Q7iPEz7NL391hmsiz9iC58XRCXPP?=
 =?us-ascii?Q?iTtWfs1k5pGfkyhXQGbB+gD2DqYuOI2PBGfpLc+0Sh1UDSVLeOhseoL7KPfO?=
 =?us-ascii?Q?wSBteASPVkFXjJdNnH7TasPWdDd1k7+X4bvJ6my5GhY/PeVnPvtHKdjOD+48?=
 =?us-ascii?Q?HH61bUq7EsQHLQUgJVhye7e/Vr2YSIt4t5Q5agGBMYPDND3bahagLc5kp7C6?=
 =?us-ascii?Q?I7jYa7/RU00o6oByebxHXUmfTD64pxrlTFxyfaIlQWM6GLcHPi9uMtFzI3J1?=
 =?us-ascii?Q?4qotfCBnS2k2nf6Wr8aiGxscY9vohT82u6aQbNxjI6EP+lv1v60awXru683v?=
 =?us-ascii?Q?iUzSzx48OCYVpsxzFf2Q10ozL5k1S4k3t1las+Ovn5BQWojhWLbN/SxGjnXq?=
 =?us-ascii?Q?+xCohg587AWreCPZZzuZ8ZeFpxZdw8y3jPy4Tg0aHyWHGGv+y0wimqBpRu35?=
 =?us-ascii?Q?7G8g7A8pJxp19GOpLAbktThrNLREXPT2CLNqnXLzbCHYUROsWheNvwDOq8Rw?=
 =?us-ascii?Q?7lhy5awLj58PpD2c6trD9f0YHJUt/ZhaWL+nUHxevZXhlovl1f4nSvcU6TP7?=
 =?us-ascii?Q?zUahH/gFGDosoQAGW/U0kXYSm86wZExwPFXJ40Pmex9x9XaFyItnVoGzM2wp?=
 =?us-ascii?Q?I5riqPh+7t6JCeUXmS2opmFIrh0iiYbbDo8IN8ggqXjns3QXypsBro5/YULI?=
X-MS-Exchange-AntiSpam-MessageData-1: rVCa1StdIOJQ4l8qZEsQwAaERLgtjVLZ0jQ=
X-Exchange-RoutingPolicyChecked:
	agQCp+0qkQdXDURX3n5gaaQ9HYhpXoGuDo2AQU+KldoWn2Qb6mj3oH30AsLBpDbcVX/kRsaVRuf9pAOWhRUZGNmDLI5M2ZSZnyGzkUjWtPX6FhdA3TvepbAkt6r7k2KLFuqLjtKHOVOSE3SGo9IBQXqwBz3yzXX/OtzXVO61IwX0OBw8r995o065D9BzXmdsRjRP44WGf2Sm6WJubrgc9OBJyCp0vgntxqAj70/kIGY93Xfz7L7/W5FC7F1jyO99H1eT0zFtou8eF25nhs9QsW0T8uJaRPER6DPi2YHnuegXBPtZhJLSNcffL3cAFraLA5jLMnNLVr8abfHcgSo+dQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	d9Fsv4WQFxzG7DZG1/8vo1C/oY+YsAINTkl+6J5T5/eGdSVGfuR4s/g3IuRlKChrYX34AwSIAPmPIlp1lgdb2Y7DrAU/HG1g80+uc+USDDQMy/aS5cCU4zp/9c2EhzWp91UxDvwULGQ0/xjseIfrm6DkkXE4HYmakmiFAGk/09y/mrecVHDBVca7l45bPOaTa0w7jldXv/+3UWzXdpTZOOtx6Y31rwF8+rLc0TLtpBwxurcTujSOkBruWAz5qtjIoQUGTkc6AO5vlclTwg4Git9axj5WnHzVNR40YoB0CQpSnInusVGqiZ0ce6eaJPqLtJsBQqkm92wszJKdoqM+mdmKE3+aM1DTCkGPXzDueGWl8ndktrJWswAqhJlEIoXUaFVXYJMP2Dv2kDFiCc0JnJ7fgRoMivmkWIUAbhJxdH7+tqJm/F1JdH6k7niNirHcRQspU/zLf2jTra0oD6sG0wp8ksFqxj/3I/TaONEud1O0uxfwAatUvys0gcGqbyVLljRgDR8WgbxAxnpJL748YG9UmfxENPVqzZexrYtgP0VV+GcJXYJlQfYxuPa2IqNoDBXnFdeRIlBHGA0VCT3tnN+f6AV29JYuOsGKv3b/DLUWXd62bOFSZpyVYsZpAXmI
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a5e97da1-0014-45ee-8396-08df5cde4c28
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:09:54.1896
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xrF+4BqEBoYJbkxilkZFxryNl+HLvHEfQBHFYJHBJl5Ru328MxeoToVXqrsr0m7QFUeEYVe2QXMdxY4P3QuoS7DFo1/xMtk8JEYbdOWeve4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR04MB9229

Check that the bio and request based block tracepoints report the I/O
priority, including the CDL hint, as "class,hint,level".

Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Reviewed-by: Chaitanya Kulkarni <kch@nvidia.com>
---
 tests/blktrace/007     | 85 ++++++++++++++++++++++++++++++++++++++++++
 tests/blktrace/007.out | 14 +++++++
 2 files changed, 99 insertions(+)
 create mode 100755 tests/blktrace/007
 create mode 100644 tests/blktrace/007.out

diff --git a/tests/blktrace/007 b/tests/blktrace/007
new file mode 100755
index 0000000..941814e
--- /dev/null
+++ b/tests/blktrace/007
@@ -0,0 +1,85 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-3.0+
+# Copyright (C) 2026 Western Digital Corporation or its affiliates.
+#
+# Check that the bio and request based block tracepoints report the I/O
+# priority, including the CDL hint, as "class,hint,level".
+
+. tests/blktrace/rc
+. common/null_blk
+. common/fio
+
+DESCRIPTION="block tracepoints report I/O priorities and CDL hints"
+QUICK=1
+
+requires() {
+	_have_null_blk
+	_have_tracefs
+	_have_fio_ver 3 36
+	if _have_tracepoint block/block_bio_queue &&
+	   ! grep --quiet 'ioprio;' \
+		/sys/kernel/debug/tracing/events/block/block_bio_queue/format; then
+		SKIP_REASONS+=("block_bio_queue has no ioprio field")
+	fi
+	_have_tracepoint block/block_getrq
+	_have_tracepoint block/block_rq_issue
+	_have_tracepoint block/block_rq_complete
+}
+
+EVENTS=(block_bio_queue block_getrq block_rq_issue block_rq_complete)
+
+test() {
+	echo "Running ${TEST_NAME}"
+
+	local trace_dir=/sys/kernel/debug/tracing
+	local dev=/dev/nullb1 devt ev hint lines
+
+	if ! _configure_null_blk nullb1 size=1024 power=1; then
+		return 1
+	fi
+	echo none > /sys/block/nullb1/queue/scheduler
+
+	# Kernel dev_t encoding used by the tracepoints.
+	devt=$(( ($(stat --dereference --format='%t' "$dev" | sed 's/^/0x/') << 20) |
+		 $(stat --dereference --format='%T' "$dev" | sed 's/^/0x/') ))
+
+	echo 0 > "$trace_dir/tracing_on"
+	echo nop > "$trace_dir/current_tracer"
+	echo > "$trace_dir/trace"
+	for ev in "${EVENTS[@]}"; do
+		echo "dev == ${devt}" > "$trace_dir/events/block/${ev}/filter"
+		echo 1 > "$trace_dir/events/block/${ev}/enable"
+	done
+	echo 1 > "$trace_dir/tracing_on"
+
+	for hint in 1 7; do
+		_ioprio_read_job "$dev" be 4 "$hint" "$hint" || echo "fio failed"
+	done
+
+	echo 0 > "$trace_dir/tracing_on"
+	lines=$(grep --invert-match '^#' "$trace_dir/trace")
+	echo "$lines" >> "$FULL"
+
+	for ev in "${EVENTS[@]}"; do
+		echo 0 > "$trace_dir/events/block/${ev}/enable"
+		echo 0 > "$trace_dir/events/block/${ev}/filter"
+	done
+	echo > "$trace_dir/trace"
+
+	for ev in "${EVENTS[@]}"; do
+		for hint in 1 7; do
+			echo "${ev} be,${hint},4:" \
+			     "$(grep --count --extended-regexp \
+					" ${ev}: .* be,${hint},4 " <<< "$lines" |
+				sed --regexp-extended 's/^[1-9][0-9]*$/N/')"
+		done
+		echo "${ev} without ioprio:" \
+		     "$(grep --extended-regexp " ${ev}: " <<< "$lines" |
+			grep --count --invert-match --extended-regexp \
+				' [a-z]+,[0-9]+,[0-7] ')"
+	done
+
+	_exit_null_blk
+
+	echo "Test complete"
+}
diff --git a/tests/blktrace/007.out b/tests/blktrace/007.out
new file mode 100644
index 0000000..abf792a
--- /dev/null
+++ b/tests/blktrace/007.out
@@ -0,0 +1,14 @@
+Running blktrace/007
+block_bio_queue be,1,4: N
+block_bio_queue be,7,4: N
+block_bio_queue without ioprio: 0
+block_getrq be,1,4: N
+block_getrq be,7,4: N
+block_getrq without ioprio: 0
+block_rq_issue be,1,4: N
+block_rq_issue be,7,4: N
+block_rq_issue without ioprio: 0
+block_rq_complete be,1,4: N
+block_rq_complete be,7,4: N
+block_rq_complete without ioprio: 0
+Test complete
-- 
2.56.1

