Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797219072;
	b=HzMEWSE4TEYFA+Z1+Av5ah6ab23Aq/fxJ4n+zxbRN48Ge8FENAsBwjIpXzx2uX7YSWTO
	 BdlSlK4UQgB6p61lFT4Dr7BvaItpxLgr713UkA79ibzxd3GNP4gUnCyPrHV8M5mdtJ8sK
	 yWivVc3nU6uQqVsFMO7KqWGWZbAQzkobz42q0QHV6EKG/xRHfTaqL/e2r1zXPQJff4Ffx
	 nHUvuCVBToiEFRUQzxYKSc/8ix02WiLAHsU/i+BkUDAIerq4RAhqBgEW5kuifPR5XaEgb
	 h0JkTtO+pNUd12p0BP++kJxYVL/WIRxEqzM0vOeXkQuiDwm4YbNnG4y29rbEQRHR6pA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219072;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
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
	bh=nFJwrkIF6FC7uFt67fmrcJYh9o7w5o8bMZTrfraQ0PI=;
	b=drQTpju2rUYg0NgjUwWoupfUF2c1tU2RI0fiBwpNjDVWFPLe/ixIGWbDeKjZYL3Iofp7
	 fWY0KzUBi8jddzzBuhsWCyqHH5g+NnTq4NSjY5v9Mq0Pp7FJjvoA5tiOus86hlm+5HDeL
	 CKokw46TorV0Bc4cd41exunLsjYXIKveGIWxEs1JrIeiy2v4/Th9yN3Ft87aivQ8ag7IX
	 3VN9Rd3j94UqjR9wVREmwDd924rWGzBoAEYPn886dbi4fl3PAsUmj1k3/08s3AMa+vw/f
	 FgliKqFiSxoILH6QeYkyYkypouIBv5C1hRJRqQMcO7EGPFcQhAu8+jKCU4pQalKDoYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=kDdRzj2m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.37
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azolkn19010037.outbound.protection.outlook.com [52.103.10.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A50606A327;
	Mon, 14 Dec 2026 03:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49A50606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=kDdRzj2m
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uIrQNdBQd3Jaz+jyT0HEcpXx5kBLEYK/aFJ0PTSMs9tg4CWsrqWZxNgMagvOc3beaayiQqiCZ3QpKL9G9Pl3zWLhze2B4UhDu0ZCkzXXj7ATpFge2iWFif9CXJraD47z/s7QCNa0uvwggnow19qrrNlJ5UheV2mq0R7xu6oZqnMeTQeOnzJy5DS+ujeMbvWxoU8UT6vB4/Nnrla1iPHR4ZTlIu5PCf/YMlEHhO/sqmFxSSZMoxezNPPgc0RgDijLyQAa4GhUXEgz98dYQyXfuKyROdqpJ2VDYN1LXEfARikC8Y4tti70Zr35pTcWzRhjGBG4jFWcXQx7G9dbunauyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nFJwrkIF6FC7uFt67fmrcJYh9o7w5o8bMZTrfraQ0PI=;
 b=dzYnR51kDlvUql/D+1Hb7cKfNjuy9A1lXACD7s+hGgl2llR/IaQlEhKARNRpvgfOi6InUFJyPnpEI6YSDGwy6hRLC20wEQEIO32yy0IM6xwKLaZGZh9CNfERRvjASRSDsTFtcCr+GxgRcIenK4HIJyYdBbaoE+CwqXGKVaw35K6G5rLUeHrYa59zD/xpjHqCuPoEE21odU+Vlchhs7p6EzuAolAIId6aca7a0zOGbouQzu9ZnsYK0DSATmNj6kug6T1YsRDm6OZd7LKytWubSlJSO82M4amjm4OOar3ve4UtBauwzpRQ27eWVzwwkW++g8Mhfaih9dB1L4ni7nwBLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nFJwrkIF6FC7uFt67fmrcJYh9o7w5o8bMZTrfraQ0PI=;
 b=kDdRzj2mVbtoO86nTlatIljDtERya6Aq4fmfzSAlI7DQEhMgHl8P/lgYgWQs9CDr4zu3usf15IR0g10rDmWeEI6/uLqKiM9w6zT6CWFo+UbxLajNOdVa+0/gJG23sgah3fJvBxxq5r4d30lPfsK0TLOGEOIkPuAlqKDhXOJsVS7j8CmR0k5Alk3EqZayve8lR/UPf6xc3gIjmD7vfeQVUeULovC86mi6BPvVGeVQ89S157yQWePRWuk/SemP/0jT7N3b1zBdgvrOb2lU+FpFjslCK0aKtZtKsooHVwfsTwG8JDf9IwKIZMW9O++lbfp7lr7zHOFUDCmFFIWrK9j5PQ==
Received: from DM5PR20MB2134.namprd20.prod.outlook.com (2603:10b6:4:b1::39) by
 MN0PR20MB7242.namprd20.prod.outlook.com (2603:10b6:208:4a6::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 03:31:10 +0000
Received: from DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f]) by DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f%5]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 03:31:10 +0000
From: lite luna <NicoleBarnes6102@outlook.com>
To: "axboe@kernel.dk" <axboe@kernel.dk>
CC: "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] brd: fix debugfs use-after-free on brd_alloc() failure
Thread-Topic: [PATCH] brd: fix debugfs use-after-free on brd_alloc() failure
Thread-Index: AQHdi3t4c8J+uUJXokeVU2jqwJHzsw==
Date: Mon, 14 Dec 2026 03:31:10 +0000
Message-ID:
 <DM5PR20MB2134EAD9CA78112DA7D5B9D7D2502@DM5PR20MB2134.namprd20.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM5PR20MB2134:EE_|MN0PR20MB7242:EE_
x-ms-office365-filtering-correlation-id: 2119518d-e5bb-4ec8-652d-08df5992b2a1
x-microsoft-antispam:
 BCL:0;ARA:14566002|39105399006|25010399006|4140399003|20031999006|19101099003|8060799015|19110799012|8062599012|31061999003|15030799006|24121999003|22091999003|24071999003|41001999006|15080799012|11031999003|12091999003|40105399003|260806224601699006|261005200801699003|261007181701699018|11120399003|26121999007|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?gb2312?B?NGVhWjEvMFBVQi9EYWVNM0xSZy9LY2NOU1BjdCtCTVlaVGRVZFVPaS9XQVZ4?=
 =?gb2312?B?blFKWlcrTFg5NkoxaEpURmxUN0JlY1ZLM2svanlBMDA0cWdvRCtnVDBHYkF5?=
 =?gb2312?B?R3VFbHQ3OU96bVBjcWJZVHQ4S2RoREhEaTN2cmdXZGlvcEUzZjFjdlBlWFhr?=
 =?gb2312?B?UHVpUXVqUWlsMXl6cmJ1ZlBlYnk4NDEreXZFdm5WNlNsemY5ZGpOZHQ4dUdG?=
 =?gb2312?B?SkE3TTVhamdyNzdWSkdkWmd4M281VFRrUHJqZTd1TFV5NXZOV3c1RHdRTDJv?=
 =?gb2312?B?cytQS2JOWUZKSVRBaUV0dXlyME5rNTRMa0xvMVVjYjVtSW85Y3RsZHFCM0tu?=
 =?gb2312?B?Tm95ZDVsdW95TXpvUm85QXpXeWZnTmRzVDJaYzdVamlLaGlhbkEzOGdLL3dp?=
 =?gb2312?B?NVJESC85dUg5MU9jcWR1Z2hKQXlnVzN4YkhoNzFWeGFvc1ZKWUZuQUh0cmZr?=
 =?gb2312?B?T0JRMk5GeXlhNHZqVjJlWkxqaENjaEE3dklOU1plQTJBd0J0aEM0ak9udlZ4?=
 =?gb2312?B?dndrc1lIOGtXRGllK1NoWkxWTXg5TjJkRnpyQSsySUUxL05ibHJWaVdsZ3hH?=
 =?gb2312?B?RmNsd1hGbm1xRjJOUmhLWU9RSGRzeEhTTEt0ZzBhYklvSDBibG9kbVQ4NmhE?=
 =?gb2312?B?cU1yY1Fvb0JobzlpNkN1cmN5OGlQMjVCOUd3MDNXZ04wQysybWw1NUlESkFu?=
 =?gb2312?B?d1RGY1ROaUxXN0UzSlpjd1hoS3pFeS92WWdMeXFCbG51dEdXYzhhT1RpUDFC?=
 =?gb2312?B?b05DQlpralpCM2dSTnNrTS84L0hYb05JUVE1bXowK0tzZDVSdnlhWldOSlFl?=
 =?gb2312?B?Z2FhWjk4WlhmUFp1aG9RQXZxdVhZRjNCakpTN251eEF2aHI0amVEdm1ZTEk4?=
 =?gb2312?B?M1ZjTG5QdG9XM1pzYmhDbTg4NDRhK0dLTktHL3ExVG1Sb0txb3VCREFaMDhh?=
 =?gb2312?B?Y2xZZ2tYOS9lLzlyanVxbENhYUEyZGRpZFpPMExOTWYxUDlyZk55LytQMExk?=
 =?gb2312?B?ZXVJcXlLZEZzbTFHOU9DYXZEcGM0UXU2RUdhMGd6Y2JuR2NiN2lqckpxTXN2?=
 =?gb2312?B?Q2MwMWQ1US91azBSTkhIUitRcmFlKzJzcVc3ODRxb096RmFCYVNiSGRmTjEr?=
 =?gb2312?B?WEhkcy9aUWpneEhaMVQ0b3dnak5ITXo1YmNrNzV2ZzJseUlMczNESHEvR0xa?=
 =?gb2312?B?THF5akFKWEhxNm5UNDlncUpGeTE3RitUR3owNldpbjFjSzFiOWFTRnZKSmZO?=
 =?gb2312?B?TWN4WXRmYWFQR0ZmNFZrZUdhMVVheUtWSUtQcm5kQ1hnL2J4UnBKTmpNcThj?=
 =?gb2312?B?QUI1TVhSOThvNWovbDJkSjBuTytSblVDTG5mOE5LdTlGZGRSY3RTN1NzdVJv?=
 =?gb2312?B?OS9IVFY0enZWazNoMWJmbU1EY3hESjlVa2lzV0cwWkxqQUJ2TytqY0JoNEdh?=
 =?gb2312?B?RjY1MkpUV3FLVURSSHdyVU43eEhWK2J0NVJPZExTVXNkSWpTNlRNMUJvNHY2?=
 =?gb2312?B?U3pZUVJtS2NPSm9adEFORDVRTTdJeUlyNC9EbHJodVp5QTBTdzU5T0d4dGN4?=
 =?gb2312?B?b0p1SUlmT1dVck44MUVIcWRLQjF3eVBuUG1Tc2FuSXQ5UnA2ZkFtWWt0NmFt?=
 =?gb2312?B?MjU5RzI0Q3g2anMwMzNNZGpHSC9QSFZKdlh4emxwUzAvUHBKSzQrcWU3TGR0?=
 =?gb2312?B?U2ZQQnJ5YXBLMi81SVpnNGgrdDlPV3JxdzdYOFp3M0U4Vlh2WDNKUm1ndFdk?=
 =?gb2312?Q?PTFpMpNROzKZ+iHgfo5UpYdtipfJxseivaKqtzy?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?gb2312?B?ZGRxdU9uN2YvQXR4N3VCR3hwbkhKcnYvRXovS3o0dE91YTNueGxuZkZxSnd6?=
 =?gb2312?B?Qm5OK3czWUNGbDN4S2liOTRMS0xyYW9xTVM2ZUhvN2hwckd3QXlqL1dHTE41?=
 =?gb2312?B?aXlOV3poNFduNXBuQ2MwdE5BMjR2YUgxb3o3aThrZStHTU5PSjFPUW9LVGxh?=
 =?gb2312?B?NDR1Mm40b3hFMThCaGJsQURQME9nbXFHcWZDMkNCSVh4aEhzc0s1dnA4d1Fl?=
 =?gb2312?B?Q3poVzZiWXNlVTVHOWV5N3lHUVZOazY2TkJocEQra2Z2TXp6YzRaYnlxT045?=
 =?gb2312?B?bS96WXFLZHY3WmNRd0x1SkgzUHEvQWNtdytTMnZpWkl2WTdqR0VHSlY0cldN?=
 =?gb2312?B?SEEzdElNRDM5T1B6QVhTaS9CVmxQZ3NvT3hEcWNBNzJ3OEJzZHBoa1VNNzlK?=
 =?gb2312?B?TWFuN1Vid2tEYlVRYUR6VTljSitlZnpJcmlITzFrUXB0Nmh2QzVnNHdITTFw?=
 =?gb2312?B?QjFHcmFuMERzaEhmdzVTRGMxZ0o1Ukp2MFlrWjU0NElDaDVNWElCNzd6OUtF?=
 =?gb2312?B?a0MvTWZncTE2V0wwVi9GVDdhNC9Fb2dkWEJRTTYyWjVBSTc1Q3U3eTYrZnNu?=
 =?gb2312?B?L3QvVWN6NC9yMWwzb2hjVXc3VWlzSXAyTWtpbVE2ZHhLR0xtbkJUNjV1VGFQ?=
 =?gb2312?B?d1FXalNkQjVySTAybG5RbzUvOHZ4MGtKWGtZam9YZkY1QTRRMTRDazJWMWNT?=
 =?gb2312?B?YlhZSzJHVDQ0TEo4aGs2YW9UaUxqZlBPbXVSWmMwNXMyZXlLWUVQTE5KcXFF?=
 =?gb2312?B?NzQ3NDdGeWpPR3FkaER5YTFyQUl6alY1RFlDSlIrbHhHRDBpeG9Kc2x4T1Uw?=
 =?gb2312?B?Ty9YdGc3cnBNQVdBNkN5RE1vQUlrcHU3Q3NuMnFLWjJwakhFVnFUM1Z3dEZp?=
 =?gb2312?B?K1ZERi95R1B0MThLYUtEaXhQNTlldjFLL09jb3VvTUEvSDd2aFIwbzlnRUpI?=
 =?gb2312?B?Zk1vbzNzaFdqQUhyVkd2NDZpNEFSV1RPems3Mjl4T2tKaUQ0bzJjenREWjFD?=
 =?gb2312?B?ejV2UDkwMzZrMXNpNTJoeStHdHdncVBwSG5vZTZNc3J4R3Q5V3JPVjlqQkw3?=
 =?gb2312?B?YmN3aU5YeHRTR3hSNjNJVHphMkVtNW4ydkhNYVczcEtJUGxHRk5Va2xoQjV6?=
 =?gb2312?B?U1cyQXEycFZQUC9NMHV6RnAvOHd0RGRnbFRXaURXRUR5YnRxMFk4OGc1OU5I?=
 =?gb2312?B?UlV1MFQ0SWtyYnlZbGxGNUwrSzAzaVNYYXlZek1MSTNMYkkvc3dzejJRSTA1?=
 =?gb2312?B?dmlTbkhDc3gzQVhqak9YR3FwNnM1WVhzWG9lT2pWSVJ1c1F4L3lGSnFVUGpl?=
 =?gb2312?B?M3ZUc0FsOFp1M2xCaDNUNDZwK3J0ZWxnR3huN3F5Y0RvTEVESlE5U3QxUHFk?=
 =?gb2312?B?RGlXQ3lTTWk4WXpVV3h3ZjFvN3NtdHNBd2x4YUR5Z3dob0FvTnh2eWJuNUUw?=
 =?gb2312?B?VklqNHpsU2dEVFRpYytjMXY0RlR0ekRZd3FsZ0RGQjd6eFVIVHVKVFE5Unhr?=
 =?gb2312?B?VG5mbURMZFFpVFE4UVJRZGUwOFVNRUlaTDkxL1NFZFZabXprNzJUSnlYeFVy?=
 =?gb2312?B?QzM4L3B1bmVOWVRTUlF2RHF6RTRNQUV3VlhSYStlbUMvbWJkU3pjVjlaSVNI?=
 =?gb2312?B?OXlRUGFIelZhdjNQbU1yWXhRZ3g2ZSs3aHRJMmpMckJzTzNwVVJGU1FnSEFj?=
 =?gb2312?B?QU5uYVVFdFg4c002c0I1LzZTQTNYZ2NKWHVKZmFFcW0vdmx5YXNrc2lqcDR4?=
 =?gb2312?B?SzBsSEVhU2hjT2tjQU9oUEdCdHUyRDlqRmdpM2ZzMXM1ZGxEbUh6Yzd6NEtN?=
 =?gb2312?B?UXJZOUlHd3FSYXpZazBCSnFkL3h1b1lSVUtlbU11RFhXZ0dLV1F1N0EwYUdE?=
 =?gb2312?Q?elpn2FusWNOFe?=
Content-Type: text/plain; charset="gb2312"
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
X-MS-Exchange-CrossTenant-AuthSource: DM5PR20MB2134.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 2119518d-e5bb-4ec8-652d-08df5992b2a1
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 03:31:10.6412
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR20MB7242

RnJvbTogbHVuYSBsaXRlIDxuaWNvbGViYXJuZXM2MTAyQG91dGxvb2suY29tPgoKYnJkX2FsbG9j
KCkgcGFzc2VzICZicmQtPmJyZF9ucl9wYWdlcyB0byBkZWJ1Z2ZzX2NyZWF0ZV91NjQoKSBiZWZv
cmUKY2FsbGluZyBibGtfYWxsb2NfZGlzaygpIGFuZCBhZGRfZGlzaygpLgoKV2hlbiBibGtfYWxs
b2NfZGlzaygpIG9yIGFkZF9kaXNrKCkgZmFpbHMsIHRoZSBlcnJvciBwYXRoIGNhbGxzCmJyZF9m
cmVlX2RldmljZSgpIGFuZCBmcmVlcyBicmQgd2l0aG91dCByZW1vdmluZyB0aGUgZGVidWdmcyBl
bnRyeS4KUmVhZGluZyAvc3lzL2tlcm5lbC9kZWJ1Zy9yYW1kaXNrX3BhZ2VzL3JhbTxOPiB0aGVu
IGRlcmVmZXJlbmNlcyBmcmVlZAptZW1vcnkgaW4gZGVidWdmc191NjRfZ2V0KCkuCgpNb3ZlIGRl
YnVnZnNfY3JlYXRlX3U2NCgpIGFmdGVyIGFkZF9kaXNrKCkgc3VjY2VlZHMgc28gZmFpbGVkCmFs
bG9jYXRpb25zIG5ldmVyIGNyZWF0ZSBhIGRlYnVnZnMgZW50cnkuCgpBc3Npc3RlZCBieSBBbnRp
Z3Jhdml0eSBhbmQgR2VtaW5pIGZvciBhbmFseXNpcyBhbmQgUUVNVSBLQVNBTiB0ZXN0aW5nLgoK
Rml4ZXM6IGY0YmU1OTFmMTQzNiAoImJyZDogZXhwb3NlIG51bWJlciBvZiBhbGxvY2F0ZWQgcGFn
ZXMgaW4gZGVidWdmcyIpClNpZ25lZC1vZmYtYnk6IGx1bmEgbGl0ZSA8bmljb2xlYmFybmVzNjEw
MkBvdXRsb29rLmNvbT4KLS0tClRlc3RlZCBvbiBSSVNDLVYgUUVNVSB3aXRoIEtBU0FOIGFuZCBs
b2NrZGVwIGVuYWJsZWQgdXNpbmcgYSBjb2xsaWRpbmcKbnVsbF9ibGsgcmFtOTkgcHJvYmUgZm9y
IHRoZSBlcnJvciBwYXRoIGFuZCByYW05OCBmb3IgcGFnZSBhY2NvdW50aW5nLgoKIGRyaXZlcnMv
YmxvY2svYnJkLmMgfCA3ICsrKystLS0KIDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKyks
IDMgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9ibG9jay9icmQuYyBiL2RyaXZl
cnMvYmxvY2svYnJkLmMKaW5kZXggMDBjYzgxMjIwLi43YTVlY2Y0ZGEgMTAwNjQ0Ci0tLSBhL2Ry
aXZlcnMvYmxvY2svYnJkLmMKKysrIGIvZHJpdmVycy9ibG9jay9icmQuYwpAQCAtMzIwLDkgKzMy
MCw2IEBAIHN0YXRpYyBpbnQgYnJkX2FsbG9jKGludCBpKQogCXhhX2luaXQoJmJyZC0+YnJkX3Bh
Z2VzKTsKIAogCXNucHJpbnRmKGJ1ZiwgRElTS19OQU1FX0xFTiwgInJhbSVkIiwgaSk7Ci0JaWYg
KCFJU19FUlJfT1JfTlVMTChicmRfZGVidWdmc19kaXIpKQotCQlkZWJ1Z2ZzX2NyZWF0ZV91NjQo
YnVmLCAwNDQ0LCBicmRfZGVidWdmc19kaXIsCi0JCQkJJmJyZC0+YnJkX25yX3BhZ2VzKTsKIAog
CWRpc2sgPSBicmQtPmJyZF9kaXNrID0gYmxrX2FsbG9jX2Rpc2soJmxpbSwgTlVNQV9OT19OT0RF
KTsKIAlpZiAoSVNfRVJSKGRpc2spKSB7CkBAIC0zNDEsNiArMzM4LDEwIEBAIHN0YXRpYyBpbnQg
YnJkX2FsbG9jKGludCBpKQogCWlmIChlcnIpCiAJCWdvdG8gb3V0X2NsZWFudXBfZGlzazsKIAor
CWlmICghSVNfRVJSX09SX05VTEwoYnJkX2RlYnVnZnNfZGlyKSkKKwkJZGVidWdmc19jcmVhdGVf
dTY0KGJ1ZiwgMDQ0NCwgYnJkX2RlYnVnZnNfZGlyLAorCQkJCSAgICZicmQtPmJyZF9ucl9wYWdl
cyk7CisKIAlyZXR1cm4gMDsKIAogb3V0X2NsZWFudXBfZGlzazoKCmJhc2UtY29tbWl0OiBlMWE5
M2MxOTE4MzA2NzQ4YTQ0Y2JhOTNmZGIzYWNjMGNiZmMyYzY4Cg==
