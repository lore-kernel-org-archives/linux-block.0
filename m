Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.129
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796808555;
	b=jj0leebEk/3jI61hQvrHk0YN4GapE9X8RQIPIB+szRSchMOu3gijgODtGXsAJV3RTP9B
	 NUeSltTTmYk1iD4M0f5SFdGOm6KE2oLS4uiYXmaaepbB9r+Tz8uFYSVpthnLeUutEns8i
	 4PvMDRlAdpP9KVD4Th2Fw2iC9OWSRQMYXZpCLiUKG+vAM7Hqw9RKCDGeUo3Cg4HamRJpR
	 qFWrnQ+MlOnIWsJyc5FFCh+FtrtnaLBuofX/WdQG9KIzk9FQL7c5+Z8t9A/7oyL0FUCYl
	 BjQOgECOJInKnp6RjhnuACaUacYH9fbG5GymUmXjK24yxNyXlDHVBsfMY+Pssvi1eDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808555;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=uhqEtosDRmnfgPahjy70DVaSNHYppDba6njZXkJ89tw=;
	b=OsVuWnTjaqWftx9v0gxcowVsXwtHDWTeGUSuid5oNudp5JgXj5LoE7TXrAYefEo3Ez86
	 8wPfgbsFBZX8txAHSuzCC2HP9htkjC1FZycHAIxPsT7UrKAfB/VfVCQw1ijtcsFNlge8I
	 9YxCq3qhwS/B82fslzv/kUJV8bMHxKkOtlGzq5jyMsuWMvCdQ2XHNpgZ6+xrr97p3ipo+
	 6YwrnlkhMpnif5Qhn+5wbRyspWAAWQ76b67PSgz9Q630cps+rartMQA+rE3bfzTJaCYjO
	 8sMBOmr9b/tubUBad68X/RRa5A2wmMiqnl87pQM+80yORLW4jG9st7uOmGzpuBLLKFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=vmb-tech.com;
	spf=pass smtp.mailfrom=vmb-tech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.129
Received: from LO3P265CU004.outbound.protection.outlook.com (mail-uksouthazon11020129.outbound.protection.outlook.com [52.101.196.129])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A530606A31D
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 09:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A530606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=vmb-tech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vmb-tech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=veld+RU9vr0MQIe04d8itNvcgdopp48Uy/f05wzn9caWQnyxeBxBmCH90lKfhUAqkpE1/XIT+BGC4YgiTBbIaqKe5sjPp95EHobtnO1lnD2RRcS3+mWiklDbBjG3V6CSmaDEl3Z8FK4Wzo4TFcxHSINGYILTGw5l/t4hHPJqicxU4thvUmDAIHfquPKUMmFHnZH2FJImPaEm/zD7lv+kPvYYlkxDESEO56i4nFfyOIuEomWyAxtzExNv0y/1XKeLJILeqStY08DAqL12hl5NCT1u1K2GR00bFJyNmFKfxJv2CHkB9pAMS1trWkZ4WKhh2eUUEsnvXBsYqHfPM0x5Aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=uhqEtosDRmnfgPahjy70DVaSNHYppDba6njZXkJ89tw=;
 b=HAUFvhiTH0AEFZJDxeehniLRleZJTL3Tfi/mbCCzYTp33OoVJfFCtTR88Sih+nu9OW5kfDKHoBaxTXKZ3r9N+rz83Oe1SVezqE4x367aVT3bzznu8d11vIgVNHEbb4KQOxMr86xhpUJRjBejeIqJekLm4QUhvHuHypQqDRAdXVsLdkB5nAUR3hbTJe7UMt4pZUcn6QgzSu9dxHOwI81zGPjb76NzzP2Ot3LItFN13jpTPwLhfFpwcQ1BzTNZdAkFwdhIHQDcSfzh5d7RJuwNY3IGDzXg2wyNoI1YcQZinpu6Xb5xmYvqRARhKB9RpAvHJ6D2FfRd1wCq6HdCrGs2AQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vmb-tech.com; dmarc=pass action=none header.from=vmb-tech.com;
 dkim=pass header.d=vmb-tech.com; arc=none
Received: from LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:490::15)
 by LO9P123MB8493.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:45a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 09:29:07 +0000
Received: from LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM
 ([fe80::da2d:8a3f:ff90:b208]) by LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM
 ([fe80::da2d:8a3f:ff90:b208%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 09:29:07 +0000
From: Ville Baillie <ville@vmb-tech.com>
To: "axboe@kernel.dk" <axboe@kernel.dk>
CC: "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>,
	"bvanassche@acm.org" <bvanassche@acm.org>, "hch@infradead.org"
	<hch@infradead.org>, "christian@brauner.io" <christian@brauner.io>, Ville
 Baillie <ville@vmb-tech.com>
Subject: [PATCH v4] loop: retry short writes
Thread-Topic: [PATCH v4] loop: retry short writes
Thread-Index: AQHdh7+9sQNibjX7NU6s+bEbjLzVXw==
Date: Wed, 9 Dec 2026 09:29:07 +0000
Message-ID: <20261209092903.806836-1-ville@vmb-tech.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vmb-tech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LOBP123MB8521:EE_|LO9P123MB8493:EE_
x-ms-office365-filtering-correlation-id: ba02f391-b9a7-4cfa-5c15-08df55d6df84
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|18002099003|7055299009|261026121527099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261021123027099003|10067099003|261021121427099003|261009223027099003|261102123227099003|38070700021;
x-microsoft-antispam-message-info:
 vhaFw8bh3Znd0F2FFdOqsj7cvTSWJIexrgYcwQZlAEKbYu7QX91tRupaSF5eTzOy/7ll/YleaURqBkpJIkbmNGyjfavqd8Zbg55ux7WHDHW1Zh3IBCPCM7Cg1YRDC+aPaMZd5G4QdeQb4rmBt+7mnl8xq0j0kqtdDHyNNDTbtOPXz/F6GfA+eGV9Y4jleS3MLvV2KCOLwpy2qhi9OgIQ6W3rLNDf1RfWgjYtEM77B0LMhATpZOhyX2Ut9ECeL82zXv0AWbDzN+aea0CKvHT72bBzoZqh7wgeJd6kBniRkJyc/rMPBhY0NtZvlYVPL7GuPNcZOkxhqJ4jz+WFtbFj3aPJdW8jAKoE36bNT+Wb7k7Ix51hS5nsTs8edeJRltqXSxs+CO9+N7clhxItaVr8dviEgFJp9q4Lg17W9uS1nknOlwfHKy/9aaixVQIZQhpFmDZMyMz6TqqWnnoK5NdybsacU8cUzIIDAe7VemrpkLaXBDLJLuFdXvICG90bgSr/aGZx+NdNPCPR1p+TtLgkrK9/bJXl1jGksKWTyt4hrjsNAShZmqmMcB/x8zslAt57+FxXLtA0PHeDaQHLk2oBt7LjWJ76n36V4gf+snS3PlDV3JiWQQ7h3oMokp2u78cqh/gqqIsio6UNBW9O+lfvefrzd8mMvF5s9owAsE0sBrAFhdQYGgwR5Ka/LvzlksBcsIdMi+BIvx8c/vIyvvfJiEx40FS/dPelDLLiMbWSKmm43ItiNeNvsD+SpUdj28CZ
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(18002099003)(7055299009)(261026121527099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021123027099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?bkhqTmEwT3FlK1ZCTjlrRmJQQzJsNjNRUWVxVmV3Y2hHYXdDLy9Bc2NDTFNs?=
 =?utf-8?B?aG9FUC83SzVGUGN6RXNnS1djYU1RRzlyWTJlTVF1RExMT2RhRSsyOWljaU4x?=
 =?utf-8?B?ZUQ0Uzh3eUQzOHA4a3V0TEtBK3Y3WmtMUDVVL2EvNXQxVmN5UlVlenIxTURS?=
 =?utf-8?B?MTdwNzVHVHlaSDZGd2lDUnFtVDFxbWZjeG9IaUpuakV5bEM0ODF0WGoyeE54?=
 =?utf-8?B?cXgrWDFPUEpMN3lEQytZOE9KeGNmYzNSV2E1eUZHb2J1S28zb0s2bWZsUE1u?=
 =?utf-8?B?cEdrcVlOYWsra1J5YjRCUkQvMGEzWkZDNndPZG4wbTJWZzhhYVJ2ajE0ZjJw?=
 =?utf-8?B?TUllQ1NKellvSE1mNXJhWXhuU21LWmhDTFdlUHphRXdsKy9oTTUvU1RNWlpt?=
 =?utf-8?B?Vk9XaXZ4S1ZTaVBlUXlnZXU5dVkzVVY5ak1zMzB6cmRUK3pSM3ZMdFZ6a3hp?=
 =?utf-8?B?NEQvT0NlVEtaRWMwcWJzZHRaYWhwcFl5R2g5VGxPQXY5b1VPemdKY2pvbENw?=
 =?utf-8?B?dTdxMkVWa2ZFUVR3NWNNaWlvN2FnQnlWM1JoZ0YzRlFkTUUvNVVabTh1OXFW?=
 =?utf-8?B?SWczVk4vRUp3SzRhZXdiTFdUVW5OMkhDdUpOL1hOMStIMldpSjhIUEZwVVJv?=
 =?utf-8?B?ZzR5ZnJDb3ZMUW00U2tIMzlFdDcyMjZpdTFUc3RzNmRoU2xkOTJaNGpZazhX?=
 =?utf-8?B?c1p2dVpaQ1paUFhmTytLWWVPMncvM0FuSGVMTkF1QnBWaHFLZGltTHNwaVBp?=
 =?utf-8?B?RXBOS0VyQzVhbGtWOG5yRVN1VVNINTFCa1lnb0duNll5Z1JYeHlXSENvRnhu?=
 =?utf-8?B?Q3c4bUdSYmYyMWwxMEdaYjBBaXFrTzNUZVJINUFxYTkvQ3ByYU81NTRROEtq?=
 =?utf-8?B?RDBDNDdBQlE5djlIS3V2WTRsTmNLdFA3LzZad1BXOWVLQ0Z3VzJBb2NHTzdR?=
 =?utf-8?B?SWw0SmFDdzBibVZLQnE1MS9kK0tLMXRVbW95UjgzaHF4bW5uU1kxOW5NLzZu?=
 =?utf-8?B?WnZHZk5CbTYrN3htM2tZSTZqeU5kRGc5WDBqeGRKdHZONmlkY3p3SFJjSmdu?=
 =?utf-8?B?a3A3UytUMmE3YVdkSHYwZ29BTEh4WVBFaXFVMHhEdzJyays1Q2lpQnpMb3Fz?=
 =?utf-8?B?UDJ5RVdvb3lwS3JSNzhUWGRaaFU4K3UxcFdvS1VOZEl3cHU4UUpVcFZxVWVU?=
 =?utf-8?B?VTdNdTRZTXhsYUpzVmhnbis2elMxeVN4OHVDRGc4MUNMNWcwcUlQM1dEMC9W?=
 =?utf-8?B?bk1ZUlM0Ykp6aXVocDk4dnUxVk5WVWtSOVdkUmNTM0FFUVFjaGFYOTErMXZU?=
 =?utf-8?B?L1VsSUE3a2V6Y1VHZkxXMkZCMWhBZmFKSHN2TDRtdGRaajR6dTkxeFZLZk9I?=
 =?utf-8?B?VHF5REg3NEZXTUhPamRhZzdCWGZsV0t4REJuZG14UnI1cWlRVUhzeFJwK2F2?=
 =?utf-8?B?U0pmT3BBcjNkaTNwYTJTbmVvTVR2Z1dHdXlyRHhuT2RsV2ZpTHNoQVZFS0l5?=
 =?utf-8?B?SEhTNjIxUktBdFM1MlJYM2RwY0J1ZkpSYWtNcGxPc2o4OFdHRHZOT1ZhcWhE?=
 =?utf-8?B?LzNWMklCeXdvN1dJaEtqcnAyV1Z5dTlRckxZeVhUVTRTMXlFNU1ZYVorZkJ2?=
 =?utf-8?B?ek03b3M1TEprMGx4QnFsSDhyejAzZmdqRDI0UTdyR08vNDNhZ3kwQkx2SE9F?=
 =?utf-8?B?amFiUEl3NnJSbXY5L0F5QkJvaUdnMDEvbVlsNmxKd01Ec3RSYXc2eXlIdVJN?=
 =?utf-8?B?U09uM3NBSmRLQ2hKT1FIaFlEM0VyaldYcjZvTmwxZWdvMzRsM1ZLTVZTWnJp?=
 =?utf-8?B?QzJ6Z2c5bHMrcHFCQmhZbHpMenZKNkpiWDZtSXhTNzcvbURha2lEK1doSUJ4?=
 =?utf-8?B?cW4xNmQ3SGprSnFwRGRhbUpaVHAxQ3ZYR204K1hVajBLZUhXbnBDUEdCcmFi?=
 =?utf-8?B?cG1TdVQrK0FYcG93QVBOVkFXQkFhYk95Z0I1MG5NVkZTNGdnWjkyUFdMOHZT?=
 =?utf-8?B?WFpMbkVqREhkVHEyM296UitTNHhrSGdYUjVPc20zREtGZHI2TjNabjVYZWE4?=
 =?utf-8?B?Q1oxZGNVWjlOZ0E4RUNmVjdQNzBmcmxTTXRlQ0VUKzZLbUNoN2FpQ0NwVGd4?=
 =?utf-8?B?cGlwWXZueTdMR1Z0NjhLLzl4Q0hzMndEQUNTa0ZJekQ1WFJkR0dvUjlJbVdU?=
 =?utf-8?B?SmdBRVV4NXBIMnl6aVpZNmNYOFhxUnlJY2c5V1N3UEpOMFp6Z3hncVVDOGNs?=
 =?utf-8?B?L1poa05HOWJCc3YwVjNVZVlTRFg0ZjQ0RWJUY0NvNzBsb2x0Z2FiNGcrem9K?=
 =?utf-8?Q?/CyQ16aXZ2wFH8Mncz?=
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
X-OriginatorOrg: vmb-tech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: ba02f391-b9a7-4cfa-5c15-08df55d6df84
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 09:29:07.0689
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e8919be-361e-4fdd-b7d0-79a9f2e3ed0d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8AtZ03nQA1p8YbrGMIAUQGJMR1rS2h2nBcgAfkvdVOEYcPumwK0cUvdmUGQozh4rJWvNXA4AhSe9ahsfqbDJuA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO9P123MB8493

V2hlbiB3cml0aW5nIHRvIGl0cyBiYWNraW5nIGZpbGUsIHRoZSBsb29wIGRyaXZlciBkb2VzIG5v
dCBjb3JyZWN0bHkKaGFuZGxlIHNob3J0IHdyaXRlcy4gSWYgdGhlIGJhY2tpbmcgZmlsZSB3cml0
ZXMgZmV3ZXIgYnl0ZXMgdGhhbgpyZXF1ZXN0ZWQsIGxvb3AgY2FuIGluY29ycmVjdGx5IGNvbXBs
ZXRlIHRoZSBlbnRpcmUgYmxvY2sgcmVxdWVzdApzdWNjZXNzZnVsbHksIHJlc3VsdGluZyBpbiBz
aWxlbnQgZGF0YSBsb3NzLgoKQ29tbWl0IGJjMDdjMTBhMzYwMyAoImJsb2NrOiBsb29wOiBzdXBw
b3J0IERJTyAmIEFJTyIpIGludHJvZHVjZWQgYW4KYXN5bmNocm9ub3VzIGNvbXBsZXRpb24gcGF0
aCB0aGF0IGRpZCBub3QgaGFuZGxlIHNob3J0IHJlYWRzL3dyaXRlcwpjb3JyZWN0bHkuCgpDb21t
aXQgZjlkZTE0YmM3ZTdhICgibG9vcDogaGFuZGxlIHNob3J0IERJTyByZWFkcyIpIGFkZGVkIGhh
bmRsaW5nIGZvcgpzaG9ydCByZWFkcywgYnV0IGRpZCBub3QgYWRkcmVzcyBzaG9ydCB3cml0ZXMu
CgpDb21taXQgZjJmZWQ0NDFjNjliICgibG9vcDogc3RvcCB1c2luZyB2ZnNfaXRlcl97cmVhZCx3
cml0ZX0gZm9yCmJ1ZmZlcmVkIEkvTyIpIGNoYW5nZWQgYnVmZmVyZWQgSS9PIHRvIHVzZSB0aGUg
YXN5bmNocm9ub3VzIHBhdGgsIHdoZXJlCnNob3J0IHdyaXRlcyB3ZXJlIGluY29ycmVjdGx5IHRy
ZWF0ZWQgYXMgc3VjY2Vzc2Z1bC4KClRoZSBwYXRjaCBtb3ZlcyBzaG9ydCBJL08gaGFuZGxpbmcg
dG8gaXRzIG93biBoZWxwZXIsIGFuZCBoYW5kbGVzIHNob3J0CndyaXRlcyBpbiBhIHNpbWlsYXIg
d2F5IHRvIHNob3J0IHJlYWRzLCBhZHZhbmNpbmcgdGhlIHJlcXVlc3QgYW5kCnJldHJ5aW5nIHRo
ZSByZW1haW5pbmcgZGF0YS4KClplcm8tbGVuZ3RoLCBvdmVyc2l6ZWQgb3Igbm9uLXNlY3Rvci1h
bGlnbmVkIGNvbXBsZXRpb25zIHJlc3VsdCBpbgpCTEtfU1RTX0lPRVJSLiBJZiBhIHNob3J0IHJl
YWQgY2Fubm90IGJlIGNvbXBsZXRlZCwgdGhlIHJlbWFpbmluZyByZWFkCmRhdGEgaXMgemVyb2Vk
IGJlZm9yZSBmYWlsaW5nIHRoZSByZXF1ZXN0LgoKRml4ZXM6IGJjMDdjMTBhMzYwMyAoImJsb2Nr
OiBsb29wOiBzdXBwb3J0IERJTyAmIEFJTyIpCkZpeGVzOiBmMmZlZDQ0MWM2OWIgKCJsb29wOiBz
dG9wIHVzaW5nIHZmc19pdGVyX3tyZWFkLHdyaXRlfSBmb3IgYnVmZmVyZWQgSS9PIikKU2lnbmVk
LW9mZi1ieTogVmlsbGUgQmFpbGxpZSA8dmlsbGVAdm1iLXRlY2guY29tPgotLS0KQ2hhbmdlcyBp
biB2NDoKLSBSZW1vdmUgV0FSTl9PTl9PTkNFIGZyb20gdW5hbGlnbmVkIGNvbXBsZXRpb25zLgot
IEV4cGFuZCBzaG9ydC9yZWFkIGhlbHBlciBjb21tZW50IHdpdGggcmVzcGVjdCB0byBibGtfdXBk
YXRlX3JlcXVlc3QKICBsaW1pdGF0aW9ucyBhbmQgYWxpZ25tZW50LgoKVGVzdGluZzoKLSBUZXN0
ZWQgb24geDg2LTY0IHVzaW5nIGtlcm5lbCA5NDM3ZWU4YjZjZjYgaW4gYSBRRU1VIGd1ZXN0Lgot
IENvbmZpcm1lZCB0aGF0IHRoZSBidWcgaXMgcHJlc2VudCB3aXRoIGYyZmVkNDQxYzY5YiBhbmQg
YWJzZW50IGluIGl0cyBwYXJlbnQuCi0gVXNlZCBhIEZVU0UtYmFzZWQgZmlsZXN5c3RlbSBpbXBs
ZW1lbnRpbmcgc2hvcnQgd3JpdGVzIHRvIHJlcHJvZHVjZSB0aGUgaXNzdWUuCgogZHJpdmVycy9i
bG9jay9sb29wLmMgfCA1OSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tLS0t
LS0tLQogMSBmaWxlIGNoYW5nZWQsIDM5IGluc2VydGlvbnMoKyksIDIwIGRlbGV0aW9ucygtKQoK
ZGlmZiAtLWdpdCBhL2RyaXZlcnMvYmxvY2svbG9vcC5jIGIvZHJpdmVycy9ibG9jay9sb29wLmMK
aW5kZXggYTMzMjVjZWFiNDg0Li43YmNmODVlYzRiOWEgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvYmxv
Y2svbG9vcC5jCisrKyBiL2RyaXZlcnMvYmxvY2svbG9vcC5jCkBAIC0yODIsMzggKzI4Miw1NyBA
QCBzdGF0aWMgaW50IGxvX3JlcV9mbHVzaChzdHJ1Y3QgbG9vcF9kZXZpY2UgKmxvLCBzdHJ1Y3Qg
cmVxdWVzdCAqcnEpCiAJcmV0dXJuIHJldDsKIH0KIAotc3RhdGljIHZvaWQgbG9fY29tcGxldGVf
cnEoc3RydWN0IHJlcXVlc3QgKnJxKQorLyoKKyAqIFNob3J0IHJlYWQgb3Igd3JpdGUgLSBpZiB3
ZSBnZXQgc29tZSBkYXRhLCBhZHZhbmNlIG91ciByZXF1ZXN0IGFuZCByZXRyeSBpdC4KKyAqIElm
IHdlIGdldCBubyBkYXRhLCBhbiBvdmVyc2l6ZWQgY29tcGxldGlvbiwgb3IgYSBub24tc2VjdG9y
LWFsaWduZWQKKyAqIGNvbXBsZXRpb24sIGVuZCB0aGUgcmVxdWVzdCB3aXRoIEVJTyBhbmQgemVy
byBhbnkgcmVtYWluaW5nIHJlYWQgZGF0YS4KKyAqCisgKiBVbmFsaWduZWQgY29tcGxldGlvbnMg
Y2Fubm90IGJlIHBhc3NlZCB0byBibGtfdXBkYXRlX3JlcXVlc3QoKSwgd2hpY2gKKyAqIGFkdmFu
Y2VzIHJxLT5fX3NlY3RvciBpbiBTRUNUT1JfU0laRSB1bml0cy4gQmFja2luZyBmaWxlcyBjYW4g
bGVnaXRpbWF0ZWx5CisgKiByZXR1cm4gdW5hbGlnbmVkIGNvdW50cywgc28gcmVqZWN0IHRoZXNl
IHdpdGhvdXQgYSB3YXJuaW5nLgorICovCitzdGF0aWMgdm9pZCBsb19oYW5kbGVfc2hvcnRfaW8o
c3RydWN0IHJlcXVlc3QgKnJxKQogewogCXN0cnVjdCBsb29wX2NtZCAqY21kID0gYmxrX21xX3Jx
X3RvX3BkdShycSk7Ci0JYmxrX3N0YXR1c190IHJldCA9IEJMS19TVFNfT0s7CiAKLQlpZiAoY21k
LT5yZXQgPCAwIHx8IGNtZC0+cmV0ID09IGJsa19ycV9ieXRlcyhycSkgfHwKLQkgICAgcmVxX29w
KHJxKSAhPSBSRVFfT1BfUkVBRCkgewotCQlpZiAoY21kLT5yZXQgPCAwKQotCQkJcmV0ID0gZXJy
bm9fdG9fYmxrX3N0YXR1cyhjbWQtPnJldCk7Ci0JCWdvdG8gZW5kX2lvOwotCX0KKwlpZiAoIWNt
ZC0+cmV0IHx8ICFJU19BTElHTkVEKGNtZC0+cmV0LCBTRUNUT1JfU0laRSkpCisJCWdvdG8gZmFp
bDsKKwlpZiAoV0FSTl9PTl9PTkNFKGNtZC0+cmV0ID4gYmxrX3JxX2J5dGVzKHJxKSkpCisJCWdv
dG8gZmFpbDsKIAotCS8qCi0JICogU2hvcnQgUkVBRCAtIGlmIHdlIGdvdCBzb21lIGRhdGEsIGFk
dmFuY2Ugb3VyIHJlcXVlc3QgYW5kCi0JICogcmV0cnkgaXQuIElmIHdlIGdvdCBubyBkYXRhLCBl
bmQgdGhlIHJlc3Qgd2l0aCBFSU8uCi0JICovCi0JaWYgKGNtZC0+cmV0KSB7Ci0JCWJsa191cGRh
dGVfcmVxdWVzdChycSwgQkxLX1NUU19PSywgY21kLT5yZXQpOwotCQljbWQtPnJldCA9IDA7Ci0J
CWJsa19tcV9yZXF1ZXVlX3JlcXVlc3QocnEsIHRydWUpOwotCX0gZWxzZSB7CisJYmxrX3VwZGF0
ZV9yZXF1ZXN0KHJxLCBCTEtfU1RTX09LLCBjbWQtPnJldCk7CisJY21kLT5yZXQgPSAwOworCWJs
a19tcV9yZXF1ZXVlX3JlcXVlc3QocnEsIHRydWUpOworCXJldHVybjsKKworZmFpbDoKKwlpZiAo
cmVxX29wKHJxKSA9PSBSRVFfT1BfUkVBRCkgewogCQlzdHJ1Y3QgYmlvICpiaW8gPSBycS0+Ymlv
OwogCiAJCXdoaWxlIChiaW8pIHsKIAkJCXplcm9fZmlsbF9iaW8oYmlvKTsKIAkJCWJpbyA9IGJp
by0+YmlfbmV4dDsKIAkJfQorCX0KKwlibGtfbXFfZW5kX3JlcXVlc3QocnEsIEJMS19TVFNfSU9F
UlIpOworfQorCitzdGF0aWMgdm9pZCBsb19jb21wbGV0ZV9ycShzdHJ1Y3QgcmVxdWVzdCAqcnEp
Cit7CisJc3RydWN0IGxvb3BfY21kICpjbWQgPSBibGtfbXFfcnFfdG9fcGR1KHJxKTsKIAotCQly
ZXQgPSBCTEtfU1RTX0lPRVJSOwotZW5kX2lvOgotCQlibGtfbXFfZW5kX3JlcXVlc3QocnEsIHJl
dCk7CisJaWYgKGNtZC0+cmV0IDwgMCkgeworCQlibGtfbXFfZW5kX3JlcXVlc3QocnEsIGVycm5v
X3RvX2Jsa19zdGF0dXMoY21kLT5yZXQpKTsKKwkJcmV0dXJuOwogCX0KKworCWlmIChjbWQtPnJl
dCAhPSBibGtfcnFfYnl0ZXMocnEpICYmCisJICAgIChyZXFfb3AocnEpID09IFJFUV9PUF9SRUFE
IHx8IHJlcV9vcChycSkgPT0gUkVRX09QX1dSSVRFKSkgeworCQlsb19oYW5kbGVfc2hvcnRfaW8o
cnEpOworCQlyZXR1cm47CisJfQorCisJYmxrX21xX2VuZF9yZXF1ZXN0KHJxLCBCTEtfU1RTX09L
KTsKIH0KIAogc3RhdGljIHZvaWQgbG9fcndfYWlvX2RvX2NvbXBsZXRpb24oc3RydWN0IGxvb3Bf
Y21kICpjbWQpCi0tIAoyLjQzLjAKCg==
