Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.100.73
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796059242;
	b=V8QKH/adN1T0nIcCAPTcqkyiSU94Yf61jQV26tinHZ36KJK+7687bKbfgRn65JteRFvE
	 +NPkDQRGL2cjuWbZ+RJ+8mWDXnihydL04qdqguxP6TT7vohwXhmGx/Vp9ZrIT71Svshom
	 92HHhObAaiXGkYAkKvQg12vcKWpz5Lb0b3zUOMbmN7Ix4FQB/aSlR5HAmFQ2UPs8uE0hL
	 nVPoMKDdH/gQ1A+//6mRDSjvD0HF+u6Bh/O2fuhO7he+eS7G24hyv30AhnY+33XZQ//SB
	 VQOiy/JycR2k14rReFP3xsi4ydj/BqNiGvTVeFeo9kv93J5nnQzKpTyGHdCtX/Dh8jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059242;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=jgRO17xWCAnvGhpcFP9yNC4dpk5wX9TEr2kcaZiu5NQ=;
	b=nGmc5X3f/Hnpns/N80KXSUEv3VNeI+YRMjxlDRxlVRA1CkZSkvWOdZXcMzmkIcRpJJza
	 4crOFb35v81MrJyZ83dhy5AaehMeNchVw12Bfcj6MIbmk/IYaE3qbIE4nIjynyRYW7lrP
	 JiOLYvBTBj1O0QTmi+XR+PVDBni1Wrya3cwgAGTef7pLej66cTakR19f4q1jXNEAzUt8W
	 bhkzbSwkyluG+7KCkx/p/Nj8039YMgC6XURHcT2jtVryDqh40WRDpjn9sTePW9z5kIil2
	 9VVymXY10TFBIzuA//Gy/k23o3z+DVA4eaJlz7Pfy7aTCW4juK6BrSlMWnNmuobzcoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=vmb-tech.com;
	spf=pass smtp.mailfrom=vmb-tech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.100.73
Received: from CWXP265CU009.outbound.protection.outlook.com (mail-ukwestazon11021073.outbound.protection.outlook.com [52.101.100.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A0D606A320;
	Mon, 30 Nov 2026 17:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A0D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=vmb-tech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vmb-tech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cGsnpzCjYWBR+wuIFM/54VogpXz2MpA/KllQXYzQ97aQcnp6sL8KiYcpgBNFap6SZXr2/UrAI6OwK5LaiFs9vs4A/OjRz2JEHes8JABpx9wZsYovvOYZAeHT9gGZPehbX6dR2uvopG7fLuwoqRIl/buKXyrCe293CtT8nyGfWVzZo03j5fFpqJZRfPHmIUms/l3bjcxbJojvahiQaFzON27QoCuhU4tkJ9ek9UK6yA+2YRBh5WdO4BVM8gBEibzoOZCBVzXDUHzc2iZkir/kwWl9EmhEqwIiX1eDeOqBKO5lGeuytUqhl7V9J2wR62pUv7bz3lhIuMklAaug4dRvcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=jgRO17xWCAnvGhpcFP9yNC4dpk5wX9TEr2kcaZiu5NQ=;
 b=AJi2UzUHB2a4YJl4X+Aobmi4RukDiNQcNiPiFr9PDEBROWiKkRfwxquhy0qjUQ7q+3NIVVBuk6yzR62VEwGafOq0OUExf6sibU9jVQba+Ht+ia0lMIHfabhzfZd4h6ZFPgwAO1kY4tca8JsRLobYLBGlkEV+Tlv9ZdNrBAGRIt17xdelBmLdhuPl6mZ3Z+tuWPQjz7SN3Pa57aALB+MnCUCuHasMfuZug3CL8pOy6c6CFibaZuMtHcksngST3U47l9pklNHkZW1aV+bMwvXhEfavyTwVEVkVo+2J14dyiRbzBr3mDmBGroS4wN8TZHruz/n0uWdaWSA/+WH62z4KFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vmb-tech.com; dmarc=pass action=none header.from=vmb-tech.com;
 dkim=pass header.d=vmb-tech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vmb-tech.com;
Received: from LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:490::15)
 by LO3P123MB3324.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:102::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 17:20:39 +0000
Received: from LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM
 ([fe80::da2d:8a3f:ff90:b208]) by LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM
 ([fe80::da2d:8a3f:ff90:b208%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:20:39 +0000
Date: Mon, 30 Nov 2026 17:20:38 +0000
From: Ville Baillie <ville@vmb-tech.com>
To: Christoph Hellwig <hch@infradead.org>
Cc: "axboe@kernel.dk" <axboe@kernel.dk>, 
	"linux-block@vger.kernel.org" <linux-block@vger.kernel.org>, "bvanassche@acm.org" <bvanassche@acm.org>, 
	Christian Brauner <christian@brauner.io>, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH v2] loop: retry short writes
Message-ID: <icpqxm3hk2jp5n56epejnpzerjmnecaqobkurbfsor54b4r63s@vxpak6td5tnc>
References: <20261129111351.2240027-1-ville@vmb-tech.com>
 <aw01dLsDzqvY8wkp@infradead.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw01dLsDzqvY8wkp@infradead.org>
X-ClientProxiedBy: LO4P123CA0170.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:18a::13) To LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:490::15)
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
X-MS-TrafficTypeDiagnostic: LOBP123MB8521:EE_|LO3P123MB3324:EE_
X-MS-Office365-Filtering-Correlation-Id: 3c4c5fad-e3d9-42d9-6bae-08df4f064195
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|4143699003|6133799003|22082099003|18002099003|56012099006|10067099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	qHqZOWDtXIxwv8n/hHQOZ/l/Fm38+yQpSnp8jCuknnOfQA3oB44SW063K2E05iPEz57XDo4RNV2RHlm8mZqoh8O+FcMkPx8JpWpb+pLbKbIRLJLeqGG1K79fKTZgky6qZQxGpPqJzkcgNbSyjCqyJ2xAsn8dpNBttVyN3IqiqrDDJqrqNynWJLOn/rHQDPyr4OQfUN4+bFhRn+jHRdlH3FDLDcZlKwFik3NbevSBw6fAyBLwYzbhrc1B1ZIrhL82qgqGIFhrnNXoSvCJTicMJjsYSvpBEY1o0ZY5DqSMjtfqpSY8AOAoVNYUbKAmbZmkVeymQK22l/dNMajnHpdbdD7Ehr7LMdykL6rFm9nafeGC6VNM1EujGhy0cAzMZQA0Cf3OJ1HnTcUhOHLJW/L0JlKuVMAbS1SxsOVJ1bcQChwlzlGHaTlG1JnI2RWonqPfIjdVW/e9LOzPg0HROCNrWGJoAU8cK1dEwslfxBjRAYSnd25QLvFNwHUvX5L9wPLRudX+mHNgPu7rkHXlLKth3J8iATN8BpJl7NfH8kBX62gvLL5SONOYS6WEkKYWmj621tm7zote8L1ga08HRih6w6gm66uI6jqT9SUZVDmELoluX/dQG96oflOR4MXrlLF5Js8RUgQMyY6DW05FKI16bn3DHa6/w2GN/MuaActxFeA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(4143699003)(6133799003)(22082099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?FLPucq7fAbuuUnuoA5EXauCLh/hPgGAUQAw1qkx755BQ1wWYpglxj+PjI/+b?=
 =?us-ascii?Q?ERccLh18gybpOmAWMzzuNKLM7y+IPO4QEHqqmStw2EoSia/5aJKRKpc6vRXI?=
 =?us-ascii?Q?M1XNAqvpLyeZ3LM3lpZOiN6npJAPaLL+Nd31Gq2d243VYujimtXqH/CPk1oH?=
 =?us-ascii?Q?/rVAqVP9LCV0BKxMjblihPQIDG4rnCYNkoSzEtb1ocsF73NH5DFjojWNhhL+?=
 =?us-ascii?Q?zmOs+7nunQeh5j9wjQmYEdx50zqD0nr7NNV8ee+nej0ewtz+kOWNOp60IWnM?=
 =?us-ascii?Q?GSU/mwwkCGqoMsdXb3sQOBUwCeDY3bypv6qVgJybBdq/mY+CNKQFX3jpEIR3?=
 =?us-ascii?Q?c4etoi4Zn9m5Jd42odmrKCmAJU3wQnzcpuKz0DEOgxq7LKZ9Gkr+wf9XwvfA?=
 =?us-ascii?Q?ebRfh6mHmK92dmjHK+oPjdcUKMqhjQ2I45yW798TqSVg4kvh5AAj2e56EgHh?=
 =?us-ascii?Q?s6yCzAtxM9/0Cb/WJwBZlYHwjCXdl1tqQdfAVsL+tS+iap9dw+G6o9jbyW+U?=
 =?us-ascii?Q?XUSvArbvv6s9vsyeoB90upBM73xLnWdl3HWHshWOFtlFItZGqjd11XqHfd6P?=
 =?us-ascii?Q?F4fHryi4/W6r4HB5yZvpCj06O1gXNo9Ta+Utpk4vGG6/o0QAlm6ivt+YcaaL?=
 =?us-ascii?Q?0u3sts5ZcE1R09ByWxlri9Wo/pAxepwhjOFHKgEGogSrx+V4sJZdJb0J4gYU?=
 =?us-ascii?Q?s5zjk7FeRnCIOoXTm4n7ZNuiJiHhFAMsDLnO+BrXWU3rHxL/EK1Q9YLMscvH?=
 =?us-ascii?Q?GBMPkDzK3FIuzeY1eFe6vQi8Q/tS+bara6xe+PDApdXV3FB6bqV/UdijOlxm?=
 =?us-ascii?Q?sPrrMmEJUJI58Xdcck1PP5H9MYQ7dfiXKSCrvEVSGpH59daWO/XDXzWpKi8Z?=
 =?us-ascii?Q?LgDylNPsjI9PKPvlR8kCsivgKtEmxPatjcesxPG3UDHZUy8NWQqRWFC/xmKC?=
 =?us-ascii?Q?xqOUE9GvEIULDw5LEUc2ApnrFUkx9gixjVYgrylawEQqcCnaYiZzB4XGyULl?=
 =?us-ascii?Q?d9PCZRgxDU/EFQRHnTGB0ptqMPuQrP/0SZ5xolEuJwGCv8Vgb+Cg8qx70Ay6?=
 =?us-ascii?Q?WB2NhUtTE0AtyG5emZ11dHnFUqgfOR5IkIK2AP3zp9LSRKCyDmIsifRRY9yp?=
 =?us-ascii?Q?rYIrBa+QijbwaRXIUqVgdjSTNN3MlK+oI/H0G7zdaron5RXZkbh/VQYlcSKQ?=
 =?us-ascii?Q?I1o9MIZAKhsctKjjzfQs43KDC2VpBe4Heg9Rp0rA2NiyOIZ7m66rarh6ylOe?=
 =?us-ascii?Q?eWL2BS5/rcFQCZDd5TCDk+zsi5PAOk0sRpb1/Xwxnkwo3IteINKN+HpmwSK4?=
 =?us-ascii?Q?DOlQT+anQ6988nqAUjSMqs9Wj4zRUhpv2DDqP5mAv1ZXWE4qf2XlVQXBa3oh?=
 =?us-ascii?Q?q9ezI95puyrdirOIweeRr38f24H2TATZoKzY5h9gw4/VSauVMSAs8PMOlW7z?=
 =?us-ascii?Q?25DIeP7cdvSeVxsgmDuwVDCQOGrBKB/WnwjCrcvh4rmMlbKcRWwVTDqScI/R?=
 =?us-ascii?Q?OUG2Kg/2BLWr4aEkMkwgdqmZ2XVl0leV3yJHg3JltdazrP+wVPUYUzp2nG/C?=
 =?us-ascii?Q?ZsXNg0mDh2gE+ed2PTmQDk1y0NdOeunmSkaiFlmP+yWsjIMVYH2dZW8Yyyt9?=
 =?us-ascii?Q?abbIkRbN2c1lE6FV5YVRsdkp6ZUh21pkOd0EGokq0dSFCyRALVWFen47BtcS?=
 =?us-ascii?Q?YmA9MZtFwbM7UraF77nEFZUHrknVaj8bAVp8P94BWRAd7Knykd0miO8WpawL?=
 =?us-ascii?Q?L9aEB5knGw=3D=3D?=
X-OriginatorOrg: vmb-tech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c4c5fad-e3d9-42d9-6bae-08df4f064195
X-MS-Exchange-CrossTenant-AuthSource: LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:20:39.9162
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e8919be-361e-4fdd-b7d0-79a9f2e3ed0d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: D0whRiK9jUMgFUU/rSGDPrnOtK9g6WBbjXaBBhgKX4WUC6pjFK9FM85HoaeaaFheQqz4FKTyhAtKyqwSgsYHRA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO3P123MB3324

On Mon, Nov 30, 2026 at 12:36:04AM -0800, Christoph Hellwig wrote:
> Receive short writes sound like the come from above.  Please reword
> this sentence to state the problem more clearly.

Will do in v3.

> Christian has an outstanding series to prohibit use of the loop driver
> on pseudo file systems.  Adding him so that you can explain this use
> case to him.

The use case is transparent encryption of non-volatile storage. The
storage driver exposes the device through a sysfs binary attribute,
which is used as the backing file for a loop device with dm-crypt on
top. Applications then access it as an encrypted block device.

I understand the security reasons for the prohibition you mention, but
the same problem could occur with another backing file that returns
short writes.

> Btw, if we end up supporting loop on sysfs in the long run, we probably
> want a testcase in blktests to exercise this.

Agreed, that would be useful. I will look into this as a separate piece
of work.

> This now has a branch and goto for the regular fast path, and
> in general a very odd structure of the function.  See my alternative
> suggestion with a helper for slow path below.
>> ....
> This also needs the zeroing of the remaining data for reads.

Will do in v3.
