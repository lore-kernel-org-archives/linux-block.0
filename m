Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797416059;
	b=DCf58Ks50yflbBJuaKjXG395bxgNKM4W8HwAsnwBd85tFhwopjINfI05KaodkgA+GH6y
	 VesHVVifoJyBZraaU/GB4sWdgCqgDoyzYL98kijmM9iIb5rNTOwUiDrp+NPgp/luBUTeM
	 BbakQbIH+zrTpOB9mffWcee8WzdflA2Pe4GhJMhiLTKik175QxCz3weCeHW038UWxeE8E
	 ZwU8ykubhCrMwDgwvaENO1dwgxJDPWKS3Dr4sh0cRbt5N0PxHS9apSxaCEAfRYg8qbSPJ
	 y2UeXA9zVYX8FYL8jiW8y9MkPYpsMhYbWTYXU6NueWtAjI81Z5y7njdCLeYjw7CRAcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416059;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:
	 Message-ID:To:Cc:In-Reply-To:References:Date:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=+fQQtApdKw+ZFjr4zpiDsVXGAhtTcwtmZyDFz+94xzE=;
	b=a8Z/0XRp0gOIRToj1zM7g/42BtSblUnQwrUmRuBUy5bVw8xf5OyH7uz6AuFJNmZNvrbc
	 ToHM/G2JXBvfAsLxck4Yp6NpITk1zDM+lRxHifyc1yEsXBXlgStmZQLcZJ1WRikfImyqc
	 ZpLM4PnYTF3onVxMPA7ULShL4ll1PstZWzoiXmw5JD+8Lnujia/vNQM2jndRGWxt110CH
	 NQm6aczfZZCda+6noC0S4dmAZhZPJZDKKnL22oAqG2TrTPl5e/YmcaAq7Bpdi8b4pEadZ
	 0t2lxWUfilDUKz2tiJQEFMyqVtU2u5p969ktAsDH5oP6h063jc50goFxqXBPi0xFtgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b="C/5/18YZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.30
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazolkn19011030.outbound.protection.outlook.com [52.103.43.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 312C9606A334;
	Wed, 16 Dec 2026 10:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 312C9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=C/5/18YZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IDbBt/OpLDEaP9OSwm0CHnRPfxz+A3G5MTPZyaEMY/VBpuG1eE7B7ghURS1Cr2L29PdG6myi1Y8nxNgCc0TcD8qM8jtFENuSycHaz80Mt6vpXQdZHWVRrSlFmONQtXLwfY3hSxnd3FOlTliM179CdhKPjWykDPqHRYdllD28AgOhNq80KAIWipb3iYMHhcPEwYGg8fCQJt8Ak26As7dlHoLmHy6r/fL2Twul1sgeIjq+xTQpOuTW4jB8QmUxTQCP1nHab3Z5Tw0G6R8rE32Ni/Q5OzahRk5Ox8fvinEll9GMEvnrRP++ANfITpxCJphapXDqge2N5n3jDGsN1Whlqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+fQQtApdKw+ZFjr4zpiDsVXGAhtTcwtmZyDFz+94xzE=;
 b=OP2knkE0qh7lo39YV/fKFSOlLQSb/nstUohRZu+uj21BO+rNknR2seWav0GBRIrCDWbE8aqdd15ZgLNuxnml3vZPPsU7gmmJ95rEVJY9qQ4CwjjTgxodrCdZ34mrvNDwTK9aKGmZtaqUwsyY2nHznx+2A8GcnpX7iGRtFKRtljd1pkMT47I0mWsrjSJ92gITkq3A7lkpfy3YI+izuUotuKN/rqZL5dicilVxyr49dn5KB9FJ4aQWkIKDqgCsLEBEtAgP/1/jtGkgikKZu0rODsTWaPVs25kyaLSsApx/EkWsJjosun22PIYLaiZXD6e2Q+mTo2zXQEw2ruoSn7mCdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+fQQtApdKw+ZFjr4zpiDsVXGAhtTcwtmZyDFz+94xzE=;
 b=C/5/18YZ4vZQkBOKAz5mkzidqRqLBay8YdRhW0R6roZsgGTjeW72UdmIWe+R2IvaNxebX6ImxtE44Fmi2OWf59PsAyw1qy4LwtS4ASxKUD0fqD7FIjn0kamw8AJ2bPv+/TvLpnnvgmLE7GG/fWh+BaaAJk8Kgq4HTvw77Gav4J26VM66F7CVa78qc6C4re119GVD4nceGPm6K2LWYogDEuf4xk+RJrJnW0AaEOuVmhPkE9pmdshg3MqwiYU6p8Kbe9cMUWi+tv9pRavFQnlHkCZc1leKfxcMwGojCxSvuanyNI/3HTsXMwFYafabW5QOqeFfVGYEQNKZ5qu0Kzw45A==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TYCPR01MB10912.jpnprd01.prod.outlook.com (2603:1096:400:3a9::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 10:14:13 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 10:14:13 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: [PATCH] virtio_blk: set up the queue locks before finding the virtqueues
Message-ID:
 <OS3PR01MB10251276EB49AE072F7A9AD30E75E2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: <oss.patchbox@gmail.com>
Cc: <mst@redhat.com>, <jasowangio@gmail.com>, 
	<pbonzini@redhat.com>, <stefanha@redhat.com>, 
	<eperezma@redhat.com>, <xuanzhuo@linux.alibaba.com>, 
	<axboe@kernel.dk>, <virtualization@lists.linux.dev>, 
	<linux-block@vger.kernel.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261215180458.3089298-1-oss.patchbox@gmail.com>
References: <20261215180458.3089298-1-oss.patchbox@gmail.com>
Date: Wed, 16 Dec 2026 10:14:08 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TP0P295CA0027.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:5::14) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <4d9b13d0-f68b-475b-bf83-c934dde7ff61@milk.local>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TYCPR01MB10912:EE_
X-MS-Office365-Filtering-Correlation-Id: 28436938-0444-4b58-4273-08df5b5d555d
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|8060799015|24121999003|25031999004|22091999003|23021999003|19110799012|51005399006|5072599009|6090799003|41001999006|15080799012|25010399006|4140399003|55001999006|24021099003|440099028|3412199025|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?N1VlanIrUmQvUzRVSFRpcFVRYmhOZ0JoUUd6MGd5SlFjWGZ3aFJNaXBPSm9s?=
 =?utf-8?B?U2FZT0xyTEFZM01PZ2Fuc05wR0dwOXVKMWErWXVWdVNpMlZqeXdUd0RpQitq?=
 =?utf-8?B?U21IK2p0cTU2Y3JWaHJ0N0JoQ0xTUURnSGx6byttSFU4UWtYdnVLTXlZczVY?=
 =?utf-8?B?cm9vS2dBRFRpM0Z4blNXZ2xhajJJSEszYjBMQ2k1dGRvaWl2TkhRWjB5c29S?=
 =?utf-8?B?Y3BackVrVXE0aDIvZ1ZwamxpNForQkpwY1VHcVNRWTkwbzFSZDZJc0VUQTBN?=
 =?utf-8?B?RVdRaGRZSlpMM2R1bFpVb3RaNkM0WHJlRDRJVFBhRVdqVXV2bkNtNDFSUVlZ?=
 =?utf-8?B?SGRDaUkvRkwxaCtMSFFsRVd5QWQrVGZSL1ZTWDJ1cmI1WXNMSjRLeHo5cmFZ?=
 =?utf-8?B?b3VROHJaWU9OclRabUpmeWJKWlR1UzV4MU84ZnBPckVpNnh4N1JuclJZVTBL?=
 =?utf-8?B?MUZrTkxzdEZyUitvZkxwdzlGRTEydTNkbGVQVmxCY3BNTUtxd2ZwTWduSUg4?=
 =?utf-8?B?ZXBkYURML1JkaTNFNVVBc3plTzNCNmRGSUllWHpIeFN0dmgrUFBXOGtkbVpv?=
 =?utf-8?B?QnliVk4zN3FMdzNZbWpGUnpEWFZjaU9aOWE0QTBzMzBPN0MxaEs3blVwNUwv?=
 =?utf-8?B?RHdqcmk1TXZoVEdsV1ZESGxlQzdvZzRlYjZmK1drWXZqWk0vTWtIb3ZUREl6?=
 =?utf-8?B?YmRjdFltaGExZkFzZ1NVMGc3YXcyZTdYQVNtOGR4L0FvaVQ3STJIdW5KdkJ3?=
 =?utf-8?B?KzB0dEVRSE43MlBuYUpPS0VtdXVXaTF4QnhtdlJoRWVuWjZ6bVAxRUhzcDBG?=
 =?utf-8?B?SU01ZUN2cFNPOSsxU3VrWjBUUTJzVmlUc2ZOZ0lHRTNYZmZCRUg5MU5LODF4?=
 =?utf-8?B?SUJXS1BuTHYxUVZoTDJjSEh4dGtnRVpLVkNQeG5NWWdyVjBBaU1keExkK0pk?=
 =?utf-8?B?NDVVcGhLNmtmMW16ckJPTE4ydkFnRksvdU9XSU52MUZBMVcvME9UK1E1Y3Ny?=
 =?utf-8?B?V3YxWWdSYXJoLzdzaUgzK2hHTGFsdXU2aEw1YWNWZnZvZHFWR3JxSzBKVEk4?=
 =?utf-8?B?VnVjR0tyK01keVlSNkNwMFFCV0NEeVk5WFJjQ09vNmUyTGxQTTJSSTBJalVP?=
 =?utf-8?B?MllITmo3N3FPUXZzbHBoL3ovcTZITDdBZHpOTVo4TEFzRXVDeXUwblkxQWdW?=
 =?utf-8?B?WHdRVUt0Uy9QYitrWGUrdnBGUkFwWjRCdzhybVhydndybnBpYXRrZTlFZjU3?=
 =?utf-8?B?YkZxS2xjbDUwUlBQZy9hMGNHQm55YUNreXFvTHdFYyt2bjhNT2JnQllISk5C?=
 =?utf-8?B?S1ZEV1FMdDhEOUlvdG1hcUdkaDJWRzNwZ1NxOVJpeXNuNlAvWHBFOEt4OHpi?=
 =?utf-8?B?aVNZRHhXekFwRDY3RGdqMVZsR1E5ZnlkdVFBYm9RSmhzQnJMN1dvZ0xGbWR5?=
 =?utf-8?B?WVJ6N1ZPbHU1b29qMUM5NGJlL1lxQ1FrOFo5c0MraWJ4WWM0d2VGVm1pS3lD?=
 =?utf-8?Q?8QApyk8qGXReEFa9A16XpdcotkK?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZVdWcmRFbjA3WGpmZzA5TzQzSm93MXluT2VkbkpiMTArT3RVY0ViRHZTQUFR?=
 =?utf-8?B?WDhma2dZaTNLaDRwM0tobkVxN3pkSU5hOENPaEtNQXFqSWlodUdnemdTWnhQ?=
 =?utf-8?B?ZkYxTEhZekx0amhINXJabjBmZ3lBeExhUDlWQnpWa3JjazBGeEVBT2I2Qmpu?=
 =?utf-8?B?NzR4b3NRUHpQT1ZUVjJHNEtHOWtBNnJsd0kxT0xxU2tmMEZ3VWlnSlpma1JO?=
 =?utf-8?B?TWRoYzQzTEN0dEhrU3BNVWlva29tV0p3eFJJVHR5dTEzRWRwbG54QW0zSXV0?=
 =?utf-8?B?SnJ3MGl1T2xEekY5cnlLenY2bnFDWldkREg3bEdiU1JOdjdhaWF6OWJSRWlo?=
 =?utf-8?B?Z1BpMktVNlJaRXY2ZFBFS2M4U1BGWnVqcXUzM0NwQVdTUS9tVTdIeWREdGZq?=
 =?utf-8?B?dW1pSEdBMVFJRUNib1QrM29uOVZNMUFjUm8wVDdkNVRuRE0vWHBpbmJMcXZT?=
 =?utf-8?B?Vy9BZitZdDFZeFVqZE03OXh6THhPeFA0NWU3R0cyYm5lQkRHelMxS1cxZHVL?=
 =?utf-8?B?MzBobEk4dXNMZUQrRVdxLzhCdk1XOWkwWHBYUWlZcHVOTjdFQ3lNZENvTmU4?=
 =?utf-8?B?Y1R5cXNwekVDYnMrSWRydWNlVTE2cVQwRk94dFNXRGVXZWxmdE1KM2h0OTBx?=
 =?utf-8?B?Y3lXbERGQlRLTEQ2bVNXM3Z5anhBWmxvc2ZCZWRpcCtHdzRBSkQ3aEk4NlpG?=
 =?utf-8?B?WWFpWFZIQXhxenVvNFBpZXZDejNiOFBlNnpvZCtXbU5nL1IrUEttY2xhclJY?=
 =?utf-8?B?WkZrcjI1c09sK2UwTjVLREpIeVhhUXNZM1FRMTV2MWxjMEV2UU1JTURzMFFI?=
 =?utf-8?B?dEU3bnBiZzEya1p2OGIzRWxxOFJGNzNra0VZcjJDYklhSVpvMkQzOWc3NEtw?=
 =?utf-8?B?eXVZTHdCVlRWSDJZai8yT29PSTFidXlRQjk5bXpEN2JwMWNYZFhsMEg3TUVz?=
 =?utf-8?B?cmFiSnlhVldOWU1Eb3g0VFhBNE1hQzIxM0haQTVOSE80eXNxTnhjYUo0RUVM?=
 =?utf-8?B?M1paTXk3Vmt2Y1lKZm9yelZmSDFCS3J1UzZPdkxqazhkYVZDbVBxTXN4TkpG?=
 =?utf-8?B?M2NSSWMrdWhHbXRKR0JkZkFOSzRuMEp3UHg4QkUzNS9qb24vRjEvbUR1RUZ1?=
 =?utf-8?B?SWVqOTVmSXlGd1FFSVcyRkJHSlR0TWc2b1JoYmRUdmp1Sy9jZTFvTzQxNTFy?=
 =?utf-8?B?SEJpWlhRcy85RzBTMmxFNDVMcW1LWmY1WHdib3pocTVzZmtTQUgvTkpMbnFn?=
 =?utf-8?B?RE1pYVdwT0s0M2lJemtSbUV3dkJYd2NkY2ZqRXF0VTI4dWJqL2U2cEt2US9M?=
 =?utf-8?B?c0RUVjhVWHprOTNrSXJpZGRBMmZXK1d2clREcjVpN1ZSV3p1ZDhaN1d4N2tj?=
 =?utf-8?B?NzF2VWxWekV4QVkvSm5HTklCbXBxenFSQmphYmxOV01FZWJSbFJEcS9uOHBB?=
 =?utf-8?B?QmRLNkh1UW9GM1gwUk1uMW03ZDExaU45RHplWTU5SktlZjBiU1EyR2ptWmNO?=
 =?utf-8?B?cVRwcGNSMUN4ajFudHd6cVdqU2dWNkhqYXlxTy9zYjdiYmdOelAzSFhheFlp?=
 =?utf-8?B?Zlh2KytvNjRFOGpsN0w4cnZDRHByNHFqa2prOXNPN0VzeVJkazhqNlZmK0k2?=
 =?utf-8?B?Sml6UVZzRlpQTWVHUUhRaExJTnZ6OTU3dGdVc0Q3N3Vwd0J1SkxKbXRmN1Er?=
 =?utf-8?B?ZU5lanhCSnI5Y1B4WlhLY25ud2hQT3ZBTWhSTmdLemZabjBKN2s2dWRvcG1Z?=
 =?utf-8?B?c1RoYTcvNDlXcEFOK1E0WjFRb3ZBUkEyd0hmQTZYS0ZXU0REaEJrTjRzeWI4?=
 =?utf-8?B?aTA0eDA0REprczhUZjlpSjdlTEFxMVVMUU1YektDUTV1VEovWVJvQzVRNjhP?=
 =?utf-8?Q?ZbLSGm3GZxHcT?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 28436938-0444-4b58-4273-08df5b5d555d
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 10:14:13.6437
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB10912

> init_vq() initializes each queue's lock and records its virtqueue only
> after virtio_find_vqs() returns, but the virtqueues are live inside it,
> and vblk->vqs comes from kmalloc. A device that sends a used
> notification that early (the spec forbids it before DRIVER_OK) makes
> virtblk_done() take an uninitialized spinlock and pass a garbage
> pointer to virtqueue_get_buf().
(the spec forbids it before DRIVER_OK)

why should virtio-blk handle it before DRIVER_OK if the virtio specificatio=
n explicitly forbids it?
> Initialize the locks before finding the virtqueues, and let
> virtblk_done() use the virtqueue it is given.
>
> Fixes: 6a27b656fc02 ("block: virtio-blk: support multi virt queues per vi=
rtio-blk device")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
> ---
> An LLM helped write and run this reproduction test.
>
> Tested on 09a36f3815fa (v7.4-rc6, same virtio_blk.c as this base) with
> KASAN, in a QEMU/KVM q35 guest with virtio-blk-pci. A test-only QEMU
> change posts a used entry and raises the queue interrupt as soon as the
> driver enables the queue. Without this patch the guest crashes in probe
> (3/3 with one vCPU, and once more with two):
>
>   Oops: general protection fault, probably for non-canonical address 0xdf=
fffc0000000009: 0000 [#1] SMP KASAN PTI
>   RIP: 0010:virtqueue_get_buf_ctx+0x2d/0x2360
>   Call Trace:
>    <IRQ>
>    virtblk_done+0x199/0x2f0
>    vring_interrupt+0x204/0x560
>    ...
>    vp_modern_find_vqs+0x7f/0xd0
>    init_vq+0x425/0x8b0
>    virtblk_probe+0x464/0x1eb0
>
> Here the stale vq pointer happened to be NULL. With the patch, the
> driver logs "req.0:id 0 is not a head!", the disk returns I/O errors and
> the guest keeps running (3/3, and with two vCPUs). Without the QEMU
> change, both kernels read the disk normally. A W=3D1 build of the file
> shows no warnings.
>
>  drivers/block/virtio_blk.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/block/virtio_blk.c b/drivers/block/virtio_blk.c
> index 2b462005cdb6..449aadbf854f 100644
> --- a/drivers/block/virtio_blk.c
> +++ b/drivers/block/virtio_blk.c
> @@ -366,7 +366,7 @@ static void virtblk_done(struct virtqueue *vq)
>  	spin_lock_irqsave(&vblk->vqs[qid].lock, flags);
>  	do {
>  		virtqueue_disable_cb(vq);
> -		while ((vbr =3D virtqueue_get_buf(vblk->vqs[qid].vq, &len)) !=3D NULL)=
 {
> +		while ((vbr =3D virtqueue_get_buf(vq, &len)) !=3D NULL) {
>  			struct request *req =3D blk_mq_rq_from_pdu(vbr);
>=20
>  			if (likely(!blk_should_fake_timeout(req->q)))
> @@ -1025,12 +1025,14 @@ static int init_vq(struct virtio_blk *vblk)
>  	}
>=20
>  	for (i =3D 0; i < num_vqs - num_poll_vqs; i++) {
> +		spin_lock_init(&vblk->vqs[i].lock);
>  		vqs_info[i].callback =3D virtblk_done;
>  		snprintf(vblk->vqs[i].name, VQ_NAME_LEN, "req.%u", i);
>  		vqs_info[i].name =3D vblk->vqs[i].name;
>  	}
>=20
>  	for (; i < num_vqs; i++) {
> +		spin_lock_init(&vblk->vqs[i].lock);
>  		snprintf(vblk->vqs[i].name, VQ_NAME_LEN, "req_poll.%u", i);
>  		vqs_info[i].name =3D vblk->vqs[i].name;
>  	}
> @@ -1065,7 +1067,6 @@ static int init_vq(struct virtio_blk *vblk)
>  			goto out;
>  		}
>=20
> -		spin_lock_init(&vblk->vqs[i].lock);
>  		vblk->vqs[i].vq =3D vqs[i];
>  	}
>=20
>
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.56.1
>
>
