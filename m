Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798101009;
	b=kr0/aS/ag6lRRKGR7pH6vJLQTgOtJagL08+fN0AAs1+RCDFebEx+lcJTzM5ljG7nrd5o
	 +PcClRnr/veBpSIqnEPSEaDh3WH4azsG0s+EUFTeKXrCP7mNRlPsVhv0yk7zV1++Fj8f3
	 I5P95F6YgBDf7hj2F4HxiQujMPP/bhvkNKqb0G0NL7RPZUlObVtNaqiGP5EBXLnN3P2qa
	 CLS6EbjBbj8tZ3XEBrSVniEixNQuvVr5A5NAgPlk8KNnahz4dbqfQJtlClVKTF4mWhM8h
	 tv8j2L9fSnt5nM1bA0EffLxAaWdBDprtAkLt5Gr1ckq323I8v8RM9YmXD0b1kQ1HZ/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101009;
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
	bh=Wzriw29EiWwOPsN0GYxEM7PP9vnS5wzKJ9CEzwY7fgc=;
	b=z+2fzLMm8rSq5w9l6ZL2e4DGRYtTAkKpEtbG8fzlv5733JeA/UanW0ImO3uqj4j9/02O
	 I02gq5lX2jpgYyyHtJ8ft+PUwkXDfpLjpgR99l+LOzHlcqT/7RPQThgcnAc1CLX4sELbR
	 c4PTsr2eaxUBBFJ0u/sYC+r0GdRdcxIc15Ac8MlTWeCwwFCzVnEU5Wi8ksuHkphRPJMAw
	 Q8NXnQlVMQ3czYcPbQgp8P8y8vOVhpmFVG6VUtyTQ3+RegD5G5jrJNDYuTgmc2VwWbwym
	 z9+VPkLjbNhHQqZQVVcLJ9D5B5AaUFZ6eTMeGJc5dMExYTUmLGlZcBMtar0m9yIRCrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=oLu7GIkE;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=MNE8BWeX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC17606A31A
	for <linux-block@vger.kernel.org>; Thu, 24 Dec 2026 08:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FC17606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=oLu7GIkE;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=MNE8BWeX
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1798101009; x=1829637009;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=t4k/ke+sVD8bNpw5SzRlLAZaiYRjfN4h7JniIxIT7/o=;
  b=oLu7GIkEjCw+2vf+lJbOUrcJx8rlt08/6NNVf5nWegnlw+9e2V4xjQu7
   e8Bz8xGr1VJLXDlxaEW9Wy2qH5tDU/B7Ni0iNav9XGbjTaaf5ibwj+6jO
   iqFOZcyARf7JQtf4KR+WdM1fmJ1H9gUznfcRZZo4XY5ANJD79wgHQ95nb
   6/3FFyZvTvudxJH5F+29iK+Nm+WSBd2BJ+PQ88Jt1pdGhaOXu9an7rzWL
   4BXyDRKOjGXW+9SVyJGPPKMD3/38hrQmWBnvSjwZkW35SQ6hBGTiWHC5L
   xPlhUkb81mpBsLubQ8Axs4ywD6/GVsB4795VHsKD1b6oYeJz90GoR8Zgl
   A==;
X-CSE-ConnectionGUID: pKpsYB4sSV+/xgXHns0EpQ==
X-CSE-MsgGUID: dXucRRcvTy6ieYwKIdJxjw==
X-IronPort-AV: E=Sophos;i="6.29,124,1794844800"; 
   d="scan'208";a="159917327"
Received: from mail-centralusazon11011009.outbound.protection.outlook.com (HELO DM5PR21CU001.outbound.protection.outlook.com) ([52.101.62.9])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 24 Dec 2026 16:30:01 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IYFyAlMm86AdTURUqMKPv3cFnAnLvMZL1dCRt4CP3/sibHc1jXRX1QXZjgoQEu1kfbX5VYMOtep6cN+QuH6MbXVY42cAxqJTZvL3xEVlzuxs7rOKpKatA2zADGraIIVwFffs+qVjEsuQzvs6w090JEYFZg6dxNiSJNRdJ+WIFYfx763/oQfCLxu+Cjp8YiWYAKwkyZDwNkbwqiMqUz/96a3U4yTuw8sfS306r3GIFTp8xy1R6PUvSOWic8tc266/EhlU4R8DHmkW/LUfk5OpH3++zjWkTMY8tkQ5KbXcuRI7C9jCAYrIfUAvdCPECMbYM4St+JbUrOmxZYuRDsI8Zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Wzriw29EiWwOPsN0GYxEM7PP9vnS5wzKJ9CEzwY7fgc=;
 b=iwvE0d3VbepWdGgEAj7HE9OxjpfK2JUac05RTNqwDS10HxMLwAGYrWIsbGCJzAwl2/0qy8r+TwXx3r6hhYcurC7EDNfhgmFRwDlFuLZi2spQrAfSelgEr36YChEpj66NKSq1aDYC7I8FiXHjVWKfjNujDGlGEkEyg2cbzudhzYYFI6LmunBmwBrMK+L6xL2CEiGIwwqx4ptE6C6yo8GIRYOUTtvEbihyp0wthyoNB08SyQv+uY7wu9aQt62Gw4PHSjoGbsM/5X4pOnBNdNfBRUSN46udfwap88iPFD4LJIJ5Eke/U9z/9Hs8ECyYfpF9DPv7P3umnmKyEs4Z+AFezg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Wzriw29EiWwOPsN0GYxEM7PP9vnS5wzKJ9CEzwY7fgc=;
 b=MNE8BWeX1XSuOYygrdO8S2xdSUtL40O8qOFkZbOfucaMCPk7KSi3MWTMLkQxcT2YQHGKzluhtmTWO1Zv5ZwZhpsmqsdxgVqPSJ9MZ5wFe3eV8uHeEkRJiMSu+uzFKHizgL41XrAgIW7N2RyoZ6W69Ap7tDqMcdrZiWyO3lTgj04=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by CH8PR04MB994072.namprd04.prod.outlook.com
 (2603:10b6:610:35c::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Thu, 24 Dec
 2026 08:30:00 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%5]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 08:30:00 +0000
Date: Thu, 24 Dec 2026 17:29:55 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: linux-block@vger.kernel.org
Cc: Bart Van Assche <bvanassche@acm.org>
Subject: Re: [PATCH blktests] zbd/014: do not leave cat process reading
 trace_pipe
Message-ID: <ayzX4Z5Xfvtpk5sr@shinmob>
References: <20261202082434.2967409-1-shinichiro.kawasaki@wdc.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202082434.2967409-1-shinichiro.kawasaki@wdc.com>
X-ClientProxiedBy: TY4P301CA0126.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:37e::7) To SA1PR04MB10065.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR04MB10065:EE_|CH8PR04MB994072:EE_
X-MS-Office365-Filtering-Correlation-Id: d6c41fc7-75f7-4bea-cbdf-08df6198196d
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|376014|1800799024|19092799006|23010399003|366016|18002099003|22082099003|261028144727099003|10067099003|261102123227099003|261021121427099003|261026140227099003|261021135927099003|261022105027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	mPpphocW2qJWTLLaE1KgUnQtC9td9cpbcUADcoa5TL344laOVU6PJnaUPs+/fJpSPGuXtZkg3446UCp5eowjOl5/mamwi+JQb+TjHQnJmY47Tt/WJZUqFqBOeZause5lv84OL1GLbEjyGuIgoclrRsREsWqbBUtx4gMPsV9Xg64JKYnW35WT567VMpYBnvBdoum7ZWuv57P516s5Mc8WEi18YxpBl6vlPURY3Oy3R4VgQ220RRxDfL+dNmJNDIg6JVV69HLgns+cc0vNI4IgPSkuEFoecTd+Ma3c4UYltY3ESEooVOtBX1ROXxLMoRZKDX69lLIPKdtJhtIxngBZ8XBENRVrXmpBw/xjXjC+1UeToBOsovi0wG3abT46xfZQMpdnf3o/4MDwr1ThyQ5CKvQHP1ZKoBQqQDW6u94MuCvG39Kg3+Ek1qYkxkf7YghYO3psdNo1WQXDvgp7Wg71R4VEoiyO0j0fi3AWWNLyZy5v9WfUpyOcmXIWTa4gvsBHoxNl9kJAkHRArHkTq+LOIZdIEYPMxcXMTPBrX7W2qjUYM4e70mXCz0FxHuC0WSGqPGD+EMt/f1EXDiqQKUG+CQzvHLPzZT/1cDuBxftd7NbwmOgISxZB8TBDwgHi+EviOGR4bd088pa8tpAvocIlCpCfyXBadEuIXM7bzOTLSag=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(1800799024)(19092799006)(23010399003)(366016)(18002099003)(22082099003)(261028144727099003)(10067099003)(261102123227099003)(261021121427099003)(261026140227099003)(261021135927099003)(261022105027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?asrodZWBGDXw98nOSUCbdDt3n5ckCUVtzLU2U/TzEAD2n6bsgkuG0j8ZR0XV?=
 =?us-ascii?Q?kqgIrfQvA3CiizltTLGQxjfxVtLdZsPHl/tIpZiPISnxh+qXFenYwA74CBXJ?=
 =?us-ascii?Q?0eJWTPQgjZJwRXj2O/zdGlpmRe16AZ16DoBCoz3TolkI+3lPwdwXtl8QQAKN?=
 =?us-ascii?Q?WS/L8RNlCVCfPKuA+OAumLMN9bnmWPfo0HFDgBR68QaKLu7MqYQuHwvnW3RM?=
 =?us-ascii?Q?I/rjb1tTCzfBegfqUK7H2X2B2xkIetssgSrkIO6yMP+2kGHtABm5w9dSN8cS?=
 =?us-ascii?Q?l+OuNVMWZ0f4qYx+3E3vLp+gy6fdxdIq59nWWf4FAxc5DCfgo8Xx9anbtyVM?=
 =?us-ascii?Q?lHtjFxG1nl9/CANS1uHiHlPTF5ILgFRvb/uegYarGuhblj6emEtY0bpU6kfj?=
 =?us-ascii?Q?UfDgWXBSZxnLgXr+I6Xfu6Jkj2jHfpcRRsLhR4ORhiW1YiAx9y6IrlpKXyyj?=
 =?us-ascii?Q?ZjlOOS/1V2Do7kI0xShpFkqJRium/aXdvsX4g1cZbtvkNcrm9jDnBVm5njrC?=
 =?us-ascii?Q?GQTyhDdUbFyCbd2BN0gcfXG2pMsBNzUSe+nR922h8a6beusNDCarJY1GhcTl?=
 =?us-ascii?Q?Ys6O3JKVb2S4MqJOyORKPusIqR8wTywtUrIP5+5fsbTefKUWTHn086al6Q/T?=
 =?us-ascii?Q?C84q/l04eIZyeehKdJdSHY0ukVBeXHCw7gFcY3oZDvw5mDlqaOh2KfS0IO1L?=
 =?us-ascii?Q?B1/+svxloUIsFzZ/vrUbqOq796yuAaOMOQWl2rUTEmyNLJujDpXwgNXbm3ej?=
 =?us-ascii?Q?WZwPqjd9jK0GSJQ19MnJsv7FHrXoxqLFrpBhc2bMKlvEt49YPiYUv4114Y7Y?=
 =?us-ascii?Q?G47zmRgUzbcNqid7a6VS0UQGRTtrUmBjoAmdzBY2njM1vIcHezc7mPT4bGNv?=
 =?us-ascii?Q?UnCYZe8TrdIdYpL7znQ53szJYC9kQoCImVwY/otnkkbuYiDt4R2iUz2TrHkn?=
 =?us-ascii?Q?Z5EehPNc/HA/AS/ySWzw1a9ctwfM6k901GQOaBjO2bIKu/JAr4fX57V1WkY2?=
 =?us-ascii?Q?YDeVtuiuJEu/rAv69hqqUwARXF6pXmVZPD90vgjY2IBj+DH/bTvPvLq1rWyV?=
 =?us-ascii?Q?oFQ/WnPymYbkfeuQWAM8uRweRrTrgT6D+OFo7CyzYufeIALp7dlq1pFrqZ9i?=
 =?us-ascii?Q?ZEwc8YhSeasgBeqn3WBOQx291rQqN/MGm985VefxGkdeqOM8Y3l2w4jLRsN8?=
 =?us-ascii?Q?cHiXovhxbb7WFhSCcK26oSQioUEdwtshdfzs+LDY8WKWC+tRZXRZAt0bL3Jq?=
 =?us-ascii?Q?93poLW72Hw4ahWER4ihgzN600E6pAe9GOzdcgraHIeqs/aa9M2PDZZvWX60p?=
 =?us-ascii?Q?5k1wF2L5+/VRFCl5q+IXipTCI4Ht3XVWES2f4Fcjeo4Nyrp8i7Ham6/Dlffy?=
 =?us-ascii?Q?LjX23oZNcY/kSK05nzV9s7vFxqXY1bfmJ7Elb+GlasQHg/PDJzn5sNTELpbC?=
 =?us-ascii?Q?ATgyfFkSodlYOvkBtGuu8zTG9VSsw0RvhMNqpI5rv9ripDaCHnRP7LoI8vnE?=
 =?us-ascii?Q?+Fi4v1aKrvDlpgEHGDX3o5U/xgPaLk3/t1R1KxIAwhhTILYXx7bLDdyGHxZU?=
 =?us-ascii?Q?OZXW65rR/MvLlRy2eHtrrw1zqMrOAKl9xQARZ2F9R+93Uqjjx36tC/xUk8rM?=
 =?us-ascii?Q?N2uQgno/eN4Oma50HxfuwuyFjTqAgHhC5O7bpPhJtw9CCQu6ylxz2fns/c8V?=
 =?us-ascii?Q?+UwSlGk10ugN+/9b3fmmW3RsOuAxB5i6ILmLhh2E57FvEw9t/IhkjhhV0A4e?=
 =?us-ascii?Q?Q5mJ9sgXlxKwDYxFyJCMkzrc3jVNuZ0=3D?=
X-Exchange-RoutingPolicyChecked:
	U+jVs/dNOKXzlPFrY/CUDtfVjl8Q3pc35fwOq/c+98iJSzH6khQFkSolpVqACG7ImmIF8EMpHidL8HvSJ6s76bC12RrEL4O8ZOB2Rbsw20o9POuntM+xgcLEZamNrQvW06hLBZDtFB0vhvDCWUnTRKkO95L7A8t3VAsrE8/r/DVzLuyFyUO5wi12cJ+NfZnoJFVfNNqPadbla697FCLv+/LdDOngaSr9iJDSWkmGSjM1A1oJlZCOvYlZsMUnAg+qqCXZ7JZUbJjbMIKoHHpDCxc1KkJyA4x83uUDZq7GDX/DXGyUCLEb5vGVdCShhkId5rtc/LdLfSf7+LHeacoZZQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	FxOOTrxa3HL0si9S9gNQxiM/YvhJavv0G+aPMBim2HsojEp6ovLywvpkFUvZgDSd/KDv5kYAE6dCVboFXzidkuL0jJK4EI4vPsFrOWfJT6vqk+rsnSl6rEIhdqy7Buj/vTi1dXO7x5s1hTV03n482qL3J1wsGXlvBp0FXu2zbjDiadNoWb6Drjwe+1nb5plx3TRl3aTXsZCw1WSU1aiCVreLSUAmWAEVPap3Pt61PnmZMnHDaU3Svtkiby3etzjayxTahIhw2BmfCEgdeH6WOgX1QdCmmtRN93BnHmrjfuvbV9wwEowFFV4hbV4hrhA12ZoClbepMSvc1CSwQ1dMtdAO4yshY1GKMgNGzzUgrgIDNgExmeZrEEL/5la6kNjYoWC5nsFnJoe/lEXh5lr6Li7h4HJSuiLy99uLyc9pXghF/EMR5myhekOH6XmUbRpEcJfqG0nlqnag0IwMaV9w8w9+MdChL1+Tg8YkFU0JkDTK3WmuleaxOIY0Rv5k3c/1NMEyul9JoEwoqKVbFU3cNQlcN69IcnJ+VrolPLTERNQZeY8H+rjUmv8/B48fFy7sJoRChEoBi8DdTygm1oPZIWYBah0bNN8A5RIvx1Co7R3MzhK8wkXZg5iWtY52xg0m
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d6c41fc7-75f7-4bea-cbdf-08df6198196d
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 08:30:00.0163
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: I6m/HDUCcRGq/ccf9qsrlRfQmE+nhx6zKW9z29JZS+JF/q6sggMq73tR1CMdQb/5C96uPMvmxAqVScZYcKTnIZpPEYS9BzAvVvpCEsWfiGk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR04MB994072

On Dec 02, 2026 / 17:24, Shin'ichiro Kawasaki wrote:
> When the test case zbd/014 completes, it leaves a 'cat' command process.
> The test case runs trace_block_io() in the background, and records its
> PID to kill it later. However, the function runs 'cat trace_pipe' in a
> nested subshell, so killing only the outer subshell leaves the cat
> process running. The leftover cat process keeps trace_pipe open, which
> makes later writes to current_tracer fail with EBUSY. This causes other
> test cases such as blktrace/002 to fail.
> 
> Run the function body without the nested subshell and exec cat, so
> that the recorded PID is that of cat itself.
> 
> Fixes: 2f543de209e3 ("zbd/014: Test recursive bio splitting")
> Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>

FYI, I applied the patch.
