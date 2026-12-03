Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796342212;
	b=3paJJpp2ptW+D2gJ5PgnGTH0ZfOZ9QlB0WgMhZb52NA24kysIl8YwW7sIuHr9twqAaPD
	 QT0Z3/ed3eM8Tbh8F7Scfe4Wf9kVq4waBhcJIvor4C8UqNVULEL9aPO/595otVG1Rhojx
	 UWHoc1r1ZV1kIAZJqXze71dMxM3F0m2Ld1T0dySTMS6hMQBEy/sVxq7ueldXEuMwM5Vk/
	 RxMHORk5zrY6YEtq21S3bzi6MoTvUNI2bt+85I3hEnQe1DgyDR5jyu/zhK0Dev5kpXUdl
	 a2sop41tBgJVDXZ2hfxnwuCJ93Rzq/3cMZ7dNP5L9DGvToobhh4sNf8RLrtPXyV0D+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342212;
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
	bh=6xqG75GMsBWrwuIoICUSMOcty0l/JCZ82g+xdfY0NwU=;
	b=V32OgsvbAB03Gd1UCKMOPbXqwFSnDX5AVQ5f/Wb/J80F4Y72SqLEaqZwyPYRhkvFwf0j
	 bM2XwaNwsug85Z5DALlySTfe/3bUFKu/s5Xz1s0nAp9AJOiEZGKIcUN9Ev9ITOGrf+Z1F
	 Zz3qWxD8Cg/cD/skNTC7l+H/A5iNeZrjFtf41vqFCphPVbbM2CL+Y5JTTpePLj1T5pFpi
	 1KSQ7lHA5fvUWqaiW7/xCTRqzPVeCrIfYCjm36g7HXtJ4lZX9VdTC9a16CrMQKNUfF5yH
	 Pkw0gAbT3PgQfcepf2aTy9kh8WbVHNVN1cX8a5bXesdloWfe1SAeymgRlAy/AAosolA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=NuDf6b7A;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=NA1p+dwN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F2D8606A334
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 23:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F2D8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=NuDf6b7A;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=NA1p+dwN
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796342211; x=1827878211;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=6xqG75GMsBWrwuIoICUSMOcty0l/JCZ82g+xdfY0NwU=;
  b=NuDf6b7ABpSYKNqBCvnaMeKUkxVTKGvwrzsRd+89uYxsyLDrfMVyWI/x
   aCl/714/8phDdupryMsuOeqk/48nNE95K9S9nHWXr5sBAX81cO5dHgNZ4
   72rwvOQvQ1BqfYEVt/350ufa01wBeOrxYrEze4A+jfVnMNbBt87aO4LuY
   8IOgT0E87bEm2O+DuUVITetYM6pCGc1QU9LDn4+gn6Nn5v1/1gdCN0/Vw
   7+2RMeRXdcDKq8Yfkw0C9V0RbUpZWs0urfJdnUfPG7Z8Y3HZYACcZrmpA
   8kYdFLHhXoMeaFJP3tTo4y8pgezMIrWermH0FmFGwUu58edtgqZeE+A3Q
   g==;
X-CSE-ConnectionGUID: KYmJgzBVSEKCBfkEWyMG+g==
X-CSE-MsgGUID: HgE71BVxQdm28XXJdLkgkQ==
X-IronPort-AV: E=Sophos;i="6.29,77,1794844800"; 
   d="scan'208";a="158194717"
Received: from mail-westus3azon11012063.outbound.protection.outlook.com (HELO PH8PR06CU001.outbound.protection.outlook.com) ([40.107.209.63])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 04 Dec 2026 07:56:45 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lpja+G/zZjVyjhB5oW3wPZVFsYWJJ+oESS3IUsEmtfXwG3R84s4wvCVAQCaEUjt3g9P5tpSmrOkyod7m14GSJV28A8cxeHBoKj7qimK/SPD9TGWcLq4bgJwiik7+jqzjPdu2qpkaym/+/YwjNOQ4kTs+V5RVVntPWh2rsBfmWnPKyJlpUBGxYTDBlHlXllTVJtdUXkJYDkMklReBFDEQJ2cn3vXUN1m6l8vOnB6eJYR+11/3aLbT7ATAFf9R1wrMgHu8tUiYbyuyxQHm5fJ5VLSRN19plfjOpAgysdvXH+7QbjDTFBYpXM5H8M22jCaq0LJ9EBZG/SItDEMM82cRsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6xqG75GMsBWrwuIoICUSMOcty0l/JCZ82g+xdfY0NwU=;
 b=A5VIwz9tkv79sSyMKbv9oqyTrcmcnvmmtAksgZXpSwKuVOo92ML1s/ZjN6T+dvZ47WwZt5CHTRWS2oH3JVHGMDuW8l/8GOFjJRVe/4sSDeADal437VZqXE6eqaM6Ilk3Bn7xhvwpEeTcmuLitxqfstqrmrV9PwvHJidqfwsWO8Y29ibdz5bMvfw/SBJ2hbpR4Y89HkxQCWay3sL5Pmc9K4ob0iHBUL8S7sppuysfRVJ94nl/dF9ENN1hCuQNXJ0Pc5qG05sU7Md3XOLGlSsRUs3diKsDFE6Ocaf4FnVXq5OwYwu3cDXU4A/wlQuyTexp88MRYzQqYAyx38iP5syzNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6xqG75GMsBWrwuIoICUSMOcty0l/JCZ82g+xdfY0NwU=;
 b=NA1p+dwN8wcbfUmKXBI3hz3nE0rKt0iqby6oYlr7R46AtlBzwakwE/HK+196pIRQlpZP/Grc3vYM82Td9qB9jEZYc0Oh4t3KB6PqlG+7MLK6NHza+XXO1+hHf0tCdrGEC9QzRpqSikOdYTwJuvKi2UBgse1FzPLWjQNnqdK6+g0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by CY5PR04MB994236.namprd04.prod.outlook.com
 (2603:10b6:930:123::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 23:56:43 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 23:56:43 +0000
Date: Fri, 4 Dec 2026 08:56:37 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: Daniel Wagner <dwagner@suse.de>
Cc: linux-block@vger.kernel.org, linux-nvme@lists.infradead.org
Subject: Re: [PATCH blktests v2 0/9] nvme: make NVME_TARGET_CONTROL work with
 remote targets
Message-ID: <axIBfqxRwvuCpjLp@shinmob>
References: <20261118-nvme-target-control-v2-0-d191bbbf5dd6@suse.de>
 <awo9DiUGqtD2JESi@shinmob>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awo9DiUGqtD2JESi@shinmob>
X-ClientProxiedBy: TY4P301CA0070.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:36a::8) To SA1PR04MB10065.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR04MB10065:EE_|CY5PR04MB994236:EE_
X-MS-Office365-Filtering-Correlation-Id: b06d8684-305d-44b6-6bb2-08df519914e0
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|376014|366016|23010399003|11063799006|4143699003|22082099003|18002099003|56012099006|261022105027099003|10067099003|261026140227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	BTzX/m3twr+KiLmOkN/K1vble2w1JomYcndwv/+LnTqgmymvUBAgvWC7edmU/Z+DEFVnnyyvtA5o4phW0L+wdovReOZ/zrfoWQi6UTdUPadMsfseTGGLeqxBJD69jCgrMQrMsRF7/hPiRNL2EZsHob9iZQoXbiYPSpn7cejhOWFMJHeT8Mi4ORCFPaoA5BZibtWfXW5MUxJGziBPJy+7byZruCY2n9WpGPQUZzZo0V0FwNP7/BbsYa7dM41785NioLWPfGQnFqTjglWUxqDJDNHm79WjxxAUIHFFaW+LofKC2sY6T9QeI0iecShXcHl+kOuDbHV/Oj2RdTlqAbrDH9QOVRLPF5FxrOJbzHYmmlWQ+3lr8eLneu68yfycRpkYsClGmi78fJ1FYziJlfsWXV0wB58zaUElEd7a3JvqlMb6DS2oMXC+VFIyYq2dczmPTwFz9E7H7Jd5dfyDJIAXoClcDkrdFWpabySl8mHvc7t6lPfq+lrt+AnK+701VnbGfM6tFUK0FRbFL/FM8dvGxI9vVKainMpstWHbrpcJE+rV1RgtmItiCd+bxFybvjhL7kdBjveZvBXdQtOj3Fptp0AF0mRY/SiJMuO0r8yogPz9ThAaPps73q02jo/rFwGWRF6WMiaajCnCIsWKctniZuKbGISy7h6IXRFvfDvLaic=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(376014)(366016)(23010399003)(11063799006)(4143699003)(22082099003)(18002099003)(56012099006)(261022105027099003)(10067099003)(261026140227099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?EBhT4XS0kC3q4bNboshSkNeyrtPHnHSjjBaULeS1ZhFpwD+F/ZQzUjhnG2kD?=
 =?us-ascii?Q?65FFmMtd3Ttr9/NSWlADbKQS0I3qA/2iuUppcvEjsFmIJYL+IhM2W1SgQUjb?=
 =?us-ascii?Q?dP1eMUXDStzb4KXbv3hwoBvCeCzixy3gCzJmhoO6xEG0yZdcS7exXSFq3/K5?=
 =?us-ascii?Q?WyyJNtghL/qa9dqpize1l665XGEzpgWhYHvUjDsHM6VFKcnQmMmKcOGw+SQ3?=
 =?us-ascii?Q?raIZwMxqS2gyn00jmLn3KeWWb465pVf+8GYQYTNZjozp8zaQhHKB/uWSCBwM?=
 =?us-ascii?Q?C/tejT8IN2w9lyHkkN/Rza6la6JUFLLlahGm2rN3YCeHLKPkebhn0DqY7VNq?=
 =?us-ascii?Q?GlTxoe/Jq1JcWFM6a6WEf3OFnUmjxmC2H2fNhzZ1G4edm3qOoSGmlAW5b6z1?=
 =?us-ascii?Q?wO8rfxu/UKRhSnxLroBGfLp2VySOEz1BuZbC1KZ9hFsAMVHLWMQfX9Bv5iuT?=
 =?us-ascii?Q?qfdY8Ta3UfWZcmad+er6eDMJmBssP8wzqjKSVvix+IhRk5mJegR51YkcsWeK?=
 =?us-ascii?Q?A60nmWfSZAxgcgwWB/nIG8Yw9AeOhfyG3Tw1f0SaBlF58BGYCXPg4K8G7BXf?=
 =?us-ascii?Q?WCnLxwFCCKJbqa3BcO2xOUjeFhMOgJBCnvY6XXmXchA6pldhm9YTb17VehWj?=
 =?us-ascii?Q?eVVkcwK7evN9+DpD8rLbOB5/x/jK8gSo5/KIsXKQ17KQ2kVX+2CQyfQBOq2J?=
 =?us-ascii?Q?pCzRkOmU7FYt67QF3UJ0GnK5I4IqNMC3MZFazwUaxBf1OvsWV82UINSGLdQn?=
 =?us-ascii?Q?oj5c3h8QZBIqNId0y177WD98RaKLlL7LJw3d044H4tFQn2L/n++wy7UxrKVs?=
 =?us-ascii?Q?z8VuPPsKfX2gTOIX+as8ysNSBgXI67waj7O7gDuGR/UDWjLKNhxojAwuSef4?=
 =?us-ascii?Q?LKs2/HRvRFShGVtMDOoYL1Uo3eETrbh9TFZOhLfyN6C9KJL9SDMzrAWvIFkQ?=
 =?us-ascii?Q?8UazKKw92iCakOqD34wOKl/rd4jQhrbMdd2ieHRBkgAgrYkriDNVuI5fPJKF?=
 =?us-ascii?Q?KZme2ZnXi0bAbIjSRsxPzNBqQyrbs12ssA8rhC26gzhoTFo/25NEzA/nxk7j?=
 =?us-ascii?Q?H9YA2OOB6YsCZsEsxMPyhtzBa3TbKDhCGUJ+VuzEsTF7E3g969MF47hdbYiJ?=
 =?us-ascii?Q?WnHDA43ggoLZN93T8K6Tcy8dwcmSGnUZNRLUJ3StZTGPS8I2zczXu3j5FOMf?=
 =?us-ascii?Q?EErLkgJKFdjbtbH7hc+jnZoGgsw5lrl4/4j79Nz37e2N4v56XzfYVLAlvfhK?=
 =?us-ascii?Q?pBMZogfXefct76SmBnY/h5I+DarO8eZrY6dd2dzHKMM5/ngT1JQk8yuqW/CE?=
 =?us-ascii?Q?ZhM/ZA8/cEn6A+k/QIBi23tUvU0i4SKXYEGVDD37+2pQT3AKR6lRpUu4UOx/?=
 =?us-ascii?Q?0RMq6hyGv5o/2cRJE1VPT9SByF7EOnkKwLoDNG55rh74Bx6BbGm0EgD4a6Gt?=
 =?us-ascii?Q?lasRJMwRZEsH8J/5EAu4cg0kaePkravHQz9kJ7tCAo4Rv1FoedQksS8lm67Z?=
 =?us-ascii?Q?aJr2EljA77tNr9kKn83T9GpBdMCpDa6eiU81GJay+SLsrt18oGhRcB4oJAY3?=
 =?us-ascii?Q?jvIo5P3/Bbzyb92WJ79uaotjw1rhz6yYaNdbtXaFPKa6DgX241Jotb6fD3QR?=
 =?us-ascii?Q?1NpOAR01zHJ6g0FLnssTib5W9G64VXVKwpkTrc45A/vO3y2oeUNVQ+C34iea?=
 =?us-ascii?Q?rMXM/WE0l1vG6aDwibiqdKlNnyl/WMDOfM6D3YK4rZ2za3gXoR4gG5uvmYed?=
 =?us-ascii?Q?OJSXc8ar0B6Ddbr38rWDjryPHICCWGA=3D?=
X-Exchange-RoutingPolicyChecked:
	bGDVedG5wQTPDdRu7HnRwrGVNpKoI8/JGPebE9PKog2w0wqLsg8U3uGy8RPT+82VM3QScMe/zflJbxK/KaSpuaSLQK+Yg3jhCUAZVrYoLbT1S4RONJZRjaSYmxoV9YJ4Ah/KEmVgVesNObo3e2nRMZBOspfdLZQH23uQnIQf0iNg5Hl+0tmVrjRsyylD98B+mIT644k+3U/s54tLSoDXB1q+xqzJLwDooZPPmiPrsPRJYTyVoXu/EWU4B+knx55R53dUrE6GSDQVDPlaPXSlaRp0FtkeDuagzlocQp5gL/B8ipp7mYazTvOWjlGD2S+vgf1HC4IRGU59RlDai4cEZw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	xoQiIiFHx0gfdkAaavkaXqacQrJq9GzdGX2nAPpnzO4X/wnNrV04eb6ie5I2vPMWoD9lK8UJKBk0pp3D/bOrX1avBAbViOWH29eC+N36XI1L0eJWnbp66ovPRJEQ7u1ShNgvXi2qMWd/NtmdE7ZYHgKJH+RXVFm/Dq4U+TdEd59ETFHieqCJnPLznXOlkFQayqRQPKJpso+JqcUqdnvhcjKX87pr9HsvgRz8EVmVvWPF4+iAFAWKopMjIWDdCdAo+HupWsOmIZ+jZKXXnllQoZsUs/4L8mPIXmfcJ8dBRAxFFKKeHV64rhYih5wukQ6WBP3c29cWX5YFcpKdixQrE7Tc2KKhH80vXeeIbO2DEqbJ4X9SdJ0qLqTu8tD/Jyy2T7BqYxFTqEfasujOdnB5esUUvbqBwJWl+9RRWjvsVs/fVFMnYrDQ30A08pwP9ul86ZE5VLQU7u9V0iiJCrI7F6r7AtPTXMlBi16xozazNVdhqqv7+C5Zzb0pYi7mX1FxM+VpWnN8s56YxPAbp1KF4kT8617FVHMDhJxSB4diK+rdI66rEqOYFHtzK7wTewEl6GfnwagNIZOmP9sgufZ5zEnS116R7MVVbaZvRS+HmSWqZA8Os6G0dnGtozdESOqe
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b06d8684-305d-44b6-6bb2-08df519914e0
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 23:56:43.3034
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +timNdHs1LQ1edj2+LrxkHa2phG2v7pYYow/WAH7HbtIBwyi+HQ3+64bZ70jvUxVeqH71wuM5FBEXoRxkaEY3z0Q36i2IddxCFGKZdZYilI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR04MB994236

On Nov 28, 2026 / 11:34, Shin'ichiro Kawasaki wrote:
[...]
> I made a few minor comments. Let me wait a few more days to wait for some more
> comments before I apply this series with some commit message edits and with a
> follow-up commit.

FYI, I applied the patches with the commit message edits and the follow-up
commit. Thanks!

