Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796133753;
	b=cYEO/WBTmDRcwFDXiziCRDihb25i1DU8VGtnoigFoEhdoapAXnCJvOfioKrTcTCOEHNg
	 YAWPaLUWbUPfzzHmOXq0Xg1MnEuNDtT2Yr6FQ2TscRYncQlGoyORWjUKgiZhlSPqVRvG2
	 MrWIPxegHqmtk6RDwwH0sKZB7u9rKJlc4EeBbqhu3gxFJsPTRBe9mX0+hMy2gUkGsb9ZY
	 sp22bQj6O7zS/odMd/I0v8/d/Xpg0p2M5dWTbBTNRWiWlRbHBrghAi3KUBrsGMA3/lgrm
	 6ueuskzdzH8Sqv5knavE0x0c00Z93U1x7si0qKnX8LzYVth4hDyZeNAhaqwpkDZ6IIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133753;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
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
	bh=HUyaQdSDCFJ8AjUuKe2VeJPoOwWVo+CX75cK8lS0+K0=;
	b=rTEK7A9oyKFQ5FFK2i/CuSIqvV6NIrq3+H49vYW3/oGudLyKdSNHL0wc4G4pARAOmJeF
	 t5k/stdLr4HVsRQRXJG3kRzEA0KAbISJyqKnp4HSYfbwwvSNiwSI2TMWQUnTBpVtDycIi
	 sKlgDoVzeXhYo5Fhvpq0gvjgz6np0lpdQRDGhn3Vl0YC4H36NACkGhAih2VbQKfiE9Uos
	 d+S90e+zexJpya7FiQnJo0Hk3c4/YjWt8+swQB11dsuIHrH7CEQ+7age+cSH0+jOatStm
	 0Tga2B3CCv9siu172cLUeOiFWPc7x9DUxnGqhVvDaR9m0kk2gNoWjmWCII0/O+6xf/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Cr7xXU24;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.47
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazolkn19010047.outbound.protection.outlook.com [52.103.7.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F577606A31A;
	Tue,  1 Dec 2026 14:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F577606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Cr7xXU24
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KV+I9SR/YwGD2GiXu3paHIQmCzuUaTCxwDuEI1avH2k0JWG5xPNjZtrWnRHCfPyJ/IBX1jiXdj7hL5LKgNNZ4r8r03QYOYf4fZ/sak3AuiS28jyIyf28nV3mvwlZ3X7wn67Ttp4cCOE5Tuvey6XJjj2/vVuu/9EU6XRcIsIDptUAiR9Jfz7FHkTArvldhypcLyhRIt8gQaCcs5iBPa/7n/nWV6tuuP6vKRTwlvxgcXJ9AgwRcKH58jGPvawrn+/GxH5KQnVmFDUL+vsIqEsoNlpCl+0VihXMi7nemOR9SDqEa7uuYe2qSfSV++gCrUiC9+BR0ITakgLGoiZnjUDE6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=HUyaQdSDCFJ8AjUuKe2VeJPoOwWVo+CX75cK8lS0+K0=;
 b=fh6n8gaYZ4KNwFkSlqWHavVd/oTtFG3ZbxqLFrbZtFMMS0SsqhvD6CGL2WzZ11QpthgfYZ/nq2JBQSJYs3f1V6PWurNbL9JNc7qk5LdlFtoTuYo1MidyZq5j9ZG4RzcodI5BdFKEfcH3iK/RX1jlY3uW4U7IELRuxjyy+flbYf04B9i/HlBONVz3L259Tklmi1+qnn7b0XcpGk3xNaKpSNY7SYWLKq069Ngrem4jLo1qHDROabs/3nSTJhDjwEq/81lWg5MO+8LzdrtPwZwhWTAUpkYERu3hGFvSgiVw1jG+Ntl8r7n9msfjLAsQTAqtipllBFbr+qqLTBlgugf1+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HUyaQdSDCFJ8AjUuKe2VeJPoOwWVo+CX75cK8lS0+K0=;
 b=Cr7xXU24TpvCGp3kL5csIk10bi3YpKl0SzIRl3gC3lwfpMg9+9ihi6uQ8F9M+Y+C27vZlSLQEP69sd6t3dVSJrQhTktjixw9nOCLEd4vptqSR91/Q38ku7mESzdtWRbZzngy0dQz1bdLGCZrWfpmQ5qToFjlGq/WyJNOelvExqiwqJJa++d+LcO8ta80SL6I3ZQme9gk2dr0VJ/Lrl8/fW73RS0pHbHqJKi0d1/SGth/+amIjZXgj3cBkN73DkZcB65T3WnDrmtDPcpuCQIKb/DTr12MgruVVnArePENSsFxAB4+xOgV1VXw/UULzXCtW/Jy6VxHK24AcPu/N0xekw==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by FT1PR05MB999163.namprd05.prod.outlook.com (2603:10b6:170:13::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 14:02:30 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 14:02:30 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: "axboe@kernel.dk" <axboe@kernel.dk>
CC: "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>, Damien Le
 Moal <dlemoal@kernel.org>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: [PATCH v4 4/4] null_blk: validate the configfs home_node attribute
Thread-Topic: [PATCH v4 4/4] null_blk: validate the configfs home_node
 attribute
Thread-Index: AQHdgZybkt12VNN8/Uq1PUVct3zBQg==
Date: Tue, 1 Dec 2026 14:02:30 +0000
Message-ID: <20261201140229.346179-1-x-professor@outlook.com>
References: <20261201140157.345892-1-x-professor@outlook.com>
In-Reply-To: <20261201140157.345892-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|FT1PR05MB999163:EE_
x-ms-office365-filtering-correlation-id: 0dcf2510-46b1-4cb1-84fa-08df4fb3bd81
x-microsoft-antispam:
 BCL:0;ARA:14566002|15080799012|38102599003|24121999003|22091999003|31061999003|8062599012|19110799012|2604032031799003|4140399003|8060799015|41001999006|24021099003|25010399006|440099028|3412199025|102099032|52005399003|40105399003|26121999007;
x-microsoft-antispam-message-info:
 =?utf-8?B?U0FIdkhYRFV3anRXMVQ1OTI2UzJFTkVZaS9wWCtJTnV5UzFIcGdtZnY1UEZF?=
 =?utf-8?B?R01ZVmdjYlhGRDJ4bUFhQkJsSHNOMFgwOTdZNXhFOWtqcHF0blg1RG92MTB5?=
 =?utf-8?B?c0M5RVMvZFFEcFh0YnBTTjhEeU9ZSW1KL0xKZGI2WFlaZFJicmNhd3VwMDBk?=
 =?utf-8?B?ZDlyckRtdXNoNm84M0gwcUF5TmM4ZDZGdkJCbW1HWG5HY21DbCtCaWx5eUxL?=
 =?utf-8?B?ZCs2V1gxVWV6akNmblY5Y2ZjMm9UdzNEZldGSGF0c0pTTndaVlFiaWxJZzVk?=
 =?utf-8?B?VVF6ZHQ1S0RJNjJMalVnejM0eG5wbGlXNVAvenNSKytJR1Q1cHQ1ZDJVbTFN?=
 =?utf-8?B?ZlVwUTNFSEZqZER3azBJWDUvYWYvQW9KbmpMVlJEcTdWZ2p2U29CL2NvSWM3?=
 =?utf-8?B?YW9pQ3g0M3p3eVh2L3htamJmYTl6YWg1NEZTSUNuMDl1WFdCQ0NhbENHRHg3?=
 =?utf-8?B?ZUpHeDVxTk5uUE1OWmUvbGhPWThpSXE3ZGFpYXI0WWY3V2U0SDI4ZWRmT09V?=
 =?utf-8?B?cis3Q01SZkRpZjYwQW1yOHpVWjltNGJJT0R5SjVrVHlTVVdQMFB0VEwwcWcr?=
 =?utf-8?B?QXFvYlhyTHZEQjMwZUU5SFp3cDg3ZHZuZTN5a3R0MHl6VjkxTnc1TGx4UTdn?=
 =?utf-8?B?YllKb0U1TUpPbndmOEkvbWVKbzE5YWs5L2VoSktVTGdmd3FBbGtjYXh2S1Jo?=
 =?utf-8?B?Rm80d0o5OTNtMlkwYmNsdVpuT2h5RTFKVDNmWGtXeThVTC9UYStaTUFFVXZt?=
 =?utf-8?B?ekFNTkhoYVVBTDYvWVpkWng0TnZJeVVPRHVzckQzaHROQlRTQTh5d2Jpa3JU?=
 =?utf-8?B?bUFjaGhlaURaK0NzTUZiRlYwdC9GLzNxRk9xWHhIQUtOdnFLSFJFb1Z5MUVn?=
 =?utf-8?B?OGFLL1BDVmZTMlJFclpUSFo5QVNiUVFkQXUxc0IrYzdHYS94MHNENjJhREM4?=
 =?utf-8?B?eFFPb2w0aGp6dEg3MWxERUlYQkoyMExVWDRwZGtjNngwcUpnSkZOMHVKd3ZG?=
 =?utf-8?B?ZllDRjFsRnRQUndLNE9Jakp1MXNZTWU0SmtMVXAvc0hQbHpzd2ZZYzRPNFVS?=
 =?utf-8?B?NmpJQ1ZITnloVEh4WTJjSXVnQ1RLblRWNGVoNnRaUnQ2bURhUjhQVm80ZTVp?=
 =?utf-8?B?d0UwaEhwQnJ0UlJrczlIZlVYODJNRHZYOE5YTVpsT1F1L3lVandlVE5WOGQx?=
 =?utf-8?B?S1owUk80aHo3M0ZTVTl1ckJ6SkNIWGpPVXV0MnJLNFo4cXRLVjc0cmp5T3NH?=
 =?utf-8?B?WStULzBRdHkzbjJBQ2p5U296Z3hVc0dJNldFYlk4L2I3ZjNBNGhWOGFZd3VC?=
 =?utf-8?B?dUhLQVZDK3ZpNW45Wk8xWXJ4WFRoRTVUV2dwU2tkYm1kVmZnUGY3citwSEgx?=
 =?utf-8?B?ZzZOZS8zbW9rdjY0dUlxVmM4S2xKMVFpdmY0WDI2ZWE2RHlPWWxlN3VPMHNI?=
 =?utf-8?B?MUcxZ2JoelRhK0hQaFJFYjByQ0hicEFpMnorMEU3ODFFTnhjaUhrbUl5dTN2?=
 =?utf-8?B?WU1RYnFPK09QSXNJb0l5eU1aRU05MnpvR2F6ZVViMUNMeVA4N2RpaFZONkZC?=
 =?utf-8?B?WW85QT09?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?WURISWlJbHh1a2gyczVwY1llTlo1UGVWWHQ0cWZEdUV4TjBYY083N3VXZFlD?=
 =?utf-8?B?MUgyR3NuVTRJQVVYbUwrNUlaRHJ3UGlkb0lyWUYvU284ZnNvWHU3K0kyQnZO?=
 =?utf-8?B?cDEvZzU4U2FYa013d2k1R2NTRHpqMVE3YXVzc0JhVUFVYzd2aCtxWGVqTUJN?=
 =?utf-8?B?UFA5Z2FDUHFieUpFbHdGKzVQUlJpWlVnUXM2RTA5cjRjbDc4Vi9vaXZ6T05u?=
 =?utf-8?B?YWsrbkZKeWlsanlIVWRGaWp4ZGNCVXNTYnJ2N2xIdkdmSXV3UUtKRmFCa3ZS?=
 =?utf-8?B?WE5qNVU3d3pHbDVZV1FPRCtSTUl0bTRtdlhjRUhwOENUL2RINU5lT1d3V2Y2?=
 =?utf-8?B?MEgwUE9wSER4ODZMcEs4RmVOZDlVUktrWHRoNmI2cG0yTHh4ZnZGMHhrM2RF?=
 =?utf-8?B?U1NIdnNMUk1mNnhnSVlQQTYycUdaODBjZVR2VzRmb3dVYjhSMnpPbHlqZDhZ?=
 =?utf-8?B?WnFFWUVUblRPZG0zc2N6c1NnQlNESG1YMkdZaS9tbVVlM3ltUWM0dVhHR0tO?=
 =?utf-8?B?M0JwYVNKSHlvU0FqSkFhWHVGM2ppS0tkY0p5a200QU5EVmp6Q2sySlI4dG1B?=
 =?utf-8?B?bHErQ2l0TjdSbVoxdEx0OEEzNWI4TkZaRHJSZ2lqSU5rY0lyOUhkeWkwZHZ0?=
 =?utf-8?B?TVg5dVlSNGh0YUZ4UFB0bmMxaVFSU0NzdEhiL092VFo5ODZJR1pmRmo1OTZQ?=
 =?utf-8?B?Z0RhVXdVazBEY0h4YzhCaE4wdEVlaUZBRDkxQUtneDVNK1NPekhIUjFhd1Na?=
 =?utf-8?B?ZldqREdYYUZqM092eXl3Um1jSDFhNENndkdCZG5DMWk4N0NmSlI5emxmc2cw?=
 =?utf-8?B?RFlka01XUWwraUpOOWlCS2dDcjV1d3JEUzNvQ1ZKWVd4aXpINnFOYTNKY05L?=
 =?utf-8?B?K0QvVXJZejByZWtzR0JKY1hCVDVoVzdFZEdUSkUvTWdBOVNGS2FSVGtTTS9M?=
 =?utf-8?B?N2dpYXh0bnJXWGhBc1duekYyb20veVhTanJmSHFoRGc0NjlPSzhrbExmYmls?=
 =?utf-8?B?OWs5UVZLWVJTRVJma01jcDdYL0h5WGN0TmY0cDVzenRLcU5saThzUUJLRXBB?=
 =?utf-8?B?M0NSUzdwblhYUXpqSmlodEhGYjRORE5CNVdBeDFUSW00WHhmK1M2Tkw2MTdW?=
 =?utf-8?B?ZXpLczdCUmw0bTZ2bDMzajc3MjZpRldJckZMaHpBZDE5azdnRDZEMW1taWF1?=
 =?utf-8?B?NENDRXFud2FsSGZzRk92bHJZUU4vR2VVTk00WUcxazU3cFBwYUVCU2ZZTU5w?=
 =?utf-8?B?bHR5bXEwTFZZYkkxUE5BNGlvSGpUU09DcXluSFk5T09LRlpnUUR4YW1yL2Zz?=
 =?utf-8?B?dGFTY280OWZjOVl2aWNuVTIwTWcrZFVrZUx0UFNZb1NnQStJY1NOanhDTWtr?=
 =?utf-8?B?TEQybldidGZSbHNZbUtkWFdvNEFtK05tcS9TTytUNC9TRXRKOTdkN1pER2RX?=
 =?utf-8?B?VlpVRUlRcUt0ZDVDZE5JQ1dGZ3RoeTJmYUV0S3ZWSHQ3cTF0M3g0ZjJtUTg0?=
 =?utf-8?B?a2ZTbGlTRjE3VXEya0c5RXNxNEJhK1ZsVzBDNjE3dmpiNDdjbGZaSStkZEtG?=
 =?utf-8?B?NjJHbVJiRlo5eVUwaDQxNEZIWklWL3lnN3k5SzdRZTZoem1NYmxWK3doV0xO?=
 =?utf-8?B?YzZ3OXRUQXhvTWVWb2wzWUg2T1ZhQkN1N2RtQWg5K3RUTG9uY01ZT0lJdE5Y?=
 =?utf-8?B?RFJRYzVjVVdGdi9keXFGV1ZWRWVObmdWc2Zlb3cxclk5MFhtVm5CWEpMVGgv?=
 =?utf-8?B?RjhTSnV6RDNYL1hkWllydWkxZllzbkdheFVwcGtiYWlzN1R0RUdESGJhMWpr?=
 =?utf-8?Q?OXTZfTXlL8J3m0iaiDOgsJCc1vvsybWL6Dfik=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 0dcf2510-46b1-4cb1-84fa-08df4fb3bd81
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 14:02:30.6667
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR05MB999163

VGhlIGhvbWVfbm9kZSBtb2R1bGUgcGFyYW1ldGVyIGlzIGNoZWNrZWQgYXQgbW9kdWxlIGluaXRp
YWxpemF0aW9uLCBidXQKdGhlIGNvbmZpZ2ZzIGhvbWVfbm9kZSBhdHRyaWJ1dGUgaXMgc3RvcmVk
IHdpdGhvdXQgYW55IHZhbGlkYXRpb24uClBvd2VyaW5nIG9uIHRoZSBkZXZpY2UgdGhlbiBwYXNz
ZXMgdGhlIHZhbHVlIHRvIGt6YWxsb2Nfbm9kZSgpIGFuZCB1c2VzCml0IGFzIHRoZSB0YWcgc2V0
IE5VTUEgbm9kZS4KCldpdGggQ09ORklHX05VTUEgZW5hYmxlZCwgd3JpdGluZyAyMTQ3NDgzNjQ3
IHRvIGhvbWVfbm9kZSBhbmQgdGhlbiAxIHRvCnBvd2VyIG1ha2VzIFNMVUIgdXNlIHRoYXQgbm9k
ZSBJRCBhcyBhbiBpbmRleCBpbnRvIGttZW1fY2FjaGUncwpwZXJfbm9kZVtdIGFycmF5LCBjYXVz
aW5nIGFuIG91dC1vZi1ib3VuZHMgcmVhZDoKCiAgQlVHOiB1bmFibGUgdG8gaGFuZGxlIHBhZ2Ug
ZmF1bHQgZm9yIGFkZHJlc3M6IGZmZmY4ODg4MGIwNDJlODAKICAjUEY6IHN1cGVydmlzb3IgcmVh
ZCBhY2Nlc3MgaW4ga2VybmVsIG1vZGUKICBSSVA6IDAwMTA6X19fc2xhYl9hbGxvYysweDVhZC8w
eDc2MAogIENhbGwgVHJhY2U6CiAgIF9fa21hbGxvY19jYWNoZV9ub2RlX25vcHJvZisweDJkYy8w
eDYwMAogICBudWxsX2FkZF9kZXYrMHg1ODgvMHgxZTcwIFtudWxsX2Jsa10KICAgbnVsbGJfZGV2
aWNlX3Bvd2VyX3N0b3JlKzB4MjlkLzB4MzUwIFtudWxsX2Jsa10KICAgY29uZmlnZnNfd3JpdGVf
aXRlcisweDMwNi8weDUwMAogICB2ZnNfd3JpdGUrMHg2YTQvMHgxMDMwCiAgIGtzeXNfd3JpdGUr
MHgxMmEvMHgyNTAKClJlamVjdCBob21lX25vZGUgdmFsdWVzIG90aGVyIHRoYW4gTlVNQV9OT19O
T0RFIHRoYXQgZG8gbm90IG5hbWUgYW4Kb25saW5lIG5vZGUgaW4gbnVsbF92YWxpZGF0ZV9jb25m
KCksIGJlZm9yZSBhbnkgYWxsb2NhdGlvbiB1c2VzIHRoZQp2YWx1ZS4gQ2hlY2tpbmcgYWdhaW5z
dCBucl9ub2RlX2lkcyBhbG9uZSBpcyBub3Qgc3VmZmljaWVudCwgYmVjYXVzZQpub2RlIElEcyBi
ZWxvdyBpdCBuZWVkIG5vdCBiZSBwb3NzaWJsZSB3aGVuIG5vZGUgbnVtYmVyaW5nIGlzIHNwYXJz
ZS4KVGhpcyBtYXRjaGVzIHRoZSB2YWxpZGF0aW9uIGRvbmUgZm9yIHRoZSBQQ0kgbnVtYV9ub2Rl
IHN5c2ZzIGF0dHJpYnV0ZS4KClRoaXMgYnVnIHdhcyBmb3VuZCBieSBhIGZ1enplci4KCkZpeGVz
OiBjZWRjYWZhZDgyNzcgKCJudWxsYjogYWRkIGludGVyZmFjZSB0byBwb3dlciBvbiBkaXNrIikK
Q2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKU2lnbmVkLW9mZi1ieTogWWluZ2ppZSBXYW5nIDx4
LXByb2Zlc3NvckBvdXRsb29rLmNvbT4KUmV2aWV3ZWQtYnk6IERhbWllbiBMZSBNb2FsIDxkbGVt
b2FsQGtlcm5lbC5vcmc+Ci0tLQogZHJpdmVycy9ibG9jay9udWxsX2Jsay9tYWluLmMgfCA2ICsr
KysrKwogMSBmaWxlIGNoYW5nZWQsIDYgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2RyaXZl
cnMvYmxvY2svbnVsbF9ibGsvbWFpbi5jIGIvZHJpdmVycy9ibG9jay9udWxsX2Jsay9tYWluLmMK
aW5kZXggZWI3NjE3ZmQwOTY0Li43MjZjOGM1OGFmZjQgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvYmxv
Y2svbnVsbF9ibGsvbWFpbi5jCisrKyBiL2RyaXZlcnMvYmxvY2svbnVsbF9ibGsvbWFpbi5jCkBA
IC0xOTAyLDYgKzE5MDIsMTIgQEAgc3RhdGljIGludCBudWxsX3ZhbGlkYXRlX2NvbmYoc3RydWN0
IG51bGxiX2RldmljZSAqZGV2KQogCQlyZXR1cm4gLUVJTlZBTDsKIAl9CiAKKwlpZiAoZGV2LT5o
b21lX25vZGUgIT0gTlVNQV9OT19OT0RFICYmCisJICAgIChkZXYtPmhvbWVfbm9kZSA+PSBucl9u
b2RlX2lkcyB8fCAhbm9kZV9vbmxpbmUoZGV2LT5ob21lX25vZGUpKSkgeworCQlwcl9lcnIoImlu
dmFsaWQgaG9tZV9ub2RlIHZhbHVlXG4iKTsKKwkJcmV0dXJuIC1FSU5WQUw7CisJfQorCiAJaWYg
KGRldi0+cXVldWVfbW9kZSA9PSBOVUxMX1FfUlEpIHsKIAkJcHJfZXJyKCJsZWdhY3kgSU8gcGF0
aCBpcyBubyBsb25nZXIgYXZhaWxhYmxlXG4iKTsKIAkJcmV0dXJuIC1FSU5WQUw7Ci0tIAoyLjQz
LjAKCg==
