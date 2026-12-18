Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797617526;
	b=aCvoODKRU9t+PyKfW7IocPlrtTGzs2ZV1vEewH/Cyn3bp0i/ZnYMjtnncMXzzCXgT9lV
	 niumPA+7a619GSghElKisxRo4/oA9PA5yDqYZD/EgN/y7aP+I9XLmivHmYWXBxybU/R7S
	 8zHKV4xorsZ3FjSrhGa1LBWKaGtoz+eg00wlzmle3Isr3pdRgR8cueF6kbm9Dt0GfwqIr
	 2SR1PjT9C5ojpZL0OZok8JLupKklQXQk/IK/2ysdWk5ppJXk3TuqXl1WHLDp9RUuhWGwE
	 /C9HF7/qIurpNiZvmj4p3hB+G5dfVQ2jref1GCozD0xbhs4CeB7HgQzhn9wo2gx77yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617526;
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
	bh=L/xbOznrazKP/AlK29Fp0KwQifN8tnzp1d5/VbP5qRc=;
	b=sn9VxwcvjwP289otXc6RcbldmO7+ss31TBxlOnfgT6WGGmRm8CQUu+AeKgKChJ2bvKnM
	 S8cTF4RLtKdRRC5h8AtzBBJbqOc0T1d20r8n78GpOkhQD6rLKBOFXYneInZUWE+MWrtRa
	 Wl/n+FP3FhhkZ9WPhbcLTYShCz7y58CdHIrN1lvE3QtX86gF/UreITkuQG8UXMtDmWEv6
	 Pizw5A1j58qiXzXEWsRXPS7tMcB9vPUIrfdS6PQ9cFr4ZwIQL5M0hKYoXGEVBH+e10BYy
	 h7zmjafTXr7+t6uZsgEgH+AJP/2J2lEYshJRXUIn3v4c5qXnVuNwkscPYF46TicYreA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M7h7DFY5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B173B606A33B;
	Fri, 18 Dec 2026 18:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B173B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M7h7DFY5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797617526; x=1829153526;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=L/xbOznrazKP/AlK29Fp0KwQifN8tnzp1d5/VbP5qRc=;
  b=M7h7DFY5RtamYJDx5foXM1weBFXWXg/zqVcgn9IvZcNEv2Sxru7ZrPnX
   sXZP8WrXV/KhqhXK9iORka4y2XXfYrsAm67MCtOdOGTlHzLkNgjQ8SaNR
   ALTczPnt23vEOBLTWC5wBEJ3C7jPtQ0B9zKugP3w8x3soauDM69yyemZk
   4hGNswh5YelvLxvWzpi3pqfY9Xp+fkX8qZK5PjmZdq8UNKfSqSAaBHxfj
   7zMSwlXojAKNvnTnp5aKqOVy951Qe13MrOLdPMmOerh20SQHIw/Qh5689
   v4oUdjf7ll89TSihcWBInRdGVaUKKvk5TOL1yGlW8TtGKWKarN9JtrwoV
   Q==;
X-CSE-ConnectionGUID: 9YNnaf9bTFirDJNhh0k4MQ==
X-CSE-MsgGUID: LUGDVzaCS8uSR6pSpRUpXw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6793291"
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; 
   d="scan'208";a="6793291"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 10:12:03 -0800
X-CSE-ConnectionGUID: PjLP7ca8T+Sk3LZLvGuJcA==
X-CSE-MsgGUID: pTvA+2tZTWW/4oJJdNRFqg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; 
   d="scan'208";a="17830999"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 10:12:02 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 10:12:01 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 10:12:01 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.16)
 by edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 10:12:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WKlbLfJaQlULf76B6du97b8HF3kq9LkKn+EmnswaJ7bHl2EX1O9apR4gNAy8qbtfZUjclwaGgd0elwMGO7G3mVaMzIzNar2owE9CXzjsDnPj4nFFKZ3c/jErYpKxX2Bc7yyGQf5FY9Vv8w8pr8TxMDVAn2HTsRKHRD5FsaUB9+wY8u7xf8r6bmH3GVn0ysgnzHFQB3Puqqw1W8+wYgvVqbOgeQH5F96fwIGRa+dLcvPUqel0sVlcsHoHLScqY0d87WekUAh62FvRd5jPEcS7VK3BY7osRp8N5MgdpN1zGKcYslwmySK6ABNO0Tkz2ttYJx8XSqDsVacLX+a5iA9mXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L/xbOznrazKP/AlK29Fp0KwQifN8tnzp1d5/VbP5qRc=;
 b=A3pvhW4NeKFRlCrri+RhTWu3/midm4In9p56/mBIs1kDgjv7vDXc4/E8lFuAwzCPUMk2IqHxtbsFxa+nYRiJwpLDfTWyNFAtgtPJL+hfof0MMmVTwEdy0tHrLHXB2DiPcV+WwGn/Iu/G/L+jbvY0rmzl/eYFC1RA3wVf0uzLDBYdvbGbpCzy07Wa5c0ya040/7OJaju2cJbm07lzhnM0uPNRUpp6UIXhrq34N9DU1zECfXBJ9uLTccv9jUIPasGuSadhjSFWPuPGl2/pPukItoUoumMKBAbuUAfBpeAG+3+HeP7/payCsDwHbopXbvhTG2jBuKn9qnOXDoSzM7ydLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by SA1PR11MB8857.namprd11.prod.outlook.com
 (2603:10b6:806:46b::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 18:11:48 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 18:11:48 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "robin.murphy@arm.com" <robin.murphy@arm.com>, "helgaas@kernel.org"
	<helgaas@kernel.org>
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
	<linux-pci@vger.kernel.org>, "jgg@ziepe.ca" <jgg@ziepe.ca>,
	"logang@deltatee.com" <logang@deltatee.com>
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Thread-Topic: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Thread-Index: AQHdjailFFarsGLNlESD9BGe72qxELdhkNKAgAAfqoCAAWqwgA==
Date: Fri, 18 Dec 2026 18:11:48 +0000
Message-ID: <75074c08e81176873d183c39aab3a3b014ecca58.camel@intel.com>
References: <20261217184021.GA2764435@bhelgaas>
	 <779b828d-c590-41ec-a78a-54ffede87d05@arm.com>
In-Reply-To: <779b828d-c590-41ec-a78a-54ffede87d05@arm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|SA1PR11MB8857:EE_
x-ms-office365-filtering-correlation-id: 747cb680-1ba1-4979-68bb-08df5d326215
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|7416014|56012099006|5023799004|11063799006|4143699003|18002099003|38070700021|22082099003|261021121427099003|261022105027099003|261009223027099003|261026121527099003|261102123227099003|261022075727099003|261028144727099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: 0NCMkwo6Ed4upR7aULfFJNCfpNxc/ZTPYwzUm4/1N6DNgEmDFOZtoiNIJPlVuaLqn3Wr1pB7+qyvbTcOIrStSKdEUEVSrIylQdUe9SfzxMf+4bJ567lND3P+pp8v2us0EunnKXdJL6Klpqb+IgMImCnlBPI7FN5gn8hhSeymlT+Mv+anwF2ibnruvIz+uKVlCKNb2oya1QaEErC7IoXsx1d6WKnI1hrGzp8e3bScsaURy13pPSEyTaFJO/dMBGMv+YLu6RSeIk6/OXikUA+SVhU8RY/BXhsg+ha8q3Puk1t2KNk02g6fCJvSnMZWZm0piaOK2IxV/ByWgBdTgZVwoDJNcmpngKUILuzQdNwdaDoJ8Gy8qNf4D2YNK5q09wLbku+Yfw2nOLv1XSTj0jTzANPQTFt2xzb/JWb00YqA13FroTMBPKqfaHHLz2/MextXWZnotWfos7rxDXQ4la5DqP25aYM0JhtTjugn8dhXiSCUg3/ksAJoUtrnYg0sdnhYcrkCLeUby/2iHfY2y3o3FEI0jdIiUXd6CwUEK5KMvs3zbSiRgxJmcbh5NOgoBJewaa4xHuzQVBFGgzbTne/ZQbFwpo//bRYR/cgqkqNKPwplsHMvlxKe83tsHbbQkNoKAG3eCDEmyxE6WMhX4IdR/0u9w0ecm+gXroHoIwiqECCShRnJAD6JVczBU+EGoRJDbvpxYVZE9YY0x+5iaf1//QXyBgb2m/y63yDH9iCE2T4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AT6PR11MB072844.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(7416014)(56012099006)(5023799004)(11063799006)(4143699003)(18002099003)(38070700021)(22082099003)(261021121427099003)(261022105027099003)(261009223027099003)(261026121527099003)(261102123227099003)(261022075727099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WFNHWkx5MHRuVlJQWlhweUlaTkt1aDNuQ1lyMDV3TmFacnl5VVgvcThJWjFM?=
 =?utf-8?B?OUNpNzNxWlhVMHg0ekI4RWJyWmNpb2duSFFvY0NCYjZtSG5USHZCN2Y4SjJa?=
 =?utf-8?B?c0FFWTRldnNmaE5IaG1tY3NYZ0JvL013ZDZCamNIK0Erb1RobUtGd0dHS01a?=
 =?utf-8?B?V1lOVFBBQzJwRDROcHlGV3ZLNCt2dXdHcUVYb1lJZ1VyRCtvK1g0bWU4UCtp?=
 =?utf-8?B?Zjh4bHRnbmhNQnRrVWJlNmN5WVVwWFE5VzV1WENWZ2ZPKzdqK3czbHQ3b3Yx?=
 =?utf-8?B?QXJ5L3FnTFpUQ1ZPc2psdFFvVTdnUDYwV2hXZVY1ZmkwTDgvSFRXZ0tqdFlz?=
 =?utf-8?B?WGVhUEU2bkRlNjJXeW9IMjJQVGFicDl5ekJneEpId3RmVlpxVzlTUWlYOHBk?=
 =?utf-8?B?RGlYam41QmJqNE5wS0paQTE4R2RjRU9DUTM3NzB2alRmc1Y0WTF6eFVvS21o?=
 =?utf-8?B?MEpOZExLcW9xWHNxNFBNZGY0dXBhV0JpSGpJSTREMjhEWmdYelExWEhnSHVM?=
 =?utf-8?B?YVZlaTdIbUsyWTFKWjZ1WEdwU091U2tLdFBabFBSZ3BQRGhuOEhudFdlVTVr?=
 =?utf-8?B?cm1STUtRNXJpYmkxakZjR0N2bmwydk1QQkVhYlhnZGk5WWp6NWNMY1RScVdJ?=
 =?utf-8?B?WUZ6cjB0dW1UZmRzYThnQ2dKUnNnWFFFNURvUGZsbHBoTkJKQWlkOWlzQ1NV?=
 =?utf-8?B?WXkramVvdEZSK1o2Yjh0VXNFRmxDTmpyTUhmYmFnSndKd2NZaGZqVjhFWEQ5?=
 =?utf-8?B?Qzl0ZUsvOEovRFN5REduaFVNM0d6dUZrREo0SlBFTlZMQnZLSEU3SXN6blFC?=
 =?utf-8?B?YW53MkJiK0xHOVFsUzRlYVpCZ0FlK2p1RnFRV1FiWlN0NFV4SDJ6TG12OVFR?=
 =?utf-8?B?VFJheGdBWEE1b3hWUlJoeHF3SEpQMnRoMlVDckdsTDViZGpHVnpOREdiVjlm?=
 =?utf-8?B?ejF1V2QvQ01pVk1WaFpSR0grdFVwb1hhNmJ1WnEyODN0Wi9zbEkzNjUvajh4?=
 =?utf-8?B?dmljTURDY0Eyd2czMDExRnZhNlNDbmx6VVVGUmFEd0Mxbk95WHRFMlNyTWF0?=
 =?utf-8?B?V2U3dFpyREk5QVR6U2FySTJvTlFKUFBCMkVNcDVmM0tFUk5uaW9qWXdUbmNT?=
 =?utf-8?B?Y2ZqcXFPRXZBS2E0cDBJZlZ6U2RaSUN2L0JYTlI5bldzT1c4QkNoQTR2NkRW?=
 =?utf-8?B?ZzNUN1RONTB2d25JTGpzZEVEZzVuNVpUS256SXlNeUNjVHB2RWZjNzFrMDhS?=
 =?utf-8?B?aGFWa2hwRERUcEl3bmcvRXBSNU1ld1dVcjIzSlB1OTZybXJYWFI3aHFTZDhN?=
 =?utf-8?B?V1NZT21UZ2pMN2dxa3BnaVdFMTBPOVdXY0NvRWE3VXVMWGFCY1kxMlN2M3pk?=
 =?utf-8?B?ellXYnZQZFFEb3pKSG1QL2pGaUk2UU1oa1R0cFEvYkdLUlE3S1MrM0RtK3lU?=
 =?utf-8?B?cUxSSS9lenR0K2FKU0tud3BsSjBjN0hhMU9rNTRSTnV5ZzliVjBVTWk4Ymdm?=
 =?utf-8?B?ZiszSmx4a3ZVRTJMY0J0VUFDOWwyRnZmQjdYK2IwTGVHY2dod2RZQ1hSUXNh?=
 =?utf-8?B?SW9QTjkvKzZyWUJTVXNMcGVaQ1k1MVkvTm9wcERKeFBRYjZJZGZ6QXppbFQz?=
 =?utf-8?B?Q01ySnpvendqcE1iMEw0WkN1KzFPTlQ5VmF2ZG9vWjlFWmJyenN3b3NpK2Fa?=
 =?utf-8?B?cjRLWFFkeU9kRkhFK0RvbXYzTmc5S1VneXNLQWh4UWtpa3lqQXdRVCtKcnB3?=
 =?utf-8?B?MVFCSHZqdnBIQVlFZEJQenpVaExvM2ZQL08wYURFeGpNR0ZBY1ZaWlQvVnZq?=
 =?utf-8?B?MDBBTU5VcndwbDFqSXVMNmlxeklpcGF1cTJWSkRQRHVEeXR6emtXMUpNTDVC?=
 =?utf-8?B?NVA0U1N1VXd4V0pMalUxYjloWUR5SUYrcEljYWFCQnhNQWlHdmJqd0txU3hy?=
 =?utf-8?B?UmlyQjl3Q0NhZ09NQmRRSnZPVWVBU1JLYWtNUmluYmx6YnhIWkNKeC95N0gx?=
 =?utf-8?B?bEw0S0lSZG1oNFhWaW12QXVkbmczcCsrNjZjY1BZVUNUQ0F3VkVUMUp2VHRU?=
 =?utf-8?B?VTFHdC9iM2c4TXBnTm1XUDlaelF6aVdVRGNhV0Y1dGhlZkQ5eXRlZ3dha3VU?=
 =?utf-8?B?ekRlUksvY1Z0V3BLeHpDR0lWVXFpRnlKcElGWGRHajVvWHd2WVM5NDdnM1pX?=
 =?utf-8?B?K0IvQjVRSUxYUXUxVnlhQmxGK3dhTGNST3VOcEgybjVyWWEzeHFaYkxVRlo4?=
 =?utf-8?B?cHltNld2dnUwODgyMGZtSnVtM1BaZC9lTy9keWx3eWdPZ3NvRHVOV1JHTk1v?=
 =?utf-8?B?aUxzQi9iL2ZNRVRCSkZnMWxhU2RqYkdtZ1Fic1JBZTRUVVBhZHhsWXNkM2M3?=
 =?utf-8?Q?2jF7s44EowCQ065M=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <75A6B285DA6C4E48B43B2EFC92A85EBE@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: V42ybTxT96mzTUhW9V4KkYyoaY/PsZDv3O2jxEGxUr5YaDGgyQ7ONoxjPmD4TKaGgVPly2hTMfPB2xmS6Aq4pbbfacV9sAP4AQVp6I3lp+oVZjR8jMg5vgfmc5YA6D4kktdn2WuhRcnkrYGFJ99T0GR5wB/uekf/VCSHw60RKVvxgKYI7mDNlQoOJTpa92dSUKzGKXZqHKoDjHjuD46JM4DOC7C0xx+9S7dgEeVLNJ6jTjwbnM4aBMPwuFZ694JqYubz8R5WaoXmjcAQnczRsFNwuOaXhdGDDG+/v5HP33jRTcUEBQl161i2tNPlvWr7ZJs9kkCQbF+/ChGp+flVHA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 747cb680-1ba1-4979-68bb-08df5d326215
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 18:11:48.4927
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: P7kLViCEKAx1+AjxqwOSCQj1FKK1o9VmeKzjvguHavxaOe148urX0N7BgXGu+Od//kNjk+1st8MmJ7gmpmzY+aLd1zbuYoim7MDdiLic3fw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB8857
X-OriginatorOrg: intel.com

T24gVGh1LCAyMDI2LTEyLTE3IGF0IDIwOjMzICswMDAwLCBSb2JpbiBNdXJwaHkgd3JvdGU6DQo+
IE9uIDIwMjYtMTItMTcgNjo0MCBwbSwgQmpvcm4gSGVsZ2FhcyB3cm90ZToNCj4gPiBbK2NjIG90
aGVyIFAyUERNQSBhbmQgRE1BIG1hcHBpbmcgZm9sa3NdDQo+IA0KPiBUaGFua3MgQmpvcm4uDQo+
IA0KPiA+IE9uIFdlZCwgRGVjIDE2LCAyMDI2IGF0IDA5OjU4OjQwUE0gKzAwMDAsIFN0dWFydCBT
dW1tZXJzIHdyb3RlOg0KPiA+ID4gUENJX1AyUERNQV9NQVBfQlVTX0FERFIgbWFwcGluZ3MgdXNl
IHRoZSBwcm92aWRlcidzIGJ1cyBhZGRyZXNzDQo+ID4gPiBkaXJlY3RseSwNCj4gPiA+IHdpdGgg
bm8gSU9WQSBhbGxvY2F0aW9uIG9yIGRtYV9jYXBhYmxlKCkgY2hlY2suIEEgY2xpZW50IHdpdGgg
YQ0KPiA+ID4gRE1BIG1hc2sNCj4gPiA+IG5hcnJvd2VyIHRoYW4gdGhlIHByb3ZpZGVyJ3MgQkFS
IGJ1cyBhZGRyZXNzIGlzIGhhbmRlZCBhbiBhZGRyZXNzDQo+ID4gPiBpdCBjYW5ub3QNCj4gPiA+
IHJlYWNoLCBhbmQgc2lsZW50bHkgdHJ1bmNhdGVzIGl0Lg0KPiA+ID4gDQo+ID4gPiBSZXR1cm4g
RE1BX01BUFBJTkdfRVJST1IgaWYgdGhlIGNsaWVudCBjYW4ndCBzdXBwb3J0IHRoZSBhZGRyZXNz
DQo+ID4gPiB3aWR0aA0KPiA+ID4gcmVxdWVzdGVkLg0KPiANCj4gVGhlIGdlbmVyYWwgcHJpbmNp
cGxlIHNlZW1zIHNvdW5kLCBob3dldmVyIEknbSBub3Qgc3VyZSB3aGF0IHRoZQ0KPiBjdXJyZW50
IA0KPiBleHBlY3RhdGlvbnMgYXJlIFdSVCB3aGV0aGVyIGRldmljZXMgd2l0aCBzaWduaWZpY2Fu
dCBETUEgbGltaXRhdGlvbnMNCj4gYXJlIGV4cGVjdGVkIHRvIGJlIHN1cHBvcnRlZCBmb3IgUDJQ
IGF0IGFsbC4uLg0KDQpZZWFoIEkgdGhpbmsgZ2VuZXJhbGx5IHRoaXMgc2hvdWxkIGJlIHRydWUu
IE91ciBkZXZpY2UgaXMgYSBiaXQNCnVub3J0aG9kb3ggaW4gdGhhdCB3ZSBoYXZlIGhhbGYgb2Yg
dGhlIGRldmljZSB0aGF0IHN1cHBvcnRzIDUyLWJpdCBQQQ0KYW5kIHRoZSBvdGhlciBoYWxmIHRo
YXQgc3VwcG9ydHMgb25seSA0Ni1iaXQgUEEuIFdlIGhhdmUgZGVwbG95bWVudHMNCnBsYW5uZWQg
dG8gdGFrZSBhZHZhbnRhZ2Ugb2YgYm90aCBvZiB0aGVzZSBhbmQgd2Ugd2FudCB0byBtYWtlIHN1
cmUNCmxhcmdlciBhZGRyZXNzZXMgYXJlbid0IGdvaW5nIHRvIHRoZSA0Ni1iaXQgY2FwYWJsZSBo
YWxmLg0KDQpUaGUgcHJpb3IgcGF0Y2ggaW4gdGhpcyBzZXJpZXMgaGFzIHRoZSBkZXZpY2UtbGV2
ZWwgZGV0YWlscyB3ZSdyZQ0KYWRkaW5nIHRvIGVuZm9yY2UgdGhpcy4gT25lIHRoaW5nIHdlJ3Jl
IGRvaW5nIGlzIHJlbHlpbmcgb24gdGhlIElPTU1VDQp0byBkbyB0aGUgdHJhbnNsYXRpb24gZm9y
IHVzIHdoZW4gdGhlIElPTU1VIGlzIGVuYWJsZWQgaW4gdGhlIGtlcm5lbC4NCkJ1dCB0aGVyZSBp
cyBhIHAycCBjYXNlIGhlcmUgd2hlcmUgdGhlIGFkZHJlc3NlcyB3aWxsIGp1c3QgZ2V0DQpmb3J3
YXJkZWQgYXMtaXMgd2l0aG91dCB0cmFuc2xhdGlvbi4gVGhhdCB3YXMgd2hhdCBwcm9tcHRlZCB0
aGlzDQpwYXRjaC7CoA0KDQpJJ20gYWxzbyB3b3JraW5nIGFyb3VuZCB0aGF0IGluIHRoZSBkZXZp
Y2Ugc2lkZSBpbiB0aGF0IHByaW9yIHBhdGNoLA0KYnV0IHdhbnRlZCB0byBnZXQgZmVlZGJhY2sg
aGVyZSBhbHNvIHRvIHNlZSBpZiB0aGlzIHdhcyBzb21ldGhpbmcgd2UNCmNvdWxkIG1ha2UgYSBs
aXR0bGUgbW9yZSBjb21tb24uDQoNCkJ1dCB5ZWFoIGhhcHB5IHRvIGRpc2N1c3MgYW55IHN1Z2dl
c3Rpb25zIGFyb3VuZCB0aGlzLg0KDQpUaGFua3MsDQpTdHVhcnQNCg0KPiANCj4gWy4uLl0NCj4g
PiA+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2xpbnV4L3BjaS1wMnBkbWEuaCBiL2luY2x1ZGUvbGlu
dXgvcGNpLQ0KPiA+ID4gcDJwZG1hLmgNCj4gPiA+IGluZGV4IDg3M2RlMjBhMjI0Ny4uOTQyNjc0
ZDljMDU4IDEwMDY0NA0KPiA+ID4gLS0tIGEvaW5jbHVkZS9saW51eC9wY2ktcDJwZG1hLmgNCj4g
PiA+ICsrKyBiL2luY2x1ZGUvbGludXgvcGNpLXAycGRtYS5oDQo+ID4gPiBAQCAtMjAyLDE0ICsy
MDIsMjkgQEAgcGNpX3AycGRtYV9zdGF0ZShzdHJ1Y3QNCj4gPiA+IHBjaV9wMnBkbWFfbWFwX3N0
YXRlICpzdGF0ZSwgc3RydWN0IGRldmljZSAqZGV2LA0KPiA+ID4gwqDCoCAqIHBjaV9wMnBkbWFf
YnVzX2FkZHJfbWFwIC0gVHJhbnNsYXRlIGEgcGh5c2ljYWwgYWRkcmVzcyB0byBhDQo+ID4gPiBi
dXMgYWRkcmVzcw0KPiA+ID4gwqDCoCAqwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgIGZvciBhIFBDSV9QMlBETUFfTUFQX0JVU19BRERSDQo+ID4gPiB0cmFu
c2Zlci4NCj4gPiA+IMKgwqAgKiBAcHJvdmlkZXI6wqBQMlAgcHJvdmlkZXIgc3RydWN0dXJlDQo+
ID4gPiArICogQGRldjrCoMKgwqDCoMKgwqDCoGNsaWVudCBkZXZpY2UgcGVyZm9ybWluZyB0aGUg
RE1BDQo+ID4gPiDCoMKgICogQHBhZGRyOsKgwqDCoMKgcGh5c2ljYWwgYWRkcmVzcyB0byBtYXAN
Cj4gPiA+ICsgKiBAc2l6ZTrCoMKgwqDCoMKgwqBsZW5ndGggb2YgdGhlIHJhbmdlDQo+ID4gPiDC
oMKgICoNCj4gPiA+IMKgwqAgKiBNYXAgYSBwaHlzaWNhbGx5IGNvbnRpZ3VvdXMgUENJX1AyUERN
QV9NQVBfQlVTX0FERFINCj4gPiA+IHRyYW5zZmVyLg0KPiA+ID4gKyAqDQo+ID4gPiArICogU3Vj
aCBhIHRyYW5zZmVyIGJ5cGFzc2VzIElPVkEgYWxsb2NhdGlvbiBhbmQgRE1BIGFkZHJlc3MNCj4g
PiA+IHRyYW5zbGF0aW9uLCBzbw0KPiA+ID4gKyAqIG5vdGhpbmcgZWxzZSBlbnN1cmVzIHRoYXQg
dGhlIHByb3ZpZGVyJ3MgYnVzIGFkZHJlc3MgZml0cw0KPiA+ID4gd2l0aGluIHRoZQ0KPiA+ID4g
KyAqIGNsaWVudCdzIERNQSBtYXNrLg0KPiA+ID4gKyAqDQo+ID4gPiArICogUmV0dXJuOiB0aGUg
YnVzIGFkZHJlc3MsIG9yICVETUFfTUFQUElOR19FUlJPUiBpZiBAZGV2IGNhbm5vdA0KPiA+ID4g
cmVhY2ggaXQuDQo+ID4gPiDCoMKgICovDQo+ID4gPiDCoCBzdGF0aWMgaW5saW5lIGRtYV9hZGRy
X3QNCj4gPiA+IC1wY2lfcDJwZG1hX2J1c19hZGRyX21hcChzdHJ1Y3QgcDJwZG1hX3Byb3ZpZGVy
ICpwcm92aWRlciwNCj4gPiA+IHBoeXNfYWRkcl90IHBhZGRyKQ0KPiA+ID4gK3BjaV9wMnBkbWFf
YnVzX2FkZHJfbWFwKHN0cnVjdCBwMnBkbWFfcHJvdmlkZXIgKnByb3ZpZGVyLCBzdHJ1Y3QNCj4g
PiA+IGRldmljZSAqZGV2LA0KPiA+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqBwaHlzX2FkZHJfdCBwYWRkciwgc2l6ZV90IHNpemUpDQo+ID4gPiDCoCB7
DQo+ID4gPiAtwqDCoMKgwqDCoMKgwqByZXR1cm4gcGFkZHIgKyBwcm92aWRlci0+YnVzX29mZnNl
dDsNCj4gPiA+ICvCoMKgwqDCoMKgwqDCoGRtYV9hZGRyX3QgYWRkciA9IHBhZGRyICsgcHJvdmlk
ZXItPmJ1c19vZmZzZXQ7DQo+ID4gPiArDQo+ID4gPiArwqDCoMKgwqDCoMKgwqBpZiAoYWRkciAr
IHNpemUgLSAxID4gbWluX25vdF96ZXJvKGRtYV9nZXRfbWFzayhkZXYpLA0KPiA+ID4gK8KgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqAgZGV2LT5idXNfZG1hX2xpbWl0KSkNCj4gDQo+IEZvciBQQ0ks
IGJ1c19kbWFfbGltaXQgYWxtb3N0IGFsd2F5cyByZXByZXNlbnRzIGEgY29uc3RyYWludCBvZiBo
b3cNCj4gdGhlIA0KPiBob3N0IGJyaWRnZSBpcyB3aXJlZCB0byB0aGUgdXBzdHJlYW0gc3lzdGVt
IGludGVyY29ubmVjdCBiZXlvbmQ7IEkNCj4gZG9uJ3QgDQo+IGJlbGlldmUgUENJIGJyaWRnZXMg
YXJlIGFsbG93ZWQgdG8gdHJ1bmNhdGUgYWRkcmVzc2VzICp3aXRoaW4qIGEgDQo+IGhpZXJhcmNo
eSBzbyBJIHdvdWxkbid0IHRoaW5rIGl0IGFwcGxpZXMgaGVyZS4NCj4gDQo+IFRoYW5rcywNCj4g
Um9iaW4uDQo+IA0KPiA+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoHJldHVybiBE
TUFfTUFQUElOR19FUlJPUjsNCj4gPiA+ICsNCj4gPiA+ICvCoMKgwqDCoMKgwqDCoHJldHVybiBh
ZGRyOw0KPiA+ID4gwqAgfQ0KPiA+ID4gwqAgDQo+ID4gPiDCoCAjZW5kaWYgLyogX0xJTlVYX1BD
SV9QMlBfSCAqLw0KDQo=
