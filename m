Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.195.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796237195;
	b=2h/+DW4ESIy44KfYccDLHPTPgFfdtXbzi+01BV77nDckI63FlMsWuUTSHEbOnNS6yT9U
	 4qQMI9RW0RMEho3nil5JEIEU2SqI4qBA+4xjNtOitQMQdMU8FUTv/7MmpGeYJuax8oGgp
	 TTiFKndzhyHcQj8saRBLez79nuTxS7SWio+hyPpTKKq+HUZ/UKVH0IpD/S8S7fyWgWYX5
	 vn+Lz/F7s1hfDWiaVsUbAOCK4HfzmW3awP6PxZqRGF1reiujPTGf6yu9CsSB6lYHdKw99
	 n8WF+h5sk2FsT3T393TPUwLl6t7mk7SvwRhaV+ce2CLaaS47G2aj3Hor0BA5XQKEuqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237195;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=GjRmmHcVtoS16t+ZWuVT3qCe/oSC7Q/aXoTtRdzwKeE=;
	b=QVgn21TXlJ7unHZeQjzVTeegPSd8tkFWrswTNoH2LZFVGd/z3yu1lpfbIcfeAc4V7tWs
	 IxFAK8FRoGNk3TDtFmvUNE+FrGqJC4py5fR/9bhpyYPIOkOcSMuPPa9vvzq9WFbZ/SdFw
	 RTgw0bToi29PoI2GCFAoPpohsZH6HFLjefvFAKjR7mNWeQGVp6o5SVHyc44gs7kmXLGkt
	 iZCfznYlxAC1EsUb09VdYfA+XOR1cDWBLSlftIURzpwgF4Vw0zIbB2hrTGmm7p8eZ3Uwa
	 EyObAMf/4V85pwJVOiiY6ExvqFpe2WyOdkGFQnjI6gdqSL+XfsRKXZnH6pe50jwoqPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=0RhAQRJl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.195.133
Received: from CWXP265CU008.outbound.protection.outlook.com (mail-ukwestazon11020133.outbound.protection.outlook.com [52.101.195.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9DAF606A332;
	Wed,  2 Dec 2026 18:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9DAF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=0RhAQRJl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L2p1Qp4RQdvbMaEwm7DwRFDwfOtTP6B7Mpc7cD6cf5jRvNc0E3VQ1zVYr5M1nMe5NL1sFqMpcZUfr0cmb8nmDahqw1xLUcKPY4+HpKdgN88fo/LO+ykk8XeiPpW3QAvpMm1lCT+JNl5FAvUo/nmegSotEFrnwwepwnF5Ogx2OVRqkd9dxqPXm3gv6YXxejhJOSKny8b3dCKRyMyxoUTQmqHgb4f3a0oKjCwHnXgrXpkEVznJgdA6+7n45YolCJQXEHZ04Wm/VllbtQNwAvVEBEXKdRr6JG1HqA22rNywqA3sLIxL3Z2IJPyHf+sFhIFRrYwry/qJ6cTS1JVaZ2++1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GjRmmHcVtoS16t+ZWuVT3qCe/oSC7Q/aXoTtRdzwKeE=;
 b=qDfw+5geeIjSb+wtZGkBATm3nhfNveehQEMjpkar+pT4NSv6nbt5s4gLUMN4G3g5cIKmW33YRqTzqlu7kyv07fg2u2hshiIsH+az0wM5Rcmbfr6+6QTAWjHE2XeMw2wu+hj14IIV3zdJdnhzTEde48d/MWO09f841/wHt8PDPCuJZnXJQ5hMhgYjfe/WuOPKdLmxx7EoBBE9E/HkDjecYB+OEXJTdcx8Bn9RywKXaJFhC3kniH6jHNi8vvq39+sp5RJLzHmzEI6MZbI3OjeDBc4BqcUaZJNq+mokVLJC8WXkbCxTzfOvS08lnxRzP5AL4AOq6EQz7ZJJjql2Nvfw+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GjRmmHcVtoS16t+ZWuVT3qCe/oSC7Q/aXoTtRdzwKeE=;
 b=0RhAQRJlDsFNqfn6zvfJDwRJ6J1wT2gk1a15k3Xv/SMkiMkVXi37FQSlLVaeDjK0X1ixoHNayjc/SM/dadI4N5ywuP8gdI3Tj1+VkyAw+7u6vNkaOjJ54dMFjxZqzfdGxJ9lWuD0jMFwb4ZEiWrSCojPPoAu26crhrZUJsMUVYQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CWLP265MB3364.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:d7::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 18:46:31 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 18:46:31 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 18:46:30 +0000
Message-Id: <DNAGXXJ850B8.UH5WMLF9HHGZ@garyguo.net>
Cc: "Andreas Hindborg" <a.hindborg@kernel.org>, "Jens Axboe"
 <axboe@kernel.dk>, "Burak Emir" <burak.emir@gmail.com>, "Boqun Feng"
 <boqun@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Trevor Gross" <tmgross@umich.edu>, "Danilo Krummrich"
 <dakr@kernel.org>, "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir
 Duberstein" <tamird@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 <linux-block@vger.kernel.org>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/2] rnull: support 64K pages
From: "Gary Guo" <gary@garyguo.net>
To: "Vitaly Wool" <vitaly.wool@konsulko.se>, "Yury Norov"
 <yury.norov@gmail.com>
X-Mailer: aerc 0.22.0
References: <axAnotdYZ0ZevLEc@yury>
 <20261202172416.528430-1-vitaly.wool@konsulko.se>
In-Reply-To: <20261202172416.528430-1-vitaly.wool@konsulko.se>
X-ClientProxiedBy: LO4P123CA0625.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:294::23) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CWLP265MB3364:EE_
X-MS-Office365-Filtering-Correlation-Id: c27ae465-0b15-492f-1745-08df50a494c6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|10070799003|366016|1800799024|376014|7416014|4143699003|22082099003|18002099003|56012099006|261028144727099003|261026121527099003|261022105027099003|10067099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	lxILqVjDnubLBPq5TNoZQYoiufnJTks84sepBo7IXkPO+p2YZUn6t5jkPmrDmJzxkdoCBU4AfmWCqjYmJYzxiWno+PPzxOqfC/ZuqsV33EIikwU7JcbPzxz7rClyVUjItICbbHQYtNg3SgHaI8hd7v+rsA9Ab/mHcBXP7nylpa16x2jqpxQL7JeaS+WMIokXyBEqPxnvqbLHsALryQSG01pH5nim5UUwdMFBlcW8ji2q6rFt4Z3kiEy+0EAmXR2dbgEJzE6zUg2/Xmsf+keifgXDGB6F+ms1JWWXwfUfNTvfSlNgYMQmEngECutfO7dLlN5jwN+zgDZl/nbFCckGvarz5xSvyvOHvqRQHtl//Znl2hIyzUsnUoya6rJBtmrWGGYGYRqK6Lz3LKlEnTj1ZhrFcvuEeV/V1kEB9rSdwMC6kdwkDW0Y//sWC7XttzFj+tEAAU2h8DvazjGJEcDuVlO3RglEe59+yBe5PsH/i8/W+ULte+jeEiQpIRjK1IJ9MuZD/wlsizrMnZD6rZ6rxnP+xUx8Ty9T8dooqW8Pq5dhLYUoLQILwiAzDpct2kEmykv2e6DVr46SFMGJBARWyGI32CQ0qWjKOfsV2NHxDxMDJzcfKjc2Y0WLORXb0kOk372NaDpFszxY8IeXwmTQt0eJMJnbcx20NAVJQ4MIAjM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(10070799003)(366016)(1800799024)(376014)(7416014)(4143699003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261026121527099003)(261022105027099003)(10067099003)(261026140227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZXRzWkdVOHphZ1VyY3VQSUhkQ2QvSlhlODF1YUt5QzBCMkwza015alBvdU50?=
 =?utf-8?B?c0NValJ5ZFJscElOWkFvS2hLWlNJVVg1dlJkdFJWMVB2aFJHby9zb2tNUmVW?=
 =?utf-8?B?cnZjamV0Q2RRVDdjYnl0MUFQYmw1aFJHQ3ZnUHpVMXpvV0NrcXRBeEdxQ1Ir?=
 =?utf-8?B?bUg3N29WN3QwUGhKZXJsbDh3M21aMzgzZkF3TEVqYktNbnJHcDAvZnNOSDE5?=
 =?utf-8?B?VXJubjlyNzU2SmJSZUVuNysyMml4eitDRGp0cWNBZHdXQzVGN2M3L1d6a3pi?=
 =?utf-8?B?dTdieUtDOEdoUDNhWjdHUE45Z1ZGbjhEcVI5SzhaTVBTZjlTSkZ6TGJSTkhV?=
 =?utf-8?B?dTNlOEJIbncyZUE2U0pkcTJueWVjZ1NLblFIY2NNajhBVjZjdHgwZUQxcHJU?=
 =?utf-8?B?M09uV0RoazBncE9Bc2pJLzZjemNVc1JxNGpUV2lnb2ZYWW5lU2NhZGlFMW9O?=
 =?utf-8?B?L1lzVjQ0WDJHTzduS0dVNXVpRURDVU51QVNOQUhoeUMrZDVVTCtOTkNSb2gy?=
 =?utf-8?B?c2cwMVlLZGw2cjR6blpSVDJWUGdkUUdZWXJpeGF2VVlrVmhRdjVXTGRYUkcr?=
 =?utf-8?B?c2ZFVTVLZGwvbytFMWY4cVNUY0E2WjIzSGIwWFdXSXF4aDA3Zy9nOTNCNHpu?=
 =?utf-8?B?NVdRUm1oM0hmaU9lQzB4Z001R0VWb3hBR2JlUnhqVnJSVGEwdmpOdGszQ3po?=
 =?utf-8?B?YnJHcTB0emQzMzh0Ym9PcC9zSkNWN3Z1SmZ2U0VwN3RaNXBab3ZvM3RnU2JF?=
 =?utf-8?B?WXBOWVZSNjZkZkluK1l6L3ZwWlRENU50YUpTNDN6UlJZVHNERUNJMUdaQ09D?=
 =?utf-8?B?K0p1Nk1tNzFKMEVCTy9CT3UzNEVaQnYwMVl2WDVBQTRtVS9rOVJtWm1NRjUr?=
 =?utf-8?B?UmxTSkYyZ1Jlem5RUFpiSFJ0T1ZKQzJtOGFQcWZVUTkvQlNEN1JQQnpFVGVJ?=
 =?utf-8?B?ek9mVFFwc001WFRCazNhRFE5eWY2dW9VVEE0V0dMMisvcVRqZTNiVVIzUWY3?=
 =?utf-8?B?dUF1QWxMc0lTR2dET2hOWGhPem96bEluaGt6THlKNkNiM3hmWXdoekVvNkth?=
 =?utf-8?B?NzBudzkvOGpZekZGb1lHUEpKOERlQlE0bURQM2tvVFdXTHFSZU5qelYreGhN?=
 =?utf-8?B?NE5nMDYrUGlmNVhrVnBYc2JYdmh6UVpVMGs2UmpxQ2FZZ1Z3WjFaZ2duaEYw?=
 =?utf-8?B?QjdXZVd3ZUYzUDNMbE5vL0d5d21tRnpobTNjWnpKT3EvVGdvQU53NUdYTFhK?=
 =?utf-8?B?N1JtM1I5U1BBdTJ1djkyODNnS0NCRmxVZzBUSndtMVYvTm14Q1dPNVRsMWh6?=
 =?utf-8?B?ZnZkTEJ2U0w1R1pCUkRoclpGTHhJODVwMlRreWhkR0lyVDE2a1ExaUs4SFRk?=
 =?utf-8?B?SHZ6azJGYXMzSm1pVTg0bmh0a210YnYwb0x0TWdzWXZUZGZhZzM1Wm01N2cr?=
 =?utf-8?B?NW50R2VaZVV5MStDY3ltTm1pOEJPc1IyTThWMCtpVTFldVpSTjVNcWVHWHFt?=
 =?utf-8?B?WVp4cjU0aS9UNVRXdFQ5aUdOMHRzek1OVG1lN1lwUk9CMFRMc1d4TkRBYjhv?=
 =?utf-8?B?dytUK0R3M3diS3YrT2ZGdWxvUS9DOHZ3OFdlVk1LWFFjN2tyN2xHUGQ2TWZM?=
 =?utf-8?B?dW9oL2hXOHFVME5HOFNWa2dGcnBYRURCbHd0c2RkWGlWaEUxNnpNOGZSa3Fq?=
 =?utf-8?B?M05EQ0I2TUhPRGE1VmhzTmpwaE01V05xUkVGV1hjTlJzWSs5V0R6T3lxRTha?=
 =?utf-8?B?Nk1OWWsrRXdkck5TVGtaWXJUZUdFN2Rxc3VtWGFlM3hjQUZiQndlNytFbWhw?=
 =?utf-8?B?VXZoQzgvWjhZWHZ4Z05uVUxpUlJ5RGtEeTNybFlYaTFOdGVmT3hKd2hEL0RB?=
 =?utf-8?B?NGoyT2t2V3RHMk9kMmVsZUdPSkcxcFI5Q3hhWVRCSWVLNXU2eEhiUUlvVS9p?=
 =?utf-8?B?elFFQXFTaXhmclI3THVMazRQMkp4WjdlcDAzVzB2TVZDeXhqV3JHMythVVZR?=
 =?utf-8?B?STRQbEcyWkh4YTAzV2NmUXhUVi9QVUZCL3UxMWRIZlhJTlZwbE5qMDlEOEQ0?=
 =?utf-8?B?RlNyL2NOU2hqK3ZDS3pkbjR0bUVUNSt4eGNSSGJyaEZCU1gwbzlIMm9vYVF5?=
 =?utf-8?B?T3FLZVZlRVFNa2hmUUJzVXRoWE92NktPMVB1QnNFQjd5dGJpNEROQVpvVkNQ?=
 =?utf-8?B?aDhUdVJQbmMrK2ZkaDNiTTdwQzRkS1htNzZnQWl2V0FpdFBsNFBLM0JMNkl4?=
 =?utf-8?B?eTN4c2kyRHVVVEovQVN3bFgyMEJtQ3ZJNGlYM3E1TzAvSWZNWFJVRHFodk5p?=
 =?utf-8?B?czJOaHhBbGY4amcyVHBtaGhFWU5aT1VGZXhXK2hrS3hBbEFmMGRZUT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: c27ae465-0b15-492f-1745-08df50a494c6
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 18:46:31.2533
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JM7EhVZvOQDvefoprXFQVsEgZZ3hbcmJAQZ82MGRVZ+h2Plw4CJPGRRPANVo6/3UWjKLLbdFV6HwgPssZ6gptA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWLP265MB3364

On Wed Dec 2, 2026 at 5:24 PM GMT, Vitaly Wool wrote:
>> > rnull does not build with 64K pages: NullBlockPage keeps the status of
>> > a page's sectors in a single u64, and a static assertion limits pages
>> > to 64 sectors, while a 64K page has 128. This also affects other
>> > architectures with pages larger than 32K.
>> >=20
>> > Patch 1 adds BitmapArray, a kernel::bitmap type that stores up to a
>> > compile-time number of words of bits inline, never allocates and
>> > dereferences to Bitmap like BitmapVec. Patch 2 uses it for the status,
>> > sized for the sectors of a page, so that a backing page still needs no
>> > extra allocation. This also resolves the TODO to use the Rust bitmap.
>>
>> I'm #3 in the To list, but I didn't receive the 2nd patch. How that?..
>
> Beats me. Both patches and the cover were sent with one command. ;)

Did you use `git send-email` with to-cmd/cc-cmd? It runs per patch and will=
 only
add to/cc for each patch and not for the whole series. I'd recommend using =
b4
instead.

Best,
Gary
