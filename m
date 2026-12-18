Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797617165;
	b=bmmrFGxFgtSCZ8xQk+xTIISc8xsqEg+ykb84qhXBJPnEn2UilJ4PJQBRDVFb+1KHHe/R
	 C0bK5xKiG5Tx/mcvw1NXqiNXjIZ0/6gZXUMT68H7TG21h90G9HfcnhWEMEUnHDGDhmvQ5
	 C3fCc+nReV8B0l7H2iVStSDZFT6Qcwdt8+pSpGpowmpfxrx5CbXVjrIDPcwXicbnlhn63
	 t69rCWFz3WRlDhzrDK1y/XHIuAE8mbgkIXTSSJjP+FnHBWEqa8ddLGL0as3pHpKsuc279
	 qGXFy0WXoUV9BtPtj38gslKFPAAgo1OgaQ3N+Sa7DJDeGZ4ngSaiyHAuaiTUugyFrfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617165;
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
	bh=xPV3sPIchRZZk+jyKiwlLCNr90DsOeveUNpxHfQHMrs=;
	b=lDQrNLvPHM4nA8o+wLqBApo2JXNAomhvoagVLmpW4X12U+A+bbI3n++PxwnZIbl7BoBC
	 7OTGWlMHkQKNott+ZbsbICOuoEqt7wxkqa67O0nAzrrF7RyKbn5ReDYcm6Ygly1zT0HaV
	 eROH+lwPQEANoIjbMuEP6WYdvlfc0Modys5KBDTgaihHXbsl05zcXN1WIJbuPv/UD1jlA
	 b1MnOoDGa2QUpcBK/pzeM7me0WMgPmcvNjCskqzW//z2meTITyL7A7OaJnQkBop1Nq1f3
	 ON2IgquEugTOGORWvAbetlEgUl1tmxmb45vS3W4tyCW5cNW8wZl0vBKCWLJWve2IEvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Uucb/Pl0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54226606A32D;
	Fri, 18 Dec 2026 18:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54226606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Uucb/Pl0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797617165; x=1829153165;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=xPV3sPIchRZZk+jyKiwlLCNr90DsOeveUNpxHfQHMrs=;
  b=Uucb/Pl0z7/6ANLa/DtRMyBzetzxhlAAwMDnt6Csm74murcekqAfRL86
   /izhH7NPNRxhUTcJUxcfBv0N+HWxOCSfhzGSJAdNqbtPukfHxSGn80qqS
   mnNhBVvJsL8eIUxtqiAjKWSUmn9/eD+uegjRN+TVhCsQ/dhm/xmzutQ2C
   cRprvF2tjOqUaRDgiC6GVNWMJjO8VygQaK6552N2c78y+Q381viLttf41
   rCduzkxQiGA3lGEzpDFnWuc42fKP8UXqXzi9MQ+eycVtrB0xab6apIW56
   h1vYzT879dAujJjfIIjBbwfiz3BSySx/0gMIJofZjTByCBV1MQjvvcABG
   g==;
X-CSE-ConnectionGUID: H7g9hqKqTW6jX2ELViLeAw==
X-CSE-MsgGUID: q7gykjjeQv+pLo7zt+M08g==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6795086"
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; 
   d="scan'208";a="6795086"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 10:06:04 -0800
X-CSE-ConnectionGUID: uFvIznQESbeOXPZfSUf4GQ==
X-CSE-MsgGUID: lRJarG6uSDiB2bVIQlnqxw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; 
   d="scan'208";a="20050890"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 10:06:03 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 10:06:03 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 10:06:03 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.13) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 10:06:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KFNACMLWr/pwopZmVpn5dDSkLwLJoz3//HisRbjvOokZFuA+A5MzDc0ht6h9Y4ZoNR9Bu2QjObKQAloMnoiYdkoD9cDuIYEkZGf0aurSIiDuPSN6jlizTcwjZ2DoexhMStlIUI+S/N61JCa+J96QLiyy9A3NluWB7F2RnUX09spK7sFNBMZWahVeGK4sFKG39yAHMjZIDeefnHQsIV20qxovrKtJucoEQzW4QBql32pBv9QlYBj2Y1yZ7haf0/Skwdi1X5Z6/HU4AdpthgtyLP+fvkzHOHcofqFOtxi/OgqpYBIrCmwKdbyQZdNcTtu1NgnhiuEM2pOoB7OPeT7BFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xPV3sPIchRZZk+jyKiwlLCNr90DsOeveUNpxHfQHMrs=;
 b=pfXL2ANug8qJLyJTsc38V956iR6Y/G0OUFKAwUYeAWXaesGXJ5lLamlOxj6k1L2kTpP94xV3iThFPjYPs0uuT9A5DOVJiSBZ35O7U8HHQwKJQ6fFTsvHnzTFhoSHeXewze9pkdzbwbxKIK53CNB3pEtW3kZx+zg1ZPBUpq03FGW6ZI22bthoqFpIFPmu3Ghr3mCCJ3ge6nYjJJjqExbeLjr79cHQuYNGhhQX1OIJrKWJey711zQZNpxOHQJovTxuDhQws+QqisaHgoSXcil31a9+qQAb9T5tGRM5zz4dJYoWBFTeaW9kUR7ElSsZVYSem7Otx7NXqL3cMbRsnavBiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by DSVPR11MB483333.namprd11.prod.outlook.com
 (2603:10b6:8:3e9::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 18:05:59 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 18:05:59 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "robin.murphy@arm.com" <robin.murphy@arm.com>, "helgaas@kernel.org"
	<helgaas@kernel.org>, "logang@deltatee.com" <logang@deltatee.com>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>, "Roper, Matthew D"
	<matthew.d.roper@intel.com>, "Brost, Matthew" <matthew.brost@intel.com>,
	"thomas.hellstrom@linux.intel.com" <thomas.hellstrom@linux.intel.com>,
	"leonro@nvidia.com" <leonro@nvidia.com>, "Tauro, Riana"
	<riana.tauro@intel.com>, "Yang, Fei" <fei.yang@intel.com>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>, "m.szyprowski@samsung.com"
	<m.szyprowski@samsung.com>, "Vivi, Rodrigo" <rodrigo.vivi@intel.com>,
	"lukas@wunner.de" <lukas@wunner.de>, "linux-block@vger.kernel.org"
	<linux-block@vger.kernel.org>, "Teres Alexis, Alan Previn"
	<alan.previn.teres.alexis@intel.com>, "Vijay, Anoop C"
	<anoop.c.vijay@intel.com>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>, "jgg@ziepe.ca" <jgg@ziepe.ca>
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Thread-Topic: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Thread-Index: AQHdjailFFarsGLNlESD9BGe72qxELdhkNKAgAAeCACAAAUFAIABZa0A
Date: Fri, 18 Dec 2026 18:05:59 +0000
Message-ID: <fe665713a5e93b55370e81f24e20138f56993df2.camel@intel.com>
References: <20261217184021.GA2764435@bhelgaas>
	 <12032760-a91e-43b9-a3b2-079a65897ea3@deltatee.com>
	 <e358830e-9d52-4caf-8d76-468a7501e05f@arm.com>
In-Reply-To: <e358830e-9d52-4caf-8d76-468a7501e05f@arm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|DSVPR11MB483333:EE_
x-ms-office365-filtering-correlation-id: 38650157-5a5e-4e66-7400-08df5d31922c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|22082099003|38070700021|18002099003|261022075727099003|10067099003|261021121427099003|261021135927099003|261026121527099003|261102123227099003|6133799003|11063799006|5023799004|56012099006|4143699003;
x-microsoft-antispam-message-info: IMYVLyW7uVZfFOly36QS8E3dUjw+TBZ9BWGLNArsYg89IAHVi9VUzCjo9GjcDi60TBa/hhJUjxm/lQ2bzb+UMm8P/8NXDZLxU7o4gEDeyIR69eJxa+GkJS1QJw+NAjocMFWQRa4tlNqVpIRfrViqQMz+/E0wPS3wzrw5W0oCTI36rPzoQrdJaK2swznbiTNydL+Gv8qnWV/165lFV6nHoP4WANp32pldA5BKwEFPTWeCx2Y1ToUmX/NeveyF1w+mh6wr5sjfKnt9mrYo30TcjiYKwbPm+e4XpFBC7IpGm9nbkLUU34OoQF7YCVHygi73LVH8D+WDi1yqMPJPddQvujC2jFgsL9kTD9krRf9yqGl6QhIt8DDmr1XQzmekwJr6rkmOOZU+5tjxjmSWajeEvvW72KaU+rM1KSN9mUnbzXYLZE6nn5sijMULFkM3JcGseP4/GFegECiaeRVGBceIhU98HiBVXWRuSqri9RJu1zZk6e5x/gr7QoS963C4Puh85uQofGrd58anpuPCsREdP+idfNxOaoJu7DNR1D+b2Ijy6I8ApyW1+t2xUrLydZlAqHU45sW8z/GGiauq9htdld8qX2qBeN3spO44QUqr1Cp5LA0NCErDXrU0QrdMnXNg57bW/8niWSOgrJetTtRqi/XWa8KwVr0ykABn87D/KP1z/5oxgSmGJ67qMZP+Jvqdj6JBNo+56oVAGCpIMJ6TtNJpAahZxjreBAJkbcK0IkI=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AT6PR11MB072844.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(22082099003)(38070700021)(18002099003)(261022075727099003)(10067099003)(261021121427099003)(261021135927099003)(261026121527099003)(261102123227099003)(6133799003)(11063799006)(5023799004)(56012099006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Y1FhbVAvOTR3V01PS1g5bjlJNFIwZzFYcE9sRjhPRnVrVWp2ZkdRSEZWQ3lx?=
 =?utf-8?B?aVBEYVBpM2doOGJKZnVUeUJzZ3I5aWc2MmhHcmVBSnpCdWtmQW5ibDJqeVRa?=
 =?utf-8?B?akR6MGdYQzJUUTBEdGlaNGtkb2JrQmFmN2hRZHF0MTZONEhkaGJrcG03VUEv?=
 =?utf-8?B?UjJGYTZ3YXA1aHJhRnd4NEltYlJtbGhPaThaeUJmK1NCdVMvaWpOUW83UHVJ?=
 =?utf-8?B?THNHVUVCcnNLWW5ISGk3Uk53TWdLdHNITE1JSXcybkx2WGtpd3ovSU96cVIy?=
 =?utf-8?B?K1FJNXVGRlJ0UlFkNGZEdlZTcmNJK2RyejZ1RHJIazd0ZUhrWjI0WXBZK2RU?=
 =?utf-8?B?Qkd5SHVCUVB1c2VZVGhtYzdrZzVzaXU4QllINDE0ZEhKQnp0SlJ0N3lqb2Vk?=
 =?utf-8?B?Um1pRlpRYk16YVFHNEtYbFBhOGdpWkpTc2d0VkJJcWN2Y3l6WkV4ZGhyaTli?=
 =?utf-8?B?VWRiU3psYWpOejlrR1REckZyS3h3azNFNTVHWnN0RnV6YWQxWUlXbDJOUDR4?=
 =?utf-8?B?MlZiYTFEWEhIZFRCVldHVFk4eENtcTFheXRWVy9QSWtlOUlES09nMGJocTY3?=
 =?utf-8?B?aGRucmVJa0U3M0xZQ0ZCS3VFQXBaa0d4RmhrK3d3Qm04Zk5kbkFSSXFjdmw0?=
 =?utf-8?B?dUkycWpQckZ6R1BIWW1qaE01RXgxTTNCT3ZxZThJYzRDS2dTL1ZCSDFHb3Qy?=
 =?utf-8?B?TGhxclpYMEN5SFVNQnp2VThRcTJPc0ZYYzk1SE1iL3Fjekd2ZXB4aDZQVkxi?=
 =?utf-8?B?VnBVbVR1aHFFUkIvdFp6bXhoN3NRbHk4eEExdDNFc2Q4bDMvNTdabEQxT0N6?=
 =?utf-8?B?cTI2Vm5Eb3F4Y1VFWjdmOW9FcWEyVjhzTEhtWVg1ZjNxdkNQNnJTWDE4TG9r?=
 =?utf-8?B?WGNpSFhQK1BTcURacmhvNnBBcmxDWldyb25RYnpSbXFXb0I5OU0wT051cFJi?=
 =?utf-8?B?TWRRNUZ2cEdNNFVhL1JLaW5KYzh2OTM0dVROQzltZXcxekpOeFFIUjIxY3Rj?=
 =?utf-8?B?TUI1bWw2VnZoTTRLdUlXSWN6WUt3eFV2U3JPTml1cnRzeGJIT2tWU1JXU2o5?=
 =?utf-8?B?OWxwbVZiMWlXRGJReHJWNzd3YW1BSEYvcVpvdEdHQTZKSnE4SWpyb3hBU3dO?=
 =?utf-8?B?dVlrckxUbUs4MElndFR5NGtRRmF3YjNGY2JKVHhvUktHcXFOQ0hVbmRlN3JU?=
 =?utf-8?B?TEZVZitLd0V4QjArQS8rWWdnZ2wxdEpzL2JhdmlqNEx4THp4Q0NaYTRXU29i?=
 =?utf-8?B?cEZOcWJ6bG5QU3loQlZGTFd6RTNYMEo0bUxtNExpSFduaWtPNlVVU1JwVTR5?=
 =?utf-8?B?SWN1ZjNHSWpnY1RmdFJOVVI5VG0yZmRhcXhvQUtKeE05dEE4UytzTnhjeHZn?=
 =?utf-8?B?eTg2clYvUUJJMEd2T2MvWWxrZUZJbXZnbm8xMkdwUzZtZkFLM2N1REo4VkEz?=
 =?utf-8?B?eVAyUytGblZnTkQ4ZlVTRWkrb1JJemxWWXo3OHdmNllTN09wZmhzVlRRY3JZ?=
 =?utf-8?B?YW4yeGluK3ZuU1VVL0tMb2F4TXJRS1k1MjZlUTRsWmpPRWlPQTlLTWxvMGlv?=
 =?utf-8?B?R0hlY0wzaUVYNTFVd3ExTGVNSXMxemRYRmx2OXA0MllYeUd2alltL1AzM2w0?=
 =?utf-8?B?dUovcFFrZkxTVHhUTWd0eWh3bzdYWk5UdXdWNUlLNzA4QVhhSHFHQzhUYUR5?=
 =?utf-8?B?bXVWcS9FV1Q5MFp5d3A3NXc4MVBjc2VldVUxWk1CSGI2UHMyU2ZRT0dKWTF4?=
 =?utf-8?B?WFhHVUtqRW9xbFdZQVVVempuSFR6RVJUbEsvSjB0Ym1IMmJFSE84a0svMTdC?=
 =?utf-8?B?eGorbk55cXRTc1U4YlJVTnFyTElXd2lyeEJ6VnlCWTZqQ3JHOGhnaGhseXFF?=
 =?utf-8?B?WExSMUN1akQ2ZHoyS2JLbXoxWXJNbzZrWUpQd0RodTlSQm5pWmZneWg2amtO?=
 =?utf-8?B?NFFJN0dZaDJxdE9mN0ljamxqVjZtT2ZOcWc3czhNQ3BiMCtCZTRBb0YvNFo4?=
 =?utf-8?B?RmJIRkl3S2NBSTZGUE1tTGtydEFTaVBzZmhQc201YnFLcGVoOW9NUlQyVWxN?=
 =?utf-8?B?VW9lL3FkcEFhWitJR05GR2dFd1BqRGNvRWRoczQ4YTRzQUV5U2pjc243MFpK?=
 =?utf-8?B?UVVaWElUZy9EcFREZDNvU0JseUhIU3FLa2txU2l2QldtRmo5RllnM2tjZGkr?=
 =?utf-8?B?NTNJeDJVbFFmRzlRUWhXeUcrS213ekRMV2JmNmdyaGxkV1NxV1hWeHBqSTJn?=
 =?utf-8?B?TEtodk5wWFdiUS92ZkxQNkh2d1hQRGMvc3RHZHlpUmlqNUNEYmF3VnRHS0VH?=
 =?utf-8?B?M0dKd1p1b0d6UTI3Y0tsN3hWditNR2RjV1pyQTkvZVVMbDUzb3A3ejM5c0Nv?=
 =?utf-8?Q?khDyl3RVq9pjSukM=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <1AB83B1833994B4A990BA9AD2FFD7EEE@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: UAbMivi+hrz+KOZ3Kpma86ZWfjRthx+x21g/O9E4c7+8cn6AQmKcfopOCGw/R58KZqzCGPSyZljiJAjsJo4Fz7RXEG/qOYP7m9BEhoOTbLDvX9V/IonS9ruW0Cn7PzVl4hhXP50XnPZIwRGVIrJS1Q9vAMdLzkHBY+tm1osVVzMYkF+kawgrJrfu0v6Uv71WFwzhqTzoOx+z9DxRLWh3TyaengCclxBtvSNFeUOMQDHmxWwJzIJUa7e9vKqwSYFvI7fV8HFYBgv69/wtqTfI2HEggZXYf7Gw5m0cQBNmsElLidolG0eeHsQajA/ESw3IB07VnD0Q7gm46Fo/79NoAg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 38650157-5a5e-4e66-7400-08df5d31922c
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 18:05:59.6645
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: sKc5/NGsBZuTqJStpc0u8hWC+8TsZc7KtVTzE8N9cN0tbiYwSDv9oJ+4HDhUP609sOKk0Kun/2m8b/CEJVQl9eTtvGwnGyonn6yJHScMjes=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR11MB483333
X-OriginatorOrg: intel.com

T24gVGh1LCAyMDI2LTEyLTE3IGF0IDIwOjQ1ICswMDAwLCBSb2JpbiBNdXJwaHkgd3JvdGU6Cj4g
T24gMjAyNi0xMi0xNyA4OjI3IHBtLCBMb2dhbiBHdW50aG9ycGUgd3JvdGU6Cj4gPiAKPiA+IAo+
ID4gT24gMjAyNi0xMi0xNyAxMjo0MCBwLm0uLCBCam9ybiBIZWxnYWFzIHdyb3RlOgo+ID4gPiBb
K2NjIG90aGVyIFAyUERNQSBhbmQgRE1BIG1hcHBpbmcgZm9sa3NdCj4gPiA+IAo+ID4gPiBPbiBX
ZWQsIERlYyAxNiwgMjAyNiBhdCAwOTo1ODo0MFBNICswMDAwLCBTdHVhcnQgU3VtbWVycyB3cm90
ZToKPiA+ID4gPiBQQ0lfUDJQRE1BX01BUF9CVVNfQUREUiBtYXBwaW5ncyB1c2UgdGhlIHByb3Zp
ZGVyJ3MgYnVzIGFkZHJlc3MKPiA+ID4gPiBkaXJlY3RseSwKPiA+ID4gPiB3aXRoIG5vIElPVkEg
YWxsb2NhdGlvbiBvciBkbWFfY2FwYWJsZSgpIGNoZWNrLiBBIGNsaWVudCB3aXRoIGEKPiA+ID4g
PiBETUEgbWFzawo+ID4gPiA+IG5hcnJvd2VyIHRoYW4gdGhlIHByb3ZpZGVyJ3MgQkFSIGJ1cyBh
ZGRyZXNzIGlzIGhhbmRlZCBhbgo+ID4gPiA+IGFkZHJlc3MgaXQgY2Fubm90Cj4gPiA+ID4gcmVh
Y2gsIGFuZCBzaWxlbnRseSB0cnVuY2F0ZXMgaXQuCj4gPiA+ID4gCj4gPiA+ID4gUmV0dXJuIERN
QV9NQVBQSU5HX0VSUk9SIGlmIHRoZSBjbGllbnQgY2FuJ3Qgc3VwcG9ydCB0aGUKPiA+ID4gPiBh
ZGRyZXNzIHdpZHRoCj4gPiA+ID4gcmVxdWVzdGVkLgo+ID4gPiA+IAo+ID4gPiA+IFNpZ25lZC1v
ZmYtYnk6IFN0dWFydCBTdW1tZXJzIDxzdHVhcnQuc3VtbWVyc0BpbnRlbC5jb20+Cj4gPiAKPiA+
IEkgdGhpbmsgdGhlIGNoYW5nZXMgbWFrZSBzZW5zZSB0byBtZS4gSSBoYXZlIG9uZSBtaW5vciBu
aXQgYmVsb3c6Cj4gPiAKPiA+ID4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgY2Fz
ZSBQQ0lfUDJQRE1BX01BUF9CVVNfQUREUjogewo+ID4gPiA+ICvCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgZG1hX2FkZHJfdCBidXNfYWRkcjsKPiA+ID4gPiAr
Cj4gPiA+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqBi
dXNfYWRkciA9Cj4gPiA+ID4gcGNpX3AycGRtYV9idXNfYWRkcl9tYXAocDJwZG1hX3N0YXRlLm1l
bSwKPiA+ID4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgIGRldiwKPiA+ID4gPiBzZ19waHlzKHMpLAo+ID4gPiA+ICvCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgcy0KPiA+ID4g
PiA+bGVuZ3RoKTsKPiA+ID4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoGlmIChidXNfYWRkciA9PSBETUFfTUFQUElOR19FUlJPUikgewo+ID4gPiA+ICvC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoHJldCA9IC1FUkVNT1RFSU87Cj4gPiA+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgZ290byBvdXRfcmVzdG9yZV9zZzsK
PiA+ID4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoH0K
PiA+ID4gPiArCj4gPiAKPiA+IEknZCBwZXJzb25hbGx5IHByZWZlciBpZiBidXNfYWRkciB3YXMg
ZGVjbGFyZWQgYWJvdmUgdGhlIHN3aXRjaAo+ID4gaW5zdGVhZAo+ID4gb2YgaW5zaWRlIHRoZSBj
YXNlLiBSZWFsbHksIEkgdHJ5IHRvIGF2b2lkIGRlY2xhcmF0aW9ucyBpbnNpZGUKPiA+IGZ1bmN0
aW9ucywgdG8gaGVscCByZWR1Y2UgY29tcGxleGl0eSwgYnV0IHRoaXMgZnVuY3Rpb24gaGFzIGEg
bG90Cj4gPiBvZgo+ID4gdmFyaWFibGVzIGRlY2xhcmVkIGFsbCBvdmVyIHRoZSBwbGFjZSBhbHJl
YWR5IHNvIG1heWJlIG90aGVycwo+ID4gZGlzYWdyZWUKPiA+IHdpdGggbWUgb24gdGhhdC4gU3Rp
bGwsIG5vdCBhZGRpbmcgdG8gdGhlIHByb2JsZW0gaGVyZSBtYXkgYmUgd29ydGgKPiA+IGl0Lgo+
IAo+IFllYWgsIEkgZG9uJ3QgdGhpbmsgdGhlIGV4dHJhIHZhcmlhYmxlIGlzIG5lZWRlZCAtIGFz
IGxvbmcgYXMgd2UgYWRkCj4gdGhlIAo+IGNoZWNrIGFmdGVyIHRoZSBzZ19kbWFfbWFya19idXNf
YWRkcmVzcygpLCB0aGVuIGl0J3MgZmluZSBpZiBzLQo+ID5hZGRyZXNzIAo+ID09IERNQV9NQVBQ
SU5HX0VSUk9SLCBzaW5jZSB0aGUgZXJyb3IgcGF0aCB3aWxsIGRvIG5vdGhpbmcgd2l0aCBhCj4g
ImJ1cyAKPiBhZGRyZXNzIiBvdGhlciB0aGFuIG92ZXJ3cml0ZSBpdCB3aXRoIERNQV9NQVBQSU5H
X0VSUk9SIGFueXdheS4KClRoYW5rcyBmb3IgdGhlIGxvb2sgaGVyZSEgWWVzIEknbSBoYXBweSB0
byByZXdvcmsgdGhpcyB0byBnZXQgcmlkIG9mCnRoYXQgbG9jYWwgYWxsb2NhdGlvbi4gSSdsbCBh
ZGQgdGhhdCB0byB0aGUgbmV4dCByZXYuCgpUaGFua3MsClN0dWFydAoKPiAKPiBUaGFua3MsCj4g
Um9iaW4uCgo=
