Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796133737;
	b=Mvhz42ToRQe0MkW7eMS7uU0W+VxPVYQCB6dlAOYJxWH9IAzzi70B6cnX2QwoMvN42B3C
	 6aVRnvEJwYbeDNLmGaltYKcHqC1gGQnKqv2e3pP030IboUYVryckWvc5Q2Tj45U7ukulv
	 df6P8sey8QU7Oj+drNkHS4sSGg3lZPTNz7pl4wVEwyRAJPdSH8FudnkHPM2qGVB4yGB6U
	 JVBnJext8de/bS/CwOYrZSMGTQ0BjwxAfHPHoG9+fcomyK+QxLSF+Sk16+sVvjetqcnmH
	 WyVoZguXYDvR3LtAdzfZ+Nebo08N9WdOsa4HYPb7qllSRLwj/zn3S4QsCwxjr4NHbhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133737;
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
	bh=ZbqedaP6dGkxYLJ73y6Px4g2CoRFZhzDZqCJHwAty1g=;
	b=n9RZVoLjfXSex+zJLNWWK+fnUil7/0Lzf6msP7csng77BPm9w0pFCFaXIQaibgAMUtnz
	 JWTwRooGluj3fZeozKOTlLB55keg9zhuc+hAfkc2TdBiBuJsnBFvd40R9NKwv09biNrqs
	 6Y8eJLu2x6F89G7ysWCM7nFjRGt1TRCNS02MF1QZFS2iKpcVqX0GDRBhBZa3w02RhClGw
	 C7xYiloNuAa/NjAuKLxvL7jJoYRS9t/0w023h5yAY6VRcHbpnl/WL37ud80sA0t6dXKzC
	 jr39CyHnAtik+QhpOz2p8sXpUc7Hvle1Q4UEFYzg4wdPRWqjsshopAzoE4+tzPqzamQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=uzzpxES5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.18
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azolkn19010018.outbound.protection.outlook.com [52.103.12.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB44606A322;
	Tue,  1 Dec 2026 14:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CB44606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=uzzpxES5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JgoHbG/WbkWPvoAORK9BGAMzSYHPzdbKsL4nYoE1UbfqZLJeT8tcn8mR5tSkQ911+uv20KaukK/TF8IUvH0MBcHAYl/5QBJTWiLWyKpgyLdkqy1WmOKMI0W5eVyeQaG0bUxj7g97yyxAhQXe8i49x4hnMvKHFFPkIclNp2/2FDiJBHy56uPDKoBHwOhUwBMGqxF6jna946rHRJXfrCyiLU8mE2WpRTKBIkxFKR6V5Otiu8EugTi4+ojH8rqvdNDTjYwkH10cuBAMUhKTu5VKEkXPr4cnE4o1uJnSb+/4IbedqnrK42G22zAVzu3rHBJLbZ1CRpXqskXglGnsqF1+FQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=ZbqedaP6dGkxYLJ73y6Px4g2CoRFZhzDZqCJHwAty1g=;
 b=zNPxfeYyQzSz8vXNGdHsifOP2UdiG53K5UuEn7qVlxVDEwtkSdmy+1HvbACeW/zYQzOZV1xqCvHAJTzlBIuz7qmi1pCl0ZAv3P4LHPJDZ+cTnR25hyg2UumKOhYf3kb7B3X5VcmdSyaXp/SbMk6PL89inHcJJWYIWKuBjclzd+i/aBql1vYxwvTa7uY8tjkgbOHQko7I2hSg3QnzJnVoicUA/1lV26DmquJ8i+jk8lg2pVyLdjGrNQeSEliwgWykdIyBiEh6aD5GbwGG06cYDNsqLMoN9REbczc+97UwRVYZsDTpRpOWN+kgwYJ9cddUw7dYrNtzFQMz8LrmPyqx4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZbqedaP6dGkxYLJ73y6Px4g2CoRFZhzDZqCJHwAty1g=;
 b=uzzpxES58sCmFPqOLHoQuICAwcLfDkvcvMx2v3IcNEesS3Xt8s6+bjAb998aBoCpy5K+f3ljXFgndCBVR97jmeHq9wrJoHItN08dU2Yuo2HLP50n2Bt8wkSEkA+6NaBkyITZvbbXxqNDKSF16iYqdy9jlZ+piTTZcef0mweau9pvfWJN+X4F8IK2LeSOtUVk9I+Hfkz/utWAVd4nExzY1A395CQwRcS6knABfuzQWTqLX1hN65wLxZzyLKcAkRi6UesXT1uDASpdasRLGXxWHueNKvxp62nIL+xqv5tVVsiWVsqWP/KbWImyNaA32+jKkrvVkO3wcIftoGuzapmL4w==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by FT1PR05MB999163.namprd05.prod.outlook.com (2603:10b6:170:13::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 14:02:15 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 14:02:15 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: "axboe@kernel.dk" <axboe@kernel.dk>
CC: "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>, Damien Le
 Moal <dlemoal@kernel.org>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: [PATCH v4 2/4] null_blk: reject device size overflow
Thread-Topic: [PATCH v4 2/4] null_blk: reject device size overflow
Thread-Index: AQHdgZyRbxYjIQIyxkOXmTW6gWlSQA==
Date: Tue, 1 Dec 2026 14:02:15 +0000
Message-ID: <20261201140214.346038-1-x-professor@outlook.com>
References: <20261201140157.345892-1-x-professor@outlook.com>
In-Reply-To: <20261201140157.345892-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|FT1PR05MB999163:EE_
x-ms-office365-filtering-correlation-id: 99c5c0f7-1ee4-47f1-a233-08df4fb3b464
x-microsoft-antispam:
 BCL:0;ARA:14566002|15080799012|38102599003|24121999003|22091999003|31061999003|8062599012|19110799012|4140399003|8060799015|12121999013|41001999006|24021099003|25010399006|440099028|3412199025|102099032|52005399003|40105399003|26121999007;
x-microsoft-antispam-message-info:
 =?utf-8?B?TnVIS2xKMjNLUmJaR2hCK1BxY1FjUHFvWmlzNDFiV3Q0MmtZUFArY0NvZy84?=
 =?utf-8?B?bnZEUFVlZXdWd3B6eG4yZEM1Q1I4amFvalRjeFlwVyt3aU9JU21mMDlBVW5q?=
 =?utf-8?B?MW5LY0xHeVpDeTJqYVNyNjMyZ3lQM2wxbHByNDFxb3pCM05tZkduS1pYSkZW?=
 =?utf-8?B?TDN3bHArU0JWRjc2ZXc3ZVo0YmFvZ0lWQUZzNERWQk1ReEhmWDZRaDBEUDFo?=
 =?utf-8?B?cDNoYXBKT2llNVRnYThTMmlucmU5emRZR2FHRC84T2t3ODdoU1BwajNqWFhu?=
 =?utf-8?B?cUVReHRqS215M2FoZnFrb0NvbmpacnJsSjFPUzRFVUJhUjZMRXpsZ25RT29R?=
 =?utf-8?B?Sml1NW0zQnpUTTQ4VEw3QWtzUWluUllDUWdKZElJaldncVk1NDRZdEo5aXZq?=
 =?utf-8?B?TDYyazZyZkVvT2tkY2RYa2dQUzlNNHIzSms1WDdTZm8rcUwrMlVRMXVKYmtQ?=
 =?utf-8?B?T204Z3ZFemloa09DckNTdU43MHRNMXljWEtTaDJ1c3c3QnR0VFBpTGpXL2hl?=
 =?utf-8?B?ZUI3YjdQZkxlMmhPTlAvMXNuWXdBYTdVc1Z5dWZqanJObnNUSVBpaG5oalhO?=
 =?utf-8?B?ZjVxZDBNVWJPdVJ3UHdCUmZmM0dSSHY5US9PMUdwbkhTdFdFK3U0eDRjOWRr?=
 =?utf-8?B?UDh2ZU1WZ0t6MDc5RVN2OFR3UHNUdVh1Z3l5b2Z4bjRUY2hYaG45NGlRNkJR?=
 =?utf-8?B?Rk52Rk5YVWEwalh0NFg5ZmhOUWxYVkphL2NPK2ZuaW1GbFlhbzlTVGVpazlw?=
 =?utf-8?B?VFF5TFVLMW5SZS9yMXBRKzlOR1hPT01UWC9ORldNUTVjV3ExZVNjWVA2OGlC?=
 =?utf-8?B?L1dzRzZ3UThhamhvczAzVGNUYXZ1djJlWGdKK1VGTjIxK0lqLzQ0SlQ4Q1ZV?=
 =?utf-8?B?THhhWTF6RkJuaWhTNTVaWDdRbWNMOExzM2dqVWI3Mk92SXZyb1ViQmNJOG8z?=
 =?utf-8?B?Z2VEeHFJWmtFUlpYVWRENUhydGFGbWxjTzZCY21DVVpYbGdvempKOXNJTHcy?=
 =?utf-8?B?bDQrNGJJUm5NaGxkdVBDY2c2UWF4R0F6QUtoMS9UdUljeXZVL0ZDYW1QRFFQ?=
 =?utf-8?B?Q1g1Q2c5QXc2M0R4SUR0d2hLcC9MQ0VKeUNjdEpNUmVvNHg1Kzh6WXlYbnp4?=
 =?utf-8?B?alNHTG40Wm5rTXZaWHVtVm1icm5CeHZIQnhiM3VOUlF5S3hFa3UvTmlYa2h1?=
 =?utf-8?B?RlE0QjhiSi9peWZaMkNRYXI4RlFDZ3RZaHl1cVo0eGhvQnN3YkdmNGp5emVJ?=
 =?utf-8?B?VVJQNGxUZFo0Z2NIa0VZSHdZS3JoeW9hYVJPYXNhMGZQV1BSMmlXak14VFFX?=
 =?utf-8?B?US9oVEpYVFd0TmdFMnQ1M1V1TENtVzFZc2NlMXJHSXNIWGdqWXorTHBpNmp6?=
 =?utf-8?B?UFB6MjFRdmU1MWg2cjVIVVRUWEM1eGRyaFRPOVErVGRZUzh3WlVGb1BaMjd4?=
 =?utf-8?B?enRSbUx2czNmWEhGcmwzUW9TTXhTNHNnd2FXbmk3UVp5WTZFblo4WU5sV2pZ?=
 =?utf-8?Q?n3oSNgAWl1C6UIRWYNYs5MfQK3/?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Wi9IckY0dEpLS1RlSkhoSDBkY1EwOUJWUkU2ZitrWDltUGxoQno4SVBsUDRP?=
 =?utf-8?B?YTNJcjJjek5MeXZQNElGOUhxWkxWaFpCYi9ucVB0a2srenJuSnBKNVVnWFNi?=
 =?utf-8?B?aXl1c0pOL3pMMElIVUFWb0dFK2dLa200WTBQTGxNY3kxdjMrWGsyVWhWSzRO?=
 =?utf-8?B?dVhrTEowTHZ4Qjh5M2Jna0VIMXZnUmFONFBOL2o4NG5QQTRBOFFFNXk4dkFt?=
 =?utf-8?B?aW00ai9Va1N3eUZDRlRPNDJhaWxwU0hJLzdZblhKRXhGSGR0dWM5Y3pvZi80?=
 =?utf-8?B?Wncvb0llUFBxY2V4WUhTVlduUldaeHZrU054ZlFUazluKzJKOFpJWEhDQWNK?=
 =?utf-8?B?TEpZbjlEUHJyVmE5YjlHaC9jZlJ6a0dQVkt3S3orOVZkcklvdldaSm1rdEw1?=
 =?utf-8?B?bUprcnczUnc2N2ZxL0wrM0ZwMDVZK1pHZmZVajJSbDYvc3VITVBuUXZzbi8v?=
 =?utf-8?B?Mi8vNktaWlhuVTRkOFBJYlowRk5EeEFPTXhqcDUwMlhwWkljTE1tS3p2SDI5?=
 =?utf-8?B?K0ZScFZ3aUlzckppWnJtSFNnbVJrSjNkZzN0Z1Q0Y3JncEt1TTBZL3Y2WlFz?=
 =?utf-8?B?Sk1HTC9VdE93eERDYzJRbUtob21COWVwd0tMTjFtMWh0eGNJY25sSGl4SW5p?=
 =?utf-8?B?RGtoZzNrVlJKcUk0Y0NNZjdjSTdMUmhwV2xFS01LdDdkdWFkTkZ0RDFQTXJm?=
 =?utf-8?B?L3Qvd05PQ3gyWjhvZFpSaU5UREo1MzZndnFvS29LRFhUN1ZCRU1hTUhtSkFT?=
 =?utf-8?B?aDdyNnQvYS9vUlZqMnFobEloNytyV3RQc2xpRkRsL2tTT2IrSnpTcmp0dm9t?=
 =?utf-8?B?MkY5S21TYlFxaUl6YjBGSGNtbXJJSWhjdFRBU1RmOGJLakNQT1FHSldxQzJa?=
 =?utf-8?B?TmlQRVBUMGJVS25zdGJ4TDZWYk1wQi95NitCekFucHVWeWJKU2JFdHcrWjBZ?=
 =?utf-8?B?a1h2TDNaaUEzem9EMFpwWUxLcFB1L24vNUZaNEdOQ2ZYR2oxQi9iRXR4RTZ2?=
 =?utf-8?B?Z2t4ZkJwa2VUVlBjS2VpMlFzMU82aWR1UFV6T0kvSHB5ckdVMms2NTBhVGgr?=
 =?utf-8?B?OURHMG5zd2x0T0RvSGdManRHMlVFV1RsbEdmemtOQkFNMlpMcG5sQTE5TTdM?=
 =?utf-8?B?YUJoQlB5Ui9tRWE4OHZsTFB4b2tTQU16UmdwaWJGVHB6OXRpWU1BQjg2eVp1?=
 =?utf-8?B?Sjl0ZHA1YjdyYzdHTkoxWnI5V2NVQk5pTHN2cW0xM3RIbVdhUjhjMG84RmRz?=
 =?utf-8?B?Y2R2UUhtaU83UWJncHU2WW1BeFlucWxqSGczdWZUbTlUSEhFZzVFRGVuUzNt?=
 =?utf-8?B?UVlsdDRIYkJnS2Jsb3A0U0QvVC96VUpPb25OVTBxSU16WmVqTGkyYm5ycWRt?=
 =?utf-8?B?MTFEOG9IY05HS3YvYm1ibHF1TlZaaUJPai9UdDF4UVBOVHQzZnhLMWRDTTBa?=
 =?utf-8?B?dy81V0dlSEJWaUtFb3FYQisrOXg0TWFmTzZYNFBrY1pBQmZob0lZc3hvY0Qw?=
 =?utf-8?B?REwwN01VeGwxR1FWZ1drY0JudHpHbVYxWGE0U0k2WDhSbm1zOHIza1NoTnNN?=
 =?utf-8?B?SEM4NUxTUDJ4Uk5FTVROVmQzcEoxaHc3WDJMbmIvanlPM2FKWWk1MDZQS20r?=
 =?utf-8?B?ZndSYzhNRUJkNmovTnU0RHY3c0dJOVM1cVdCdnB5QSt4dUY5NHhIQmtNZ3Jw?=
 =?utf-8?B?cXNTSTdtTWtGMk5qTENPMDRkbE1yYlllVUEvYTljOTNwckpPdVE2d2FkSHZp?=
 =?utf-8?B?U0NYZjFBbGRxODNWQ0lZaUIzQWJDVXdacGdTYmhGTmlYUGVSSlhGVXRjV2l4?=
 =?utf-8?B?WWIvSnI3TVlic0RZYW1nVnViYnowU04vM0VJQXlQZzNJOXRVci9XejBIU3My?=
 =?utf-8?Q?ZmeC8VTTenczP?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 99c5c0f7-1ee4-47f1-a233-08df4fb3b464
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 14:02:15.4104
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR05MB999163

VGhlIGNvbmZpZ2ZzIHNpemUgYXR0cmlidXRlIGFjY2VwdHMgYW4gdW5zaWduZWQgbG9uZyB2YWx1
ZSBpbiBNaUIgd2l0aG91dApjaGVja2luZyB3aGV0aGVyIGl0IGNhbiBiZSBjb252ZXJ0ZWQgdG8g
Ynl0ZXMuIEJvdGggbnVsbF9hZGRfZGV2KCkgYW5kCm1iX3RvX3NlY3RzKCkgbXVsdGlwbHkgdGhh
dCB2YWx1ZSBieSBTWl8xTSBiZWZvcmUgY29udmVydGluZyBpdCB0bwpzZWN0b3JzLCBzbyBvbiA2
NC1iaXQgc3lzdGVtcyBhIHNpemUgb2YgMl40NCBNaUIgd3JhcHMgdGhlIGJ5dGUgY291bnQgdG8K
emVyby4KCkZvciBhIHpvbmVkIGRldmljZSB3aXRoIHRoZSBkZWZhdWx0IHpvbmUgc2l6ZSwgdGhp
cyBhbHNvIHByb2R1Y2VzIHplcm8Kem9uZXMuIFRoZSB6ZXJvLWxlbmd0aCB6b25lIGFsbG9jYXRp
b24gcmV0dXJucyBaRVJPX1NJWkVfUFRSLCBhbmQgdGhlCmNvbnZlbnRpb25hbC16b25lIGFkanVz
dG1lbnQgdW5kZXJmbG93cyB6b25lX25yX2NvbnYgdG8gVUlOVF9NQVguIFRoZQpzdWJzZXF1ZW50
IHpvbmUgaW5pdGlhbGl6YXRpb24gdGhlbiBhY2Nlc3NlcyBpbnZhbGlkIG1lbW9yeToKCiAgbnVs
bF9ibGs6IGNoYW5nZWQgdGhlIG51bWJlciBvZiBjb252ZW50aW9uYWwgem9uZXMgdG8gNDI5NDk2
NzI5NQogIEJVRzoga2VybmVsIE5VTEwgcG9pbnRlciBkZXJlZmVyZW5jZSwgYWRkcmVzczogMDAw
MDAwMDAwMDAwMDAzMAogICNQRjogc3VwZXJ2aXNvciB3cml0ZSBhY2Nlc3MgaW4ga2VybmVsIG1v
ZGUKICBSSVA6IDAwMTA6bG9ja2RlcF9pbml0X21hcF90eXBlKzB4MWIvMHgyMzAKICBDYWxsIFRy
YWNlOgogICBfX3Jhd19zcGluX2xvY2tfaW5pdCsweDNhLzB4MTEwCiAgIG51bGxfaW5pdF96b25l
ZF9kZXYrMHg1YTIvMHgxMjcwIFtudWxsX2Jsa10KICAgbnVsbF9hZGRfZGV2KzB4MTVmNS8weDFl
NzAgW251bGxfYmxrXQogICBudWxsYl9kZXZpY2VfcG93ZXJfc3RvcmUrMHgyOWQvMHgzNTAgW251
bGxfYmxrXQogICBjb25maWdmc193cml0ZV9pdGVyKzB4MzA2LzB4NTAwCiAgIHZmc193cml0ZSsw
eDZhNC8weDEwMzAKICAga3N5c193cml0ZSsweDEyYS8weDI1MAoKTm9uLXpvbmVkIGRldmljZXMg
Y2FuIGluc3RlYWQgYmUgcmVnaXN0ZXJlZCB3aXRoIGEgd3JhcHBlZCBjYXBhY2l0eS4KCkluIG51
bGxfdmFsaWRhdGVfY29uZigpLCBjb252ZXJ0IHRoZSBzaXplIHRvIHNlY3RvcnMgd2l0aApjaGVj
a19tdWxfb3ZlcmZsb3coKSBhbmQgcmVqZWN0IGl0IGlmIHRoZSBjb252ZXJzaW9uIG92ZXJmbG93
cyBvciB0aGUKcmVzdWx0IGV4Y2VlZHMgQkxLX0RFVl9NQVhfU0VDVE9SUy4gVGhpcyBoYXBwZW5z
IGJlZm9yZSBhbnkgZGV2aWNlCnJlc291cmNlcyBhcmUgYWxsb2NhdGVkIG9yIHpvbmVzIGFyZSBp
bml0aWFsaXplZC4gT25seSBjaGVja2luZyBmb3IgdGhlCndyYXAgd291bGQgbm90IGJlIGVub3Vn
aDogc2V0X2NhcGFjaXR5KCkgdHJ1bmNhdGVzIGNhcGFjaXRpZXMgYWJvdmUKQkxLX0RFVl9NQVhf
U0VDVE9SUywgc28gbnVsbF9ibGsgd291bGQgcmVnaXN0ZXIgYSBkaXNrIHNtYWxsZXIgdGhhbiB0
aGUKY29uZmlndXJlZCBzaXplLiBUaGlzIGNoZWNrIHJ1bnMgZm9yIGJvdGggY29uZmlnZnMgcG93
ZXItb24gYW5kIG1vZHVsZQppbml0aWFsaXphdGlvbi4KClRoaXMgYnVnIHdhcyBmb3VuZCBieSBh
IGZ1enplci4KCkZpeGVzOiBjZWRjYWZhZDgyNzcgKCJudWxsYjogYWRkIGludGVyZmFjZSB0byBw
b3dlciBvbiBkaXNrIikKQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKU2lnbmVkLW9mZi1ieTog
WWluZ2ppZSBXYW5nIDx4LXByb2Zlc3NvckBvdXRsb29rLmNvbT4KUmV2aWV3ZWQtYnk6IERhbWll
biBMZSBNb2FsIDxkbGVtb2FsQGtlcm5lbC5vcmc+Ci0tLQogZHJpdmVycy9ibG9jay9udWxsX2Js
ay9tYWluLmMgfCA5ICsrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDkgaW5zZXJ0aW9ucygrKQoK
ZGlmZiAtLWdpdCBhL2RyaXZlcnMvYmxvY2svbnVsbF9ibGsvbWFpbi5jIGIvZHJpdmVycy9ibG9j
ay9udWxsX2Jsay9tYWluLmMKaW5kZXggZWMwZDdiYTRkOTM4Li5lYjc2MTdmZDA5NjQgMTAwNjQ0
Ci0tLSBhL2RyaXZlcnMvYmxvY2svbnVsbF9ibGsvbWFpbi5jCisrKyBiL2RyaXZlcnMvYmxvY2sv
bnVsbF9ibGsvbWFpbi5jCkBAIC0xODkzLDYgKzE4OTMsMTUgQEAgc3RhdGljIGludCBudWxsX3Nl
dHVwX3RhZ3NldChzdHJ1Y3QgbnVsbGIgKm51bGxiKQogCiBzdGF0aWMgaW50IG51bGxfdmFsaWRh
dGVfY29uZihzdHJ1Y3QgbnVsbGJfZGV2aWNlICpkZXYpCiB7CisJc2VjdG9yX3QgbnJfc2VjdG9y
czsKKworCWlmIChjaGVja19tdWxfb3ZlcmZsb3coKHNlY3Rvcl90KWRldi0+c2l6ZSwKKwkJCSAg
ICAgICAoc2VjdG9yX3QpKFNaXzFNID4+IFNFQ1RPUl9TSElGVCksICZucl9zZWN0b3JzKSB8fAor
CSAgICBucl9zZWN0b3JzID4gQkxLX0RFVl9NQVhfU0VDVE9SUykgeworCQlwcl9lcnIoIkRldmlj
ZSBzaXplIGlzIHRvbyBsYXJnZVxuIik7CisJCXJldHVybiAtRUlOVkFMOworCX0KKwogCWlmIChk
ZXYtPnF1ZXVlX21vZGUgPT0gTlVMTF9RX1JRKSB7CiAJCXByX2VycigibGVnYWN5IElPIHBhdGgg
aXMgbm8gbG9uZ2VyIGF2YWlsYWJsZVxuIik7CiAJCXJldHVybiAtRUlOVkFMOwotLSAKMi40My4w
Cgo=
