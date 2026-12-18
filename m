Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797629128;
	b=Qzm1aIfIAbWZQoxoKtrTn0Mw8saqGju35QHuF3B7GbBG8xVvgc8VkYx7m0qwZkqnrgT4
	 viTf9o5R8x/zj4X6HbwW35Jm73RxZAf+3q9IMvkObNI42FWABt9ezRiHb9xsY+KGJECWD
	 +6rxuu9KR2G4wx4E59gOXLNNEa9wVSlDjxPYYlrCfDGXewnadhzyGapR4ZjcO5IPWZDZG
	 H5S9Rspryp7muwBassXEQs1TrFHpxW3YKywtckyLJ+B2W6ZTv3yLlT6T0QdGaUYu4fa6y
	 WMQ5AfkGGQkecKEaRnLPPWKjuHxyPXhcC0/ULJ19bKRDgcQtChCOcA7DFigELarZIPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629128;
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
	bh=PhCxw3qGAdB5ci255JESmFBiy8BRnqv7vf+sBMXxXqU=;
	b=oEwzrNV5YPca4uqPu9X5cr6V4VFTI5FiKbSR5s9R/RodxIJKlbEoOpsyZGKBkGJMwBlg
	 8x5peVCNTab+mlJOEKerDdJVudjZDWR7lN2rqaiJMPuVo3xCmg/tMt6YP+JdmAb513pFq
	 SsMa87zvZ2fr6//Sh37peBr7Qmxn4uDQEcJhC6AAE57k54wPEvfTU2CkBk4Aa0V0X2NBg
	 NRi5Ic2eZLJfzO+Z1Nsh5jEBcdRdl5YSw3mf8fujjmh6DgSIou9J7tXbG4yLsfDaVvjYC
	 RYs5V+ntauMrlr/oPpAiXphI2FtsPwjwv1NR5AiN95ChOYnJL8066sYEpX2ZiE6PtTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dLGhSJUc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A67606A33B;
	Fri, 18 Dec 2026 21:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05A67606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dLGhSJUc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797629126; x=1829165126;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=PhCxw3qGAdB5ci255JESmFBiy8BRnqv7vf+sBMXxXqU=;
  b=dLGhSJUcAVYoGkOj0F8Yts/x1R0xWUFDfOFAVVrGMQxbvU4T2Jk/N0la
   fgtkfWnIg2OlPBwUMbqfd1pX9xx6JGJlLccoFahnd+cyhyI2BQ08eZc7Y
   MDI6EUDbIqNn4wkLAXElXVKU4G7HgdW2q3uzKv7NRhjt+8qwnSToiCjb8
   S7N12TRVxowTi/s1r3nZ/gZb9Xwz22ryfF7e+g8xs1T3qAMsPA880Zmm0
   cY18GLUiX+GeepIN6HJM1WV+1Gl8rVtzzMrVOAlrayznqS4PrZW97kZ0b
   I5/NIsBjhWbi1n5ZvwyBdXxyAEyaspa0VZnv1yW2UNpaIz/Dj28RxZc+1
   A==;
X-CSE-ConnectionGUID: 7XvSQtzKQ56rJkJf/c/NlQ==
X-CSE-MsgGUID: b97Rgc3eSDqzVuAfuch69Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6843836"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6843836"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:25:25 -0800
X-CSE-ConnectionGUID: IonRT7YXSByO/q1eFK1BSA==
X-CSE-MsgGUID: +0Tgp6JmS5eEGyGz23mJiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18262627"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:25:25 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 13:25:25 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 13:25:25 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.48)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 13:25:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NsbTFNpEFc7eulrxAaBXQGkpow98TXOdKpPWMEFj5YXnzXBZDnyyz/wk4wW6aNNnnEmv4biOv0qpxtJXQJT1c92jnT/Wikhd6kEJI25sq9+kMhG3l8osBfT/klhjsogKhgNiibv3KN1MX68XQXStZE86/gPCX/Tg2mkKLzfSqOosG9yozF5FvNLgc8wyXmo5k3KEyY6A9rVgT+b375BBRo85QKgMmQxeqTv+paZVfwWk+ChMoz7LLUporFoGp0AYe4XUuf6cFeonlIE95XnJrwOAzP8cJfZMO/4lDJNqUJPwNHs/x67n3Xe9vsgpU2TZvnsBLnzMGVEJDaS1WH56Dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PhCxw3qGAdB5ci255JESmFBiy8BRnqv7vf+sBMXxXqU=;
 b=eX7zBX0thMIcVDR5p9UFlqkK/E7wQUstB9GOajGv1k49RArg+BQBKMcCWMuhS2e2pwG9xUJ2Zm9otIs3hyBShMnP7bZnp6WljQnXh6FmlxgwgzY36+tKxXlU6WDoCU17+ZEbPwBbUfZJNTdigz9AWPJqxdBv94VTueualpRitml29Fh6Z4Gmd1bwrQ93w0+G4IaklqbbYh/UlOIMjEE0twjyCeyDe6AKx8B3xQkapyZTIOZFJDj1Y5MGs2Jwgi39lYwCQw57joxMyLWQ6vtsSFYIipRqp8kc86Yt1pYuIGnHWZSYIhpcRUPpTVvrkUtyATUfsH8tsYf+D2hkwBw/tA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by IA1PR11MB6441.namprd11.prod.outlook.com
 (2603:10b6:208:3aa::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 21:25:16 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 21:25:16 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "leon@kernel.org" <leon@kernel.org>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Yang,
 Fei" <fei.yang@intel.com>, "Vivi, Rodrigo" <rodrigo.vivi@intel.com>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>, "Roper, Matthew D"
	<matthew.d.roper@intel.com>, "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"Tauro, Riana" <riana.tauro@intel.com>, "thomas.hellstrom@linux.intel.com"
	<thomas.hellstrom@linux.intel.com>, "Vijay, Anoop C"
	<anoop.c.vijay@intel.com>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>, "Brost, Matthew" <matthew.brost@intel.com>,
	"Teres Alexis, Alan Previn" <alan.previn.teres.alexis@intel.com>,
	"linux-block@vger.kernel.org" <linux-block@vger.kernel.org>
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Thread-Topic: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Thread-Index: AQHdjailFFarsGLNlESD9BGe72qxELdiYMSAgAC/4oCAACtGAIAABU2A
Date: Fri, 18 Dec 2026 21:25:16 +0000
Message-ID: <49938e8c71776b8a6fd1a7bf3136461cdf546605.camel@intel.com>
References: <20261216215837.89235-5-stuart.summers@intel.com>
	 <20261216215837.89235-8-stuart.summers@intel.com>
	 <20261218070437.GF32164@unreal>
	 <e48544e397b5cf891cc54b044e46d3cfea68a9b4.camel@intel.com>
	 <20261218210616.GK32164@unreal>
In-Reply-To: <20261218210616.GK32164@unreal>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|IA1PR11MB6441:EE_
x-ms-office365-filtering-correlation-id: 2d1bb580-3900-4ea5-a85d-08df5d4d68e8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|5023799004|56012099006|4143699003|11063799006|6133799003|38070700021|18002099003|22082099003|261021135927099003|261026140227099003|261021123027099003|261022075727099003|261026121527099003|261028144727099003|261102123227099003|261021121427099003|261009223027099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info: bVg9BdLH/DTXNVhF69I0HyTnTvOuHwP+pYOCG7WftomV9Arz9pYVSZIPISuW4wlgxEc2BF6kbQP0xv67UuxPKGxDirTJj1m83lvsck14/YUq9gGLWT4lc7dJxWmYcQ+h16Nw3pdVhzcy7Gao4CLwje81oVhHkcBf4lRp8twgNEwGZKuTkgPV1bAA3PxYgWs0wAWXFynF4z+IsqrFD9GNjR73ci1v8+7DXRK2c2tXtNYPxO2TSsMYwe+vPOSw95LgEIVgsuJP5SarFwB8Fj66xJ4ZxdGALe7xRK8TYt53hY78U5OKg6iZTiOXIxh1NRetsg9Xnwq5yx0Zt6XotH17Rwv7hZr2HBWdn+90XDxXk2IZbkD7LxG4KLfH7Lbj3on48zCzQYjamZK0n1HbVY11S8wRh2Nvt4U6Vh9IuklqnFUpCwKZwhUK5keP4g8fvqshaGl4oADpPQWHauQwy7D1ULsaMmQ2T39jKNokXIEqEXMXjnN1h7bwut+3JBbsCwCEGV90O26p25Y/tw/Bjt6PdB/90ZlKGcGdyhyTiQbwjWYBZQiIpnGt8XKpbBYTlls+l+1QRe/1pZ5eDSY1AaJ3vDy85sEHNM8vj5yLh5uWUchkHvkrROiLDyrGeCre6XEzWNTP1ubKWGHSG5gVbBk5ZPPEnfeTW9azcbfqnRlvRdEwhHnzZF8p6kgIiOTW8fWyGn19mwkUzUOjAvMMpCGJ0hqRWZ9iPtbZtW5kizQzAPw=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AT6PR11MB072844.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(5023799004)(56012099006)(4143699003)(11063799006)(6133799003)(38070700021)(18002099003)(22082099003)(261021135927099003)(261026140227099003)(261021123027099003)(261022075727099003)(261026121527099003)(261028144727099003)(261102123227099003)(261021121427099003)(261009223027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZFAyU2h4MXZvNmhyTHR1NzExdDhDejVpUDVDT1p4NS9rMWoyVjJpYjU3SkE2?=
 =?utf-8?B?NFhhRFFxYlMxNzQ2Wng5ZWU0TjNWdFpITWUzSWcyVENqK3A1bFVHRlN2U3hK?=
 =?utf-8?B?cDV0SGJSYzBISWUzQ2QySm0rNmVaeHVlanI3dmx0c0ErN0pmOUZ4RzNsWGRU?=
 =?utf-8?B?NXRZdXJBVVN2Y29RSVR0N2MxV2Vma0tGV1FoVFZNZ2FvN2ZWQXhHa3pybWth?=
 =?utf-8?B?cW9xeWxSbzl2ajY3S3VvcmhTVElSODR3WlBPZk9Ld3k2K2xhSXVqQTFLTldQ?=
 =?utf-8?B?WVJLMnBlTk1aN29tZGhNTVk1a3QzaGc2K2Ivd2I3WjZ2Zk95NlBRZ1gwaWdQ?=
 =?utf-8?B?RXZ0Ry9RcmJEWnVUalV4VUFNc1d2QnRVQ09SbHhKcTg2cERRQmxDa3JiRUdL?=
 =?utf-8?B?cnpJVDRKZDQ4N25PdnFaWGltV0FNZGdvL1lKeHNpbUxuSkZtTFRtWFJPcUJW?=
 =?utf-8?B?UnNWQlhKQmJ4RXA3djFmS1N2NzZKeklqV1oxbndvNVFkc0V2ZHJ2bGRaWGNV?=
 =?utf-8?B?ZnBFd0lXb3h3UkUrSzkvMGI2YkhqWDVGQ0hiUXpaR2dyaWNwSnlzZSt3UGxV?=
 =?utf-8?B?WnpoRU03bXhDV3NkbGZTV0dhdXBXeEErT2gvV3N3and2NUlxa1Y3REFNRU9k?=
 =?utf-8?B?UG9qdnNBQ2g1djFhNnFSbEhGSit3cDlpMWZkZjRjeDY3K2w3VUx6MVZhU01E?=
 =?utf-8?B?YlFRVjFPaXc4aHh5RFZlS0NpQUpkYTY2bTNXYy9kcTIxcHJRd3pIZzNGekVJ?=
 =?utf-8?B?UE1hUVFnaHZKMnIvSzczRFhPMDJ1dFdPd0hRZERWcjlTaU14ZHpFckYybzdq?=
 =?utf-8?B?dngwR2hOUkEvMFp5TDdHdjFkOGZWMVFaRkRUR2t5L2NwQkJDdEJlZEFEUDZ3?=
 =?utf-8?B?UllyeWs3Ynh3WkNiTG9NNGFmaVBkVHd3a28yUGcvTkpFK0RXZ3VtSkxBbkZ1?=
 =?utf-8?B?aU9ycnpWWDludHV0RDZUK1B1OCt6K0l3NUVzK0NWMzhwUDZZN0VvSUliK2cz?=
 =?utf-8?B?TXF2djV6VkdvQTNRT1hPSzltRzI3VWl0aGNRYkUvYi9yak1yOFZZYTUyS2Vo?=
 =?utf-8?B?cWVidlRkaHdUVVVJNnphRFpsYWwxcnpIMWkrZEcxdkZkSThOVG9SNXJPTU9C?=
 =?utf-8?B?Zkdoam9CcjRGWSt5MG5xTWdhcTZZajRxR2k1b0tQalJHYWU4S1d1bGpIcS9E?=
 =?utf-8?B?dDB5VTlKK2tzWFhTeFBxMGtVb3FyNDdIK1BGZFpEczFaTUdOc3Z5ZVZaLzhL?=
 =?utf-8?B?VzJIellCRDNoN3pzb1pRSGQ5dFdhSUpNVUZ1TVp0R05pNktCMG8vNEdSd2NB?=
 =?utf-8?B?OXBUcWJDeDVEeFFNdXhNVmxtVEsvN0tFN0FpVnFOS3F5MlNnQVoyUDEwV0RU?=
 =?utf-8?B?NlpjSlNEUTcyNWkrYUI3UWpaSXlMMjFmMGUveXVRNEdkK1FNeG43dzY5SkVX?=
 =?utf-8?B?K1U5ZGg0aW1kdG1tK1R4eG1vN040eVUvOFAzdEh4NjB5S2x2cFRqT3V4aHA2?=
 =?utf-8?B?MDI3TjJsc00zYmFucmtpck9teEV3K1doNnlEQzE0cFNpTklGeEpBN0xPSnZX?=
 =?utf-8?B?Y21JWElMZ2ljNXd3TEJZUi9MSDY5dzFzL3FwOXdBV0NyMUhLRk1CSjBZTFJ0?=
 =?utf-8?B?TEJkMXZSWThNaGg5MURkOHBzOHpiaU5kdlFXMUxxa01mZVRiMm1raWZleHQ4?=
 =?utf-8?B?TzFvMjJNbmZsVDIzL2xaYjN1ZGdDdjZ6ZmNvQ1B0ejZEb25OY0NHeGJ3MENR?=
 =?utf-8?B?MStWMlpLdzgyWHNxR1p1MkpPakl3YU5JWU5zZDdWVEdzaitwR1UxcGZYNnhM?=
 =?utf-8?B?MUtCalF0enBiSGFpTnRpdTRrWUxEMHV5bElhWSt3eElXQzliOElIT0RlTDJK?=
 =?utf-8?B?WHRUOVhidEJXTEh0ZndPclNUck1WYTlvN0xSU2hDMTAwVWhUWk1ZTzNWQm1h?=
 =?utf-8?B?T3F0LzgzR0h5OEp4MHF6bkZRM0lCaVVrbWpvR0RPY29aOTczQTd5VUc0c0U4?=
 =?utf-8?B?K1F6cGdjZ0RaSU1ndEcyd1pjam5ielBFQitiUTYydGg4N0JVaGJYYUJZTGhP?=
 =?utf-8?B?VFhJdE5GVSs0Rk9QbzJES3ZzOHNhekZmWSsxQk9tK3FhbWtmWWhTV1pIZ3NJ?=
 =?utf-8?B?RVRZaGUrL0pRdHY5K3o3eWVZU25hbWowN25TcENBV1FUc3VQMHgraFNmY3ox?=
 =?utf-8?B?TUFiczhNd3p6RDBEYUVrbExnUTdFWnIreDg3SEtqSG5mUDJEQTlrd201VnFW?=
 =?utf-8?B?dWkzU25HUzgvbnJTenNWTGdjOGdUZ2I4SDh3bVN3Tkk1SnBCcFF3RkVPS0tC?=
 =?utf-8?B?elRQRjdXOWlvdE5LQTRvS2RsVXJ2QkkzdWUwMWJGQWxEVWE0MUNlcVRMQTBw?=
 =?utf-8?Q?mdNJteN6E+OdKKlY=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <93FD393D0694624484210D4702137112@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: D0+u9K7UBadxCTeBGnTe9cPrqkwUdbxybvizyUwhgaAWugdnf3NHqEvabFse7q76kjcprUzpoOSuvQ2vOUhUpdOKByyvAgGLfnFMmL5FnkkKXroF/npiX4ZzEO3C8j9zn/Mi0J75gYhN5JGVS6NoLupjd5goj/WOFke4NTA5eMVI6PVuyH+UtMUkf+65O11rPgf1tMY9U6MNEni5Tu2QFxV2qvWkxS5Bz2HX89uvmf9IaOs/Cu+VqLUWniuNfGQOBn6T++93AM+ATXf5N/jfjnB5q9w91PBOuHVeHAke0iW5yitkq/oo4DMcy8rXQadeFo/i7IhHW6wlYrKQedAOCA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d1bb580-3900-4ea5-a85d-08df5d4d68e8
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 21:25:16.3465
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: yNkOcvZZopZholFK97b9oVypu6KuJCY9ZTpswmszWKNGWvHnVGX3rcResLimzhsr4YSPEAN7buXlVtNZLBKnIIuQVJggyrNPOrzOpzW9QB8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6441
X-OriginatorOrg: intel.com

T24gRnJpLCAyMDI2LTEyLTE4IGF0IDIzOjA2ICswMjAwLCBMZW9uIFJvbWFub3Zza3kgd3JvdGU6
DQo+IE9uIEZyaSwgRGVjIDE4LCAyMDI2IGF0IDA2OjMxOjI1UE0gKzAwMDAsIFN1bW1lcnMsIFN0
dWFydCB3cm90ZToNCj4gPiBPbiBGcmksIDIwMjYtMTItMTggYXQgMDk6MDQgKzAyMDAsIExlb24g
Um9tYW5vdnNreSB3cm90ZToNCj4gPiA+IE9uIFdlZCwgRGVjIDE2LCAyMDI2IGF0IDA5OjU4OjQw
UE0gKzAwMDAsIFN0dWFydCBTdW1tZXJzIHdyb3RlOg0KPiA+ID4gPiBQQ0lfUDJQRE1BX01BUF9C
VVNfQUREUiBtYXBwaW5ncyB1c2UgdGhlIHByb3ZpZGVyJ3MgYnVzIGFkZHJlc3MNCj4gPiA+ID4g
ZGlyZWN0bHksDQo+ID4gPiA+IHdpdGggbm8gSU9WQSBhbGxvY2F0aW9uIG9yIGRtYV9jYXBhYmxl
KCkgY2hlY2suIEEgY2xpZW50IHdpdGggYQ0KPiA+ID4gPiBETUENCj4gPiA+ID4gbWFzaw0KPiA+
ID4gPiBuYXJyb3dlciB0aGFuIHRoZSBwcm92aWRlcidzIEJBUiBidXMgYWRkcmVzcyBpcyBoYW5k
ZWQgYW4NCj4gPiA+ID4gYWRkcmVzcw0KPiA+ID4gPiBpdCBjYW5ub3QNCj4gPiA+ID4gcmVhY2gs
IGFuZCBzaWxlbnRseSB0cnVuY2F0ZXMgaXQuDQo+ID4gPiA+IA0KPiA+ID4gPiBSZXR1cm4gRE1B
X01BUFBJTkdfRVJST1IgaWYgdGhlIGNsaWVudCBjYW4ndCBzdXBwb3J0IHRoZQ0KPiA+ID4gPiBh
ZGRyZXNzDQo+ID4gPiA+IHdpZHRoDQo+ID4gPiA+IHJlcXVlc3RlZC4NCj4gPiA+ID4gDQo+ID4g
PiA+IFNpZ25lZC1vZmYtYnk6IFN0dWFydCBTdW1tZXJzIDxzdHVhcnQuc3VtbWVyc0BpbnRlbC5j
b20+DQo+ID4gPiA+IC0tLQ0KPiA+ID4gPiDCoGJsb2NrL2Jsay1tcS1kbWEuY8KgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoCB8IDE2ICsrKysrKysrKysrLS0tLS0NCj4gPiA+ID4gwqBkcml2
ZXJzL2RtYS1idWYvZG1hLWJ1Zi1tYXBwaW5nLmMgfMKgIDkgKysrKysrKy0tDQo+ID4gPiA+IMKg
ZHJpdmVycy9pb21tdS9kbWEtaW9tbXUuY8KgwqDCoMKgwqDCoMKgwqAgfCAxNiArKysrKysrKysr
KysrLS0tDQo+ID4gPiA+IMKgaW5jbHVkZS9saW51eC9wY2ktcDJwZG1hLmjCoMKgwqDCoMKgwqDC
oCB8IDE5ICsrKysrKysrKysrKysrKysrLS0NCj4gPiA+ID4gwqBrZXJuZWwvZG1hL2RpcmVjdC5j
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB8wqAgNiArKysrKy0NCj4gPiA+ID4gwqBtbS9o
bW0uY8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHzC
oCA2ICsrKysrLQ0KPiA+ID4gPiDCoDYgZmlsZXMgY2hhbmdlZCwgNTggaW5zZXJ0aW9ucygrKSwg
MTQgZGVsZXRpb25zKC0pDQo+ID4gPiANCj4gPiA+IDwuLi4+DQo+ID4gPiANCj4gPiA+ID4gaW5k
ZXggODczZGUyMGEyMjQ3Li45NDI2NzRkOWMwNTggMTAwNjQ0DQo+ID4gPiA+IC0tLSBhL2luY2x1
ZGUvbGludXgvcGNpLXAycGRtYS5oDQo+ID4gPiA+ICsrKyBiL2luY2x1ZGUvbGludXgvcGNpLXAy
cGRtYS5oDQo+ID4gPiA+IEBAIC0yMDIsMTQgKzIwMiwyOSBAQCBwY2lfcDJwZG1hX3N0YXRlKHN0
cnVjdA0KPiA+ID4gPiBwY2lfcDJwZG1hX21hcF9zdGF0ZQ0KPiA+ID4gPiAqc3RhdGUsIHN0cnVj
dCBkZXZpY2UgKmRldiwNCj4gPiA+ID4gwqAgKiBwY2lfcDJwZG1hX2J1c19hZGRyX21hcCAtIFRy
YW5zbGF0ZSBhIHBoeXNpY2FsIGFkZHJlc3MgdG8gYQ0KPiA+ID4gPiBidXMNCj4gPiA+ID4gYWRk
cmVzcw0KPiA+ID4gPiDCoCAqwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqAgZm9yIGEgUENJX1AyUERNQV9NQVBfQlVTX0FERFINCj4gPiA+ID4gdHJhbnNm
ZXIuDQo+ID4gPiA+IMKgICogQHByb3ZpZGVyOsKgwqBQMlAgcHJvdmlkZXIgc3RydWN0dXJlDQo+
ID4gPiA+ICsgKiBAZGV2OsKgwqDCoMKgwqDCoMKgY2xpZW50IGRldmljZSBwZXJmb3JtaW5nIHRo
ZSBETUENCj4gPiA+ID4gwqAgKiBAcGFkZHI6wqDCoMKgwqDCoHBoeXNpY2FsIGFkZHJlc3MgdG8g
bWFwDQo+ID4gPiA+ICsgKiBAc2l6ZTrCoMKgwqDCoMKgwqBsZW5ndGggb2YgdGhlIHJhbmdlDQo+
ID4gPiA+IMKgICoNCj4gPiA+ID4gwqAgKiBNYXAgYSBwaHlzaWNhbGx5IGNvbnRpZ3VvdXMgUENJ
X1AyUERNQV9NQVBfQlVTX0FERFINCj4gPiA+ID4gdHJhbnNmZXIuDQo+ID4gPiA+ICsgKg0KPiA+
ID4gPiArICogU3VjaCBhIHRyYW5zZmVyIGJ5cGFzc2VzIElPVkEgYWxsb2NhdGlvbiBhbmQgRE1B
IGFkZHJlc3MNCj4gPiA+ID4gdHJhbnNsYXRpb24sIHNvDQo+ID4gPiA+ICsgKiBub3RoaW5nIGVs
c2UgZW5zdXJlcyB0aGF0IHRoZSBwcm92aWRlcidzIGJ1cyBhZGRyZXNzIGZpdHMNCj4gPiA+ID4g
d2l0aGluIHRoZQ0KPiA+ID4gPiArICogY2xpZW50J3MgRE1BIG1hc2suDQo+ID4gPiA+ICsgKg0K
PiA+ID4gPiArICogUmV0dXJuOiB0aGUgYnVzIGFkZHJlc3MsIG9yICVETUFfTUFQUElOR19FUlJP
UiBpZiBAZGV2DQo+ID4gPiA+IGNhbm5vdA0KPiA+ID4gPiByZWFjaCBpdC4NCj4gPiA+ID4gwqAg
Ki8NCj4gPiA+ID4gwqBzdGF0aWMgaW5saW5lIGRtYV9hZGRyX3QNCj4gPiA+ID4gLXBjaV9wMnBk
bWFfYnVzX2FkZHJfbWFwKHN0cnVjdCBwMnBkbWFfcHJvdmlkZXIgKnByb3ZpZGVyLA0KPiA+ID4g
PiBwaHlzX2FkZHJfdCBwYWRkcikNCj4gPiA+ID4gK3BjaV9wMnBkbWFfYnVzX2FkZHJfbWFwKHN0
cnVjdCBwMnBkbWFfcHJvdmlkZXIgKnByb3ZpZGVyLA0KPiA+ID4gPiBzdHJ1Y3QNCj4gPiA+ID4g
ZGV2aWNlICpkZXYsDQo+ID4gPiA+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgcGh5c19hZGRyX3QgcGFkZHIsIHNpemVfdCBzaXplKQ0KPiA+ID4gPiDCoHsN
Cj4gPiA+ID4gLcKgwqDCoMKgwqDCoMKgcmV0dXJuIHBhZGRyICsgcHJvdmlkZXItPmJ1c19vZmZz
ZXQ7DQo+ID4gPiA+ICvCoMKgwqDCoMKgwqDCoGRtYV9hZGRyX3QgYWRkciA9IHBhZGRyICsgcHJv
dmlkZXItPmJ1c19vZmZzZXQ7DQo+ID4gPiA+ICsNCj4gPiA+ID4gK8KgwqDCoMKgwqDCoMKgaWYg
KGFkZHIgKyBzaXplIC0gMSA+IG1pbl9ub3RfemVybyhkbWFfZ2V0X21hc2soZGV2KSwNCj4gPiA+
ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgZGV2LT5idXNfZG1hX2xpbWl0KSkNCj4gPiA+
ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoHJldHVybiBETUFfTUFQUElOR19FUlJP
UjsNCj4gPiA+IA0KPiA+ID4gTGlrZSBldmVyeW9uZSBlbHNlLCBJIGFncmVlIHdpdGggdGhlIGlk
ZWEuIEhvd2V2ZXIsIEkgaGF2ZSBhDQo+ID4gPiBmZWVsaW5nDQo+ID4gPiB0aGF0DQo+ID4gPiB0
aGlzIGNoZWNrIGlzIGluIHRoZSB3cm9uZyBwbGFjZS4gSXQgd291bGQgYmUgbmljZXIgdG8gZW5z
dXJlDQo+ID4gPiB0aGF0DQo+ID4gPiB0aGUgc3VwcGxpZWQNCj4gPiA+IHBhZGRyIGlzIHZhbGlk
L3JlYWNoYWJsZSBmcm9tIHRoZSBzdGFydC4NCj4gPiA+IA0KPiA+ID4gVGhpcyBpcyBlc3BlY2lh
bGx5IHByb2JsZW1hdGljIGJlY2F1c2UgcGNpX3AycGRtYV9idXNfYWRkcl9tYXAoKQ0KPiA+ID4g
aXMNCj4gPiA+IHVzdWFsbHkNCj4gPiA+IGNhbGxlZCBpbiBhIGxvb3AgYW5kIG1heSBmYWlsIG9u
IHRoZSBmaW5hbCBpdGVyYXRpb25zLCBsZWF2aW5nIG5vDQo+ID4gPiBvcHBvcnR1bml0eQ0KPiA+
ID4gdG8gZmFsbCBiYWNrIHRvIHRoZSBDUFUgcGF0aC4NCj4gPiANCj4gPiBZZWFoIEkgZGlkIG9y
aWdpbmFsbHkgaGF2ZSB0aGlzIGluIHRoZSBjYWxsZXIgbGF5ZXIsIGJ1dCB0aGUgY29kZQ0KPiA+
IGlzIGENCj4gPiBsaXR0bGUgaGVhdmllciAobW9yZSBzdWJzeXN0ZW1zIGltcGFjdGVkKSBhbmQg
SSB3YXMgdHJ5aW5nIHRvIGtlZXANCj4gPiB0aGlzDQo+ID4gY29uY2lzZSBzbyB3ZSBhdCBsZWFz
dCBoYWQgYSBjb25jZW5zdXMgb24gdGhlIHByb2JsZW0gc3RhdGVtZW50DQo+ID4gaGVyZS4NCj4g
PiANCj4gPiBJZiB5b3UnZCByYXRoZXIgSSBleHBhbmQgdGhhdCBiYWNrIHRvIHRoZSBjYWxsZXIs
IEkgY2FuIGRvIHRoYXQgaW4NCj4gPiB0aGUNCj4gPiBuZXh0IHJldi4NCj4gDQo+IE1heWJlIHdl
IGNhbiByZWZhY3RvciB0aGF0IHBhcnQgb2YgdGhlIGNhbGxlciBpbnRvIGEgZ2VuZXJpYyBETUEN
Cj4gaGVscGVyLg0KPiBZb3VyIGRldmljZSBpcyB0aGUgZmlyc3QgdG8gZXhwb3NlIGEgbGltaXRh
dGlvbiBvbiBQMlAgYnVzIGFkZHJlc3NlcywNCj4gc28NCj4gSSBob3BlIHdlIHdvbid0IG5lZWQg
dG8gdXNlIHRoaXMgaGVscGVyIHRvbyBvZnRlbi4NCg0KWWVhaCBJIGFncmVlIDopDQoNCk9rIGxl
dCBtZSByZXdvcmsgdGhpcyBhIGJpdCBhbmQgc2VlIGlmIEkgY2FuIGNvbWUgdXAgd2l0aCBhIG1v
cmUNCmlzb2xhdGVkIHdheSB0byBhZGRyZXNzIHRoaXMgZWFybGllci4uLg0KDQpUaGFua3MsDQpT
dHVhcnQNCg0KPiANCj4gVGhhbmtzDQo+IA0KPiA+IA0KPiA+IFRoYW5rcywNCj4gPiBTdHVhcnQN
Cj4gPiANCj4gPiA+IA0KPiA+ID4gVGhhbmtzDQo+ID4gPiANCj4gPiA+ID4gKw0KPiA+ID4gPiAr
wqDCoMKgwqDCoMKgwqByZXR1cm4gYWRkcjsNCj4gPiA+ID4gwqB9DQo+ID4gPiANCj4gPiA+IFRo
YW5rcw0KPiA+IA0KDQo=
