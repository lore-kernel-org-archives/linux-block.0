Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796133745;
	b=sa/mRIZSr99ILoACOVgtkcldu4H2T1576p6MVnQbm9ys1ND3/P4lIdxXGWsUp4uvxUN/
	 5BhA9CwQqtKjuF8yWlx5TSHgwthWpAm6CM9ODHM79G9qZs/XaX8HzxLiG4SPKYehxrvRD
	 tknpWCU8VJwzYRRBdZEg3qDZ+PBzYVOScfSGLV0oDeNqVk+cSMT7ZCm+N2VYGFMK6P70c
	 VUETkAf/XXiGyflN4BDj5nGEtHeINdDJmDqxeuU6Ikrbd5i7pGOlucePY9Qih4cy/OXj/
	 IaMuz/H5EbbTBTJTj4aOBgUn8xd41zYcdM0OeakmPxV/WXyM8L5U8Ob2XcvUE8Fu7+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133745;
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
	bh=XtLqlhtJRlhnHHNvLGaXGfqHTKv+t55bXd/QBD/t6Bs=;
	b=VL437ZxZWfjb9MUiFWsmNjHXkw3CnnxGgi1pzzJfkN8ezs3njpsO18qr9E1qMF6Tngqd
	 vjjHptgSNUg7pSPX6YGbEpvkdvhs3btkRfhdidpQp4qQM8igg4HmhnnqWCFSmx6UIGDCZ
	 +3b6eVbys96Na8rxdokhnrvVILLkVUh15DGh+hpYn9ADfX7oGqTxWjCJfwMYNAkeTThFE
	 8CcMnSJjS2E7FncyXqWBNqwNb4HrinV7oAE82T9cTALv8JxWvWffij9M6BgiTpRfk/g4a
	 bPmpPG+VlAJyOq0bfvSzmFZ+BYIlgIF36tQWj+WsmJ4V4QjQ2oGArJnR0VeZ/pGwPHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b="X4oxud0/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.13
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19012013.outbound.protection.outlook.com [52.103.23.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D7D606A32C;
	Tue,  1 Dec 2026 14:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33D7D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=X4oxud0/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LN21YSLZw1qGbZjiXpPbkoL/cQVLPjCEw565fVbCrBBzqneSxbI01CZW97EqjbT6eIaVRRZpxGc1nSP1HtA2pMYOhkdRR351akHMZsu70kYnm3IDxU1wuabo+8IJdLn9oguaD8QESe+l+m9UgEtlZlrBwlszP7084GVdxgwHpkLsU6pba41VGrfstkyAySAF9P4cXSiVHGGsETh/sVkvZ2iaRKdzaxHCwiEjsv5VMStfhZaRqRNOWW4Vaf7bMBwmvVRalE8XYP0WXx9KXXcqbArlhDFMPuPQb1eIkVyq7VqiPguuVKKjjjVkM5RKanS6yc/mmz/U8ygMIo3hRpYnmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=XtLqlhtJRlhnHHNvLGaXGfqHTKv+t55bXd/QBD/t6Bs=;
 b=MbIu0cLwv8eCvg0IFUCHEArHqBkyz+qgG2EJkbeCBcgKtMToLeUFfx14DgZvI0ZjSNsFr/gI53QandVmnvs7OyTT7Yj9EETDhP/GNH2hgf/HNb7j+gareLP5yNLtompjwJbLN4IxAfv1GagjHvVqJ6iKUE8ZJYb18eCKaS0+qq5GNftCcnfQJ+YGBPKutaQpt0JFKunWIaKjN+ihr4+KK2RaNheViCaRFXoXRie61DOMKQx5FBU758F51uE6NcvE6he0rHzrjRE9v5ltiHHNzyNycZgRVV88PbOvshiRCmN5kbqmHLc6OmpV+mv10adneX658aFw4i7MShVddI7PyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XtLqlhtJRlhnHHNvLGaXGfqHTKv+t55bXd/QBD/t6Bs=;
 b=X4oxud0/vDdj9EIegeWjlbCF+DfIR6loMFt8qQ69r6Vvui7L4Rx9GsZ4sHU8E6CvTNMGUd9cUu3e6W+sA/qiRgWcp0D/I4m/TFhuzRczSZ7IBSDzT09F9L+O4mIPMFxPJxdYPKoOpJWzg651lVh64TDQcQsGiRc13ZTLHBhXM0EGPie4oT04EJCX/2Gcxvtt2MuaULx5PQGX+trnjYytOXCI6pPOTPcqAIWXlD7URzencw/zZ6/9wDxl9VtXBbpRC5ugbkkNTW/Esr0nebJOuN5Utg3TVvKUyRpjrqkTVNAEUa5NRzBqp55rqwTMb27ZNATMeSbClMKv4tD2C7oZ1g==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by FT1PR05MB999163.namprd05.prod.outlook.com (2603:10b6:170:13::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 14:02:23 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 14:02:23 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: "axboe@kernel.dk" <axboe@kernel.dk>
CC: "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>, Damien Le
 Moal <dlemoal@kernel.org>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: [PATCH v4 3/4] null_blk: reject zone counts that overflow unsigned
 int
Thread-Topic: [PATCH v4 3/4] null_blk: reject zone counts that overflow
 unsigned int
Thread-Index: AQHdgZyWsBeuUFV55Eii2HGa235T/w==
Date: Tue, 1 Dec 2026 14:02:23 +0000
Message-ID: <20261201140222.346119-1-x-professor@outlook.com>
References: <20261201140157.345892-1-x-professor@outlook.com>
In-Reply-To: <20261201140157.345892-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|FT1PR05MB999163:EE_
x-ms-office365-filtering-correlation-id: a9058ac5-594e-44b0-e900-08df4fb3b929
x-microsoft-antispam:
 BCL:0;ARA:14566002|15080799012|38102599003|24121999003|22091999003|31061999003|8062599012|19110799012|2604032031799003|4140399003|8060799015|41001999006|24021099003|25010399006|440099028|3412199025|102099032|52005399003|40105399003|26121999007;
x-microsoft-antispam-message-info:
 =?utf-8?B?ZU5SSytiQk95YS9wS25DbmU3OSt4U2ZkZytIU3U3K2hVeE9LaEZmU3cvcVdx?=
 =?utf-8?B?WXlQQ0lYNnBKRFZKSllxd01oNkdzb1krNEwyWUgvVjF2SUNNdDV4TEE1OWt5?=
 =?utf-8?B?blhzaW5pQThkZktwbkZKUGdSVDJjQWNGamFCVUJEVDNteDB3aHR5UmFTQXNF?=
 =?utf-8?B?bmU4dWdlL09tdTZwME05T1JKRzVCV3psdkZvZU8wVG02SWJpSE5xVFhQd2xp?=
 =?utf-8?B?d3lScFczaDgwNm9NZG4wdVErSnluTjFUZW9kWG9QcVJGOG45ZDZwZGZZNzN1?=
 =?utf-8?B?QUZya3hpV3M3THh4ZFdPeDNpdjl0R3dEMkNnL1NVbC9pNXhKaW5MRFZLczNP?=
 =?utf-8?B?ZGVUM1lqZkZGcDZOdHZsMVlsQUtHV2lrRmtrZGNRQXcrNm82YVplNHVFdkc0?=
 =?utf-8?B?YjBPQjRhbzhhNFMrZDFlYnM5b25YSlpMZjRwbFBmc0pBWHA1K0l6TU5vRlkz?=
 =?utf-8?B?YllaOVlNOVZCS2V4UnB3RWxtclk3a0NEL0MvcElGakIvdUNKL3pCcXZUK0du?=
 =?utf-8?B?OGNyem9ZaTZLSjZtV3BIWFdZR2pEeHl1SHZRTURSdys1TjhtQ1laS1RuR2xB?=
 =?utf-8?B?d3pvWVErbGF4dHZ6aUtUcng4dFJETnlvUDh4MU44M3lPSGh1WlVFZ1pUSkVD?=
 =?utf-8?B?bTNBYzZHejM3ajhDamI2UmcrbVFPaFhmR0djMDFuRjhUSFZPdjE2eEd3ci9a?=
 =?utf-8?B?czhub1Z6TmNTOEtiYUtuZEV2T3EvNVFuUzExSzFIV2N2N3ZjZU1zaEM4WlBI?=
 =?utf-8?B?U0w5b1pSZnJzSFdkY29KdWVVa1ptZlFpMGpUb1AwbHZBL1NBSkJOTVBnR1N0?=
 =?utf-8?B?bkZmTHJvNzhyRmszRFdiRElPdTF5QmlBTDVwMFJpbUIzSFR0U1h5dkFaYXJ0?=
 =?utf-8?B?UkJWbCs5UCsrU0draEhsM09qM29LQ2RRRysvdmJyNGFoMEFIMlhkNFhIbWcv?=
 =?utf-8?B?bVpSeldpeHVFeWJkeUMzejFBbDkvMjRFSVFzTzdUaDl6RjNHYzFKSDROeXBj?=
 =?utf-8?B?SFdPamlXOW5ydURBLy9Hc2FNZ2dBN21XMGRrOFM1d28wNUdtNnlyMWZpNnly?=
 =?utf-8?B?em0vcDBLakVoUkFaMityY0F2RzR6b3RGQUZhc2FmODdKcnFCSGxONDdudHl1?=
 =?utf-8?B?MXFsVnZvMmZDOW1oTEIzUTNSV3o3WUhVSEJpVDJmOHhqMnFEU21UUlFqckhu?=
 =?utf-8?B?Z3hOZVhtRmZWUStmSzNHaUFaSU5uZS9YSzRoZjA3RmJmUlo4NmNYVjRNbkQ3?=
 =?utf-8?B?T3hKSldIUkJ4WWlIY2JiUHRVeXduRmlkT1BNMldOdXRBaTZFWmNSSEhwL2oz?=
 =?utf-8?B?M0EvYXlXaklqeFBhRGF1WWdFc1NiMWJzRWtWeXpwK29CWVB6QVZ5MU4wS3pk?=
 =?utf-8?B?T3g0VllQUGRxU203aG5KM1FMaFAzbkZRMFZPbzhoTlRWWHBMMTJUR1lhWDBw?=
 =?utf-8?B?cnpIYW43ZHhXOTRIaVlhKytJOXRnL3pKdllOeGY2bEoyaW0yLytuaGIxaWtx?=
 =?utf-8?Q?mvzJZojY2OmihhCAzta2fDfHRF3?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?NmZYbFdMN0dUSXJ0dUJzNDhpZzZja0paS21KdUQrUEFnQlYrbFF3TTZFZmdp?=
 =?utf-8?B?b1U2anZ4SHJLbFZnU0NFYUtRYXhScjJySG8yV1h3MUNFQTNwRmZ3SmdXSEtt?=
 =?utf-8?B?eFBQUjFGcGN4SW5yRytSN1ZzbUJrcGYvQy85azA1SjhaZjNDRkE1NGE3U0Vt?=
 =?utf-8?B?L1VGZmlWd0MyVFpNRVVta1o1Y2N3VnoyRlAvcmZNUEtSS0gwUzkzb2xORnZ1?=
 =?utf-8?B?WUdVc3lhQTNFRzZtU0V1YVo5UWxFUytQekUrY2Y4NnN2TU16VVI1VHZPbm5z?=
 =?utf-8?B?clZJYS9BZXU0L2l6bVhGclVITS9MUnJHaWh0cVo4Szk3akc5Kzg2Sk5yYlpI?=
 =?utf-8?B?U1poVS9ETHUzVTIxeEdSNmJ2RGRzeHJkVmlHREprcURTRDk4eW5XQTdUS2FB?=
 =?utf-8?B?RHZYTmpHVFM0L3k5cGVCY3F1VHFlOWZuMUViSjhLMm9WYnQ2SGdBbHN6LzlT?=
 =?utf-8?B?ZzVIL2hSdkR1bnhxODhzMVhqSm1LMUp3bE1FZHd6cCt4bEtBOU05Y3NDdkZK?=
 =?utf-8?B?RnpLclhzdCtucTZtaHBSR21oNDRVTXNKcitvdVc0emk4NTI3Nk1DTkJHUEdw?=
 =?utf-8?B?MW5ZMHQvVmRxN00wVWtNSHkzTVBjd2dEMHdNU2xjY0hlRk1WTTBMejJLeFQr?=
 =?utf-8?B?eEw1Q0JnVVgxSVJXRy9VNXl3SmZLSHpUenM3alhsOFZINlkwcDM2Q0JHYkZv?=
 =?utf-8?B?U0htY2hoLzhBZjg4R2VEdExtRTRMSXRlWk9POHA0cnRvbWJnclNZaTdlNHlH?=
 =?utf-8?B?em9kNE1HUGtUYks3WDRsQ2FTaVF1bVZ4aXhRck5oNXJ1NU5hcStBQzFtZFJm?=
 =?utf-8?B?UnRjOWpZZk1paEpUcVpXNmRRaXVHdEtIZ0dxS2hkSTZzUmhWaStkN053eFd5?=
 =?utf-8?B?RHl5NUVycVpOa3BJVndpU1NwTExVNERQVUZLR2hZL1h3YVl5N3NCZ3plai9C?=
 =?utf-8?B?Rys4bThqTzVQdFcyVmU4M0V5ZE93ODlvbnJRdzVveld3ejJDQzYya3VYYldk?=
 =?utf-8?B?R2dFY25hUUNzZTg1ajAxalJKNFFMcmsvd21PSmdnR2R0ZExjTTNROWRnM3ZU?=
 =?utf-8?B?K2Q2OXNUaTcwK29PSWdNQTkvM2R2MlFQUDdSdGpIZXhBT1Jna3IwS3VFNENv?=
 =?utf-8?B?NkpEdHFaNGQxL1RRNDIrQThZZUkwTmFTc2U0YjI3ZnhTK2Iyd3VZWnN5Qm5L?=
 =?utf-8?B?Uk5ocVozME9uRnczZHBXeWFrVEJDYllWT1ZDRzlPeFJTUzBieE43Z2kwWWh6?=
 =?utf-8?B?MXJBZFErYkVrSEc1b0MxL1kwdTRlZHhWWjVxZ21hMGxOQjNNUXJqWlJvK2sr?=
 =?utf-8?B?TW1pWE9ndlRDV2JNSjJrakxjcWxoRnU3WGJJODJidThoL0JHTGVRVjZEWFY1?=
 =?utf-8?B?Y2lPS0dNWUY3OXBMQVo4Tit6ZXVyOFZDTm5uVXFqSUt0Slh5ZGp4TUNFbWlq?=
 =?utf-8?B?WmFpbnlpNUt5U3QxWEdXbXdlcWYzTkdMaGlNVFQyMHRqVm5EMm9rVmR1aTBR?=
 =?utf-8?B?Kzd3TXRhVXMvMVpRN2tiblJsUkRCUDlOMnFVNDdVR2NrWTgwNjlWV2FNMVBT?=
 =?utf-8?B?dlJxRUhPc0t2dHczNDgwU0FiVjBhNmhyTisxUnRXM2MvK3JzS2RFTkFtTGNP?=
 =?utf-8?B?elVJSy8zUi9LVVhNUDh2WC9KMWdkYmFHUnFiazJob1JwZmR4SWtJekx4Z1JZ?=
 =?utf-8?B?WHQ0dHF2Wkp3eGhJY2NybWU4aVBqTlo2S1BHQkxrUnpyUDlhZk5xeEVWVzRs?=
 =?utf-8?B?OGNlSlNXeWc5V1R1dDREV1MzTTNUL0ZDVkRFTDRaOWVHbStXTXNRWWlxR1p2?=
 =?utf-8?B?NGNtWWN4a0NRM1d5Yjk5ekZjS3lYdHArOEFFZjhRSUhGa0VidEVQNTg3THRG?=
 =?utf-8?Q?7cLO+9lRo3H7J?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: a9058ac5-594e-44b0-e900-08df4fb3b929
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 14:02:23.4019
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR05MB999163

bnVsbF9pbml0X3pvbmVkX2RldigpIGNhbGN1bGF0ZXMgdGhlIHpvbmUgY291bnQgZnJvbSBzZWN0
b3JfdCB2YWx1ZXMgYnV0CnN0b3JlcyBpdCBpbiB0aGUgdW5zaWduZWQgaW50IG5yX3pvbmVzIGZp
ZWxkIHdpdGhvdXQgY2hlY2tpbmcgdGhlIHJhbmdlLgpGb3IgZXhhbXBsZSwgYSBzaXplIG9mIDJe
NDAgTWlCIHdpdGggdGhlIGRlZmF1bHQgMjU2IE1pQiB6b25lIHNpemUKcmVxdWlyZXMgMl4zMiB6
b25lcy4gVGhpcyBjb3VudCBpcyB0cnVuY2F0ZWQgdG8gemVybyB3aGVuIHN0b3JlZCBpbgpucl96
b25lcy4KClRoZSByZXN1bHRpbmcgemVyby1sZW5ndGggYWxsb2NhdGlvbiByZXR1cm5zIFpFUk9f
U0laRV9QVFIuIEFkanVzdGluZyB0aGUKbnVtYmVyIG9mIGNvbnZlbnRpb25hbCB6b25lcyB0aGVu
IHVuZGVyZmxvd3Mgem9uZV9ucl9jb252IHRvIFVJTlRfTUFYLAphbmQgaW5pdGlhbGl6aW5nIHRo
b3NlIHpvbmVzIGFjY2Vzc2VzIGludmFsaWQgbWVtb3J5LiBUaGlzIGhhcHBlbnMgZXZlbgp3aGVu
IHRoZSBkZXZpY2UgY2FwYWNpdHkgaXRzZWxmIGZpdHMgaW4gYSBzaWduZWQgNjQtYml0IGJ5dGUg
Y291bnQuCgpLZWVwIHRoZSBjYWxjdWxhdGVkIHpvbmUgY291bnQgaW4gYW4gdW5zaWduZWQgbG9u
ZyBsb25nIHRlbXBvcmFyeSBhbmQKcmVqZWN0IHZhbHVlcyBhYm92ZSBVSU5UX01BWCBiZWZvcmUg
YXNzaWduaW5nIG5yX3pvbmVzIG9yIGFsbG9jYXRpbmcgdGhlCnpvbmUgYXJyYXkuCgpUaGlzIGJ1
ZyB3YXMgZm91bmQgYnkgYSBmdXp6ZXIuCgpGaXhlczogY2E0YjJhMDExOTQ4ICgibnVsbF9ibGs6
IGFkZCB6b25lIHN1cHBvcnQiKQpDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwpTaWduZWQtb2Zm
LWJ5OiBZaW5namllIFdhbmcgPHgtcHJvZmVzc29yQG91dGxvb2suY29tPgpSZXZpZXdlZC1ieTog
RGFtaWVuIExlIE1vYWwgPGRsZW1vYWxAa2VybmVsLm9yZz4KLS0tCiBkcml2ZXJzL2Jsb2NrL251
bGxfYmxrL3pvbmVkLmMgfCA4ICsrKysrKystCiAxIGZpbGUgY2hhbmdlZCwgNyBpbnNlcnRpb25z
KCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9ibG9jay9udWxsX2Jsay96
b25lZC5jIGIvZHJpdmVycy9ibG9jay9udWxsX2Jsay96b25lZC5jCmluZGV4IGIyNzFkMGE4OGZm
Mi4uMjg2ODlmMTVhMDFhIDEwMDY0NAotLS0gYS9kcml2ZXJzL2Jsb2NrL251bGxfYmxrL3pvbmVk
LmMKKysrIGIvZHJpdmVycy9ibG9jay9udWxsX2Jsay96b25lZC5jCkBAIC01NCw2ICs1NCw3IEBA
IGludCBudWxsX2luaXRfem9uZWRfZGV2KHN0cnVjdCBudWxsYl9kZXZpY2UgKmRldiwKIAkJCXN0
cnVjdCBxdWV1ZV9saW1pdHMgKmxpbSkKIHsKIAlzZWN0b3JfdCBkZXZfY2FwYWNpdHlfc2VjdHMs
IHpvbmVfY2FwYWNpdHlfc2VjdHM7CisJdW5zaWduZWQgbG9uZyBsb25nIG5yX3pvbmVzOwogCXN0
cnVjdCBudWxsYl96b25lICp6b25lOwogCXNlY3Rvcl90IHNlY3RvciA9IDA7CiAJdW5zaWduZWQg
aW50IGk7CkBAIC05NCw4ICs5NSwxMyBAQCBpbnQgbnVsbF9pbml0X3pvbmVkX2RldihzdHJ1Y3Qg
bnVsbGJfZGV2aWNlICpkZXYsCiAJCXByX2Vycigiem9uZV9zaXplIHRvbyBsYXJnZSBvciB0b28g
c21hbGwsIGxlYWRzIHRvIHplcm8gc2VjdG9yc1xuIik7CiAJCXJldHVybiAtRUlOVkFMOwogCX0K
LQlkZXYtPm5yX3pvbmVzID0gcm91bmRfdXAoZGV2X2NhcGFjaXR5X3NlY3RzLCBkZXYtPnpvbmVf
c2l6ZV9zZWN0cykKKwlucl96b25lcyA9IHJvdW5kX3VwKGRldl9jYXBhY2l0eV9zZWN0cywgZGV2
LT56b25lX3NpemVfc2VjdHMpCiAJCT4+IGlsb2cyKGRldi0+em9uZV9zaXplX3NlY3RzKTsKKwlp
ZiAobnJfem9uZXMgPiBVSU5UX01BWCkgeworCQlwcl9lcnIoIlRvbyBtYW55IHpvbmVzXG4iKTsK
KwkJcmV0dXJuIC1FSU5WQUw7CisJfQorCWRldi0+bnJfem9uZXMgPSBucl96b25lczsKIAogCWRl
di0+em9uZXMgPSBrdm1hbGxvY19vYmpzKHN0cnVjdCBudWxsYl96b25lLCBkZXYtPm5yX3pvbmVz
LAogCQkJCSAgIEdGUF9LRVJORUwgfCBfX0dGUF9aRVJPKTsKLS0gCjIuNDMuMAoK
