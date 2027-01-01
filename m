Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.78
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798810587;
	b=IoE/Mim+L53Lo4vZQ/FZ2oPfXflcmga3CnLrAl6djsVZ8mNwkbnL1nZ8Y8ByCHA2Pz3x
	 9RADM0gicVsmSu2OmaIR6ZYLp42Jhi2PEygfNu5GLSOLFF1h1fJSOx7oFKKrJfidStwf4
	 Jj5XJe4oBT+qksC4g/d2kiLl5FCvAhNNejyrhXfD8pF6cNp8GbG84PY/slagaQ6qnunR5
	 7dP14wc/iZnuAIJq3JsUi9VuSr60t4PwTigUhaKmRyJ7kYWBphCeyjRBnhWbAxrX/zWEZ
	 L8u9OKd6TCjp+4HvYdzTFovvYkI4qmY9MRzZj+7KT6bCsLDEiBL19pNDtNdOxIv5ciQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810587;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=SE0p/p5C5jhQuaDkyvOozltQVkGa6JC8Kf2Ey4Bijxk=;
	b=JugJCewxzLXWbDaTyO8Tboi+us57tFpLYWJ3ixU2xCxlungjhoCmtCMslPHCoFGc+YAp
	 Ah2YTQRDV/z9yRgIJ4XzR/vg8gqWfmJUL3Tm28pbGqxeFL0KFUzp7Kp9CLz4xF/X1FjJk
	 6684d30b/iub2XnwjiJIDqr0iQajGeHCMYPaUBpr3JIxiA71acJP3e8/x/TSbzFqARw02
	 9Fyf7vUcQ9sfuF7lJ6MhWEtI2bfhT5utU6uHfY7FIp8yHsLNAaWfWDUE0G5jVrjcn7+dG
	 MIZMAiGrnI6v5lls3W3nNifwXgKcOLpV78jC4BhE68YNv3MibnGBZ794Th5BGe7ubHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b="FAvUurA/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.78
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazolkn19013078.outbound.protection.outlook.com [52.103.35.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58412606A31F
	for <linux-block@vger.kernel.org>; Fri,  1 Jan 2027 13:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58412606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=FAvUurA/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZIe0noSvKPfyMXcSNFqo8GQRRGVxurw2PjRSTSbWhWS2Kh6REOcRSXPLGuy6p8dHWjSuBUvUAeFfcWtvyDvPg+mdeSs33RvLqIwWPnA1BqdCJj+Ej83glVTPiR2F3oT6xrCTnCp4iWgrigKO+m9Jk4G94xI+GQ+yvNCTxhBrcUYMem3GtgqkF7HhZ2JkZWHy52jAaXma2mpp66GlutGl2UNX7R8KkL7SZiPVnE/4MhW/o1FD2yJR5S9l+NvuT279HgMdYmPqNcktV4O79d7y6idSMjcK3qSz8szeY2xqhaKUW9rfHTy11/I5mokLTTTjWmQQ5AJfpjmEk7bz6aRwbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SE0p/p5C5jhQuaDkyvOozltQVkGa6JC8Kf2Ey4Bijxk=;
 b=QgzBw1wZxLQHvS3hNvBcM0hOttCLPr9aVGn9fFU1QW9jGjldXNpB9wGrWiPoca68Ni3SuTw1gOEq3A/fwPHl55l7N2CTrr1NoWem/caJEQfveGmlO1rUjQ4tWH2paFTxLkVM3NSKON9mm05qNYYJz8mO1EF16SCLrSihnTTDUS3AZ9ehPFAQIy6kC5kbmOhgDbOL4Cjh8XNcW/HsBF9h3yVrau3At9nxL5werM4+LSn7ujjseyE5EWj54ZaltOWGJ7ve8aYFlyAfLjPdzkiEvB6HaHvWGqBaGAnndH5FPyIl5fpKro/abLMJifTIvk6dHl4lJzsFH7+dFWs1yHxwxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SE0p/p5C5jhQuaDkyvOozltQVkGa6JC8Kf2Ey4Bijxk=;
 b=FAvUurA/W+S4hTkWovfAbk2TLZ2JK1RS3iwLS6Sd6ft13TpOP9TFM7V9hX1k+eJwhMg5u/2MUTvV8VLnn7rtaGCKd5uWi5iam82hRD/zJlwsTZFRtFKEf25tN9Cl3sY0L2bgP29nh/FVXxFVuisfj+DGYJcnqC3WVeP8C01NxU9wev6wP/Ye4WP5k+crYkIOZGRDHTGOt/rnSG9KVG2S5i7sGNLcwDuDRQJpYMXO9I4qO+TpvZeOMrZ457AniDh8LnarEW4/3slrYK97MvJglokGROEbR41JfyNZC2qdX6cZez3Cx/xG1Hk0imsmF2GZj3NyLN+7uIq9S/hkXskDuw==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by PAVP194MB2111.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 1 Jan 2027
 13:36:21 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0779.010; Fri, 1 Jan 2027
 13:36:21 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Joseph Qi <joseph.qi@linux.alibaba.com>, Jens Axboe <axboe@kernel.dk>
CC: Josef Bacik <josef@toxicpanda.com>, Ming Lei <tom.leiming@gmail.com>, Bart
 Van Assche <bvanassche@acm.org>, "linux-block@vger.kernel.org"
	<linux-block@vger.kernel.org>, "nbd@other.debian.org" <nbd@other.debian.org>
Subject: Re: [PATCH v2 1/2] nbd: mark the socket dead when a partial send
 times out
Thread-Topic: [PATCH v2 1/2] nbd: mark the socket dead when a partial send
 times out
Thread-Index: AQHdmfUWRGIZRbhb4EO/B1q4pRKsYg==
Date: Fri, 1 Jan 2027 13:36:21 +0000
Message-ID:
 <DU4P194MB2971552B6FB70564A4AC90ECA72EA@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20260928091021.2456652-1-joseph.qi@linux.alibaba.com>
In-Reply-To: <20260928091021.2456652-1-joseph.qi@linux.alibaba.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|PAVP194MB2111:EE_
x-ms-publictraffictype: Email
client-request-id: e84e4578-2195-45f3-9c85-11aa0d0fcacd
request-id: 1ed9d6f1-87e6-4bb5-699c-08df680c3918
x-ms-office365-filtering-correlation-id: 1ed9d6f1-87e6-4bb5-699c-08df680c3918
x-ms-exchange-slblob-mailprops:
 Z68gl6A5j2981iOqa3TIFE7v3cGH1r/4AYSDLsdIRNOoUfoNpNJTdq65pjVLLmnbkGhrFEbUnoClL+Dl8ZR/C2D6GP9ZHyUfUtITBWPtmFWtHpWQgWb9z5xD4rvHWoke/nKfNlET6Rg/7nuJiJxJGa5lwNoRZXtdOcrfp17XgQN0YmiPxmHvSKe5pAfM1B6UB8z+3YkVEdTu6ljQ/4iIEJvRFcUWV2jgTXsTY9oGR4Ugvij8mabaWCfKO9KOye2R6wLd3XD8nsHp4f6K9tZBwsYH7XwV06lTjdItGEn9qk9nc8Htp8VgqqHp/F7vxhydQZtOC0c5cx/RSGhyxt0OzCH+v3B52XI9UAK745Y2TkhHJF1teTXxDgjQQGPAlwOAz+gAZVslJ3sOpcH/XCBjqAjYl7FMHSlOD2OsdmVdCkeLWtggIy0dxyPZEgCzkxdal5qqOfglkjFp+RD7Hd59/YOzdw37ZzNH4DyyUZ5aN/AiRu6cigkDDy5kb5YPqj+DVjDew3PU2PO7t1dNBV1eal9x6TR+ck0PYEoaTxNNTBjjqDgVd3gg6JmxwUzyhzIeW3g33drhVhnkG+MdFU3DoEBneUWjvaZhlNMYqJInhE51RLLZpQ5lcsha+yGYpG0UFfAGUPsNL1aqMSQMLCxUqvlbYvwutJfzGDDiowCJ2Z685p8JtClVSaLbTaVdYLMBT1GgvVNJD1RTYOLu+iEjbxCtAxbh/1oOJdvjB1Ec5pMHIOCkYM3P8gP7UanYXEv6lgFWOntNAP7H6Ra/wb6O+7u5AUR2X/Y44kTG3rIxHLxiM/EBfpajEvh/iu/+czn+
x-microsoft-antispam:
 BCL:0;ARA:14566002|19110799012|8062599012|8060799015|261223233016899003|39105399006|24071999003|38102599003|22091999003|55001999006|24021099003|37011999003|25031999004|24121999003|15080799012|31061999003|20031999006|4140399003|25010399006|3412199025|4302099013|440099028|10035399007|102099032|40105399003|23121099006|25131999003|1602099012;
x-microsoft-antispam-message-info:
 =?utf-8?B?WkNTcVVMZ055dGljem5tRGpvRHh2MFdOQUVmeisyc2NOb0pod1dUK0JuMnJM?=
 =?utf-8?B?OCswT3pSMi9jQ1RFNUo2QmduLzJRbmQ5b0RKYkVLMHZGSHd5eEtsOHFPVWhF?=
 =?utf-8?B?b2g4KzVZeTR1eG1xR2orMHhpUGpTLy9OL3JmL0NNRjRQWFQzQlFzUWdBMHBV?=
 =?utf-8?B?N2lmMDlORHpFYVNOYk5MTWgxek81S1M5MFYyWW9weHBhM01yQ2JmM1B4aHBz?=
 =?utf-8?B?QkY4SUxlUlpRYlpiWFZHb0xpdmZhU1RGMW44ZnBMUGo0MkVCaVlnbWpHMWRM?=
 =?utf-8?B?TnE3S3pWWWxDWUxjajQ2SEtSQTZSOEQ1eGhiY2I0Q3FESFFKc3daVE1DTi8z?=
 =?utf-8?B?L0NxQWVnRldiSzF3N2xHVEhVdkNVWGduWndaRWhJdk9yZkNwV0NFR20wb1M4?=
 =?utf-8?B?UG1lQUdMbTRkY0NJZklJNVcvYm0vcG5BU3RwYXFnTXBaQUtlaFFpZURhbFdU?=
 =?utf-8?B?K3VSWXo3a3krM2xPalpDNWhHZUdVSjZiN2NvcTNJWWs1WEZYTUN4YXc1ZzZs?=
 =?utf-8?B?RUQvL2NIakpNRW4xdUY0cEhmdmlGMU1LcUNjNHRuSnlqN0NtcVgrOE5SQVc3?=
 =?utf-8?B?bVl3RjlvZmFzRnJUT0x2aHd5NnFxek9YWkVlZEhIQU5wemovOXBtVktKVFQ5?=
 =?utf-8?B?dmhBWFhFVkNtRUtjanNRWW4xZ2MvOVFORDd1ZFc2YjQzaHVyN2xsbncxV05I?=
 =?utf-8?B?VTlzd25PRUZKZ0NSNHBzQ2IzcitlYkNkTGV2c1NtL1ZXK2VJakNCOUhiN1Z3?=
 =?utf-8?B?bmZjZmY3T1RIL0gzNVN3aURLWVM1dWs4TTRJNEk3UTg1U1E2VlI1K2h5bzFB?=
 =?utf-8?B?bGhQZGNGZkU1RjVoOXV4UTVQWktpcW90cWwyYUwyUzI1WWVCOHExVlF4Z3pV?=
 =?utf-8?B?bnFmajkxR0s4UU5IZEhEMGxmUWlITXUwQlhnbjk0MlYyTmRtSUN6Y3Nlc0FY?=
 =?utf-8?B?dGdOM1oyTmZSM3RoTmFodVNVS1lIVkFCeDVDZzNnUHNYVlZTWTB6ZFJPMkJl?=
 =?utf-8?B?VTlyREZ2cWlmeW80UlJ1SXY2WER3OG82S2xYN0xSOUNZTkNEdXlNeTlTMXBq?=
 =?utf-8?B?ZExUaFZmNDNtUFZiUEhYZHlIbndtK21Ea1RLaVM1SFg1U0szamkrTHJTWWk2?=
 =?utf-8?B?Y3BXYWJlTlNtZjNXNWtGYVdFckc5MW9FMW9Sclc0RGhWTUlHOUxkS1Z2cWRm?=
 =?utf-8?B?RGUzby8wbC9DR3ZoUU5QOUw1YnFjMENadGtITURzUDhEWnREVUFPL3I5MlZL?=
 =?utf-8?B?TWp3YTE2aXAxVU02ZVozN096dUp2UDhORjN1Mkg4SDMzUDNXdDNsMjFtZ0tS?=
 =?utf-8?B?TTZ1K0pIdXRVNmh1akljREs1SGdJNFROMnhqd3l2Vm4rcHRuOWRDU3VBc1Nu?=
 =?utf-8?B?ZG1qSUNVaWd6RWdJNDBxRGlJSXBrbk0zUElZb2REaWo0Wmo5VXNySThsY0FT?=
 =?utf-8?B?REpFUVFXeVVHT052UW8ycEYzUWk2c2piZUpOT0pqZU05cjBFckZMektNMVE2?=
 =?utf-8?B?MmpDNmlHUks3MktSUUY4Y1FzV0pUbEJnVUlrSWRJbXZMVTJaNkUxcS9jNWVQ?=
 =?utf-8?B?cFRaek13ajN0dUUvb092UTg1VFFxdGU4RUpwMmt6NVFETnVrbUIvaHRweDZv?=
 =?utf-8?B?dk1RYlZHTjdPQkd2OVVzMk5palE3dHppdGtESUF3b1ZzVU4rcFJNeGN2TFpH?=
 =?utf-8?B?MjVRdmh6S1BVQldmeFdVZmEvOWtqNENzVUR4YlZPOFNYZXl3TkxWbjBCaUJS?=
 =?utf-8?Q?nbgs4pOGbhlQW7A1bk=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?eDA3WGJTSTZUR1hSc0ZFMnZkMFM4WE13cUNuY1RNMnlGOWhrYU5GaDU3ZHIz?=
 =?utf-8?B?a0YweWkrM0xoNXIrOWQwYW9pcitRSTdtcUdLWVZ3c3lleFNIcFNnRWhkZTEr?=
 =?utf-8?B?SHFZSjRLaHJmMTE4bG8vQkYvaDBjMXRIMGg0R1RPaVJGcm5JSUllSVo1eVB6?=
 =?utf-8?B?WndyVlBtVG9kNC9Qc2JrZ242UUlYRDVudGJBMCtJWS9hc3hCVkk0RlVySm4y?=
 =?utf-8?B?TnNvVGF2YlFERnAyWGN2aXNqS0ZpdzFQSTdObEZUMDFBODFoQ2xicXlRbS9M?=
 =?utf-8?B?ZGJMeHA3RHVQbUdFMFU3MkJDK2NJbjVxc0UxaHVnZGxpVGk0eG5yMXp2R2xS?=
 =?utf-8?B?TTBiaWt3bG9XSE1TZFRIVUcyOEI4ZXgxUmk5cTBDdGNNeE55amtaR3lIbjN5?=
 =?utf-8?B?TCtQNFV0NXdOUzQyY2RWVmFkcExwektOdmx2cGpkQWg0RFVhaEZHak9QNGt1?=
 =?utf-8?B?L0t4R2VPRitVY2N4WmFSZDljV0w2dzJ2QXQ5ejBRU2thNDhRV3JDZHB4dTB0?=
 =?utf-8?B?ckc2dHNaQ0lJYVZQeW5FditHNmdkQ1U0MUJ5VEgrOXlxaTQxN2V4ZFhwYllM?=
 =?utf-8?B?NTFHMitrTk1nbjB1VFBRZXd2ZGk4dVFzMlRCcHJjZ0czSUF4VEFsRzN0eU9j?=
 =?utf-8?B?RURBbmJDemhHS2hxV0I3VGhxN09PYzF5NGt4Ujc1cHNseS8zZjZWMzJwVXgv?=
 =?utf-8?B?NlRFWDM2RTZ5Unl6WXJwMlBEblBlN1BtWTIrb2p3YThQQ2ZYL04vR3UwWjRy?=
 =?utf-8?B?VzNPTDUvWGlEY1Y0SjNLeEdWd05GcFgwbDM3VE5zdGdodjRwd2h6UnVKWnZP?=
 =?utf-8?B?TGYxOCt1SEhadXlvdDNYaEN5QldNWU1nbnhYWWcrUzE0WGZ2MDhJMmVjdXRE?=
 =?utf-8?B?UEp1OVlvMnYyeTVYV2l6QzJyK3pSUWhkbDEvQ2dmV09ydkFpbUtrakdzSE1q?=
 =?utf-8?B?NVJwbkVnazFvSFYvMk1uNC8yTzhKRiswRTVjWExsd3ViVk5IMStFc2R0NkNr?=
 =?utf-8?B?enFiT1l2WDdHRlZvUk92MWN1bThMT0ZZLzBZTHJCSnhzR1BTODlUQWdCZEJQ?=
 =?utf-8?B?Q1U3YzBteVFFUHBhTnNlWmNYMzlCa2hXZTJIK3UvTFJOeDI4UU92anZwVmxk?=
 =?utf-8?B?TjB3dlBrRVFxMUt2Rmc5M1ZlMzVmKzRGQ05mK2dIUmJxbW9kdmdsSkxtSXEy?=
 =?utf-8?B?SjNocnNDN2llM0N1MlRRVmxnTjNRM1prQjJCNTJJS24zbWpxTkFtMVFqWklq?=
 =?utf-8?B?V2Eyb2lMMVVpeXhNQjk4c1ZiclJsd1NQSFltb29RL2pqaGFoZlNTVjluL1hG?=
 =?utf-8?B?TFVHVHdUeHFCYXBVZmFBV21nUDFkRHVjQ1NIa29Wc2UvVHFjdE5jZDlSM1BL?=
 =?utf-8?B?YXN6Q1JUcUhLVHZEL0F4WlYxMnZmR2hyV3FxNFJtZWViVGczUGpJWHpSMTZR?=
 =?utf-8?B?alNsRDNzdGtGTExCSGpUSVArVG5BTytXbUJKdGF2U0JZOWdsamJ2TGgwR2J4?=
 =?utf-8?B?UWJOQ0tRVGxSMVAxZDN0QjR5MTJiQ3JpLzYraEp0Vy9GQzZWdDEyN0xvNnlN?=
 =?utf-8?B?TFB1WWY2bDN6VW52WGE3S1dsZys2NTgxdnVuTk9CM00yd0pLNWpEY2t1WkxC?=
 =?utf-8?B?elBnLzZCM09IR2ZvK0tiWFNTU2t3N1FCdmpQT1NCNWdvZUpHSTArUk9GT2ZQ?=
 =?utf-8?B?N0VxMGZDR1lxanRMT1FTVmVGY3lNOWdPNjRUMU5JZVdoUTd6YUFGRnZGc2NW?=
 =?utf-8?B?QWg1R1A3UFA0dWRjNE1kSnZUQjRDL00vdmRjcEdxNkhCeGkxd2t0djVzL3VX?=
 =?utf-8?B?MzE2QXZZcVJFakd0V1BIYU9BZDRRUjVIYzlRMTNuMmhKMGZsT2NsU29Nc3BZ?=
 =?utf-8?Q?XwhBz3yjiBZgQ?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <F7C9BAD8E337894EAA7B917032B9A48E@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ed9d6f1-87e6-4bb5-699c-08df680c3918
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Jan 2027 13:36:21.6638
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVP194MB2111

T24gTW9uLCAyOCBTZXAgMjAyNiAxNzoxMDoyMCArMDgwMCwgSm9zZXBoIFFpIHdyb3RlOg0KPiBJ
ZiB0aGUgdGFnIGlzIHJlY3ljbGVkIGZpcnN0LCAtPnBlbmRpbmcgbWF0Y2hlcyB0aGUgbmV3IHJl
cXVlc3QgaW5zdGVhZA0KPiBhbmQgbmJkX3NlbmRfY21kKCkgcmVzdW1lcyBpdCBpbiBwbGFjZSBv
ZiB0aGUgYWJhbmRvbmVkIG9uZSwgc2tpcHBpbmcNCj4gaXRzIGhlYWRlciBhbmQgbGVhdmluZyBj
bWRfY29va2llIGFsb25lLg0KDQpUaGlzIGNhc2UgbG9zZXMgZGF0YSBzaWxlbnRseS4gSSBjYW4g
cmVwcm9kdWNlIGl0LCBhbmQgdGhpcyBwYXRjaCBmaXhlcw0KaXQuIEl0IGhhcyB0d28gUmV2aWV3
ZWQtYnkgdGFncyBidXQgZG9lcyBub3QgYXBwZWFyIHRvIGJlIGluIG1haW5saW5lIGFzDQpvZiA0
MjgyY2E4OTMxYmIuIEplbnMsIGNvdWxkIHlvdSBwaWNrIGl0IHVwPw0KDQpUZXN0OiBvbmUgY29u
bmVjdGlvbiwgYSAzIHMgdGltZW91dCwgYW5kIGEgc2VydmVyIHRoYXQgZm9sbG93cyB0aGUNCnBy
b3RvY29sIGJ1dCBzdG9wcyByZWFkaW5nIGZvciA2IHMuIEEgc2lnbmFsIGludGVycnVwdHMgYSAx
IE1pQiBPX0RJUkVDVA0Kd3JpdGUgZHVyaW5nIHRoZSBzdGFsbC4gVGhhdCB3cml0ZSBmYWlscyB3
aXRoIEVJTywgYXMgZXhwZWN0ZWQuIFRoZW4gMTQwDQpwYXJhbGxlbCAxIE1pQiB3cml0ZXMgZ28g
dG8gb3RoZXIgb2Zmc2V0cy4NCg0KT25lIG9mIHRob3NlIGxhdGVyIHdyaXRlcyByZXBvcnRzIHN1
Y2Nlc3MsIGJ1dCBpdHMgZGF0YSBpcyBub3QgYXQgaXRzDQpvZmZzZXQgb24gdGhlIHNlcnZlci4g
TW9zdCBvZiBpdHMgZGF0YSAoYWJvdXQgOTAwIEtpQikgaXMgaW5zdGVhZCBpbnNpZGUNCnRoZSBy
YW5nZSBvZiB0aGUgd3JpdGUgdGhhdCBmYWlsZWQuIFRoZSBzZXJ2ZXIncyByZXBseSB0byB0aGUg
b2xkIHJlcXVlc3QNCmNhcnJpZXMgdGhlIHNhbWUgdGFnIGFuZCBjb29raWUsIHNvIGl0IGNvbXBs
ZXRlcyB0aGUgbmV3IG9uZS4NCg0KICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICBydW5zIHRoYXQgbG9zdCBhIHdyaXRlDQogIG1haW5saW5lIDQyODJjYTg5MzFiYiAoYXJtNjQs
IEtBU0FOKSAgICAgICAgICA0IG9mIDQNCiAgVWJ1bnR1IDcuMC4wLTU2LWdlbmVyaWMgKHg4Ni02
NCkgICAgICAgICAgICAgIDMgb2YgMw0KICBtYWlubGluZSArIHRoaXMgcGF0Y2ggICAgICAgICAg
ICAgICAgICAgICAgICAgMCBvZiAzDQogIG1haW5saW5lICsgQmFydCdzIHYyIHNlcmllcyBbMV0g
ICAgICAgICAgICAgICAwIG9mIDMNCg0KV2l0aCBhIHNpbmdsZSBsYXRlciB3cml0ZSBpbnN0ZWFk
IG9mIDE0MCwgdGhhdCB3cml0ZSBoYW5ncywgYXMgeW91DQpkZXNjcmliZS4gV2l0aCB0aGlzIHBh
dGNoIGl0IGZhaWxzIHdpdGggYW4gZXJyb3IuIElmIHRoZSBzZXJ2ZXIgc3RhbGxzDQpmb3IgbGVz
cyB0aGFuIHRoZSB0aW1lb3V0LCBub3RoaW5nIGlzIGxvc3Qgb24gYW55IG9mIHRoZXNlIGtlcm5l
bHMuDQoNCkJhcnQncyBzZXJpZXMgZml4ZXMgdGhpcyB0b28sIGJ1dCBpdCBpcyBhaW1lZCBhdCB0
aGUgbmV4dCBtZXJnZSB3aW5kb3cuDQpUaGlzIHBhdGNoIGlzIHNtYWxsIGVub3VnaCBmb3Igc3Rh
YmxlLCBhbmQgODMzN2IwMjlmNzg4IGlzIGluIDYuMTgueSBhbmQNCjcuMy55Lg0KDQpJIHRlc3Rl
ZCBwYXRjaCAxLzIgb24gaXRzIG93biwgbm90IDIvMi4gSSBjYW4gc2VuZCB0aGUgcmVwcm9kdWNl
ci4NCg0KQW4gQUkgYXNzaXN0YW50IChDbGF1ZGUpIHdhcyB1c2VkIHRvIGZpbmQgYW5kIHRlc3Qg
dGhpcyBhbmQgdG8gZHJhZnQgdGhpcw0KbWFpbC4NCg0KVGVzdGVkLWJ5OiBKYW1lcyBTYXd5ZXIg
PGphbWVzQGphbWVzc2F3eWVyLmNvLnVrPg0KDQpbMV0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcv
bGludXgtYmxvY2svY292ZXIuMTc5ODQ5OTA1MS5naXQuYnZhbmFzc2NoZUBhY20ub3JnLw0KDQpK
YW1lcw0K
