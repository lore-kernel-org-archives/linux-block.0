Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797338821;
	b=iFAptT/peOKqiUxLBH9lw+Lf07UI7u2gSZiCDOqw3kgKGgxA9k9PdNzY1Os2XbziYIBp
	 I8VKm/O0D7Kbv0FlIK8cW77d8jRL+/KRVDIqR+KHS2HiaXx5ijox2DLaVkioqPmkMQSJc
	 6lYJQ9oNa2RTBMomXzTh+CbTgnH5qiXPYSX/aMpn5U7N+3MWpqC3++/5MfYYUsiJkyyXK
	 bvyqAqBk9vS1IDfisGNtcUajIfBNzT6rIPgXvgcmEbxK6yDjikhFQlcFWsKua9D7ckdt3
	 irSsuqzbPyxK7l0ZKLnKkgcxcEuXevOYoMT8geXL7y6r3K7Z5x7pp8YqAn8k7bTMsBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338821;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:User-Agent:Subject:To:Cc:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:WDCIPOUTBOUND:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=0hFm4yO+V2KgeQG0ik8lLOHczCQdLX2syeEcd394fgI=;
	b=PtYJedWhGiHAWNAMkDUQhILHdsx1MjqpkphF4IY7kcwWR1JGN7x8L57UAu3brE1y1gib
	 +56R08pyDd8BLOfSh9l5Ca17bI7UynzIctGQU1C+7XBLkDP/B7yk3tiHnD6jiB52sBIRw
	 J7Xe4Xz8kbx1ClqPYsd+kGk2xbZHN4J1sdBLPkYpvdWPmA+pzaLPpziKs5uKW4ffN4ogz
	 TkNwGD53FDKzJfxt35ZtuDJ5peZ1hDqpD/YQnZpsvEEWkdVLdTDtXeYLnaocRuhnKpH1s
	 3xLcw0nvLjmsbKw8VPZP90tZvRTWjP7Rgj2v7ATFSsTq/rQ8ZsnEUoksvinr/qeNR0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Nykp+Ifo;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=mZ4jLBeb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
Received: from esa5.hgst.iphmx.com (esa5.hgst.iphmx.com [216.71.153.144])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E268A606A31D
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 12:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E268A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Nykp+Ifo;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=mZ4jLBeb
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797338820; x=1828874820;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=0hFm4yO+V2KgeQG0ik8lLOHczCQdLX2syeEcd394fgI=;
  b=Nykp+IfoZw2ZQE31st+qN1SEH0PvzRKZL8rUrT8Cl4KHBeHy6cioU0gt
   IO/22vokz2ShJT+5mELzZBUoy8eCq21nerrQcxYfvgyJEjibfNjB5AJYv
   z6J9LCgRuSYIW5hhp9oA9MuaOeXnj7doIIaSBAw4tkMwpX6TjmRbUruv3
   QIFB8EWZx0PsuAWxhPyMd4fWf18iJ7J2ABSBPYeCwov2pmMAsIz6nKuMq
   6f7gP7RyXvAPA0/2hDSAp+IMS8susZBWXjv42/JxyDPi7DcVa/DU1Bp4/
   IH/pzfxnBlTkNNbVWy8j7L6OVCiX4FG5cjZlA5sMGZbssKTdt6G7a8vWq
   w==;
X-CSE-ConnectionGUID: OXzPk719S7y48egE7r22oQ==
X-CSE-MsgGUID: wNKzAlEgQymYTC/WVmbBuQ==
X-IronPort-AV: E=Sophos;i="6.29,103,1794844800"; 
   d="scan'208";a="162394980"
Received: from mail-eastus2azon11010069.outbound.protection.outlook.com (HELO BN1PR04CU002.outbound.protection.outlook.com) ([52.101.56.69])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 15 Dec 2026 20:46:53 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GOd/kDayTfeFz/ACkNjMc3oRAF+dO6B2gMYgfsiq/A1wJ/uwee3O7nFBpEnpgExcCY0mfIFLpnYBzUjbD+SVeTaW9lkftPuC3cbXeob2hqxWMWgD7FDWmKNlxUoV6M1E4S1OAMC6vyDd+DUZQdvlWfHn580ybeUJG0VNf33jGRyqhrL4vnmsqt3GscHT7KVNbKk1nB/DyV4H5l8BGQR8wRvHtykm56o/ivYzXfR+mvYqnEkrnH5aBwifGz6/A/0lx8Wlw2VDQhIppTXOu1RTx+keMkAEtab+Ke40hmgU+tmPLuxPDDcddbv2b71iZ8iXJsX66ZDrkwmm9Le/52UL2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0hFm4yO+V2KgeQG0ik8lLOHczCQdLX2syeEcd394fgI=;
 b=v9qqv/qRAl8/KaJyyDzgdQMl6BuRGZerTIYruxTfm8+m3ZKavQT6JDiGrnxTwWhGPYnnk5iJb3QxpBkLnZ0Xg7T9oKcUh0rU8L7vVGiaQAdsVpEraCPwTYcJh2rJmBeUXmSSGUGZGKVASGkR60M53/8VP6pfQYJV+mWVlyGj5a98If6a5eLdsTK20RNitH1EvzFwqQqepMFswzBy3JZUp+CRVgJIAKkb7SEdxdwf8QUFaZY7YkqT54oo1N2jNoxXaou4g5C60MVTaTUD/0QL+kgkaRf+XrxjgVh1ymaWjnyE53K7RQfKzmo4S/HyhTFWvTATMLa3dr+JX9U6vq5IPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0hFm4yO+V2KgeQG0ik8lLOHczCQdLX2syeEcd394fgI=;
 b=mZ4jLBebzqdC84Pj9tfmr3RCFqtHW7uwzx41fKZMV/XLVrTYYzPe9kv7RRZKRdvMEyf7Q0efQNK6Mw9G/lc9sl68hr+ylQvTpUUyeH5UleRsX341Ie/anid+YscVE87ZVkkRP8Qs1Tag5Y0CJsHvTD03Jh2EcGnuZN6hSQy9dEc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by SJ0PR04MB7853.namprd04.prod.outlook.com (2603:10b6:a03:37e::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 12:46:51 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 12:46:51 +0000
Message-ID: <4f3df82c-cc69-4a53-92ad-223035227971@wdc.com>
Date: Tue, 15 Dec 2026 13:46:48 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] block: allow injecting flush errors
To: Christoph Hellwig <hch@lst.de>, Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org
References: <20261215124046.686326-1-hch@lst.de>
 <20261215124046.686326-3-hch@lst.de>
Content-Language: en-US
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <20261215124046.686326-3-hch@lst.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0093.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9b::18) To SA6PR04MB9447.namprd04.prod.outlook.com
 (2603:10b6:806:436::21)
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|SJ0PR04MB7853:EE_
X-MS-Office365-Filtering-Correlation-Id: c5148c39-b413-4bc0-dfe3-08df5aa97db6
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|10070799003|19092799006|22082099003|18002099003|10067099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	t1rj/3WPABtFxwKDfYhlLUtr3PDfzDctBrFQLkoGiY/faS9i9PRPy84Wq6p+qwFoHTB9X5kzU5QoG9Pt/a+rh1C+gn2Yb83EFoiSqaA9/Jiv3SW9JotZHP5IFavN1p6pr5HAzXeSXfjKtK2TfsVOKR6V6zYGV4qIMggcTB6pVDopaNJKV2Ifmmtc7I3sM1M2FXdike6gQYiGzbYqZLkRcii3tic+7UzUgrzt3KPL4a/UjbECxY3v2QgNncnHK0dVvADOWnIu2KVSlTp0S+TWjS9jmpSIPc5xCh1dw4z0N0ihFnAAPISrjtrDutDsjSk1VvwIqqSgdVYSklhjtrUDKWbstpuhqT66H4TdpCqlEebXc6RLN/TcNs13NrCHO8jrm+7KPJaJXpj/G2HB519yjaGG7odm94vUjkKkIF1n0utv4XMIsJC7jLo+NdnV1Te1L9EZLT1G+UCKP6404kj1TdzmsttoOyifau2XwV22BY5n9JBg/W+nPcOh6VFSlS1b+QfcnI2xRMFnhQaVD+gw8jJQaz2km7vs8May+hN8ZHHRDAi/S5xEhkUkPDF2A/sBTmL6tj1P8ji2GsLWBLUyp7M+hH5/Mn9lKv8OZJnr2DANCBfa8zAsx7SynbxBS22T7n4uu/IsW5i+SqInDxKPFAq889oQpqkVzLUSJagkkEk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(10070799003)(19092799006)(22082099003)(18002099003)(10067099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QmgwR1dIUFkwMzhVblRlNmQ5eWJDa1A5b29UNW9LaEFTSExBRVFmRVpFRHR4?=
 =?utf-8?B?Q2FvQzJyeW9ZTXo4b0YvRHBLRDFNVHkvRnk1NkIxRnF1M3IwQ0Fqd1FTeHhY?=
 =?utf-8?B?SFMxYjVwZUx2YzlJSGZDL2w3dlB6OE5ia0lyQVJCc2d2Q3FNL0V6Qk5NWkpm?=
 =?utf-8?B?RytCdHh4c3ZQdUhVMUtDazRlRTZrRURSUW5SS0xRZnYvVy8rNDJhMlZ3NzM4?=
 =?utf-8?B?dkpyMVNUR0ROMW0vdURyTzlOZWRPenI3RUNxbEpYRmRqVCs4RGV0UGxjcDJJ?=
 =?utf-8?B?dDM1S1lMV1ROdmN5bkNSNWpLcFptUklvUVl1MWFFSDlJNWZ6ZStLbmJUcmFi?=
 =?utf-8?B?UGMxSHNnUjFrTmpGeU8wMUttOTAreGtzWVhRcDRQN3B5VVovTytwZktQakFW?=
 =?utf-8?B?TVFIZWlKYStYQXJvVGJzbFhGYlVnak1YM2M3dVlOWERvRlAvaUU1OEhhU1hm?=
 =?utf-8?B?RWMxQ21kMU1iZmRlbURVR1A4V2JXdVR4bUpieEdwaWdkSVBZRFJtSHVlZStB?=
 =?utf-8?B?VGFaME1UdHdraFpHOVZNN0w5WkNXVllFQ0VJeHgyRlZucDdZZ2ZLRUZMNUZO?=
 =?utf-8?B?N0Uzd0RmZUpZQzFsdDFwV1JnRlhybDVySmcwVU1SWXF6VUpXUEp1LytKeXpE?=
 =?utf-8?B?bWV0eGZ5M2NuOTZCeWN3MlZabWVhcnBtcnZnZmdFMnJDalNUUklESk9kZkk0?=
 =?utf-8?B?QjN6ZjFwblBieVVPYjQvOTFtTFl3cEJzTXlOOE1vekIxYk1FeU5sRUVEeXJz?=
 =?utf-8?B?U09lVXF2VDVvZzRKNDdoN2QvM2pLYXQwdHdqZkVoN05lT0FscFRmUkNhOGNj?=
 =?utf-8?B?OEw4QVlHL2swYkZHY0dmUVA5OVpCOXNLVmdxcFM3VGRRQkdQNVB2Vy90bUF4?=
 =?utf-8?B?emFWb2JvWnFCWUtSUnVkTW9oc3pWdXo2b0VRUzd0ZjEya3FJUGViLzBLVGlJ?=
 =?utf-8?B?b3AwOU1sTWN2K0ZOSGVsRVZlRFk0WnFFQTlvY1lFVTI2UTNoVG0xTHV2c2hY?=
 =?utf-8?B?NDYvcm0zTHpZQys4eWszSTN2dzhGcFkrYXVGRER3OFBSZzEzd2hzRURBZVpj?=
 =?utf-8?B?Ty9XZzQ3QnB5Zm9ma0VpbCs5YXRpemN6RGd2d0ViT3VHOGdqQ0FJRlFLb2Rr?=
 =?utf-8?B?RTNIaWdMWVEwTCtOdUpqaEt1UHVtTWFnS1k0MDRCRUwvbVBqelRPMlIwaThF?=
 =?utf-8?B?a0NHdmdkODljOWN0S1diSGg5ek5TVk5oMWFOWHJkOEpSRHptbGNZVGVtdGRD?=
 =?utf-8?B?eDgwcTBEV1UzVlUwcUp1ZUJLdjRQYk9TSlhyZmc2OGxVZUh0ckQ1dlIrQzdE?=
 =?utf-8?B?b0FvVXNHaGxUOVlUVVJEWkNYS2kvUERCT28wci9lYVQzeFdUeW1GaGFQNVk3?=
 =?utf-8?B?OFYvbThxZ2RURzBHY2hNcVR6cDlzRkduMGh0V3J0U0RmVWdOd2FEQW94SHA5?=
 =?utf-8?B?c29Ecmh3b0dEYmoyTDI2SDVlYUhVUEFOTFo0blh1OE03WFAvNlNFZm1XZ0xN?=
 =?utf-8?B?WDlPb2lRdkc2NW8za0ErKytGMmxYQy9sR1FuS1hRZWhUdUg0d0VuN25CYkta?=
 =?utf-8?B?anhjVy9yTUhHVDc2T1lIMkJGb3AyUUJvcXZUVWQ5RUxFcks3cndwUHhINzVu?=
 =?utf-8?B?UXRnRjZOMDVwUDdUZlF5bkpxVzhVeEpRL2ZzVk02Rjh2emVlc0JqWldGMGxx?=
 =?utf-8?B?QXRlVW10ajBPbUdZVU1aSkJCUmt4cFY5NzV2am43Y0lQT091eG9Jb2ZtMXVD?=
 =?utf-8?B?SlU4aU1wTGZpTDJYYlloaFdsdmkzVEZwZTQxUWY0OFlna2ljWStCQ3U3MGdP?=
 =?utf-8?B?Qk44c2dXclAvZkFGbHUza1d3S3ZzdExXL2R4VlZRNnVLdDlzWWhvd3BCZXk3?=
 =?utf-8?B?OUNTU2ZZbXVBMnQzWjNKN0RkdWJ0WUE5a1JCcXVUVDlkOWw1N2NGMVpzRVBm?=
 =?utf-8?B?dkpqTnByZWdGWjl2L3FqQmtKTjhKYUEyY0NRcndKdXhNa0FwWmE0azhOWDZH?=
 =?utf-8?B?RnpSUklzeEJVOWR5Y2Y3dk5WczVDc0lRV1phK3lKZkVVOFZCUy9BdnJvcGg0?=
 =?utf-8?B?K1FaSTBrRDM4Q0wrbGF6bk9ZYzNwTDNXVXJEMWdIY2h3UHV1TWpzVkd6bHBq?=
 =?utf-8?B?Qm4yVklBZXNLN3JJYmgzKzF0bUdTY2w2aURGR3E4QzJya3VVdURZaTBjVlh2?=
 =?utf-8?B?aG9MeXFxYkZudW5HSW5GTkphUHU5Q2NkMEcxdk82RmtPb00zb2g2cGVDS0lM?=
 =?utf-8?B?a0xiR1NJUTFvSlg5SDZyZVFpNTYydmU2MGMwMmJUL0Iwb1JJVFF0RUw0aEJL?=
 =?utf-8?B?RTNMbUp1V2Q2V2d1bzVXeWpLNTI1QmdEaFg0Q1NRUmdqSW1EdFFXRUNzcC9w?=
 =?utf-8?Q?CqlgkPWu0LrrPv5zYvghdNLix1hEY7s+C/m4AADbLrUeb?=
X-MS-Exchange-AntiSpam-MessageData-1: 1JnwqE5Qm+oOSD2t1lUeq+Y4nDP5wHPUFnE=
X-Exchange-RoutingPolicyChecked:
	bt1UksILIezyPTHfwX8pA7a6z4jnwxSb32nMuZuAyPOqml5J122tKEvsNc1RsDJHn3IwamaEoYJMjnRgr5vKQSs0NXbQ/1IkWwdc8BIXzra2HZVcR8K+4D0GG4++vK3W+xB+BwRLISMX82vB2j7ydZ1WqV3Tvbwor2djBcpewB9iHMpK+GXxBgykb0iDoF0/UccjCiq79tOThxBXYsnlnsvjxagXTqyDDnwenHVO1cDcIks+GRMFVq4CDRm3J3QOo4RSkLhd15NeIFSK3Ox5ym9oGOhhQfAI4sHEms67DGZgXxqDrSlUzEyQiaxj34RdCVkMR/9IlGN/vY9zS4QprA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	oHIXFaj8rCkZHIdlsL4FXQxrLmVDaWT62QNInvTQTNV10JKq5V9iyNWr40Lpwbw2+Te4G15TgvF6ciPXasaCi5NsgGSlObiAPibo+SqfBKXY2wmM/Itn8P+79adhAwO5c6Mv29uXlYSUWqRVg9HLtg1B1Wik8Qf6yNtHruU/JgQ76VWcnWMlZ+x0ZdRg3tJpIEYpTppY2Ggm4MfLOqvABXRFzyr1NYyqg2kND+bZFdzdwb3FNbTRsguGMQpz4v6d26J9Lq0HW8QElPLo5LCDrjovUozDPL9IRKrdGpToAAOgf5/vg9yEz807puTWwDE6loVRqCHcmuswIrO7kTJxUODSHw9zTMURRLx6TvRRnTa0nlWh+vmyNOv9EFX28VEg2eClwhjWfN3gjl5KT66gKrMu3YRXgz/0HclRh6i2B5WmlvIRDOT2cyvWf94jHqeZubTRTvOgMll1lMJEubvUpRVbAQLA6m/ErmEW+5t6L6UnR6AN6rzWQ4Dp0khaEG21vhT9Lnd+35tMLhlKZEJQ1uH9SKI3J4CGQas5M//jb/EI43Ap0BqfNfy8WsM6w5hkNH7Ajh7T4x+4d1a3q+YSLezlBCgRyOP53EGDWXBeRJTDtHb0VUsLtQdwQaQOQgWl
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c5148c39-b413-4bc0-dfe3-08df5aa97db6
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 12:46:51.7440
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: feLLKOOidti1lckMLfkaSdQUG4LmiGbmHSzJzuaGScYC2PLZ/IuxF/INL8kbNaPFivhbKwFjZeoU7Vg8mKv2DCnMnmMcs6uLm52gN5GTfl0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR04MB7853

Looks good,

Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>

