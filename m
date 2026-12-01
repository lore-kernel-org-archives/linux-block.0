Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.100.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796158169;
	b=2AAi9lKitS+LDQKqgyuXJb9oGfswxDF9NAUUbCOOHwaYxcXFeSY+LQlNCAGsg/fETN38
	 5h/TI9mKUNhGQSplhTdJl5UE3qulG8tfvnpqZtFHk60JqViRPMsQKfkvu86eA+XY3YnwX
	 jCUn73BLjqtWQCIbsBY1/+T/5kngAwgRx0at7IJ7Htgu8j9AJYeI93rMJ37J5/qunLcuV
	 NwG19xzEVTFY/6Gc9zVyZXDaQDsjMPSbaEdU1W7YJP/IMjiuipWfj3H2PUQ/NkVkMoJKb
	 YxDFrRpOIYILL0kxyoMPauPvUz5nX7z7MDUNGNdPIqiDBNS7MMlpu/VfdMci6cT5PRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158169;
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
	bh=x079gsI01fKaGmVmS98vj/04m/dIM2zYlnbCjeKgVa4=;
	b=oX8QkFOYIC6Xb4vRUEItRMXVVaB57hgy5y4s/4kuXHKXPv2vgawJXfk3OzLUpMB5nJHI
	 YHo0Rc/+XrNAxDWdSgRrnEOmSJ7s7EgnIAn0hA80CE2l8KLhLEB5wziA8o6bY28YA8w+j
	 XO8Kbq89V6qVYUUzuQZlA9ivWAjzLFnpL5RWy/gvYIR374WkLEhltpj0HCpDTPU8fJ6rd
	 3D3sSWa0d6GlepWc/wZSSkMC4GJ2Q8GBAtlZ4G5b7FNToDUqKAJk9cdiQ1LfC7ibyh3Cy
	 uFmXhAIqjQfX4e2UjGq+C4RQI28E3RwlrFssyuWaoLC/wQBwjXdfZw6wkqglicVP3Kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=vmb-tech.com;
	spf=pass smtp.mailfrom=vmb-tech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.100.139
Received: from CWXP265CU009.outbound.protection.outlook.com (mail-ukwestazon11021139.outbound.protection.outlook.com [52.101.100.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 344DC606A31A
	for <linux-block@vger.kernel.org>; Tue,  1 Dec 2026 20:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 344DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=vmb-tech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vmb-tech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DsTsuVm6NpLLYJ1u1TaTizwFJqJw62UK5exC1dPDuKqb9jNyHvtyUH06BxMlyXrsXpleXD9qIviiSQO0Fz7lt3WMb9CGaZ7S3Opg5CjWZ8NRcuw5h/IbGxFLwlIT62bhdtYZzUFN/NiTqXsUYaPXKyoD5ChRCb8s/lEjHhNX4ZskQulnlIhDhygM74L7p/PsrmpuNn3b74b3Jewk74ZXgujTkPDu4+lxDEybxkVgcbEDKyDJed1YkLSTFkjLj90+3uggbFZvkE5W8OqBIGo+/v53Bc82D5fJ60TkLCgfPPRDHYjCtxhAZyvl+1cfLKerwV38PFWJbiScVN38tVI79g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=x079gsI01fKaGmVmS98vj/04m/dIM2zYlnbCjeKgVa4=;
 b=EHVhKwRIAoBFdcPq8ZsscWpgemLEoTD1hHrME+SkuhyXZxapZuTRt9NymlJ35Tr9WPH+cjkx1j9z6JYmDXbuzHC7DGLHiPw9wWf+MagnxqylxvrjWn1PypqUD06JKsBlnugTHULUgUVLYB+NJYyPMj9NchrLbQW+iQk3fc+2GcXTAPlDKq5FA7rYc8RXhljl5sTkq7Bo+nVlRbU+VoVKq23vMykUDN340zWiqzipTVh9YzS3Jn8T3Hhx6dhucbp2lVa1wvcjViYtPINKzkK2vMkxTbnZWtCJmQnvX77UBO2siWuDh/Y2++8TkBJlBnJixgNXWJxencs/3NJ4LfKOqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vmb-tech.com; dmarc=pass action=none header.from=vmb-tech.com;
 dkim=pass header.d=vmb-tech.com; arc=none
Received: from LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:490::15)
 by LO6P123MB6917.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:304::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 20:49:25 +0000
Received: from LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM
 ([fe80::da2d:8a3f:ff90:b208]) by LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM
 ([fe80::da2d:8a3f:ff90:b208%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 20:49:25 +0000
From: Ville Baillie <ville@vmb-tech.com>
To: "axboe@kernel.dk" <axboe@kernel.dk>
CC: "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>,
	"bvanassche@acm.org" <bvanassche@acm.org>, "hch@infradead.org"
	<hch@infradead.org>, "christian@brauner.io" <christian@brauner.io>, Ville
 Baillie <ville@vmb-tech.com>
Subject: [PATCH v3] loop: retry short writes
Thread-Topic: [PATCH v3] loop: retry short writes
Thread-Index: AQHdgdVzBVaTrJGCsk+s0wdGJQls3g==
Date: Tue, 1 Dec 2026 20:49:25 +0000
Message-ID: <20261201204920.2835539-1-ville@vmb-tech.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vmb-tech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LOBP123MB8521:EE_|LO6P123MB6917:EE_
x-ms-office365-filtering-correlation-id: fe156d96-327f-4c7b-865e-08df4fec95d1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|38070700021|10067099003|56012099006|7055299009|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261021123027099003|261022105027099003|261022075727099003|261009223027099003|18002099003;
x-microsoft-antispam-message-info:
 qFNzTvn38FdJGs4d6stA8mrYsWQjohHdIXSnOUNwEoRLjFP7oQU3FAftbB8d/1nuXRqyjaHlYXiBmnmvfaXqhIPM//3nqxc8CKVAW1yVDO3EF21HFVrjxzSlW6HkMoybHzkrL0JYEOg0S+/BZYqDxr4mqCd36y9KZjzXnS3Ck0XzF+E8J/fvHXjeFowFTW4Bc3vTJzPGHcBpfsavQCPGAatfIYAbFdDUM1qZuTCw1nusavskY7VInYrhAMkbNn9UZcF04+o97TnsjGmSrOXjA8+4vtdQ3/XJyfp9FSD7alJbeCjcMZdeTx62lQCmk97TatnNqhAYA3XfHOg95rQfw/iXcX+opcJI5wpbB1mFCqjNf6dmXu9xhJ56cMAnrrivRguTZO3MiwVoiKn3jS3xk+4Y8uD0cDeg/q9Yxf/4TVCbh6D2yPZLJqRFTslGFLKVnTPWjntS0LUtPPyM1kJ7AW3/hdkbMn+4xFK3L9dmUmFVkFHIM9WN6IDk6KkvqIBDYXUxC5dZjaqrTVGaeICqtvc9YsMzHIV1Srm2YAp8B+vqaTW3MX3BRBMcMB4907bhC+gMx+WAoxKwHs/AGeBY97soCjmzMevGJjupt4xWQNWUUTLydBq8Hch+JhDoC2Q/q06oQqVyu/e6XWbnhdVnBN1LCdp8km0WvpZllZfGNnYLqr6wPQEXAnffpEl/HnxAnDGiKWgwD3lZypxf52RzctzIcdg3GBgOsxqEzAuYcE0HAfrloxpFgqBgkb8y54sL
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(38070700021)(10067099003)(56012099006)(7055299009)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261021123027099003)(261022105027099003)(261022075727099003)(261009223027099003)(18002099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RVFrTWF0U3Q3aXNZbi9IeC9EcUtqL0p3dzlyMzR0QThYN1ZqdE50aFo5QmFB?=
 =?utf-8?B?Q0JxZ05qRWxJdStyMEdzMnZMaERNeUUvejlyRjhqVnR5dU5DUUlRS1NyNXU2?=
 =?utf-8?B?SVVFb3ExK202dERCM1BoejRlK1dOZW5ydFFwRnhDaXc5czd0d29aRWczYWhR?=
 =?utf-8?B?RGhRR1Vwd2NMaDlOajhBUWoweVJ6OEpwVmQ1amlaaFFmTUw1a2prMkFoc1Fh?=
 =?utf-8?B?YXd5cXdGSklYcUdkOWZYYzI5aWR1c0twd3FMSVhRMGhNQXZqREpJTjlDWElh?=
 =?utf-8?B?WFFzdzJyZXpQYUJvQVRtOUg0N3dNUGtXTDlCQTBvZVJhdEptTitxSDA1M0Jx?=
 =?utf-8?B?enNnaHNEYnBReXFUMVZlclhyWEFUTXh3S0t4TUV5Y2FLVDlBUURMMzRHck1j?=
 =?utf-8?B?TjU2Y2lvZ29ETVlFVVBtUlN5UzRRYlpmWHFRUk13M3g3QTFDMzZTUmJ1L3VQ?=
 =?utf-8?B?Sis4QmJlNWJJemRBbjdHV2JWbTVGUXFOa3p1bUJtajREekVPRjFwZmREWTJl?=
 =?utf-8?B?UXRBU3BlRkRPOWNCODRJd3plMkhmQTFXTGtJc1V6MUt4TndCRzlhalZaZndU?=
 =?utf-8?B?ZFFNTEdSb0hUbnRTc3JKR2ZuZXErUVJESEM2YllwMW9hTmIrWkRHTyt2RW93?=
 =?utf-8?B?VjRrVDBQTmF4NFFGOVEzREs0ekJJU0RtYldtRGNQZUNaWGNKdDQrT3o0RU9F?=
 =?utf-8?B?ajUyaWhHdk9aWFMySTNyMlB6QWcxc0ZkYUxiRFJMUEpqWlR4R1RXNFpYVHM0?=
 =?utf-8?B?OENOUEVNWkswK3dwSWZ4L0JHd1QvQ0I0aFVYTHVpcm55NEYzaE5ybUJ5ZFRy?=
 =?utf-8?B?c2Z3WkIrNVhJaEhZdHdpUFczR0NZRkJTL3psWjMyYVJkQWZtU2lncHFLMERj?=
 =?utf-8?B?RnRlKzBxQWo5UFg3NnpvVFFjajBOcHZzSTE2elBIR3pPbzVIOTdaTitRNEZH?=
 =?utf-8?B?cVhPUi9pR3pjcG1mdmRpT3lMVWhpN25md2VwK0VTUVJIQUdRbzh2WmI4cStu?=
 =?utf-8?B?WXEyTU9xcVMzYWVaN0ZaWmdpUm1HbVlUOFRXZzQzYWpWems5blRkc3gwdElF?=
 =?utf-8?B?TER0a1h2UGIzUGVVUkpTSUNIeUd1NlZBU3ltWWF2ZUlKL3g1bWFqYXBPVmhK?=
 =?utf-8?B?WXdrNnhiMGtkWW9naXYrS0ROTnE3bm5uN3piK1k1dXh2RGlNTFJUd2plVW8w?=
 =?utf-8?B?TFQ2Q3VtWjhLNnJERDI2ZHc5K0dtWXp3N2VETmUxU2QvZnlUK0NRbkViRk9C?=
 =?utf-8?B?MEhSVnVPWFYrSWVsWDlmd2N0UHlnNnBRSU03dmttM01BdGI3VVlmd2UwMGNF?=
 =?utf-8?B?Z0trWHo2M3phd3JKS0d2QktkMkdJL0Q1ZkdDamFLY1FkdExmdHZPOVJzeEE0?=
 =?utf-8?B?U2hsU25pZ2VYc2ZMMmFjOU9FeUxZUGR3TWlOQ0ptVU9qT3l6ekRpYTUwRTV0?=
 =?utf-8?B?ZGowMGMzRkZuQXd1SCt4Umk2bGZjWlgrdUFoU01VV2lHaUhRUUFLR21FNXBE?=
 =?utf-8?B?RzIwazFqZmxSaXBvcFFDTzYwclJlbXlEejBZK2Q5K2hPMFVQbWJXYWJ1OU9a?=
 =?utf-8?B?SDJpL20rd1RMWjhDOUlGSzlaTUlROTJKS1BCdHZKZTBJMmRkb0hFZHVqQU9i?=
 =?utf-8?B?c0RmNmxtcWo5R0FkUGhzRWc0VUNQSm5aaGxSZmlLUUVDU0dqSjExV1ZUUkFP?=
 =?utf-8?B?QjNDWXhwSTV2TnZjRk9KQzFwd1FVNm9PWXhMd2liU0FMZ0hlZDFUY3lFcGNo?=
 =?utf-8?B?N0VGd0VOY3hMMjgzS2hJaXpkWlptcmNoOTdKeVJTZlUwMThkdFVGNFZObURt?=
 =?utf-8?B?ekcwNjlrbHNPREgvV0JpV3ZZaFRQQUZHNEtEN1ZDSTNQRFRYMXk0MzBUVFlH?=
 =?utf-8?B?SS9zemhKUVJhNXFWb1o3aU80RXowSkRUMHpRclpkd05WbFpNbHd4bEYvZFdH?=
 =?utf-8?B?czJJYXkxTGZqdGdwM1h3a2hBSFkxWDV4TWo5UjNudmNNQ1BXU0tacXhWTlhU?=
 =?utf-8?B?RHBNd083VXJVMnZUWTFDQWt5QXU1czVHdVF3NENiUVdGQTNOZTYrNHE1L3Jl?=
 =?utf-8?B?NklQZjUzMEkyUGoycjVFdGY1RnorVmNQeFlYR0FHQUhzQ1FXY3d5bFdCSDdm?=
 =?utf-8?B?ODl6dm9OV3ROTkE5WlRnSVRNMEJlTGdORUVQUnVsZ0tTTUx2S2NwR1l5aisy?=
 =?utf-8?B?MTFSNzdWNzd0bkFJeUJnWDMzNG8zVjExL3dBbDBxWjg0L1pRN3N3ZGY0aUNU?=
 =?utf-8?B?YlQrQ3lEVjhjU3Z6Njk2andXOGtrdnVyS2Z6OGg1Zmk1U25YYUVDRkdJdk9H?=
 =?utf-8?Q?cZICOSHUBn3dYWr1hG?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: fe156d96-327f-4c7b-865e-08df4fec95d1
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 20:49:25.4263
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e8919be-361e-4fdd-b7d0-79a9f2e3ed0d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: GYvL4LbDPu0KFRbbqsx7/lD1Wmq5Ef/5mXEpeoEVYUFxoqRWPRKOBu/gGyAqqL+2THYS/7D9+TsCbm5RKImrTA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO6P123MB6917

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
biB2MzoKLSBBcHBseSBzdWdnZXN0aW9ucyBmcm9tIHYyIG1haWxpbmcgbGlzdCBmZWVkYmFjay4K
LSBSZW1vdmUgdGhlIHN5c2ZzLXNwZWNpZmljIHVzZSBjYXNlIGFuZCB0ZXN0IHdpdGggYSBGVVNF
LWJhY2tlZCBmaWxlc3lzdGVtLgoKVGVzdGluZzoKLSBUZXN0ZWQgb24geDg2LTY0IHVzaW5nIGtl
cm5lbCA5NDM3ZWU4YjZjZjYgaW4gYSBRRU1VIGd1ZXN0LgotIENvbmZpcm1lZCB0aGF0IHRoZSBi
dWcgaXMgcHJlc2VudCB3aXRoIGYyZmVkNDQxYzY5YiBhbmQgYWJzZW50IGluIGl0cyBwYXJlbnQu
Ci0gVXNlZCBhIEZVU0UtYmFzZWQgZmlsZXN5c3RlbSBpbXBsZW1lbnRpbmcgc2hvcnQgd3JpdGVz
IHRvIHJlcHJvZHVjZSB0aGUgaXNzdWUuCgogZHJpdmVycy9ibG9jay9sb29wLmMgfCA1NiArKysr
KysrKysrKysrKysrKysrKysrKysrKysrLS0tLS0tLS0tLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQs
IDM2IGluc2VydGlvbnMoKyksIDIwIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMv
YmxvY2svbG9vcC5jIGIvZHJpdmVycy9ibG9jay9sb29wLmMKaW5kZXggYTMzMjVjZWFiNDg0Li5j
NmRkNDI3OTUwNTQgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvYmxvY2svbG9vcC5jCisrKyBiL2RyaXZl
cnMvYmxvY2svbG9vcC5jCkBAIC0yODIsMzggKzI4Miw1NCBAQCBzdGF0aWMgaW50IGxvX3JlcV9m
bHVzaChzdHJ1Y3QgbG9vcF9kZXZpY2UgKmxvLCBzdHJ1Y3QgcmVxdWVzdCAqcnEpCiAJcmV0dXJu
IHJldDsKIH0KIAotc3RhdGljIHZvaWQgbG9fY29tcGxldGVfcnEoc3RydWN0IHJlcXVlc3QgKnJx
KQorLyoKKyAqIFNob3J0IHJlYWQgb3Igd3JpdGUgLSBpZiB3ZSBnZXQgc29tZSBkYXRhLCBhZHZh
bmNlIG91ciByZXF1ZXN0IGFuZCByZXRyeSBpdC4KKyAqIElmIHdlIGdldCBubyBkYXRhLCBlbmQg
dGhlIHJlcXVlc3Qgd2l0aCBFSU8gYW5kIHplcm8gYW55IHJlbWFpbmluZyByZWFkIGRhdGEuCisg
Ki8KK3N0YXRpYyB2b2lkIGxvX2hhbmRsZV9zaG9ydF9pbyhzdHJ1Y3QgcmVxdWVzdCAqcnEpCiB7
CiAJc3RydWN0IGxvb3BfY21kICpjbWQgPSBibGtfbXFfcnFfdG9fcGR1KHJxKTsKLQlibGtfc3Rh
dHVzX3QgcmV0ID0gQkxLX1NUU19PSzsKIAotCWlmIChjbWQtPnJldCA8IDAgfHwgY21kLT5yZXQg
PT0gYmxrX3JxX2J5dGVzKHJxKSB8fAotCSAgICByZXFfb3AocnEpICE9IFJFUV9PUF9SRUFEKSB7
Ci0JCWlmIChjbWQtPnJldCA8IDApCi0JCQlyZXQgPSBlcnJub190b19ibGtfc3RhdHVzKGNtZC0+
cmV0KTsKLQkJZ290byBlbmRfaW87Ci0JfQorCWlmICghY21kLT5yZXQpCisJCWdvdG8gZmFpbDsK
KwlpZiAoV0FSTl9PTl9PTkNFKGNtZC0+cmV0ID4gYmxrX3JxX2J5dGVzKHJxKSkpCisJCWdvdG8g
ZmFpbDsKKwlpZiAoV0FSTl9PTl9PTkNFKCFJU19BTElHTkVEKGNtZC0+cmV0LCBTRUNUT1JfU0la
RSkpKQorCQlnb3RvIGZhaWw7CiAKLQkvKgotCSAqIFNob3J0IFJFQUQgLSBpZiB3ZSBnb3Qgc29t
ZSBkYXRhLCBhZHZhbmNlIG91ciByZXF1ZXN0IGFuZAotCSAqIHJldHJ5IGl0LiBJZiB3ZSBnb3Qg
bm8gZGF0YSwgZW5kIHRoZSByZXN0IHdpdGggRUlPLgotCSAqLwotCWlmIChjbWQtPnJldCkgewot
CQlibGtfdXBkYXRlX3JlcXVlc3QocnEsIEJMS19TVFNfT0ssIGNtZC0+cmV0KTsKLQkJY21kLT5y
ZXQgPSAwOwotCQlibGtfbXFfcmVxdWV1ZV9yZXF1ZXN0KHJxLCB0cnVlKTsKLQl9IGVsc2Ugewor
CWJsa191cGRhdGVfcmVxdWVzdChycSwgQkxLX1NUU19PSywgY21kLT5yZXQpOworCWNtZC0+cmV0
ID0gMDsKKwlibGtfbXFfcmVxdWV1ZV9yZXF1ZXN0KHJxLCB0cnVlKTsKKwlyZXR1cm47CisKK2Zh
aWw6CisJaWYgKHJlcV9vcChycSkgPT0gUkVRX09QX1JFQUQpIHsKIAkJc3RydWN0IGJpbyAqYmlv
ID0gcnEtPmJpbzsKIAogCQl3aGlsZSAoYmlvKSB7CiAJCQl6ZXJvX2ZpbGxfYmlvKGJpbyk7CiAJ
CQliaW8gPSBiaW8tPmJpX25leHQ7CiAJCX0KKwl9CisJYmxrX21xX2VuZF9yZXF1ZXN0KHJxLCBC
TEtfU1RTX0lPRVJSKTsKK30KIAotCQlyZXQgPSBCTEtfU1RTX0lPRVJSOwotZW5kX2lvOgotCQli
bGtfbXFfZW5kX3JlcXVlc3QocnEsIHJldCk7CitzdGF0aWMgdm9pZCBsb19jb21wbGV0ZV9ycShz
dHJ1Y3QgcmVxdWVzdCAqcnEpCit7CisJc3RydWN0IGxvb3BfY21kICpjbWQgPSBibGtfbXFfcnFf
dG9fcGR1KHJxKTsKKworCWlmIChjbWQtPnJldCA8IDApIHsKKwkJYmxrX21xX2VuZF9yZXF1ZXN0
KHJxLCBlcnJub190b19ibGtfc3RhdHVzKGNtZC0+cmV0KSk7CisJCXJldHVybjsKIAl9CisKKwlp
ZiAoY21kLT5yZXQgIT0gYmxrX3JxX2J5dGVzKHJxKSAmJgorCSAgICAocmVxX29wKHJxKSA9PSBS
RVFfT1BfUkVBRCB8fCByZXFfb3AocnEpID09IFJFUV9PUF9XUklURSkpIHsKKwkJbG9faGFuZGxl
X3Nob3J0X2lvKHJxKTsKKwkJcmV0dXJuOworCX0KKworCWJsa19tcV9lbmRfcmVxdWVzdChycSwg
QkxLX1NUU19PSyk7CiB9CiAKIHN0YXRpYyB2b2lkIGxvX3J3X2Fpb19kb19jb21wbGV0aW9uKHN0
cnVjdCBsb29wX2NtZCAqY21kKQotLSAKMi40My4wCgo=
