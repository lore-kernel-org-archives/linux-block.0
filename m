Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796257450;
	b=NcmunDXFohFpskJOeNlp/R9IpeGADI3pETtWozz8rGomB/uwp8MkE4Q9RLitMFDtT9s1
	 YVNPQQHedrdnuQvkDO9XYaVEhqVCNs7wzX9vD5UIQS51Qn+2Tl4mLfln/GJzTCdn1nV9A
	 Ux8nJKdOGs9XxxXpoi/szKX9w/+/XQncgkFGLMZpp2ZaEMk7dZfBA6PqOK7Oh5CTgSOzf
	 D3z0TqSOV2UZMm79WAUuPEBHcI/MnZ8dl+dacmfYHol0hmhgz5SLMACaDcFRyxgLvanXk
	 LP1eFO08Lsq1xpydiKZ212CjWdj4EoW0+RkNkLw/C4wbGcKQIvzi507EqwBWG9bV0FA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796257450;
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
	bh=2Vhp291CxdGT9fyCsgLvxQOgNgbwV0OPopoyt8Lo2uA=;
	b=E0xLOYFAOVL3WDunbh8ViXBmOACQ9s7yief6Xi9aNMPjrHdPDkyNUphWuRallowu336C
	 hGPZ+/Ly/dOY7tA8skPWF57XIabIw9ps8awNI9NsVBxjHIKNQDzrzfQUenwsQ4fRwZOqk
	 NFzHtf+CLVu3gRcPZHjOkAGztHNwOC5lXE9VxNBOyCT6lECMDh03SpcaRHgTfhE3lVhoW
	 P9cQEDxultdD6K7tItFRrfjObDKwwT4r6EDpfZsbD8sDoAVg76XPdpETFuqtGq5XYWMQE
	 vr3VCelNM/BYJIHcfEiC/4luFm+gLt2o8fZ8FXMCjoV1LQgxNKyOhErv+IAOW1+m5TQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=cFTUV0O8;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=db1Kqkls;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9AF8606A322
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 00:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9AF8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=cFTUV0O8;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=db1Kqkls
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796257458; x=1827793458;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=4XlqeQ1tbq4F/BB6MtLop0B9q5bZgx6C4B6xon3vfm0=;
  b=cFTUV0O8hFpTXkP3ihhEHAOG02ZLpFVwnjuAxc8uQkLw5PzQd0SstxRt
   Y1x3H1nTDk//2SMe2TsP/yTPAwfU+VmFADcp1R4v+JbC9XKOQM/sZ6mBB
   LK3M4e+M96bGkQzUWA1vU4nPPnzW+Cqmv2gHBMPl3y9FDwB9mbinDuLpK
   bgtp53x7r7DyhJY/6oJFV0nasaVQPRs9ynPzwZvs29H1JbY3RVU7TdK09
   0Ud2yAtvN+VkriAkVjEVEJ2t326lszhh83hqHGfEb1a0Lmw6iK7LjO3ch
   C79HUS9vY7Wn8vknOlARnA3GNNX1HG1iFo82XPtGubgjALHCmFThvwPFN
   A==;
X-CSE-ConnectionGUID: u43fw5K2RmyxrCcgZBNg5Q==
X-CSE-MsgGUID: lupGy3NnTaa+Y0K7tY+YQQ==
X-IronPort-AV: E=Sophos;i="6.27,247,1786982400"; 
   d="scan'208,217";a="158102525"
Received: from mail-westcentralusazon11013002.outbound.protection.outlook.com (HELO CY3PR05CU001.outbound.protection.outlook.com) ([40.93.201.2])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 03 Dec 2026 08:24:17 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WesryDXU5JGp9h5RPMLfVfLqB6P9C4sLUN+WuPKQMqKofimM/XJ7n1ma9cLlW2wcMKrDkTxXNS40ijmmjlK1joB6QUE8UV1n2Bkt6es4yPquEfern+JTRS3m0oiDtUd1SW2pWa+1YFMsJek2z8XI89l1XePhfc0zKxc7WntgJwqHuy9cA5o3dUuBUvUbP4zLOIXZfvGGhLlRtlOLxexqsRC3qR0Q6bYi3+VC5VSZVfb4JUmeK4OG+hR7LPhq0zw7CBaM/H6iRrcthyoKgz2PPntYwMBc6HL3fWNIiJh4lNOCPAZglwIJp0j7ztRS+ioGi7pqiJmkXiTwXU/F4j6BdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2Vhp291CxdGT9fyCsgLvxQOgNgbwV0OPopoyt8Lo2uA=;
 b=gPLKCwAAzXVAWGiMQ/tHMThKg7l6LRPU3EmeCftW6MrtVV2Uw6SIMkyWs8mVDR3jpQdwzlfz8jXOvJOKZ8rsR9D9x2kIUMl4uNf0v/fLbZSK9nsUjFKHDZKP+rE+aQ84JD52fi/05Fz3uK4D0rBAnxrP1IifbWaifCPRoC0KT7UQfEGy1aMGcq8TECxItixvoDJkLVjtO6wFholdnceSnti0cVK2yRjaaD2/qn1z84Eq+r7X6iDMtp+guPB+ikIJcpAocbh6+fuZiF8+n+R9JeG7uAaYbwE7Y848kUmTYfJNSCxPlwj6FjX+BSTbLrkLJzeKNHxs0aUoxi/uhkQZ4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2Vhp291CxdGT9fyCsgLvxQOgNgbwV0OPopoyt8Lo2uA=;
 b=db1KqklsA1T30QhV1D9vrFXPY3Q8RLO4P7jroFn3sTQ6Cnk+E61yJ4JVSJEYR+FUI7OB8fR4CJqVfqpVEAQF2hsq27XB39rh/jQyh/4erU4t1EGnjWKKvck8SLpDA2SweFqO8QRNnfXbQxkoKZ/a1m2n1QGvrVti+a8ggUP9Syw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by BN0PR04MB7965.namprd04.prod.outlook.com
 (2603:10b6:408:154::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 00:24:06 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 00:24:06 +0000
Date: Thu, 3 Dec 2026 09:24:01 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: linux-block@vger.kernel.org
Subject: Re: [PATCH blktests] block/044: Strip script line numbers from
 expected stderr output
Message-ID: <axC2jg0kH90tOn6H@shinmob>
References: <20261129235326.3447865-1-bvanassche@acm.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129235326.3447865-1-bvanassche@acm.org>
X-ClientProxiedBy: TYCP286CA0359.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:7c::13) To SA1PR04MB10065.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR04MB10065:EE_|BN0PR04MB7965:EE_
X-MS-Office365-Filtering-Correlation-Id: f621b47e-0604-40f1-3f27-08df50d3bda1
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|1800799024|366016|23010399003|11063799006|261009223027099003|3023799007|22082099003|18002099003|56012099006|10067099003|261021121427099003|261102123227099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	/tXjdBL+YrBUVWmOATwfofRky0I8UlqL1kJyDv4oV6TjMBgPcIPo98V7QTUliUzhzjfsRqF4XZirb/dyKp1Y9LRP32znTheo20YbDaw9Kr8T2U17pZmkD2Qhx5idfyDgbj2COW1Wkm65+35hNBzPWyWLNutcg0JmpwaLinvBXUMx6BGxnR1kez6GP2gIAeCCrFDvc1efNK6yqkMJUdMm5bKh99wJ4y4kIuk3yelV6b01i/3H67G2b0y+Ho502SFNlpR8gvuSE5pykFQrj4RY24KsPcC6H8aV2Te7BgKyWWiQkwivhqRdpz2Aay6qcJhFSAFibWpBqGMXl5J4OmogCOyBzCNEYLaWDKzeA2HvJtsCnWq8MovXU3JT+k91w8kVO4W4rSa+0BHPvcfFqbBPBddAhUkwYxZm0mwHdbGVVzwY7lJ2vfFK4e0S2DJdcaTLsl3m+YZ3s1ylKO875ADSJZ3PXR5PS6kXecFUPpeznDpMu1/NDMg2tu6OTLdBEfXYGMtXfT4q/rjLX0Qusklzv5//vA8jAG8gAIMH1RSwQZjT2gvxN/kUeO8PkLU9DMgFyqRzNGvk6/kGzWbtbZnm+rlrfB38R7+K6YAzXqBGjLKUFmWNJo56MrS/9w7RzS3z/Xbr9ErmVfaxz0EWQmmzwLnSNsq/ZQWaW+oCxYwr9dE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(10067099003)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?E8JISATpvpJ03KYEgJCWXJibbMadUJ0C/Uc6pgDyMV5wJjjujuMO+GALJ0jd?=
 =?us-ascii?Q?54+uqkbyjQbPg6IDaJjS1Per0EUTGVwVTndmXpscZ1OtJwGTRdQRP7VEsbtG?=
 =?us-ascii?Q?5Qv8AcS6Ji27jl6i5Ek0ewdHx1EuD4mFikDV/oWtCkdf5jG1uTPfOA8U8pS2?=
 =?us-ascii?Q?u6A0UZdHxHhF6j7VZhpAUOKEDkiA+yeT/ZsA8ROvgPYB6GC46/GKK+23wvmb?=
 =?us-ascii?Q?XeZrJrUgICRVWChGDFmLGyWSCMehjuEOzoU0jSQ/Jysi+8kZKuyONMerzFsl?=
 =?us-ascii?Q?TzagPEAiB6v7abuLmiN51t5fxmG4ePGtLOSHFTvnFHUrSqAoTMGvRHfAne6v?=
 =?us-ascii?Q?SREBP7emGMlLULAi4shNM9yKvC7iEyQYQDA8QT965fBzWijnccathYxfAslH?=
 =?us-ascii?Q?vgl985MaJCbUjdno8X6mBoxQBFlwAvzIT0/dI/hCjV/CyBqNKf/blUvH9M0i?=
 =?us-ascii?Q?hMlM5evHefw1KDipFV2dzhuawsl46p54NvARbVYMRCQ5rIr+akZbuS8AiqbA?=
 =?us-ascii?Q?pHFqhuJOdpqF1wWkbo5epllLZRj0fdeslMYIVHGG+I8za3Yh3Gi/1u9C177n?=
 =?us-ascii?Q?PS+exOBkE5JkanRseCHzaGnXrZDpJ2SRhu2NePhDF7uHizvD2XB/gm09dtZ5?=
 =?us-ascii?Q?IuoAmN328CLS1h4zjFKH+j+GA3PdTblbnYXyt3YwUqXZ1O2zZ0NyLjWT6UBk?=
 =?us-ascii?Q?szVxqQnneIXaTAic2COw0YFiysdzDf5IR6CTaCC2RV+2cvMJY+gAau8+x21x?=
 =?us-ascii?Q?iMlvkuFTc6MvthQzucOYfeAa0Y7Wn6Z4IROjBC7FenBfJAoPNAhpdECM+5lZ?=
 =?us-ascii?Q?9bYJO5Nqognb13KNyjR5saO3vxuzSZ9ASOT6amCvkrNjFL9l9iVjOP8tdOv4?=
 =?us-ascii?Q?qwbuvzn1sJajC/2p/07TwkCYPe/WcZff/W7ba9ePgLvmkEMax6BoJ/7hoh9e?=
 =?us-ascii?Q?aiGbNrmEkdGmFfWanch7cFeEEfNzTQ4+qRLe3ohiDx+/5so2At62mxaIIZl5?=
 =?us-ascii?Q?Afn6fdODxEr1/Gd8etpgF4sLuzNY5Ao4DFNRpM01odlSYRDjiGw4/pip4i3c?=
 =?us-ascii?Q?oQCuUi+5iiD3jvTUEZsBzNa0mesSguJxysFUxL7RGLxQ2r7pSXZNaH2SC7U2?=
 =?us-ascii?Q?ozw0RH6eTTix5kHQC2r7O1jYr3BRCHMJqo51mLzmYag8t+jqNi97fi57adlW?=
 =?us-ascii?Q?6Bn+n/261Hkuw14YVHS3CCZ28FdjufupZJ/acQgRndMnHxumrlhFUHYPUaUb?=
 =?us-ascii?Q?K1jzAeRmwDyz4sveQcNF7l2chYuzkHDlLXmBkk48f401y0iQpwY37MfG1jRJ?=
 =?us-ascii?Q?fmag/Jkdsagoql+Bwst18BmznwDczJr91KtHI0DlxNrVPE6GtkphVq3PryBQ?=
 =?us-ascii?Q?/mUpzjTgKt+FJxtm8fobHByXeygf6Ok/EzmeG/kaOYNKESgGShHMZjPWgprg?=
 =?us-ascii?Q?XzgAEDop8BcO9hUANOJy8qqK/mr8zF3sPvGL6rOj4g9W1B/RWKj+P54Bq7n8?=
 =?us-ascii?Q?tMXLO44yPPOzQeCwpjhuFgvLh+uJe4QuqXXpGkXDltmA8yk26FGyEbZMs+FC?=
 =?us-ascii?Q?GrX7y6KvD/bT2latT4amc+wKJE3PjJCAROaMDMfT7B9KuLKJJJqmjDo2GO5W?=
 =?us-ascii?Q?Bt/yvwJuF+MnXNtHZpHIiE4fPEH8nIzUpTyOH9V6YyWfCzLkTi+xIVuhsqXN?=
 =?us-ascii?Q?5Uxnlg1MAf8gQ8fcYUUTQYsFiuDiHnbhQtfyypXJpCq0jyb5ft0msE/STdSI?=
 =?us-ascii?Q?yis/VhQJ6iPmLN2Wnym6VFPGMVOuNOQ=3D?=
X-Exchange-RoutingPolicyChecked:
	QSginBMfT469AEe0sAvvcrQRR2wmkbUM9ePecQNgUTaffMemwTwiGHQ/fEZ8GP8dIJHMkDTAJ/ZvjwZV44HZ+EoggC0DFR2AjrQYrTSZsteMS+uY8+03QEu18pLzaOOcxHlrai545D8srpLKMf8eU6iNTJHvtdN9eUAT3mjtwn+4mOTyx3LwrGBD6S8e/IcGeltf/W9zSksSRQtPcB7bfMhN5z2pWyyJyxI3dIfMhtRLbVA/UWjwHt0HAVnPbzmeVMM63f7yob+g79LdPug88i6CValbjxJhsCFUW90WKvU2nh2aR88bevTmihm3z4Y06hCd30m0Uh4+rqWl76CEwQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	co0NsSRvAM7gEia6JilUk36rxgdqWqAcu8EAEtwm16nE28A9OweyHpwRnQbckMfZd4sCIevtnpO8w40esl/oTadMvZ/HFqk6H2S9/87cMdFFICqlg3epwfXCvArtjXstvAXi1LKGdNvTj6Z+6z3G2cfd6e32trecRg6NFuIt70EEZg4Zxc1cqYY+WLYepGWK97bfLYQPkRjaJfBHO99qV1m5iZLoYoXXYMH+m74e7intf7evgd+X6skU8SzHK+kdlpdUlNrh/lI8yaGlKs4jFXAt5QdREEW27mhlzW/v0vzJ/kJj/yAGZAM1RIASW7HVv8B+SkbdA6+4ngj7VhOPQrJZiAozjUXCdhIeiw4DzzxrTrwlaHjI3Bkc2PrCYvowzpUo1vDRhkEem7xjaMI8MeWXK0u4OYVVUgqP/prUJ5cx0ZT9Kx/ymDBi/kk38vaxSjQwbMxHwidOvKWN0igBUDACwzoqrmIIEAAX49M2DmEn6+bOOBVDH+ul6OBfE6HfPSCHQmgfkJ4CXTPPIau/l5ikisfiALPq4AzucizjQGcDj9WjNyuPrNJhmB1g0HthCtQ2Ube5clBdFA7i1kXaL9X7NSm3Z+N3qGWavKl6U1fXL9mugn3P+KoMt8P6WHe4
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f621b47e-0604-40f1-3f27-08df50d3bda1
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 00:24:06.0558
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: G0JBvoTJQ7zJtgMYBLDNmnmHY1qTy0ayVfE6Om2PynBHV7hQju8mjqZF52vn2a7dFR2vA7bas7axw9AYSMH1yddw1EkPFwsiPcwEh2jUEzQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR04MB7965

On Nov 29, 2026 / 15:53, Bart Van Assche wrote:
> tests/block/044.out expects bash error messages referencing lines 56 and
> 57 for the two invalid error injection rules, while the corresponding echo
> commands are on lines 49 and 50 of tests/block/044. As a result, block/044
> fails whenever CONFIG_BLK_ERROR_INJECTION is enabled.
> 
> Strip the "<script>: line <N>: " prefix from stderr when testing invalid
> rules and update tests/block/044.out accordingly so the test output does
> not depend on script line numbers.
> 
> Fixes: 10f78d6a7ad0 ("block/044: basic block error injection sanity test")
> Signed-off-by: Bart Van Assche <bvanassche@acm.org>

Thank you for the fix, I applied the patch.
