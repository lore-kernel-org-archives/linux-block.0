Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797618559;
	b=Maf1Z5ACVAWXUpfvCWB5YEpGVBaJkMwNowQ/Hfuofdubq1oBHhROQVdAECokVkxJkKGH
	 d7YT1pX0hzM7NTWJp5x//RfNG+Lk+xeG7/lt9c6txEW8BcX59L1StE50raVEZYFGN2PQJ
	 4PAo40zYJIfpM3FahdU4xtLWGZMHqqFaTLvf0iVEjon9lOTkw/yTZrUfxOaR+HXnzWvBV
	 c2HUSSU4VT38+6qzwLlsutgz6eiygXRUJal5p0a/ZEf9HNw8VU4IlIfhUGGf4xVh4uQJT
	 ENhQP7KIP0qKWAR4jdbg3fY9Ejw10xi3zzIpi7Jk18Pa4sH7BdB10LRjIR1fvxhMFpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618559;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:user-agent:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=BIz2OZS03Xo/gNv1TkTa7a3X7V0EJUD60xAyacbIq1Y=;
	b=Vbyt177QKDY6oBX7TGz68QdsrEh0rfVw5piheRH8idlDRCZjg4nX8GgNvj6RnJ7cI6Tg
	 DRItojRljuz+qcJ6ZHEQcXG5/8IASceLvbugFPq5zXUXjCkZl1OsWlvW8AguzdIlHkFE0
	 bp1d24JDQLV25yoeV7bI36pDqumrNDe86FCy/ywxl/N7yjU0vyZyuRta3rqMNMLMVqoMz
	 CFZlz/iuv58pdbsgVmNtBooweZdc2tWRP/tBg17rfHEjhD33A1ledYzmnt9AGXw8rTrtc
	 lVhMF0a1ZWECs2gJRjCnAWgEN0ZTS4Db2+8RR6tINvYFUmoRfNU105s4FN1A+V2Io2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hLmWRyQx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB90606A336;
	Fri, 18 Dec 2026 18:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDB90606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hLmWRyQx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797618559; x=1829154559;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=BIz2OZS03Xo/gNv1TkTa7a3X7V0EJUD60xAyacbIq1Y=;
  b=hLmWRyQxHS1Z4LGMzZRPS9UBwsndrXr4AqLOwh0EMs29N3QYoILF41FP
   +6KAU5kGtmUKIvlHwUmFjFjul6wIxx9bnxLiLSyd7eP/TK04Pr10sCQE5
   R8xMQhRVsOHqfg6aTjtcsRFTVKImTwua84K/4J1JtsrmRnB+wwBGTSYhU
   KQa1Zan/voBkH6hW/iysiDVvdslY+9k/LfYp4vtTy65MTQdh9X7L5Ko7A
   NJrd5y+M67j6qBORTWVCt/NqoleOQ8EO7YrOI7CSgua5RmcOs1+wAS2UJ
   p2WG7bX8pEkU2QYp+on/IEmhSiA5J10HBN6Eo/keVwwXDTS7H93JF/xsK
   A==;
X-CSE-ConnectionGUID: TvUyZsn+T7uCiyMNDDwI4g==
X-CSE-MsgGUID: VCziRf9mScy3u2Plo1hc4Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6795152"
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; 
   d="scan'208";a="6795152"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 10:29:17 -0800
X-CSE-ConnectionGUID: VblW2LrPQGm84QeyzztddA==
X-CSE-MsgGUID: oKbTZ+VrSXm17/eG0Lwmow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; 
   d="scan'208";a="18334676"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 10:29:17 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 10:29:16 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 10:29:16 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.57) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 10:29:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uEK2iez18G5zFmoaiphTumHR9z9ws7N2Nd1a38fJXlM3/F6Ms7Td2eDxmndTj5dhzm8yL3z6/bhT5hVo66GdadcgvMJ73X8roIyF7cAtVUQhq51DjBhoinQJw8J6tb3xRCPLn+yRftcMHcaR6fAHSE7JX+DJLzkSxQJ/YP1aiIV4X3YpLtBq8IB/JDdgM+cTlmZ+iQcby24rfQ/gUlJ9qwtJHeT+Y/iOZNpqDLJbfs7kILh3HVdBCAKGcSnm6iPiuvpovSyL40zop06k5EZ7jcfz0Jkv/MpIJ5d1zASyvn1R1vFjudTRQA6hU6RKOIqAQcXTkanqaOQP7QEDLFXe2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BIz2OZS03Xo/gNv1TkTa7a3X7V0EJUD60xAyacbIq1Y=;
 b=XFrLtgTife8OJqEmvnWjTqOfWsbfyNLUJp/l0Hwt12Aw+Mv60X68lydugVODKOLyVqcgpErY+ClSjpr8OPcQiYX7YWXPela5Ombp63yiVjCQiQpriOeNt1LXt+LIHYtRXrHPwNIM+ex8fCROUGBrR8MSE9iP+JehISkGUL6FKS7DTPmmnZEtrhFGqakGLQh3fQJALFn33Z1zIpH109uBBLWXASv5DBD7ItN/KPWma935Z5khhCOLdAAD43viFpQ9ST5tb3IKslGd0IKHYfAJ3/ZGAqOaVykqcFTfLwz2RkT9cwt3g0uYXMLEDxT9dnn9B9zcOhiC6mSxSRUPMn3vHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by SJ1PR11MB6108.namprd11.prod.outlook.com
 (2603:10b6:a03:489::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 18:29:12 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 18:29:12 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "robin.murphy@arm.com" <robin.murphy@arm.com>, "leon@kernel.org"
	<leon@kernel.org>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"thomas.hellstrom@linux.intel.com" <thomas.hellstrom@linux.intel.com>,
	"Brost, Matthew" <matthew.brost@intel.com>, "helgaas@kernel.org"
	<helgaas@kernel.org>, "Teres Alexis, Alan Previn"
	<alan.previn.teres.alexis@intel.com>, "Roper, Matthew D"
	<matthew.d.roper@intel.com>, "linux-mm@kvack.org" <linux-mm@kvack.org>,
	"Yang, Fei" <fei.yang@intel.com>, "Tauro, Riana" <riana.tauro@intel.com>,
	"m.szyprowski@samsung.com" <m.szyprowski@samsung.com>, "Vivi, Rodrigo"
	<rodrigo.vivi@intel.com>, "lukas@wunner.de" <lukas@wunner.de>,
	"linux-block@vger.kernel.org" <linux-block@vger.kernel.org>, "Vijay, Anoop C"
	<anoop.c.vijay@intel.com>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>, "jgg@ziepe.ca" <jgg@ziepe.ca>,
	"logang@deltatee.com" <logang@deltatee.com>
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Thread-Topic: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Thread-Index: AQHdjailFFarsGLNlESD9BGe72qxELdhkNKAgAAfqoCAAAgvAIABZ12A
Date: Fri, 18 Dec 2026 18:29:12 +0000
Message-ID: <e4388e09c3e088f070f2abb99eb4dc49e235cd6d.camel@intel.com>
References: <20261217184021.GA2764435@bhelgaas>
	 <779b828d-c590-41ec-a78a-54ffede87d05@arm.com>
	 <20261217210258.GE32164@unreal>
In-Reply-To: <20261217210258.GE32164@unreal>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|SJ1PR11MB6108:EE_
x-ms-office365-filtering-correlation-id: b8916d99-c518-4bf5-c7fb-08df5d34d077
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|18002099003|22082099003|38070700021|10067099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|56012099006|4143699003|5023799004|11063799006;
x-microsoft-antispam-message-info: BqtVgRlrVi+vq9c60HNAvZ01joeX/OVzPYWa/LnvXbqXZJBLbowa1BfxVhxCZkyqepAyomHLp543Lcp91+i1IKI+HA7Sru7+kZS2SEOw2bFdW2cUlLFTBspu+QupM/5+GAE2mYyQrJzdXw253ylCqj/1fpE06JOXa2Ur3sOKNvtAakEmuf+UaUi4JVTrMRHKz4FzZ7Se4PqpG2VgpL5DQTnENX1XCAZW5hnfLH4tlEzc52utpjlfrqp22WJKWO2VDS0YCB5lrKin4mW5ExRQkJRr8ka2MsC+tgRJU1ktTiq7ghSORrTgNgNd2e2imN2fv6/jyoETduFYceVdsdbX5O+n0TqvJ4VRGa01ULGv7HBzvwc3JBQij8Wd73W8zyG5thopDD/pcuJ0K70rypENGNAcnkS1eimEQ2xfbZlaajrZmdArWxzedYVXrcBOPUCZhdy9XsJxBJ0OowUwhOGgwp15DMYBDn/FnC+TY/xBF+v9o5qxVsWbpcmRphU6eJao9hJfAsQXSJsiV3Tm62lZ+iI5hkQEhZ3IUCZt6fPMb7hFOPwtIGIIjjKhwqUMW3PjC404N7UPWINA9FwDJx8ZoXBtw4QLzxbPvVBZ7PZraDH7ZW6k7yxuJLKnLW3k0o9SKwmWf4DxDw/LcQwixcxqYHmW+8uyGS+U7heGT25tDHum4bGHDQ7odLUqBbfOKbOzNMzL6WmwF0xDldy+EJI27ZVXQaviLt+UreRZdHVbiRM=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AT6PR11MB072844.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(4143699003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MDdPSzduZTJRTTFsTWVZVXlGMUxGb0IwcGJwcHJGS1g0RUNuYTNtN0ZCQUFo?=
 =?utf-8?B?aW5SdkhyMldCTG9zVmVJNjZPTHhHVHB5TzY4ZU9EQmtxVktidEZyUzNEZkJh?=
 =?utf-8?B?dXBpcTNhc1hJbXNIeTB3TFdEL282NTFVVkVOMWpPRDNNbFhqcGJ2SXVoaWIv?=
 =?utf-8?B?dEJiaUkrZWFGakY2NzZEdjkyYnlqcmZLUHA0Y0NQcUw3M0Jtc0h6b3pZK3J6?=
 =?utf-8?B?WWk3ZG9XcHBIb2dLSVMvaEN6R2NzcmtwOE94V3E1d1gxWEE5VDYzVHl2VWVZ?=
 =?utf-8?B?U3BVR0NTOGdYMjE0c0kxZGI4ZG5QVmxmNzFXUWhjcGdENHhZMlYzTklUZXY4?=
 =?utf-8?B?cnlsSWQxcTcyb2dtamFpMjJYWEZvMVl3TUprcXhLcEgxZzlobytnTnpTWkx1?=
 =?utf-8?B?Q1pTWkpNNC9YaEErV1V1WmNVNGsvKzR1VlNMZHg5ZDVZSmZwVU00VWNQYy8w?=
 =?utf-8?B?UTJOM2xVQTVqT2FSNnlEWWFkOGVsMkptWU81VkcxTC9xSVZ0dm10Wm1uMm81?=
 =?utf-8?B?VERKNDdZWXhGcjRueVZGT2pBS2xDVDhWaWUwbWN5ZDFONW9yQlVrTkR4d1po?=
 =?utf-8?B?d0NmUi91WE9tT0ZWajhFdi94a1kzcVZKUGZKanRMejluZVk2MWs5K1pKbDli?=
 =?utf-8?B?aWJhR0t1c1hoWUw5RDNpbGRNd3lKQVBlT1JvT3orM2lvU25oWUNuWFNFVXNZ?=
 =?utf-8?B?bW9YNkNZdVRYUWkraXh4MGk1NXh0Z04wVWQ0OWtlSlVKZXo5bFNLaXdiTVdl?=
 =?utf-8?B?SUpzL0l3TUtDNkRWcHorc1o0OWxWT2cvV2F0bHArUUszL3NuMUo2alhUUDRi?=
 =?utf-8?B?Z1plM2VpVlRadEt4QTd1LzhCcWE0UUxZTUJVZm5mWjk3cnpDYmdUYWxpMk1J?=
 =?utf-8?B?am5iMXhzSXk3WkpERFVVOFZMVDVxM0ZTRTFaZkpFUkR2cDEveG1ER3BKY2FB?=
 =?utf-8?B?OENkSFpkTmxNUHhCcnFEQy9WbWptUGlCaE5YV3lOL2R1Uzk4WW1yU0M3eTY5?=
 =?utf-8?B?SW90ZEVkdmlPaDRzdlE2aXBWNDd5L2tuZG1kWEg4WDBITEFWRE40cnp1bmty?=
 =?utf-8?B?VitCZE9xd2o4Vnh1ZGg3Q2RHQVBod2RROGVpTnhyam9qZ1RZUzBXWUdWV3dO?=
 =?utf-8?B?ZjZUc3d0M3BhUTNqV2hXZHZBcDJKdGs2S2J3UmFaV2hNdnFBM1QwRyt4Vmww?=
 =?utf-8?B?SWJMT3U4Nnk5QlRPZWN2QnFITC91WmFEQzJHK3R2K2N4Q1ExRXdmTUNQNTdm?=
 =?utf-8?B?UE5ZbDhCMGdRMWRDQU5RSHNVM0ZDYTBrZXFqcDZhQnFjZExnc3BtSFVLY3dC?=
 =?utf-8?B?cVZUVlpqZWFtbHlnZnVlN0ZLYWRGMXJzRFBQZDdXeEVBSktqb0M5WllZZllJ?=
 =?utf-8?B?K01PKy9lMEd0di9RVHNjbkxFSTRaaldwZTNwWnArTUgybkRKdXh0OUt0Q0lT?=
 =?utf-8?B?Q3RpT2x6VjAxYU1LL1JjS0EzRkhYTlN5eWF4Zm9GRG40VHpxelpiL0NHK05X?=
 =?utf-8?B?STVHeVE5aWxPSzhEU3pBUHJUcjRhZzdlSTlJaEc2NHNteUpxRDc2dFNNYVhu?=
 =?utf-8?B?WllacjNJTVorSW9nSnJhdW01ZEJxRkFLaERWM29uSk9BZXFkYjNUUXZiNStp?=
 =?utf-8?B?cFVHcHBYVE5ZTDlvZ0VUTFJNRGZvRjdmOUVhUTh2TndZelkvRXd6eE5BMHVX?=
 =?utf-8?B?dURpeTdzMlhzWnBPa3k5WndNaDRDR0ZWbVYwRDRnMktUMm9JcWQvc1FnNGpJ?=
 =?utf-8?B?QTJJN3c0T29BV21xYnNRRGFVend3dHhiekRrN3NsR21BemplZDhSOW9pNjNn?=
 =?utf-8?B?SW02R2pVNVNqbmd6RGxjYzhzZHJYWkd6NncvU2Zhd1k2Y3lDNUYvZmhjcVdI?=
 =?utf-8?B?YkplR3hGRlA0QTZPeWwyQVJyQmp5T0pJOWhUbmsySkNEUFZDb3lLMi9kdmxk?=
 =?utf-8?B?NzBzMUFscmxMdXAzenRjbDBzYVFoRC9JME95QnJTbi9DWGRmSXFXV2tiZ3Y5?=
 =?utf-8?B?MW5nK0x6ckt6b2dZOWNPZWJkRk4yeTFZelZGWnJoYkwvMUluNmd1SWo0S0ZI?=
 =?utf-8?B?TDdNeWNvb01qajExN1dZWHo1Z2g5S2tTcCtDakdMaVB1RFFlZXpSUkU0a09J?=
 =?utf-8?B?OGEvZ0JBS2lkQjJwM2FWYmZ6Zi9wNjdKT2V3K1JNS2Q5L1VISm4rNi9wZG1I?=
 =?utf-8?B?RE9qU0hDc0NjSVE3WGNsK2g5OUFJWlRVRE1ydTdjUVlYRmZVS1Z3N2dhMm1M?=
 =?utf-8?B?TjFRdXF5Z2J1eXp2eTM0UDJ3TWhtMHd4aUFuOFdoSnlpN2I2ZGtxbWwrTmRE?=
 =?utf-8?B?KzJ1dHFFTmZlejJWNkxKUkw0ZlhkM2pZTFJCZmwxeDZVVWZ3dnljSGxBbmJ2?=
 =?utf-8?Q?6Y9GuEn7RhMrViMU=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <8587B7E411EB1B46AB6CAA6EADC8AC40@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: mYNG5eA4tAeQDJozPAayQaf/yC1k45gqJpmPnwWmpC1Ij/dgJHIQ9hySTEqhky4A6s518C4yj5i0bOYYibi0m0sP2MOjla3S7kBiHnHPd+KGJupVGz0mxk/lioaKMoL8jtj4aPrnhq3yOc+m5jvVLRN3R8oRCI8PAAkvw36/Jhn0LPQHO+xmvhejG2x+uacE0aLwx3QqGxr6SBeMwoBL1aGXc1cK+H/wY32gRuCMHye8rWLgIVWQP6g741kPFfl3n3W5eB1IhLHwMZmKMkvwwj74/J+gl/BALuLUoFU5JtukNhR3+60QFbtlwieVxTg9ezF/r5GYyvOFk6P00ELcMg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b8916d99-c518-4bf5-c7fb-08df5d34d077
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 18:29:12.6186
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 36PI0crT3iB6Glz1lJfYByyGl3mey7VwCqtiqeLTTvjsFU6k9577Cts6kZsLC1zoQz13t8UPTTqRfKjj6ekjE+e8+FnVegxtsDzHDn8VKDY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR11MB6108
X-OriginatorOrg: intel.com

T24gVGh1LCAyMDI2LTEyLTE3IGF0IDIzOjAyICswMjAwLCBMZW9uIFJvbWFub3Zza3kgd3JvdGU6
DQo+IE9uIFRodSwgRGVjIDE3LCAyMDI2IGF0IDA4OjMzOjQxUE0gKzAwMDAsIFJvYmluIE11cnBo
eSB3cm90ZToNCj4gPiBPbiAyMDI2LTEyLTE3IDY6NDAgcG0sIEJqb3JuIEhlbGdhYXMgd3JvdGU6
DQo+ID4gPiBbK2NjIG90aGVyIFAyUERNQSBhbmQgRE1BIG1hcHBpbmcgZm9sa3NdDQo+ID4gDQo+
ID4gVGhhbmtzIEJqb3JuLg0KPiA+IA0KPiA+ID4gT24gV2VkLCBEZWMgMTYsIDIwMjYgYXQgMDk6
NTg6NDBQTSArMDAwMCwgU3R1YXJ0IFN1bW1lcnMgd3JvdGU6DQo+ID4gPiA+IFBDSV9QMlBETUFf
TUFQX0JVU19BRERSIG1hcHBpbmdzIHVzZSB0aGUgcHJvdmlkZXIncyBidXMgYWRkcmVzcw0KPiA+
ID4gPiBkaXJlY3RseSwNCj4gPiA+ID4gd2l0aCBubyBJT1ZBIGFsbG9jYXRpb24gb3IgZG1hX2Nh
cGFibGUoKSBjaGVjay4gQSBjbGllbnQgd2l0aCBhDQo+ID4gPiA+IERNQSBtYXNrDQo+ID4gPiA+
IG5hcnJvd2VyIHRoYW4gdGhlIHByb3ZpZGVyJ3MgQkFSIGJ1cyBhZGRyZXNzIGlzIGhhbmRlZCBh
bg0KPiA+ID4gPiBhZGRyZXNzIGl0IGNhbm5vdA0KPiA+ID4gPiByZWFjaCwgYW5kIHNpbGVudGx5
IHRydW5jYXRlcyBpdC4NCj4gPiA+ID4gDQo+ID4gPiA+IFJldHVybiBETUFfTUFQUElOR19FUlJP
UiBpZiB0aGUgY2xpZW50IGNhbid0IHN1cHBvcnQgdGhlDQo+ID4gPiA+IGFkZHJlc3Mgd2lkdGgN
Cj4gPiA+ID4gcmVxdWVzdGVkLg0KPiA+IA0KPiA+IFRoZSBnZW5lcmFsIHByaW5jaXBsZSBzZWVt
cyBzb3VuZCwgaG93ZXZlciBJJ20gbm90IHN1cmUgd2hhdCB0aGUNCj4gPiBjdXJyZW50DQo+ID4g
ZXhwZWN0YXRpb25zIGFyZSBXUlQgd2hldGhlciBkZXZpY2VzIHdpdGggc2lnbmlmaWNhbnQgRE1B
DQo+ID4gbGltaXRhdGlvbnMgYXJlDQo+ID4gZXhwZWN0ZWQgdG8gYmUgc3VwcG9ydGVkIGZvciBQ
MlAgYXQgYWxsLi4uDQo+ID4gDQo+ID4gWy4uLl0NCj4gPiA+ID4gZGlmZiAtLWdpdCBhL2luY2x1
ZGUvbGludXgvcGNpLXAycGRtYS5oIGIvaW5jbHVkZS9saW51eC9wY2ktDQo+ID4gPiA+IHAycGRt
YS5oDQo+ID4gPiA+IGluZGV4IDg3M2RlMjBhMjI0Ny4uOTQyNjc0ZDljMDU4IDEwMDY0NA0KPiA+
ID4gPiAtLS0gYS9pbmNsdWRlL2xpbnV4L3BjaS1wMnBkbWEuaA0KPiA+ID4gPiArKysgYi9pbmNs
dWRlL2xpbnV4L3BjaS1wMnBkbWEuaA0KPiA+ID4gPiBAQCAtMjAyLDE0ICsyMDIsMjkgQEAgcGNp
X3AycGRtYV9zdGF0ZShzdHJ1Y3QNCj4gPiA+ID4gcGNpX3AycGRtYV9tYXBfc3RhdGUgKnN0YXRl
LCBzdHJ1Y3QgZGV2aWNlICpkZXYsDQo+ID4gPiA+IMKgwqAgKiBwY2lfcDJwZG1hX2J1c19hZGRy
X21hcCAtIFRyYW5zbGF0ZSBhIHBoeXNpY2FsIGFkZHJlc3MgdG8NCj4gPiA+ID4gYSBidXMgYWRk
cmVzcw0KPiA+ID4gPiDCoMKgICrCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqAgZm9yIGEgUENJX1AyUERNQV9NQVBfQlVTX0FERFINCj4gPiA+ID4gdHJhbnNm
ZXIuDQo+ID4gPiA+IMKgwqAgKiBAcHJvdmlkZXI6wqBQMlAgcHJvdmlkZXIgc3RydWN0dXJlDQo+
ID4gPiA+ICsgKiBAZGV2OsKgwqDCoMKgwqDCoMKgY2xpZW50IGRldmljZSBwZXJmb3JtaW5nIHRo
ZSBETUENCj4gPiA+ID4gwqDCoCAqIEBwYWRkcjrCoMKgwqDCoHBoeXNpY2FsIGFkZHJlc3MgdG8g
bWFwDQo+ID4gPiA+ICsgKiBAc2l6ZTrCoMKgwqDCoMKgwqBsZW5ndGggb2YgdGhlIHJhbmdlDQo+
ID4gPiA+IMKgwqAgKg0KPiA+ID4gPiDCoMKgICogTWFwIGEgcGh5c2ljYWxseSBjb250aWd1b3Vz
IFBDSV9QMlBETUFfTUFQX0JVU19BRERSDQo+ID4gPiA+IHRyYW5zZmVyLg0KPiA+ID4gPiArICoN
Cj4gPiA+ID4gKyAqIFN1Y2ggYSB0cmFuc2ZlciBieXBhc3NlcyBJT1ZBIGFsbG9jYXRpb24gYW5k
IERNQSBhZGRyZXNzDQo+ID4gPiA+IHRyYW5zbGF0aW9uLCBzbw0KPiA+ID4gPiArICogbm90aGlu
ZyBlbHNlIGVuc3VyZXMgdGhhdCB0aGUgcHJvdmlkZXIncyBidXMgYWRkcmVzcyBmaXRzDQo+ID4g
PiA+IHdpdGhpbiB0aGUNCj4gPiA+ID4gKyAqIGNsaWVudCdzIERNQSBtYXNrLg0KPiA+ID4gPiAr
ICoNCj4gPiA+ID4gKyAqIFJldHVybjogdGhlIGJ1cyBhZGRyZXNzLCBvciAlRE1BX01BUFBJTkdf
RVJST1IgaWYgQGRldg0KPiA+ID4gPiBjYW5ub3QgcmVhY2ggaXQuDQo+ID4gPiA+IMKgwqAgKi8N
Cj4gPiA+ID4gwqAgc3RhdGljIGlubGluZSBkbWFfYWRkcl90DQo+ID4gPiA+IC1wY2lfcDJwZG1h
X2J1c19hZGRyX21hcChzdHJ1Y3QgcDJwZG1hX3Byb3ZpZGVyICpwcm92aWRlciwNCj4gPiA+ID4g
cGh5c19hZGRyX3QgcGFkZHIpDQo+ID4gPiA+ICtwY2lfcDJwZG1hX2J1c19hZGRyX21hcChzdHJ1
Y3QgcDJwZG1hX3Byb3ZpZGVyICpwcm92aWRlciwNCj4gPiA+ID4gc3RydWN0IGRldmljZSAqZGV2
LA0KPiA+ID4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oHBoeXNfYWRkcl90IHBhZGRyLCBzaXplX3Qgc2l6ZSkNCj4gPiA+ID4gwqAgew0KPiA+ID4gPiAt
wqDCoMKgwqDCoMKgwqByZXR1cm4gcGFkZHIgKyBwcm92aWRlci0+YnVzX29mZnNldDsNCj4gPiA+
ID4gK8KgwqDCoMKgwqDCoMKgZG1hX2FkZHJfdCBhZGRyID0gcGFkZHIgKyBwcm92aWRlci0+YnVz
X29mZnNldDsNCj4gPiA+ID4gKw0KPiA+ID4gPiArwqDCoMKgwqDCoMKgwqBpZiAoYWRkciArIHNp
emUgLSAxID4gbWluX25vdF96ZXJvKGRtYV9nZXRfbWFzayhkZXYpLA0KPiA+ID4gPiArwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoCBkZXYtPmJ1c19kbWFfbGltaXQpKQ0KPiA+IA0KPiA+IEZvciBQ
Q0ksIGJ1c19kbWFfbGltaXQgYWxtb3N0IGFsd2F5cyByZXByZXNlbnRzIGEgY29uc3RyYWludCBv
ZiBob3cNCj4gPiB0aGUgaG9zdA0KPiA+IGJyaWRnZSBpcyB3aXJlZCB0byB0aGUgdXBzdHJlYW0g
c3lzdGVtIGludGVyY29ubmVjdCBiZXlvbmQ7IEkgZG9uJ3QNCj4gPiBiZWxpZXZlDQo+ID4gUENJ
IGJyaWRnZXMgYXJlIGFsbG93ZWQgdG8gdHJ1bmNhdGUgYWRkcmVzc2VzICp3aXRoaW4qIGEgaGll
cmFyY2h5DQo+ID4gc28gSQ0KPiA+IHdvdWxkbid0IHRoaW5rIGl0IGFwcGxpZXMgaGVyZS4NCj4g
DQo+IEkgZ290IHRoZSBzYW1lIGltcHJlc3Npb24gZnJvbSB0aGUgc3BlYzogb25seSB0aGUgcmVx
dWVzdGVyJ3MgRE1BDQo+IHdpZHRoDQo+IGxpbWl0YXRpb25zIG1hdHRlci4gQnJpZGdlIGRvZXNu
J3QgbWFuZ2xlIGFkZHJlc3NlcyBhbmQgdHJhbnNmZXJzDQo+IFRMUHMNCj4gYXMgaXMuDQoNCkkg
aGFkIHJlcGxpZWQgaW4gdGhlIGVhcmxpZXIgY29tbWVudCBzZXBhcmF0ZWx5LCBidXQgYXJlIHlv
dSBzYXlpbmcgd2UNCnNob3VsZCBleHBlY3QgdGhlIGRldmljZSAoYW5kIGRldmljZSBkcml2ZXIp
IGl0c2VsZiB0byBoYW5kbGUgdGhpcyBhbmQNCm1ha2Ugc3VyZSB0byB2ZXQgaW5jb21pbmcgYWRk
cmVzc2VzIHRoYXQgZG9uJ3QgZml0PyBUaGF0J3Mgd2hhdCBJJ20NCmRvaW5nIGluIHRoZSBwcmlv
ciBwYXRjaCBpbiB0aGUgc2VyaWVzIGhlcmUsIGJ1dCBJIGhhZCBpbnRlbmRlZCB0aGF0DQpqdXN0
IGFzIGEgc3RvcCBnYXAgdG8gZ2V0IHRoZSBoYXJkd2FyZSB3b3JraW5nIHdoaWxlIHdlIGRpc2N1
c3MgdGhpcw0Kb25lLg0KDQpGcm9tIGEgc3BlYyBwZXJzcGVjdGl2ZS4uIEknbSBsb29raW5nIGlu
IHRoZSA3LjAgc3BlYy4gSSBkb24ndCBzZWUNCmFueXRoaW5nIGxpa2UgdGhhdCBlaXRoZXIuIFRo
ZXJlJ3MgYW4gaW1wbGVtZW50YXRpb24gbm90ZSAoZ2VuZXJhdGlvbg0Kb2YgNjQtYml0IGFkZHJl
c3NlcykgdGhhdCBzYXlzICJkZXZpY2UgZHJpdmVycyIgbXVzdCBlbnN1cmUgdGhpcy4gV2UNCmNv
dWxkIGFyZ3VlIHRoYXQgbWVhbnMgdGhlIHByZXZpb3VzIHBhdGNoIGRvZXMgdGhhdC4gQnV0IGFs
c28uLiBpdA0Kc2VlbXMgbW9yZSByb2J1c3QgdG8gbWUgdG8gZG8gdGhhdCBpbiB0aGUgY29tbW9u
IGxheWVyIHNvIGl0IGFwcGxpZXMgdG8NCmFueSBkZXZpY2UgdGhhdCBkb2VzIHdoYXQgd2UncmUg
ZG9pbmcgaGVyZS4NCg0KQnV0IHllYWggZGVmaW5pdGVseSBvcGVuIHRvIGRpc2N1c3Npb24gaGVy
ZS4gQXBwcmVjaWF0ZSB0aGUgZmVlZGJhY2shDQoNClRoYW5rcywNClN0dWFydA0KDQo+IA0KPiBU
aGFua3MNCj4gDQo+ID4gDQo+ID4gVGhhbmtzLA0KPiA+IFJvYmluLg0KPiA+IA0KPiA+ID4gPiAr
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgcmV0dXJuIERNQV9NQVBQSU5HX0VSUk9SOw0K
PiA+ID4gPiArDQo+ID4gPiA+ICvCoMKgwqDCoMKgwqDCoHJldHVybiBhZGRyOw0KPiA+ID4gPiDC
oCB9DQo+ID4gPiA+IMKgICNlbmRpZiAvKiBfTElOVVhfUENJX1AyUF9IICovDQo+ID4gDQoNCg==
