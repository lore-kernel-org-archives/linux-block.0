Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797624859;
	b=2rWCfqCc+NnqHLXsQAFPpGIVSiMA9SDOoha9e0WZ++OiKr2RWobyvYf7NewxjWPixqHS
	 B6TvZ95LYbVRG7SbwU3BGLevnxNITwExwDpXWsD4CmIPbT0RD5MkzrimwSvV36jVGdODm
	 +LBtdWB+Vbqjf0CL/Owo9muqZD2J7tWDfbds0W16tv0Ti7D6IEIiy9tiRWBz2/egPIKBg
	 w6zmiJFiRGLsTM0YlVuEAB7V7ldXFS0LRaTQC6MG8aNlyk5+fEQulVfyJLSfwThqpCprD
	 bdV9B8fkDvf9l8UbQD9esz5r8j1ZgQFI9k/cCTQNlyTWIIR+BZZ3djByfL+JK9gFOmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624859;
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
	bh=2sfBupvpNwxD9zxZH7N6+sRh5uuAJrrac0rz6d7H/h0=;
	b=StmIWYJQRxr+JBM6XPkQXwUJBEuP22VlZbEqXd029JXYb+zQRY1Zr3+Z+gKRw1jF8UrP
	 uGmOxK4An8zKoNOmy8XdbGfQFPmvkLIGaiDGPqNGqTW5CzHus3MxtSUxtVggS/WQQrGRC
	 5oe4anxmC9KDrmgHwP5l37i3jYA7t7kaH5J5DwH7iD4HmAuoLzP+Ul18NIPn8oWBEuXzV
	 KFI6x6w3odFdDC6+KpG7b5PmlMBEoOSIr72d6D2GE1xxp7LBOfGYpZ2ruMzrj3941zQ5v
	 Q6FQpXJEvjcGcqSHVdMPbWL78si+FGHDvOdCO1XE7aPvEeUxXA8tYjvxQy5x+GbcX/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lnMcuHfD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A167606A32D;
	Fri, 18 Dec 2026 20:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A167606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lnMcuHfD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797624859; x=1829160859;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=2sfBupvpNwxD9zxZH7N6+sRh5uuAJrrac0rz6d7H/h0=;
  b=lnMcuHfD6qr3Bex9Qsa6cf5l5zNe5GrY6yLAZKBdQ2pm3iWL58PSQe9f
   4y92hP1iKJDiKYiOu1ew2AxJBwLCPwOw/YNIB30CXwUNVs3E2SJGgc5mD
   xuaZEx5Mp4/ttRO9/hVWVHtz6vUuDnF1yHIa4qz3AIsG9KTEYsR5f8YnV
   /nUizD5HmbVxNIHkYRdkG37cGmeHoepgjtKm8XqGdK2htohZ6lsRxVb4h
   hQHTaRhhG14PptYTNPdrR0NUtnxjoG6tB1/TMPAVBK4uvWDkmV2zpCrLw
   rQ2BqmV+jvoMHUTg0VNxytdZFS4MMEX/Jnl+v2va6NthZNdHlswLsS7lJ
   g==;
X-CSE-ConnectionGUID: E1SImJ4dQJWTwQhB19E3Qw==
X-CSE-MsgGUID: yQHLeUx7TOekXhwMhJ1FJA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6773152"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6773152"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 12:13:35 -0800
X-CSE-ConnectionGUID: w1cXMYvfSruqAXP/a88HrQ==
X-CSE-MsgGUID: KTm8Gk/RQYCEFh0LOkJ4vw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="17996483"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 12:13:35 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 12:13:34 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 12:13:34 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.61) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 12:13:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Pc4OgNHjwnBiTSeKpugtcVqQhb2VB9n01i5d2ANDaV3jaQYhgvZe0uRlMe7cdgim+68+qo2IM+brMT5loz1HdMucMGkkZJg7iinqIDbtqoGctNSljba3zhUmxEfUblmK5xOETGwF8ujlTM1IhFctuZrtmxwR+mCBUrkL1N1LQmkriKZh44amWCA4NhYdHxCgsiUsDXY4bSlWDZNfnEd9MkGeVi8qTaSwBoC0Dax6boCrPetUwbHMhOrkDxBrq+CK7ijQ87y/9cE3RkZQhHPNr+5vIKJ3bWfZnZHFn9vkNqvNRaJB635PTZlfwbi89znYnRd0udACWHkeaOBGTKTeeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2sfBupvpNwxD9zxZH7N6+sRh5uuAJrrac0rz6d7H/h0=;
 b=HoP9VygWVhsF2HAxpyumuX8X3L+WdzvEhRbbLuh6I0BzlaUPXOBDMaAF+D3FmFt1ITaaVSnQzbQp62HizDXAUx6ee/y6svo3Hy1FQxJ5vuXuvOT3YFHD0b81hQ5PHY2Zkexj4gLNW4GLZ/Ho84lO4iOrwor9uCfv9ovhoga53Tq14Q5BRYHxRny5dHwZHFa0Rqf8DsGzvASLd6PWtTKs1kRLWnyHD06xcE+q4mfPb3fdUvbgKGYw6MuPxVWA+W20T8mQKJ2U/xymvhxLXOqEywDOH92WfaQy7tFpQ2lcBHXIbGlgQP4YvriN+dYp9yiS/ESSc9fgCVRZ6sa5lJ5G0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by DS4PPFFF98E87FA.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::63) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 20:13:31 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 20:13:31 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "Simon.Richter@hogyros.de" <Simon.Richter@hogyros.de>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Yang,
 Fei" <fei.yang@intel.com>, "Vivi, Rodrigo" <rodrigo.vivi@intel.com>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>, "Roper, Matthew D"
	<matthew.d.roper@intel.com>, "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"thomas.hellstrom@linux.intel.com" <thomas.hellstrom@linux.intel.com>,
	"Tauro, Riana" <riana.tauro@intel.com>, "Vijay, Anoop C"
	<anoop.c.vijay@intel.com>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>, "Brost, Matthew" <matthew.brost@intel.com>,
	"Teres Alexis, Alan Previn" <alan.previn.teres.alexis@intel.com>,
	"linux-block@vger.kernel.org" <linux-block@vger.kernel.org>
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Thread-Topic: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Thread-Index: AQHdjailFFarsGLNlESD9BGe72qxELdiit+AgACyTgA=
Date: Fri, 18 Dec 2026 20:13:31 +0000
Message-ID: <d20492f27896c6f8352cf3e0efa77caf649c4c6e.camel@intel.com>
References: <20261216215837.89235-5-stuart.summers@intel.com>
	 <20261216215837.89235-8-stuart.summers@intel.com>
	 <5f9b0e20-7e36-4b85-971c-14fd7cc41bb1@hogyros.de>
In-Reply-To: <5f9b0e20-7e36-4b85-971c-14fd7cc41bb1@hogyros.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|DS4PPFFF98E87FA:EE_
x-ms-office365-filtering-correlation-id: 989f6aef-75f8-41f7-3ef8-08df5d4362df
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|38070700021|10067099003|260925021911599003|260925022911599003|260925021311599003|261102123227099003|261022105027099003|261026121527099003|261028144727099003|261022075727099003|261026140227099003|261021121427099003|56012099006|5023799004|11063799006|4143699003;
x-microsoft-antispam-message-info: CdYMjVC8bZtfq3ZQ+5wFZy2LGO4BEiCM0MGdPHDWapnu6Gdt3uDbZivsh17NbI0dC7EA/0o7IRTzNa4tgUkWg2WMkDo8ePQXXaunGzqn1guaBNtpMwxgsdr89T76ioQ0pVPZgeudscmghjbbzt+JDCiiW7LCveyeI0G2IWMs5EllvWIgN4+HzxsthKAfiZGuBULD8StHSA5S1eGdm4jjAte7wK9B6ZgNsdnyUPM+yilfx3DHnnFQ0CliAwSep/hFcqon5Y+by9gNPeicOSKjuGL/7mgwkdvrspsl0SThUK0Q3vDmWvrFY8OiPXHc6Z6EteI6QwGZlxsxUdqZqvcXXeetZWgdmoyCXSMjnnt40SgB7sf60vOIBNOmtbvd9U8E/y0frUVFSzGfRW8GqyHSmOzqj/2DtSFtC1TZ5r56q0s6Jhdj61PpBNFRZZXW/MaWXMKfljzTIatC22LB3bL7UeZy3Vpw2HrvhIG5nFeTbh3Bm09+JyFANBI2uoiFCILnt6FjsZ9HdKzD9rycdx1tVXIX70t1AI79HQaZVaM30L4PlNAmXL39sDHkvF1DUXMRO6QUg9XGnncSKGI1FkjDODPOIOfu7HefWc9u9Olo/IBu8yP1teEBblxHClCbeiJAGaxxNcrExc/DGWIQIxm+Mdiu4JcVZcSEXrb+Obos8huxDsV9yHETBE+k2P0cRfO/UoD9iYR4i8CHjiPUvmULg5AQo1sx3mFhHRbiZtEwvV8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AT6PR11MB072844.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(260925021911599003)(260925022911599003)(260925021311599003)(261102123227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261022075727099003)(261026140227099003)(261021121427099003)(56012099006)(5023799004)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ckRFZUhFZmFiL2QvWGhVNXlmelpXdW84WDNBdU42ZUVOeTd6THo4ZDRYNXU1?=
 =?utf-8?B?SjJtVWFQNnJJdis5Yi9memJWRi92N3RKK3N1RDdCQkRPNE1ReVJIUWtZbEFy?=
 =?utf-8?B?OXNFOGw3dkxSR1haZVZlTjRxUmgxc2VzNWlqemhCRlRmTjJiM3VSOFpvNkQ2?=
 =?utf-8?B?RHVMdUZvdXhMdnpxMUJjZlBodlpTNHlwOTlDenhGZlZjS1RaaHNscExRbVJ2?=
 =?utf-8?B?RmxqR3VMQmJJdFNrVHJLK3AwVHFXaGtua0pJNlg2cHVOdlhyelNlaU16c1Zq?=
 =?utf-8?B?MHN2amh4MXVlUmFnaGE5L1JHUnBLQWVPdXZRdENMMFY0Rk9kOFdsbkJSRGtM?=
 =?utf-8?B?Mm96b1lmamFINlg3MUFGd2hIQWtBMUFQWk1aZExpZElaK3JUTGpPMFFKbHN3?=
 =?utf-8?B?NjdFN3ZhR3hSNFEzalZsbjdDKy8yRDFzaFBaZ21vV1hLTnR5TnJvVlJiaDJu?=
 =?utf-8?B?ZmZhYSswVTFjaUg1Z2xoMjVhNHhIUkJhblVWWjZoUUloZXd0OEpyckhuYUtJ?=
 =?utf-8?B?MnpzQURJYStGcEpSOExmWExUL2ZCVXN5MjNNWmRTb1N4eVZRSDdOanpGL0ZD?=
 =?utf-8?B?aER1WEV6alZJZVZsclRFMHg2cGZFZFl2Y05QK255K3J6ODBDQ2Z2N3RrQlUy?=
 =?utf-8?B?L3ZsaTcxUjJIWGJsRzFWWkt2WERlT3E2RU5rRGpIUG5RUzJEVlZtYVFLRHdM?=
 =?utf-8?B?VU1WV0FWak9XTmlnRkdySHZLUGhCaXRKck5VWGhiSUlkcDJITjV6Z1NvcEVF?=
 =?utf-8?B?ZW5EY2hwTWoxVlNTN0xPbzdrUmh3bk9vQXpPaHIrOVliRllESytvWWxLK2hk?=
 =?utf-8?B?czNYSW4wMmhCbGRWN0Y5RnYrYVJxR3A4VVMxK3VCamhESVYvcWRBVEloaUJo?=
 =?utf-8?B?c25WZktUWmVjS0RLTmtNNVF2VnhaeUhxMnZPYkI3NFNvc3d1V0U3Y2VxZ2pI?=
 =?utf-8?B?WkREWXpuY213VzlZOVBxQ29PMlErVzNaSlRKWG8rTkZhZC9rSnIyT1ZuYWl0?=
 =?utf-8?B?RFpzNytmTnRXVGJJOTFJb090N3FRWnFxUUJHUDFSaFpFcnBOMytFd0g2bFVs?=
 =?utf-8?B?bVd0dFZucGwrUnkzK1BtbkZxN0Z5eEJmOGpXalVVZXZ0a21TOW5BbzhIT0c2?=
 =?utf-8?B?UUJ6WDlsTnlWSnlEZVdMVXpaRG54MkJzVERqWlZhdFovOVpwbjV6U2Q2QkVE?=
 =?utf-8?B?Z0R3QkY5ZXo5bjROa0dMcjJSbGRMZjZORUJlVDdESk1HQUM4N0pFTUNyN2Zv?=
 =?utf-8?B?QkZmdGU4REJOcktWbHJ4YWFHdjcyS0MyeWZjcTFiQjcwcmEwd3pVTVhMK28x?=
 =?utf-8?B?WWx6ejBuU3RuQXpZYm1IYkxURFdXaStoWDhmcGNDSXFKSU1EeXNZUGJKejIx?=
 =?utf-8?B?aWt5Nnl0a0Q2U2hQUS9hM0I0azlOWE05RkE2Unk0Z0w5ekllUkd4TGxVWjFq?=
 =?utf-8?B?dHJER24xSDB5TFk2QU9qa3NNcHlFelMrNS9TWm4wVENJbWdqaDJlekNNeDNp?=
 =?utf-8?B?VGh1MXczWDFoWjVSM1kyMjlKZnkzejd0aHpDelNIbG9sMVVjSGlzamI4aDgz?=
 =?utf-8?B?T21HVGRlK0FTL2JnWkdBK0ZqRVg0Y2xrd2R5cHluSCt3YU95ekl6Q1BOZUNx?=
 =?utf-8?B?cSt4YmpCY1pEUENmdG5IWitNV2E2citudFdIMnE4d1cwVDkyY3pvTHk2aVB4?=
 =?utf-8?B?M0tQUmUwT1NnV1JOQ1ZlZ2V1cjRmd1lOOWpnUkRwN2NIOEhXcWxmamdWbG40?=
 =?utf-8?B?M2FVQ3dVb3Q1RG8wKzNlNHBDeG5PeXU4dDR4OVFuK3R4N05ianlZaEVmbFNq?=
 =?utf-8?B?Um13RlRKZ3YrMDF2V1VhaGRnK0xWMUlhdDczNW1sMnZoNklNWXZHMmUxUXZF?=
 =?utf-8?B?VWtCSmZjL0VHQ0RLVTBkQ0dWdzluc3dOak9qVXIyNFp4MTVVMlBWeHhja0Nh?=
 =?utf-8?B?VW5pYWlJZXJYc3UxalJOQzgrYkw0VlVWVVh6aVh5NFdvYVJhdGFGdzNkRWJ3?=
 =?utf-8?B?Yk5qenUzbHQ3S3hKdG5XR2Iwd1ZBd3VjT2xOdmEwMXRCbXlQL09hYVFHNkZs?=
 =?utf-8?B?NGpoanJkZTdiZGhHVXV6VUpheThiNzd6citmRnRwTUdLNFNzeWN0ZEFwZFZU?=
 =?utf-8?B?OVQwMHM3c3BmYUJPNEJ4TEQ0bk9iQlQxZVQ5b0pJMElnSk1SazUvcFVBMUZz?=
 =?utf-8?B?Q0oyMmdqL1Q4QVZlejlURUpKRWwwYVBRNW54ZTZ3bHdLak5JQmFMR21yQzl2?=
 =?utf-8?B?SzZDdEtnSkNYdGNsbE1LWFF0cWhjdTc4cHRrVUFSQXpvRmE1bnNCZnQvbTVG?=
 =?utf-8?B?ZlFjRkZHWnJRWGxqZmZtazUxdnZzbVZ2YjdybUZYeUU0R2l4MlNYcEU2Tzho?=
 =?utf-8?Q?lArbicIW/+HtBsn4=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <C60EC66D7122C1458A444DCC120C7433@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: biaIqVG9wijv5fBGfPtcEtP6eAo6x7UqOXNMeVDMaX9HkmnxHavzopxk8ebjWSy8xpQZphd8MAvklDLZ48idPtdYKghX7hua+skiWBAdshMDxMJ3pDVMfFBrr/z0nuFkiBxrTIPIU1Eud+X/AgkCjBP+NdZbPEtDt5qoEzpxOi4fPXvX+G0VmXWgY8Px4zSDYy17WW0E6QI2VS6nnTXkIcKCFeuQqhvU5yXhWp33YYGJ5FwJOR+xFkvRN21YwJIclw0kH0UipnuWTz2dY1xSAY0rfoKu3rQg+mQdPl/cqwRTvs6z5RT8eetEaQCpUYzAVubTTX1B//hrHRfakFpSnw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 989f6aef-75f8-41f7-3ef8-08df5d4362df
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 20:13:31.2455
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Yu403nWdfWmyUXy/xHfwdlEyt+cBfHVo+dDu3rbIEt7UBT+jMfgJbpzQp33AAh1J4wpHxgq3b0bD5/oFC1WIhk7/DV4Mz0D2W5S7/dWKOpE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPFFF98E87FA
X-OriginatorOrg: intel.com

T24gRnJpLCAyMDI2LTEyLTE4IGF0IDE4OjM1ICswOTAwLCBTaW1vbiBSaWNodGVyIHdyb3RlOg0K
PiANCj4gDQo+IE9uIDEyLzE3LzI2IDY6NTggQU0sIFN0dWFydCBTdW1tZXJzIHdyb3RlOg0KPiAN
Cj4gPiBQQ0lfUDJQRE1BX01BUF9CVVNfQUREUiBtYXBwaW5ncyB1c2UgdGhlIHByb3ZpZGVyJ3Mg
YnVzIGFkZHJlc3MNCj4gPiBkaXJlY3RseSwNCj4gPiB3aXRoIG5vIElPVkEgYWxsb2NhdGlvbiBv
ciBkbWFfY2FwYWJsZSgpIGNoZWNrLiBBIGNsaWVudCB3aXRoIGEgRE1BDQo+ID4gbWFzaw0KPiA+
IG5hcnJvd2VyIHRoYW4gdGhlIHByb3ZpZGVyJ3MgQkFSIGJ1cyBhZGRyZXNzIGlzIGhhbmRlZCBh
biBhZGRyZXNzDQo+ID4gaXQgY2Fubm90DQo+ID4gcmVhY2gsIGFuZCBzaWxlbnRseSB0cnVuY2F0
ZXMgaXQuDQo+IA0KPiBTbywgSSBoYXZlIGEgd2VpcmQgZXhhbXBsZSB0aGF0IGlzIGxhcmdlbHkg
aHlwb3RoZXRpY2FsIChhbmQNCj4gZGVmaW5pdGVseSANCj4gbm90IGEgYmxvY2tlcikgYmVjYXVz
ZSBJIGRvbid0IHJlYWxseSBoYXZlIGEgMzIgYml0IFAyUERNQSBjbGllbnQgaW4NCj4gdGhlIA0K
PiBzYW1lIGRvbWFpbiwgYnV0IG1heWJlIHN0aWxsIHdvcnRoIGxvb2tpbmcgYXQgaW4gdGhpcyBj
b250ZXh0Og0KPiANCj4gTXkgbWFjaGluZSBoYXMgYW4gYWRkcmVzcyB0cmFuc2xhdGlvbiBmb3Ig
Q1BVLT5QQ0llIGxpa2UNCj4gDQo+IMKgwqDCoMKgIC8NCj4gwqDCoMKgwqDCoMKgICNhZGRyZXNz
LWNlbGxzwqDCoMKgIDINCj4gwqDCoMKgwqDCoMKgICNzaXplLWNlbGxzwqDCoMKgwqDCoMKgIDIN
Cj4gwqDCoMKgwqAgL3BjaWV4QDYyMGMzYzAwMDAwMDAvDQo+IMKgwqDCoMKgwqDCoCAjYWRkcmVz
cy1jZWxsc8KgwqDCoCAzDQo+IMKgwqDCoMKgwqDCoCAjc2l6ZS1jZWxsc8KgwqDCoMKgwqDCoCAy
DQo+IMKgwqDCoMKgwqDCoCByYW5nZXPCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIDAyMDAwMDAwIDAw
MDAwMDAwIDgwMDAwMDAwDQo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoCAwMDA2MjBjMCAwMDAwMDAwMA0KPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgMDAwMDAwMDAgN2ZmZjAwMDANCj4gwqDCoMKgwqAgL3Bj
aWV4QDYyMGMzYzAwMDAwMDAvcGNpQDAvDQo+IMKgwqDCoMKgwqDCoCAjYWRkcmVzcy1jZWxsc8Kg
wqDCoCAzDQo+IMKgwqDCoMKgwqDCoCAjc2l6ZS1jZWxsc8KgwqDCoMKgwqDCoCAyDQo+IMKgwqDC
oMKgwqDCoCByYW5nZXPCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIDAyMDAwMDAwIDAwMDAwMDAwIDAw
MDAwMDAwDQo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oCAwMjAwMDAwMCAwMDAwMDAwMCAwMDAwMDAwMA0KPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgZjAwMDAwMDAgMDAwMDAwMDANCj4gwqDCoMKgwqAgLi4u
DQo+IMKgwqDCoMKgIC9wY2lleEA2MjBjM2MwMDAwMDAwL3BjaUAwL3BjaUAwL3BjaUAxL3ZnYUAw
Lw0KPiDCoMKgwqDCoMKgwqAgcmVnwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCAwMDAzMDAw
MCAwMDAwMDAwMCAwMDAwMDAwMA0KPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqAgMDAwMDAwMDAgMDAwMDAwMDANCj4gDQo+IFRoZSAicmFuZ2VzIiBwcm9w
ZXJ0eSBpcyBhIGxpc3Qgb2YgKGNoaWxkLWFkZHIgcGFyZW50LWFkZHIgc2l6ZSkNCj4gdHVwbGVz
LCANCj4gYW5kIFBDSSB1c2VzIGFuIGV4dHJhIDMyIGJpdHMgdG8gZW5jb2RlIHRoZSBCQVIgdHlw
ZSBhbmQgZGV2aWNlDQo+IGFkZHJlc3MsIA0KPiB0aGF0IHNob3VsZCBleHBsYWluIHRoZSBmb3Jt
YXQuDQo+IA0KPiBTbyBpZiBJIGludGVycHJldCB0aGlzIGNvcnJlY3RseSwgdGhhdCBQQ0llIHJv
b3QgY29tcGxleCBkZWNvZGVzIHRoZSANCj4gcmFuZ2UgZnJvbSAweDYyMGMwMDAwMDAwMDAgdG8g
MHg2MjBjMDdmZmYwMDAwLCBhbmQgZ2VuZXJhdGVzIDMyLWJpdCANCj4gKDNEVykgYWRkcmVzc2Vz
IG9uIHRoZSBQQ0kgc2lkZSwgZnJvbSAweDgwMDAwMDAwIHRvIDB4ZmZmZjAwMDAuIFRoZSANCj4g
InBjaUAwIiBkZXZpY2UgYmVsb3cgdGhhdCB0aGVuIHByb3ZpZGVzIGEgMTUgRXhhYnl0ZSBpZGVu
dGl0eQ0KPiBtYXBwaW5nLCANCj4gYW5kIHNvIGRvIHRoZSBvdGhlciBQQ0kgYnJpZGdlcyBiZWxv
dywgd2hpY2ggSSd2ZSBvbWl0dGVkLg0KPiANCj4gVGhlICJyZWciIHByb3BlcnR5IG9uIHRoZSBh
Y3R1YWwgZGV2aWNlIGFwcGVhcnMgdG8gYmUgc29tZXdoYXQNCj4gZ2FyYmFnZSwgDQo+IGl0IGhh
cyB0aGUgY29ycmVjdCBidXMgbnVtYmVyICgzKSwgYnV0IG5vIGFkZHJlc3Mgb3Igc2l6ZS4NCj4g
UHJlc3VtYWJseSwgDQo+IHRoZSBmaXJtd2FyZSBsZWF2ZXMgaXQgdW5pbml0aWFsaXplZCwgYW5k
IGFmdGVyIExpbnV4IHRha2VzIG92ZXIsIHRoZQ0KPiBkZXZpY2UgdHJlZSBpcyBub3QgdXBkYXRl
ZC4NCj4gDQo+IEJBUjAgb24gdGhlIFZHQSBjYXJkIGlzIDA0IDAwIDAwIDgwIDAwIDAwIDAwIDAw
ICgweDgwMDAwMDA0KSwgc28gYSANCj4gbm9uLXByZWZldGNoYWJsZSA2NC1iaXQgQkFSIGF0IDB4
ODAwMDAwMDAuIE15IGV4cGVjdGF0aW9uIHdvdWxkIGJlDQo+IHRoYXQgDQo+IGEgY2FyZCB0aGF0
IHN1cHBvcnRzIDMyLWJpdCBhZGRyZXNzaW5nIG9ubHkgd291bGQgYmUgYWJsZSB0byBhZGRyZXNz
IA0KPiB0aGlzIEJBUiwgcHJvdmlkZWQgaXQgaXMgaW5zaWRlIHRoZSBzYW1lIFBDSSBkb21haW4u
DQo+IA0KPiBCQVIyIG9uIHRoZSBWR0EgY2FyZCBpcyAwYyAwMCAwMCAwMCAwNCAyMCAwNiAwMCAo
MHg2MjAwNDAwMDAwMDAwYyksIA0KPiB3aGljaCBpcyBhIENQVSBwaHlzaWNhbCBhZGRyZXNzLCBz
byBhcHBhcmVudGx5IHRoZXJlIGlzIGFsc28gYW4NCj4gaWRlbnRpdHkgDQo+IG1hcHBpbmcgaW5z
aWRlIHRoZSByb290IGNvbXBsZXggdGhhdCBpcyBjcmVhdGVkIGFmdGVyIExpbnV4IGJvb3RzLg0K
PiANCj4gbHNwY2kgc2hvd3MgdGhlIGV4cGVjdGVkIENQVSB2aXNpYmxlIGFkZHJlc3NlczoNCj4g
wqDCoMKgwqDCoMKgwqDCoCBNZW1vcnkgYXQgNjIwYzAwMDAwMDAwMCAoNjQtYml0LCBub24tcHJl
ZmV0Y2hhYmxlKQ0KPiBbc2l6ZT0xNk1dDQo+IMKgwqDCoMKgwqDCoMKgwqAgTWVtb3J5IGF0IDYy
MDA0MDAwMDAwMDAgKDY0LWJpdCwgcHJlZmV0Y2hhYmxlKSBbc2l6ZT0xNkddDQo+IA0KPiA+IC3C
oMKgwqDCoMKgwqDCoHJldHVybiBwYWRkciArIHByb3ZpZGVyLT5idXNfb2Zmc2V0Ow0KPiA+ICvC
oMKgwqDCoMKgwqDCoGRtYV9hZGRyX3QgYWRkciA9IHBhZGRyICsgcHJvdmlkZXItPmJ1c19vZmZz
ZXQ7DQo+ID4gKw0KPiA+ICvCoMKgwqDCoMKgwqDCoGlmIChhZGRyICsgc2l6ZSAtIDEgPiBtaW5f
bm90X3plcm8oZG1hX2dldF9tYXNrKGRldiksDQo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqAgZGV2LT5idXNfZG1hX2xpbWl0KSkNCj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgcmV0dXJuIERNQV9NQVBQSU5HX0VSUk9SOw0KPiBTbyBpbiBteSBjYXNlLCAicGFkZHIgKyBw
cm92aWRlci0+YnVzX29mZnNldCIgd291bGQgbmVlZCB0byBldmFsdWF0ZQ0KPiB0byANCj4gMHg4
MDAwMDAwMCBmb3IgQkFSMCwgYW5kIDYyMDA0MDAwMDAwMDAgZm9yIEJBUjIgZm9yIHRoaXMgdGVz
dCB0byB3b3JrDQo+IGNvcnJlY3RseSwgYW5kIGFjY2VwdCBCQVIwIGFuZCByZWplY3QgQkFSMi4N
Cj4gDQo+IFByZXN1bWFibHksIHBhZGRyIGlzIGEgQ1BVLXNpZGUgRE1BIGFkZHJlc3MsIHdoaWNo
IHdvdWxkIGJlIA0KPiA2MjBjMDAwMDAwMDAwIGZvciBCQVIwLCBzbyBwcm92aWRlci0+YnVzX29m
ZnNldCB3b3VsZCBoYXZlIHRvIGJlIA0KPiAweGZmZjlkZjQwMDAwMDAwMDAuIFRoaXMgYWNjaWRl
bnRhbGx5IHdvcmtzIGZvciBCQVIyLCBiZWNhdXNlIHRoZQ0KDQpTbyBsb29raW5nIGF0IHBjaW1f
cDJwZG1hX2luaXQoKSwgaXQgbG9va3MgbGlrZSB3ZSdyZSBzZXR0aW5nIHRoZSBidXMNCm9mZnNl
dCBwZXIgQkFSIGFjdHVhbGx5Og0KDQogICAgICAgIGZvciAoaSA9IDA7IGkgPCBQQ0lfU1REX05V
TV9CQVJTOyBpKyspIHsNCiAgICAgICAgICAgICAgICBpZiAoIShwY2lfcmVzb3VyY2VfZmxhZ3Mo
cGRldiwgaSkgJiBJT1JFU09VUkNFX01FTSkpDQogICAgICAgICAgICAgICAgICAgICAgICBjb250
aW51ZTsNCg0KICAgICAgICAgICAgICAgIHAycC0+bWVtW2ldLm93bmVyID0gJnBkZXYtPmRldjsN
CiAgICAgICAgICAgICAgICBwMnAtPm1lbVtpXS5idXNfb2Zmc2V0ID0NCiAgICAgICAgICAgICAg
ICAgICAgICAgIHBjaV9idXNfYWRkcmVzcyhwZGV2LCBpKSAtDQpwY2lfcmVzb3VyY2Vfc3RhcnQo
cGRldiwgaSk7DQogICAgICAgIH0NCg0KU28gaW4geW91ciBjYXNlIGl0IHNob3VsZCBiZSBhIHJh
dyA2MjAwNDAwMDAwMDAwIHJhdGhlciB0aGFuIGFwcGx5aW5nDQp0aGUgb2Zmc2V0IGZyb20gQkFS
MCBhbmQgZmFpbGluZyB0aGUgY2hlY2sgZGlyZWN0bHkuDQoNClRoYW5rcywNClN0dWFydA0KDQo+
IHJlc3VsdCANCj4gaXMgMHhmZmZmZmY0NDAwMDAwMDAwLCB3aGljaCBkb2VzIG5vdCBmaXQgaW50
byAzMiBiaXRzLCBidXQgaXQgc3RpbGwgDQo+IGdpdmVzIG1lIGFuIHVuZWFzeSBmZWVsaW5nLg0K
PiANCj4gQW0gSSByZWFkaW5nIGFueSBvZiB0aGlzIHdyb25nLCBvciBpcyB0aGVyZSBhIGhvcnJp
YmxlIGRlZXANCj4gcmFiYml0aG9sZSBoZXJlPw0KPiANCj4gwqDCoMKgIFNpbW9uDQoNCg==
