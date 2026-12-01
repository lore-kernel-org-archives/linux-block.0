Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796133723;
	b=wVRePoujQ+/uevEgXtK26UZb4RH1KMBrYRFKw920LDxbmPS20SLdfpD3Iz/uZoHkg2mZ
	 jyPOt0ra6/54gMK/YlZ2i9ZXlznmj7R2+YMoaCoBSaTfXgmpmM90JeLGDPVj+xrnPVTd1
	 iEQwF+LohNyCqsIjqLowZIvQGm1nUmC6+yX9Ufg0J3owdfrUmcxt6Qqrz55D0+qvIDCM1
	 XSaBLoDSNPi8B1bxV8ZDzPMcYodp0KSR+ttchCFz+Qgbdr4Gp/EVLqIMGa5MB0LQPC77u
	 V+1URYvxVONkVQKqGvA786gDx5XvBSDFX92+7gXnHaxwGjIikljuAU1JzvN91SmKktA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133723;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=1nmwOxoCMFSPkXmYfwqalSOQQUrsddqjwjUjZJQ2KKU=;
	b=GajoHViRWMeurCLmGyAZYAjqrC7qZxlh/hHFH86fgD/srIJiJPdCm7WQXdq4pnEqh6xD
	 rf5l8afhbYX18QmPgSTrNn7q3izZqd+gx9mLdxAdFuQSM6kXBB1UoDPWZtoZ5x8f25eBm
	 UaqNDspI/aDIl4L/0XwqjWDcfhhAgjeGSq/PzcdaTaegQwqr2hCr3VJDVYtHYJVKK06JW
	 Luv8RWV2TXNoq+cvYzY3qzHkgMLr4yVxVYtHv7AxLf/3DntGGDfmh+ExnA84ifLOcY5jE
	 JnQJ5ZceG8vQD9djU0+7tdbiIJrjbfiQnAVWoxppXE0h1K4NKK/AOfv4khhRNsFXk5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=IElhI+rx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.14
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19012014.outbound.protection.outlook.com [52.103.23.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3AB9606A31A
	for <linux-block@vger.kernel.org>; Tue,  1 Dec 2026 14:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3AB9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=IElhI+rx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HYwi0DHziIlSpTb3IZR08jeJFTMIgWWvJn97i5ROvYuOQ9AdoTN+P5OepLcBqPofndWhdCnK2sGBQDaTT2RDcujyqqeN948N5CqM6bOnnkQHPRlbwDS06aeh3n8+rgEKOD208qWGOq9eAQlaCYlGv7kITZETzBPT9fzfCw3kmfMnD8Lma7LGrTv4Frln5MtrinX0bDNsuthIJlUmoQ2YchwUOcx6E4dH552PK5GR3cnJmINxKFHBEi3Qq9bqzh9pX2KnoEQgBsHZHvliHnMAmwLMnQmZIRU1+iNKyZ3Z/ExDTH5z1oURNnS4KzUPOLstp1ca4oZzbYiVoq6yb876Bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=1nmwOxoCMFSPkXmYfwqalSOQQUrsddqjwjUjZJQ2KKU=;
 b=WpM4okWqbinFew4kK46wIk5G6u/XuQRY4HoQWNZKboP3f5XHNYTSUoc7Dwe4YI+KhW+gu4P4iifsaqBzvA3MNsZtFf245u5y3eePQDmgov2UU4VOEUQmdGUZNdgSgGUkNzMB9bpNWJZQlVwvkMvVdnrVoHoDOyU1/k7pfwiEVpZTrgAysk44NzvnQoWCHFwr8UcIw3fhj93shez1FzdMnCq8lr498T0Dk+PTyHOJ7E+AG570nHsu+W8WEsU6SfHJeQTOGABk1ZK1iNpvfSW2TEzPUB41JqiDPVTUTSD35AlKGrwuXINA3jjWgVn4sILzXjt8DUqod2v2kOZO8dDKIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1nmwOxoCMFSPkXmYfwqalSOQQUrsddqjwjUjZJQ2KKU=;
 b=IElhI+rxnH8rl3IpxDlWJ3wlgCYRxdJzj0hxN+z5gWbHVobLHX8AESwzPiuUH9m/nlgcxn+Kzd68mATQa2dJocptKWeX+S+KugnXERpaK8cuPKakfj4T1VfuoRL2Ikvca+h78h7MnVvC5b56RPeQGBk+BIU1INTUX706oJUUFAyDdQtJikMPy+rS0DKR7uvtyGPKTUZ1ibqMA12fwVkQhp2jwmnhsZRQc5p858+dkszBGVR8YlL7EhaXnU1wl0KKVaqfW5vYhkFtfYjHbwlHFOl4Y55QrlX/HMRxvNd3aDYadQAF3erSxd+mDcl7PPH13CfKKKg9eAJ4gFCiIUuQRQ==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by FT1PR05MB999163.namprd05.prod.outlook.com (2603:10b6:170:13::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 14:02:00 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 14:02:00 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: "axboe@kernel.dk" <axboe@kernel.dk>
CC: "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>, Damien Le
 Moal <dlemoal@kernel.org>
Subject: [PATCH v4 0/4] null_blk: validate configfs values before power-on
Thread-Topic: [PATCH v4 0/4] null_blk: validate configfs values before
 power-on
Thread-Index: AQHdgZyIqv7PzrNZEkCBdHSjSXUoKw==
Date: Tue, 1 Dec 2026 14:01:59 +0000
Message-ID: <20261201140157.345892-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|FT1PR05MB999163:EE_
x-ms-office365-filtering-correlation-id: 416ccde3-dbc9-40c7-3f44-08df4fb3ab34
x-microsoft-antispam:
 BCL:0;ARA:14566002|15080799012|38102599003|24121999003|22091999003|31061999003|8062599012|19110799012|4140399003|8060799015|12121999013|5062599005|24021099003|25010399006|440099028|4302099013|3412199025|102099032|1602099012|10035399007|52005399003|40105399003|26121999007;
x-microsoft-antispam-message-info:
 =?utf-8?B?L253cm42eThKYUFKR2Vkc0Z3c3psTVRRK1pQMlpYeHVERDRVVW1GMHdYREw1?=
 =?utf-8?B?RGZyd29iWmZ6TTFSckdCTVZnUVFZY3FHbkZrTi9BVmVuN1BnZkRNenJQVE9o?=
 =?utf-8?B?N1ZPV2V6bkxIb29VeUxkdWdjeEN5YTc1SVFGelhpZzNiRGVJQUxHOTczZW5W?=
 =?utf-8?B?SXRNR3liOS9kMWpUam9KNytZNjJjcG9HWFNuWk5rZlQwaXFJMlVkUngvcVBN?=
 =?utf-8?B?a0N4ekNCUE9HODBKc2hmU01OdFc2QlRuNUY0UWV0VUJhejdON3N2NEVyaUhD?=
 =?utf-8?B?cXd6ZmxHSzR5cDhTdFRBMmJGY1VZRS9wRndFRm9mejRrdk8zZFFBeVdzbDRD?=
 =?utf-8?B?Wk1qNFFtWGxJUDU1VG9mWE5TWUU2SVl2Q1E1R0c5VkdsT2RYRk1pTTZQYWRC?=
 =?utf-8?B?RnViN0RacjlSa0M2TU1HK1lpM21KMFNtVWRFT3RrSDFwOHV5ajFEaGJVRldr?=
 =?utf-8?B?NCtQVHJOU0lxODBvUmVvaVJ3NUhNTlB6a25tbStlZFA0SE9wRWhQdTkwTWMv?=
 =?utf-8?B?WWk2NGZFc2s3VmxKaWtXRDBHVkdvK2RPVkYxTkR5YVNnWmhpUXJYcU9HS3NB?=
 =?utf-8?B?NnJObFZ4dU12Y3RNb013R25oYlJ0L0FjQWpITWR0L2NDU2pKdVJoL21lVmxH?=
 =?utf-8?B?T3lKMGFUdDNITGJZWHAyY05KbFNSYzdMOVNUMk01VkJJSUVocDJwSHNzSlBv?=
 =?utf-8?B?Vm8zbjQwSzZ5NDhqaUNKSVVuNU4xWitjTHhuQXZuanZwRGRMbm1WNnNNcnJQ?=
 =?utf-8?B?dlByTnpOOXNQTUV5cFVyZUw0N3MvS01rR3RCV2JCSUNPZllFKzJYRlFiU1dI?=
 =?utf-8?B?TXNibWRzcERXTTlzaEMvbHA3d0kzNEhhSjZoMzRMRVFPZlltd1JZWjNZazNQ?=
 =?utf-8?B?SHU0ZXh4dmxQcWE4c2hQQmg5MHR4K0RKTzBqOGVJNE53VllRaStYTHlWaUtE?=
 =?utf-8?B?c0NMZW1WRWhuYXJpNjBRSXc4RGZVMDdjek5veWxtMUZ0SDBJQnNRT0VYVUVB?=
 =?utf-8?B?TzBFUFVVQWVLT1hqQ3Z5RjJ6M2x4ZWJkMDZpaG83cTJmZkxxOWdtMnFNWmRT?=
 =?utf-8?B?TVJvcWdUcUVtRm5ZR3FnRDJtcjlpT1ZvWm9OYWFMZDIydVhRSkgrMjhMOUF5?=
 =?utf-8?B?MzEvRjN5eHhUbWtaMW5veHpmSmJ3VEs0Y09sQWVYQW5Sd3FvV0Ntc0xMeHFL?=
 =?utf-8?B?d0d1TGFHYjhtT2FTdFNPV0szMktrZk8yQTJySVFmZk9iOVl1cTF5cXl3WnZN?=
 =?utf-8?B?Z2FldHgvK0RSNHhZRW9wck1MUDd4RDJnLzdJV0JtaHQ5aFJ5cHIvc3JVdldj?=
 =?utf-8?B?WTV0T1lmM0lBVE5SOVIrcW1wbE1XRklabVE1K3Yxdjh6YndlUlMweTRMOXhV?=
 =?utf-8?B?T1k3RUkwMzRKQnR0U2NyM2pWVUlzbVlmd0pORTQ2bW9RNHpBRGlQaE5YdWpv?=
 =?utf-8?B?NW85TElhT2VqTkUxQk1PVnRwcFNxM1ZRMi9DTjVJNHVBWG1ZSmtHRUtpbnVi?=
 =?utf-8?B?TURiRDRxMG8vVWd3Y3RXOVRLQ3pJV0Q5SHFNZ1ZyUVR0QW1JTjVqQkY5WGo5?=
 =?utf-8?Q?NEobAUcRMFjH6y6l1NKRERZaU=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ZTE0SHN0TktrOTd6WndXZGljKytNY2ZrSGZia1RSVXNrTDZCeERWMnRYZ0dW?=
 =?utf-8?B?WFBsdlBYSkJGRnBsTUFLVE9JOStTQlREL0MzTjVmNWQ5UTYwZ1hJV2RGZk84?=
 =?utf-8?B?bTZVWUFWMlBHM3FDUG95QU9nUmg3b2pwcUxwQis2bWxKVTNGVUxzdTFqcXJD?=
 =?utf-8?B?Vkhhc2pVNjJjYXg1TUlKU2lXbGFjT1kvTUlFeHlFU0xCM3dNL1BNNmJYWWVE?=
 =?utf-8?B?WG1OcVVOVy9NSTZKVEtjTmU0TDdaeXBqZDQ1OVJJQ211RGFsVlRNcGdDYmdk?=
 =?utf-8?B?bWxkSGI4UGQ4dVQ4NURSQTN0RWMrYVRhZi9ZWk0yLzBxbTMzQ3VrS1duejVw?=
 =?utf-8?B?VmZNcmMrcUtxcHB4Y2RINmxyWUY2RlFlWTRiL1dmQTJ0ZWlrNWFmRjlyYzNk?=
 =?utf-8?B?Zk41STArQTJ4MG5YaXFHZUNLMmo5eCsyVWhIUmZNQ25KY2o1My9mUjlmK3h1?=
 =?utf-8?B?UHNCeGVQbnIxQlprcDNSOGQvSGdZU2pRMTVva01ISHh2VmUyT3NBTnh0bm9v?=
 =?utf-8?B?eGtqb2Z0eXJISUhFSkZHM01uaW56VU5WSE1hWE5PK2RudFViNS95cFVDMGMx?=
 =?utf-8?B?WUZNSHRraU5UQ2hvL0R4blEzNVkraHRYOWtOdUZEeDRuYzFYY3NNZkpSTFFl?=
 =?utf-8?B?MTNWK2FuL0J4QUd0cTJsZUI5NFAvaG9Tb2NYUk9OQ2JiQXFocy9wRXlweE5k?=
 =?utf-8?B?L3RlU0JTeGNENWw3NkVXNi90YzlMZHV5MDhMNGJZb1A3WFc4RUJRZFI2WENT?=
 =?utf-8?B?VXpvcWJ4aUkrZUdGRkFLSW4vRFFBaEMvcjRRUHRKNGg5VEQwVFVudEtUZzYz?=
 =?utf-8?B?dkd4ckloRDZ4aGw3TE5WNE5QSEVya3VoMEFQRDdNQTVnVnBiN3Y2S3JyMWor?=
 =?utf-8?B?N1ZFRkFTczkyMW9ZNVB5TkdxQ2lyWFNzRU5lY240bFJOMmpoczdNSnlaOE9o?=
 =?utf-8?B?VXBuZWhNdWFLM2RPRTFMWVdiNmVaTTIzc0ZqenVMLy9rUm5iQnVwN3VkMWR1?=
 =?utf-8?B?cG1sREI3NnAyWE9QQ2xKWVlwOVVybTl5RlpxcjBzOE1BL1R0QVg5S1dZU3Ri?=
 =?utf-8?B?eFJJUDlOUjhaSzV0QUhGZUVFa0ZyaUM2NUdiUjB2NHhzOUdZS3VBa28wbWlX?=
 =?utf-8?B?OWROYkpTYW5TOTR6YXRYUjEyb0NFQnR2MVE0MzRFemd2aklqMjNjVHloRitm?=
 =?utf-8?B?b1E3Vi82TnVRSFFsNU4vcjJJc1hUc2kzeTlZUzZUL1RQMXl4aFhiRThaQTJK?=
 =?utf-8?B?NzVDQzlhcS9nNjlaTGY2aytYYk56YXRnY1RQeHQ3QVU5akdXbkp0cVRHdm1K?=
 =?utf-8?B?K2tycE9pc2NIeHdzcEJRUVl6K3B5S0V6RHlvMHJWVk9UbzZrbXFYclgvVzRR?=
 =?utf-8?B?NXF4UFByOWpaQ0FDWmN4VTE3U1ljNnVOZ1dxalpLTlFPZWkxQ0tpd2prVDZx?=
 =?utf-8?B?Y3FhRkJkVVU0aHZyOE5uS09TR0xETkE5WDU5OEhHcHBEOHE0d0M5MDZwZy95?=
 =?utf-8?B?UWdxYS9kR21pR2Mzd2ZRM3lzMEtaaXJGVXFqZU9hUXlsNG9FL1FPcDRweFQv?=
 =?utf-8?B?alZpb1kwNnNjUndSTW5VaVhyTDlhcnpNbnZVT0dmVzRFRlJFMWdMYk4rd0lK?=
 =?utf-8?B?djJkRjZDc0RPMFBTbVVGbVZ2V2pSZDZ3V1dyT3NhUlhVVmZ6OXBad2tLSHpH?=
 =?utf-8?B?RVBrZGx4TG1LVnFRWFc3NzRnZFI4SlV1UUdkaFNIM0pWdWY5YU9vazFhMzU2?=
 =?utf-8?B?MGZLdnNUbkV1T29FaHArRFZ1bk9JbWhnSXUyWGkya2hqRUZ2VU9mM0pzby8z?=
 =?utf-8?Q?BPkAIpMR1QJrcS2wmWAiletK4vUajFUoz3Cbw=3D?=
Content-Type: text/plain; charset="utf-8"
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN6PR05MB3281.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 416ccde3-dbc9-40c7-3f44-08df4fb3ab34
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 14:01:59.9366
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR05MB999163

VGhpcyBzZXJpZXMgZml4ZXMgdGhyZWUgYnVncyBmb3VuZCB3aGlsZSBmdXp6aW5nIG51bGxfYmxr
J3MgY29uZmlnZnMKaW50ZXJmYWNlLiBTZXR0aW5nIHNpemUgb3IgaG9tZV9ub2RlIHRvIHRoZSB2
YWx1ZXMgYmVsb3cgYW5kIHdyaXRpbmcgMQp0byBwb3dlciB0cmlnZ2VycyBhIGNyYXNoOgoKICAy
LzQgIHNpemU9Ml40NCBNaUIgd2l0aCB6b25lZD0xIHdyYXBzIHRoZSBieXRlIGNhcGFjaXR5IHRv
IHplcm8uCiAgICAgICBUaGUgcmVzdWx0aW5nIHplcm8gem9uZSBjb3VudCBjYXVzZXMgem9uZV9u
cl9jb252IHRvIHVuZGVyZmxvdy4KICAzLzQgIHNpemU9Ml40MCBNaUIgd2l0aCB6b25lZD0xIGFu
ZCB0aGUgZGVmYXVsdCAyNTYgTWlCIHpvbmUgc2l6ZQogICAgICAgcmVxdWlyZXMgMl4zMiB6b25l
cy4gU3RvcmluZyB0aGlzIGNvdW50IGluIG5yX3pvbmVzIHRydW5jYXRlcwogICAgICAgaXQgdG8g
emVybywgbGVhZGluZyB0byB0aGUgc2FtZSBmYWlsdXJlLgogIDQvNCAgaG9tZV9ub2RlPTIxNDc0
ODM2NDcgaXMgcGFzc2VkIHRvIGt6YWxsb2Nfbm9kZSgpIHdpdGhvdXQKICAgICAgIHZhbGlkYXRp
b24sIGNhdXNpbmcgYW4gb3V0LW9mLWJvdW5kcyBhY2Nlc3MgaW4gU0xVQi4KClBhdGNoIDEvNCBt
b3ZlcyBCTEtfREVWX01BWF9TRUNUT1JTIHRvIDxsaW51eC9ibGtkZXYuaD4gc28gdGhhdCAyLzQg
Y2FuCmNoZWNrIHRoZSBjb25maWd1cmVkIHNpemUgYWdhaW5zdCBpdC4gVGhlIHpvbmUgY291bnQg
b3ZlcmZsb3cgc3RpbGwKb2NjdXJzIHdpdGggb25seSBwYXRjaGVzIDEvNCBhbmQgMi80IGFwcGxp
ZWQuCgpUZXN0aW5nIHVzZWQgeDg2XzY0IHdpdGggS0FTQU4sIENPTkZJR19OVU1BPXksIGEgdHdv
LW5vZGUgUUVNVSBndWVzdCwKb29wcz1wYW5pYyBwYW5pY19vbl93YXJuPTEsIGFuZCBudWxsX2Js
ayBidWlsdCBhcyBhIG1vZHVsZToKLSBUaGUgdW5wYXRjaGVkIG1vZHVsZSBjcmFzaGVzIGZvciBh
bGwgdGhyZWUgY2FzZXMgYWJvdmUuCi0gV2l0aCBvbmx5IDEvNCBhbmQgMi80IGFwcGxpZWQsIHRo
ZSBzaXplPTJeNDAgTWlCIHpvbmVkIGNhc2Ugc3RpbGwKICBjcmFzaGVzLgotIFdpdGggdGhlIGZ1
bGwgc2VyaWVzLCB3cml0aW5nIDEgdG8gcG93ZXIgZmFpbHMgd2l0aCBFSU5WQUwgZm9yIGFsbAog
IHRocmVlIGNhc2VzIGFuZCBsZWF2ZXMgcG93ZXIgYXQgMC4gQ29ycmVjdGluZyB0aGUgdmFsdWUg
YW5kIHJldHJ5aW5nCiAgc3VjY2VlZHMuIFNpemVzIG9mIDJeNDMsIDJeNDQgYW5kIDJeNDQgKyAx
IE1pQiBhbmQgVUxPTkdfTUFYIGFyZQogIHJlamVjdGVkLgotIFZhbGlkIG5vbi16b25lZCBkZXZp
Y2VzIHdlcmUgdGVzdGVkIGF0IDAsIDEgYW5kIDJeNDMgLSAxIE1pQjsKICB2YWxpZCB6b25lZCBk
ZXZpY2VzIHdlcmUgdGVzdGVkIGF0IDI1NiwgMjU3IGFuZCA1MTIgTWlCLiBUZXN0cyBhbHNvCiAg
Y292ZXJlZCBtZW1vcnktYmFja2VkIHJlYWQvd3JpdGUsIHpvbmUgcmVwb3J0cyBhbmQgYSBjb252
ZW50aW9uYWwgem9uZS4KLSBob21lX25vZGUgdmFsdWVzIE5VTUFfTk9fTk9ERSwgMCBhbmQgMSBz
dWNjZWVkLiBWYWx1ZXMgMiwgNjMsIDY0IGFuZAogIDIxNDc0ODM2NDcgYXJlIHJlamVjdGVkIG9u
IHBvd2VyLW9uLgotIEVhY2ggcGF0Y2ggd2FzIGJ1aWxkLXRlc3RlZCB3aXRoIFc9MSBvbiBpMzg2
IGFuZCB4ODZfNjQsIHVzaW5nIEdDQyBhbmQKICBjbGFuZyAxOC4KClNwYXJzZSBOVU1BIG5vZGUg
bnVtYmVyaW5nIGFuZCBvdGhlciBhcmNoaXRlY3R1cmVzIHdlcmUgbm90IHRlc3RlZC4gVGhlCnJl
cHJvZHVjZXJzIGFyZSBhdmFpbGFibGUgb24gcmVxdWVzdC4KCkJMS19ERVZfTUFYX1NFQ1RPUlMg
d2FzIGFkZGVkIGluIHY2LjE0IGJ5IGNvbW1pdCAzZDlhOWU5YTc3YzUgKCJibG9jazoKbGltaXQg
ZGlzayBtYXggc2VjdG9ycyB0byAoTExPTkdfTUFYID4+IDkpIiksIHNvIDEvNCBhbmQgMi80IHdp
bGwgbm90CmFwcGx5IHRvIG9sZGVyIHN0YWJsZSBrZXJuZWxzIGFzIGlzLiBUaGVyZSwgdGhlIHNh
bWUgbGltaXQgY2FuIGJlCndyaXR0ZW4gYXMgTExPTkdfTUFYID4+IFNFQ1RPUl9TSElGVC4KCi0t
LQpDaGFuZ2VzIGluIHY0OgotIDEvNDogVXNlIFNFQ1RPUl9TSElGVCBpbnN0ZWFkIG9mIDkgKERh
bWllbikuCi0gMi80LCAzLzQsIDQvNDogQWRkIFJldmlld2VkLWJ5IGZyb20gRGFtaWVuLiBObyBj
b2RlIGNoYW5nZXMuCi0gUmVydW4gdGhlIHJ1bnRpbWUgdGVzdHMgb24gYSBrZXJuZWwgd2l0aCB0
aGUgc2VyaWVzIGFwcGxpZWQuCgp2MzogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvbGludXgtYmxv
Y2svMjAyNjExMjcxMjU3MzguMTY1NDAxMi0xLXgtcHJvZmVzc29yQG91dGxvb2suY29tLwoKQ2hh
bmdlcyBpbiB2MzoKLSBOZXcgcGF0Y2ggMS80OiBtb3ZlIEJMS19ERVZfTUFYX1NFQ1RPUlMgdG8g
PGxpbnV4L2Jsa2Rldi5oPi4KLSAyLzQ6IENvbXB1dGUgdGhlIHNpemUgaW4gc2VjdG9ycyB3aXRo
IGNoZWNrX211bF9vdmVyZmxvdygpIGFuZCBjb21wYXJlCiAgaXQgYWdhaW5zdCBCTEtfREVWX01B
WF9TRUNUT1JTIGluc3RlYWQgb2YgdXNpbmcgTExPTkdfTUFYIGRpcmVjdGx5CiAgKERhbWllbiku
IFRoaXMgYWxzbyBhdm9pZHMgdGhlIGNsYW5nCiAgLVd0YXV0b2xvZ2ljYWwtY29uc3RhbnQtb3V0
LW9mLXJhbmdlLWNvbXBhcmUgd2FybmluZyBvbiAzMi1iaXQgdGhhdAogIHRoZSBrZXJuZWwgdGVz
dCByb2JvdCByZXBvcnRlZDoKICBodHRwczovL2xvcmUua2VybmVsLm9yZy9vZS1rYnVpbGQtYWxs
LzIwMjYxMTI3MDA0NjM2Llp3NmJ1OURrLWxrcEBpbnRlbC5jb20vCi0gMi80OiBFeHBsYWluIGlu
IHRoZSBjb21taXQgbWVzc2FnZSB3aHkgY2hlY2tpbmcgb25seSBmb3IgdGhlIHdyYXAgaXMKICBu
b3QgZW5vdWdoLgotIDMvNDogVXNlIHVuc2lnbmVkIGxvbmcgbG9uZyBpbnN0ZWFkIG9mIHNlY3Rv
cl90IGZvciB0aGUgem9uZSBjb3VudAogIChEYW1pZW4pLgotIDQvNDogTm8gY2hhbmdlcy4KCnYy
OiBodHRwczovL2xvcmUua2VybmVsLm9yZy9saW51eC1ibG9jay8yMDI2MTEyNjA3NDc0OC4xMDc2
Nzc0LTEteC1wcm9mZXNzb3JAb3V0bG9vay5jb20vCgpDaGFuZ2VzIGluIHYyOgotIEFkZCB0aGUg
bWlzc2luZyBTaWduZWQtb2ZmLWJ5IHRhZ3MuCi0gU3RhdGUgaW4gZWFjaCBjb21taXQgbWVzc2Fn
ZSB0aGF0IHRoZSBidWcgd2FzIGZvdW5kIGJ5IGEgZnV6emVyLgotIE5vIGNvZGUgY2hhbmdlcy4K
CnYxOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9saW51eC1ibG9jay8yMDI2MTEyNjA2MzQwNC4x
MDUxMDYxLTEteC1wcm9mZXNzb3JAb3V0bG9vay5jb20vCgpZaW5namllIFdhbmcgKDQpOgogIGJs
b2NrOiBtb3ZlIEJMS19ERVZfTUFYX1NFQ1RPUlMgdG8gPGxpbnV4L2Jsa2Rldi5oPgogIG51bGxf
YmxrOiByZWplY3QgZGV2aWNlIHNpemUgb3ZlcmZsb3cKICBudWxsX2JsazogcmVqZWN0IHpvbmUg
Y291bnRzIHRoYXQgb3ZlcmZsb3cgdW5zaWduZWQgaW50CiAgbnVsbF9ibGs6IHZhbGlkYXRlIHRo
ZSBjb25maWdmcyBob21lX25vZGUgYXR0cmlidXRlCgogYmxvY2svYmxrLmggICAgICAgICAgICAg
ICAgICAgIHwgIDEgLQogZHJpdmVycy9ibG9jay9udWxsX2Jsay9tYWluLmMgIHwgMTUgKysrKysr
KysrKysrKysrCiBkcml2ZXJzL2Jsb2NrL251bGxfYmxrL3pvbmVkLmMgfCAgOCArKysrKysrLQog
aW5jbHVkZS9saW51eC9ibGtkZXYuaCAgICAgICAgIHwgIDYgKysrKysrCiA0IGZpbGVzIGNoYW5n
ZWQsIDI4IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgoKYmFzZS1jb21taXQ6IDVhMjlj
ZmFmNTExMDUwMzlkMTU2ZGQ4YTYxZDI3ODNlOGI2NTM2NjcKLS0gCjIuNDMuMAoK
