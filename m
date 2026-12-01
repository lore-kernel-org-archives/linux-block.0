Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796133731;
	b=sPwvJCmgZdxJ9cdvwA/fKPBBnproH0qUtlSywGdLmb8vzRMQU4VIDbl+Ec9w17W3X5us
	 JboIT0YF5UQ4+iIb2JPLvzH1SexfD1/XTSXqXhg8yoELSDVfd4+eZJ37itm1xYLuXTgcC
	 eOUBJg3Ia4T449XGTBwaNKdNRnOlXd9U5Nd1hr7gx+/Gq04PXXcHJmCOEEAyYZhQenPqZ
	 67UkVhzvTA1ZysGIQ9Lk+AGvqBJxAKUd8Onme0P7mprJD24XamyWU0M9UvNUGSc1UPDJw
	 dRZcv2dZGelMnwrklvmoEHSNGFodhxj6rn9BKTM5pz8tvdt4bknZlsVyZhQv2IQC3Cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133731;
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
	bh=4XRh7znpufFzXpUDrpuD8fc9bm08Ua5PI5BRzNHStI0=;
	b=UvQa+nqiz3gcqDMUmjPN42mabq+bHPHwntfPvAr9KBTbhdV9bs/08DqIZ0Aef7L4ZDw4
	 hpad6B4jM6lTWumWMt2R/hTaAFFTtZcBeP0RaJIIxVtVIlwbqaSBPdM9DEb+jVfi2vejf
	 3upf7pKDqR7AyUUc3RPXrtJc7mQGO4Brl0UsJ8mpWOqPZEg7yhb0MSw21UE3oS9p/PQO6
	 +QQ21dLlWu7dDv0Km5xDx2tC0NtM5YD3qWQI32tnEAuo/gn6Kge85bP7BAzqgVZ8HhPrr
	 2ZgyT2Ks/oagijPCVW3OoYVy+ccdLq34yN9PGZAEE6zqvTeZTHvWLnxAiRAr3fAnKXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=H62zbqvr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.63
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazolkn19011063.outbound.protection.outlook.com [52.103.14.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23704606A320;
	Tue,  1 Dec 2026 14:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23704606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=H62zbqvr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ieYDQLrrB6yGeM3D5iQ8DQuMhajHDx13neMp7x2PuLIXboJX643pWZeZ5u7HZhyAdmO97jzRnm1gXEj+EeAmkWTPqBH3Waq5mYebdcChOUWT3c/VpnrDdDaFQoYid84dfeLc0h5nz1O0/6ztQ16YD7JeCd3tD+sSHCL+CoWuWxo6B1pfe0bNbhxZVzUl5pohZr+9n7arSXVmp5PWAp1ht4jvfPGnx3R2BTCTkPgnlpmfaVpS3nkF/vV7hOEkufS0xnGse1lc5QnRdDXJZdVKzuvynlYEuYHIX5PY36wif+coPFmgjvfAwD6giH64Z98WdtRgrTCxnFIohQWUsQBf6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=4XRh7znpufFzXpUDrpuD8fc9bm08Ua5PI5BRzNHStI0=;
 b=RNsWXiUmRSfs8uViYazSt8CdTcF2dJxk1Xro4Mz6Zk+yVIc88teeK4ZajhPEocmOOyGrXZM8r4P1lNEUcAoR5xz2i4l57q4bkJSI+jp+CBm6o0TYL7grWZEI9jY/brauevptCxd4y5W4eU315mllRuS2l/y+dfLvqdM63WkmDq4hhVKw8bEdYbgqwl5z/gxVKPm/6BpXqRzmzbPVRCKa5M+/wSDFvlDDBrP1lrBEDAbt2B6T2xH7T7l3RNdKon3zweFY89C9dzPDRQQ0FPr4Lsp+dBZl1eoZ1k5f3LoQrofT4ZL1dorZI4TGuE35IajMWgYurHq5BU2PNBrIK/YR6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4XRh7znpufFzXpUDrpuD8fc9bm08Ua5PI5BRzNHStI0=;
 b=H62zbqvrOAz+g9+fndT8cETRGcSYNV/srZ6qXWBOvNqn90SJdhO6hJ+Vu+Lklly8ivyszfsuh9DwIiKNx/gHarkD5agiwgmf1rAxDkO2LsqtHV601JcesAW2I7ecI1etIYx8AqWRa0ni3YEgPKteMIV3cHMi53PSA/bZOmbxJ8v+DF4Yib2nf18gaYHikXlme13NU5s+u33eO5JdmElt5/+9MYqV0ayW+EG7+CebsX4L5VddQ+fp8wPJ5XPQBftjMM/4Y4vZWKfaSmLfnzWweC8P5pyQRFbX0lkOH/+5/kiv++CCWGjTAyB6JyDW8ikoVxpErYg/q+x6QsZFpfi2Fw==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by FT1PR05MB999163.namprd05.prod.outlook.com (2603:10b6:170:13::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 14:02:07 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 14:02:07 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: "axboe@kernel.dk" <axboe@kernel.dk>
CC: "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>, Damien Le
 Moal <dlemoal@kernel.org>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: [PATCH v4 1/4] block: move BLK_DEV_MAX_SECTORS to <linux/blkdev.h>
Thread-Topic: [PATCH v4 1/4] block: move BLK_DEV_MAX_SECTORS to
 <linux/blkdev.h>
Thread-Index: AQHdgZyNJFDyzxRH0EC9h8t16WbX5g==
Date: Tue, 1 Dec 2026 14:02:07 +0000
Message-ID: <20261201140206.345975-1-x-professor@outlook.com>
References: <20261201140157.345892-1-x-professor@outlook.com>
In-Reply-To: <20261201140157.345892-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|FT1PR05MB999163:EE_
x-ms-office365-filtering-correlation-id: fa3cf0ad-0aa4-4418-929d-08df4fb3afdc
x-microsoft-antispam:
 BCL:0;ARA:14566002|15080799012|38102599003|24121999003|22091999003|31061999003|8062599012|19110799012|4140399003|8060799015|41001999006|24021099003|25010399006|440099028|3412199025|102099032|52005399003|40105399003|26121999007;
x-microsoft-antispam-message-info:
 =?utf-8?B?U2ZnRnVWMWtsZWdHNElvQk54dGZvQkpWelZ2ZHcvYkdTNzN2R3VCQjQ0bFh2?=
 =?utf-8?B?MmtmZEMwVFlCQm1tUDdyNi82R3BtbUZMeUN6eGFxeGdoRjlZaUtNU1lNK1dp?=
 =?utf-8?B?aGxGeHpJbDJkNlNtWi85N3pjM2dCOUNnSVB0YWZMMXpMMUg3bEg5c1VtTkZQ?=
 =?utf-8?B?bk15OW9YeTlaWEtHdDZRUUZuUjJQTmpabHFCYklaK3pXd1h1N29TVnBjZFFW?=
 =?utf-8?B?UWs4S0h4dUtrUmN2cVlmT2VZWkJETXNwM1RFc2ZESkFYeFJVR285ejJ3VDFF?=
 =?utf-8?B?RWNpWW5rdGF0SHJYYUxHbjhUMFdZR1h6eHRkbjJYcVRQUzl5NnNPVW1CcGh6?=
 =?utf-8?B?Q2ZLV25UVEt5UnlZbWhFVjFIVzJDVEdLNWoyWVhDaXJlK0V2NlBaNWZENzJ2?=
 =?utf-8?B?czlNVGdPMTN0dUZQcHlPaUNLVkVMUE0xcXFTdUZPRXJ4dnhsZ1pIZWg3dUYv?=
 =?utf-8?B?M1NRaXB0QXN6b1d4a21JejduVkZtanFPWEFJMXZwcHNsMkh0Y21jbm9xYWRj?=
 =?utf-8?B?ekhwTWdpK012Q2pKOVVoSmtBWEdGSUNoclMxTjBBZlA5U0swUi9NcUJuZ05M?=
 =?utf-8?B?QU94bWtwREdaU2xXZ0tzTDQ4WGRVWVVHOUJUK3A2ZHpWV2hKLzRzYUVJVjYv?=
 =?utf-8?B?SEI1d2hoNVZtaXNKZXdoYTJMWSt3Q0Mzdm1LK3NsU09ZRU5teldvME5zK0Zn?=
 =?utf-8?B?NFhsVnhDNTJGb25LTlM5T2YyQ2dESFRRaDMxT0Z3WlY4aFBzTnNiY0EwU1B2?=
 =?utf-8?B?MlE1cXlocXBNNUs5b3NDcXd6eTc1cWlPQXozTklXUk5GZUVFdUFmOXF4NTNC?=
 =?utf-8?B?dHRHVDdYZmthZ25aSUhOUzBNK3Q5ejQzVnRzODdaSXlkT0FadXdGT0hDSys3?=
 =?utf-8?B?NkVBdDA3d0hLOVVxWTlPVmhENmFVODNPaStoRjNPZmFwVU1lNzNIQjg2MXJW?=
 =?utf-8?B?cS90T09hYXVOVUZHTzhNekJqN3pFZlQ1OXJKYzVKYmFJeUdrQkNhRjRNL0Nw?=
 =?utf-8?B?cEh0S2JZZitYdHVhRVA5anQxWlZyWG9SNnFVRm90T2ZqQmRlS0orY0wvZTB6?=
 =?utf-8?B?VWx2SEE4Wk94N0JhM2o3bTFBRUl2NFl6bmNhTVpZaGF3Kytza1h4VXp2MVpx?=
 =?utf-8?B?Vi9WRWh1VTltczlKVHpxMytGaVVoK1NPTkZ2Rm9ZVEFmQUFhWDh6UGwxRlRt?=
 =?utf-8?B?SG9GNTFySEJGbHNtbVNuRjhaeVRGckRpdTNsNGZocC9qUVRpc3BtOVViRG83?=
 =?utf-8?B?ZkFCMENUV3NIZTBSQlhOSXBlUUdTdXZibnBNMVBjWUNtckFEb1BYTWM2WW5S?=
 =?utf-8?B?TjVUa29vd0h3WkVyUG9rMC9YT0lXbDU5dS9sbjR3NWJjWXluTCt3L2E0QWdJ?=
 =?utf-8?B?KysxcHdvT1JFVU5DNnpIbHVMcWtkSTF6L09qd3BFbVRSeEZWRDdFYmxxYXBn?=
 =?utf-8?B?OHJGRkxaV2pPeXpJVHR4VUZzMkRUK0w1ZGlwc1didDRPREkrK2p6WHJBQ3JK?=
 =?utf-8?Q?OstiLQ=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?MVprU2Q2YVFrYkgzOGFZVUhlZ1A5K3BFUU1mQnY5ZmY5RzN2MUV5b01SdFVY?=
 =?utf-8?B?WFlnd1FtalpWTUp1NUd4TzdxRzd1Zzd0SFJWQ1F0bEdmOWg2MXBZTzgvbWtS?=
 =?utf-8?B?U3VpMGxxRG1HdmtDMFVQUE5td1dYVlZBRDJJVlBuREZkbnpVWXhRYTZoeWNo?=
 =?utf-8?B?WlBidU1rN0tseHNBL1RaaEsreTRDTkdJeWZ1VnNLN3N4d01mLzZrWWpzUHND?=
 =?utf-8?B?c2VycGxpU3dVZUNMZi9rbGVxeU5xdXVac1JuQXpaa25wdWlYUFA5WEowbmdv?=
 =?utf-8?B?bzBSNXlQRFN3SUhTN1JteHVFVU9zZjF4MjBuKzc2VExvZXJvc0hrbDE3ZTJN?=
 =?utf-8?B?M2R6QzdxSVQySnlneVR1cGthTWVqdE04RVIvVytaaUp1Qnc5U0lnMVpjR2Fh?=
 =?utf-8?B?QXl6YW5ZNWdaVWlNQUFIZnczVWdqanJPamJnUlRSQnB0d2oyaHFybG9kVVEr?=
 =?utf-8?B?TStTeU5ncGRQcmRSakh3cVJJLys1SHVCQnNPUW1aSHYvN2dZWTkvazV1QWNJ?=
 =?utf-8?B?WFFsZGFFdFEzWk1VNmxaQVBJUytiV1EzaFBISmFtQ2piUFJKNEhkL2NnK2pE?=
 =?utf-8?B?TUNtR3EzQUdjSHpLdXpPdTZIOXpvbys1aUpRaFUvcEhZdEExOUd4UG9jWFkr?=
 =?utf-8?B?aXJDMjdteEFPbENyR1dDQ0pXV2FIN0hpUEhQYVYzVnEyZnlCUi9HcnF4aklv?=
 =?utf-8?B?L2w0QmJ3RVBQQ2ZrVURNdHdRYlNObzVzTXQrNTFkcGJ2OU9xWnBkMGd2MzVH?=
 =?utf-8?B?NUdod3ptS1BSdGxjeUF2Q0pEZng4M3JVZnVjYWxHS3RrK2RXNzA3L3FIZUMz?=
 =?utf-8?B?eE1NclVvRE9ESFpKdmo5SUdIY0N1RjlydStRdFNzcDJybkVvOU05cVJPNGtw?=
 =?utf-8?B?ckw5dDhxeUV5cFdHMklEYkdUaWdHdG5hNlpCTStKWHVOMWFCMVQvakJoT2wy?=
 =?utf-8?B?cHRuMEw0bjFpYUhzaVFQc2hRMUxReXpGRDNnSFN5bWlaOXdIaU5ncXVSdk81?=
 =?utf-8?B?eWFOWGhjVDcxbjFlNm5jd0Fmd0ZJSnJHWXZRcmMxNlg2RjlMcFN6dFhUbGFm?=
 =?utf-8?B?VzBkZ2dUU0JKTGM2MXhxa2kyMzZNaFhIdDVoT0hPS0NvZk9vaG9GcXpFcita?=
 =?utf-8?B?V0g5WHQ5NXVkNTlVYllJUTBEUlBYZVhlMWE2Y1NtMGpaOFdYbE1xL0FVVFVZ?=
 =?utf-8?B?MGkyMnZIUjJ1TnBvM2FqR3JCekkyaHFjS2cwSGNJVmJ5MStVekdTaGdnMjdR?=
 =?utf-8?B?N0NWb0JzKzNsK2JZNkJsWnlmdTJXcjlzcE44QkZXc1lsWklOZ1FTYUVDV0hv?=
 =?utf-8?B?anBubFV2cDA1WDlyTGhSOW1rV0xyT2hLR01mNHUyTGM3cm82RUhheU1QNGdx?=
 =?utf-8?B?aWh5MEV4THBkd3VlWTJHU2dZclMxSVpZZWFPTmZFV0dIWTAwcWVkN05Ib1Fs?=
 =?utf-8?B?YWZQWC91ZXM2WCtWdTdvSXBPQzVhN0pJeDRjWlA4ZWRyRnIwRzMvQnc3dnVW?=
 =?utf-8?B?S2ZjY2VMcU1MUTNxWlpMWnRZYjhsc1R4cnUxUUlSZEtNSitMaWVaeWhVRWdh?=
 =?utf-8?B?bW5wWDVqRFJiQUx5WHRzdTJmbEttTjJ3Z0VGMFR0UXRTcUdPNkdBWHR2dVQy?=
 =?utf-8?B?YUhhM21SMUUzMDdEb2t5eTZZL0xVdDdoZVMvYml6M1Y3MTFQOGRWd1U4UGNU?=
 =?utf-8?B?alZSZGFkNkpSZm5BWDgyQ09UNDAzRHVoSm5RWi9LMmdVY3VhVDUxZW1rb0sx?=
 =?utf-8?B?VlI5eWNxVlViV3daYkpCSEFnNmdJaU0zdXNObDZEYWx0bllnWGtWR1c3enFr?=
 =?utf-8?B?MGhUYm56dUpUUm1FRCs3ckluTDZxTVhta0hzTGlKQlM4aHBsZFlRT0tPQURw?=
 =?utf-8?Q?FBKfhgmEkZuUu?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: fa3cf0ad-0aa4-4418-929d-08df4fb3afdc
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 14:02:07.8035
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR05MB999163

QkxLX0RFVl9NQVhfU0VDVE9SUyBpcyB0aGUgbGFyZ2VzdCBkaXNrIGNhcGFjaXR5IHRoZSBibG9j
ayBsYXllcgpzdXBwb3J0czogc2V0X2NhcGFjaXR5KCkgdHJ1bmNhdGVzIGxhcmdlciBjYXBhY2l0
aWVzIGFuZCBhZGRfZGlzaygpCnJlamVjdHMgdGhlbS4gSXQgaXMgZGVmaW5lZCBpbiBibG9jay9i
bGsuaCwgc28gZHJpdmVycyBjYW5ub3QgdXNlIGl0IHRvCnZhbGlkYXRlIGEgY2FwYWNpdHkgdGhl
eSBnZXQgZnJvbSB0aGUgdXNlciBiZWZvcmUgY2FsbGluZwpzZXRfY2FwYWNpdHkoKS4KCk1vdmUg
aXQgdG8gPGxpbnV4L2Jsa2Rldi5oPiwgdXNpbmcgU0VDVE9SX1NISUZUIGluc3RlYWQgb2YgOSB3
aGlsZSBhdAppdC4gVGhlIG5leHQgcGF0Y2ggdXNlcyBpdCBpbiBudWxsX2JsayB0byByZWplY3Qg
YSBjb25maWd1cmVkIGRldmljZQpzaXplIHRoYXQgaXMgdG9vIGxhcmdlLiBObyBmdW5jdGlvbmFs
IGNoYW5nZS4KCkNjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnICMgNi4xNC54ClNpZ25lZC1vZmYt
Ynk6IFlpbmdqaWUgV2FuZyA8eC1wcm9mZXNzb3JAb3V0bG9vay5jb20+Ci0tLQogYmxvY2svYmxr
LmggICAgICAgICAgICB8IDEgLQogaW5jbHVkZS9saW51eC9ibGtkZXYuaCB8IDYgKysrKysrCiAy
IGZpbGVzIGNoYW5nZWQsIDYgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdp
dCBhL2Jsb2NrL2Jsay5oIGIvYmxvY2svYmxrLmgKaW5kZXggMTA1ZmZmMTU3YmZiLi4xM2ZhMjRh
YTA1ZWEgMTAwNjQ0Ci0tLSBhL2Jsb2NrL2Jsay5oCisrKyBiL2Jsb2NrL2Jsay5oCkBAIC0yMyw3
ICsyMyw2IEBAIHN0cnVjdCBlbHZfY2hhbmdlX2N0eDsKICAqLwogI2RlZmluZSBCTEtfREVGX01B
WF9TRUNUT1JTX0NBUAkoU1pfNE0gPj4gU0VDVE9SX1NISUZUKQogCi0jZGVmaW5lCUJMS19ERVZf
TUFYX1NFQ1RPUlMJKExMT05HX01BWCA+PiA5KQogI2RlZmluZQlCTEtfTUlOX1NFR01FTlRfU0la
RQk0MDk2CiAKIC8qIE1heCBmdXR1cmUgdGltZXIgZXhwaXJ5IGZvciB0aW1lb3V0cyAqLwpkaWZm
IC0tZ2l0IGEvaW5jbHVkZS9saW51eC9ibGtkZXYuaCBiL2luY2x1ZGUvbGludXgvYmxrZGV2LmgK
aW5kZXggMjE1NzUzMTcxY2VmLi4xNzg2ZmRkZDAwYWMgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvbGlu
dXgvYmxrZGV2LmgKKysrIGIvaW5jbHVkZS9saW51eC9ibGtkZXYuaApAQCAtODM0LDYgKzgzNCwx
MiBAQCBzdGF0aWMgaW5saW5lIGJvb2wgYmRldl9yZWFkX29ubHkoc3RydWN0IGJsb2NrX2Rldmlj
ZSAqYmRldikKIAlyZXR1cm4gYmRldl90ZXN0X2ZsYWcoYmRldiwgQkRfUkVBRF9PTkxZKSB8fCBn
ZXRfZGlza19ybyhiZGV2LT5iZF9kaXNrKTsKIH0KIAorLyoKKyAqIExhcmdlc3Qgc3VwcG9ydGVk
IGRpc2sgY2FwYWNpdHkgaW4gc2VjdG9yczogdGhlIGNhcGFjaXR5IGluIGJ5dGVzIG11c3QgZml0
CisgKiBpbiBhIGxvZmZfdC4KKyAqLworI2RlZmluZQlCTEtfREVWX01BWF9TRUNUT1JTCShMTE9O
R19NQVggPj4gU0VDVE9SX1NISUZUKQorCiBib29sIHNldF9jYXBhY2l0eV9hbmRfbm90aWZ5KHN0
cnVjdCBnZW5kaXNrICpkaXNrLCBzZWN0b3JfdCBzaXplKTsKIHZvaWQgZGlza19mb3JjZV9tZWRp
YV9jaGFuZ2Uoc3RydWN0IGdlbmRpc2sgKmRpc2spOwogdm9pZCBiZGV2X21hcmtfZGVhZChzdHJ1
Y3QgYmxvY2tfZGV2aWNlICpiZGV2LCBib29sIHN1cnByaXNlKTsKLS0gCjIuNDMuMAoK
