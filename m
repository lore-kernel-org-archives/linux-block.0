Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796220844;
	b=nfBJHx5Rqph7Rfk/mws38pmkhMXa7K5ujBlBSosVv4/EnGbgf5ouX5nX06mPPNYSSgpe
	 9T4KpEpJgQb7JfeVXsOuQ8P8zEuMu/919AGc2TjtZOcGH3VWZmsg1C+FabpN+DSEVfgoY
	 uombom0RmZo7KxaQPXADv+Dsq5DFpvzqZ2QZB8XPYobs8SSVxJ6LDI9PL0pJ2YaWTJoNe
	 g9wyxmNgd/qmu7XzRJHySHjNiCSYItkyqoIr5bJAMIV4ROY4zfygVqwxLkCdlTsYJqdan
	 mybrUICRw2ENxw/NUgosH3ZrIC4dR5JCwKs7Pn2fg2NXEdKAnIDeUXibWiCQfTITXzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220844;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=6I/eRcWVFg0eUudFkBkVLfQp5f86+K3JJkq+o8WQn+A=;
	b=QSfXFw+3lSKdPPj8QfAdn1S4+b0375Qq6AjHybaakF9h5CLjwmRu2Kb9oLEwuJi69hJ0
	 kn4GC0Bu6/GjQr+SqCA/Ua9Vzuc78SItNcd5vjGTNX320vmbr3IAicNy6whLSTCcSsgK/
	 Jolab9X0iVglCEE4H9aVCmbcZTxxDnMFjLnRm8XGbwyUhfSPd4lwLf/xirAKLrnRSPoOO
	 Qni8wHSABm0mb4UPh7WIq49EIl6bnQWvOSqgfNVNlNbi5slXD7I4sQ8dEkKRXHSKO4DqE
	 LSYDE2N6sU/Nl3BhO9bo2TgqjaWF9C0lUXkWMP2l7k7SWb9CFI749rJFka+Rh8nbMiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LTnYP1kc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.52
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012052.outbound.protection.outlook.com [52.101.53.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C062C606A322;
	Wed,  2 Dec 2026 14:14:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C062C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LTnYP1kc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QRDpigH9fwsnkxpbgXMRz+dsZLZaqObstpIx/s2whyip4T7RSJPc1KlLURpbBNNfx/EPmBTmnHlcbjNoMnu23IgaobuXaTy1CNHRU4empVv1mrd5XradoEM/IhsWPkE0U6AqEyOQqq4cdZ5ralXmSjWDwB8vOGeA4kNLZC+nffH/l+Whz+g0n+qeVfa3XH5FGS2ooFMYULhKxsO34wb4Jg0BX3JmTH5rMuscq/B7zu8We8vKO5+3svubHzvnMQtRHOQ/1e7y7VGAjtMjLOyIdCzww4ECBT+GR+3NQJAHEvScg1aHz20AwD9l323gC8Tj6MBCVpbwc7Rmwv+kYAX75A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6I/eRcWVFg0eUudFkBkVLfQp5f86+K3JJkq+o8WQn+A=;
 b=A50ucb5nRh3FTG4PrmNhAZyiMup8pVoeZpTGcr0e9h+MLNdUMdKrFQWREi9tMDm3huAFlNnOnOwNSwIcWjZDQfP5+OiFey7o+gfW9jiRz5vWIEpuHEeyQ9DS1h9vS/tHecfThZwdpYo52VNESu5CfVAnhxuwTzOLqfOc32j5AwNfv2px/VCpy6CrtZOQj7yxiS7UaKDHGMwwV6ASYMGIQ5bbUGBm9CrcjJP0tHiJB/VqsomPophTO0vaU0nlX/OzjD7bILDL13gyHrGAnEikSbLvIXtkQz99NzDzqbJMLKIaY+auSd7taeDapAt2/I49CYSv0ph0+csa40eiJFlipw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6I/eRcWVFg0eUudFkBkVLfQp5f86+K3JJkq+o8WQn+A=;
 b=LTnYP1kcEi+3CkfUBEE12Q8LNf3STsDRTm+6WdvjyjheLqLa8UTxCs4oVKM7sU5LazMGUKW2PccqvD0Odvgxng9qm/mOQx6/S6HALDL/5nLQITqur8YOfwTjn0ShFygwFZNwArFeRyl+hXqnCsgDOh4yjdYJKvgC4xEBrowxxIt69kzRnrzR5G1MR36/xAet50PrnHnLdoMBnNpzWtGdJZwa0J02fqum/ij4sfpInZo6Cs3DWt1t16I+Uza4C34CBvLqviHIu6YVlmWi8tEZdSaO9Ed4pWDqVu0W2OQ7kUIY2PuzAYQJHUe41+4HLq3yInsvtkD8KNxGuRpaW76RgA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by LV8PR12MB9644.namprd12.prod.outlook.com (2603:10b6:408:296::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 14:13:59 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%6]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 14:13:57 +0000
Date: Wed, 2 Dec 2026 09:13:54 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Vitaly Wool <vitaly.wool@konsulko.se>
Cc: Andreas Hindborg <a.hindborg@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Yury Norov <yury.norov@gmail.com>,
	Burak Emir <burak.emir@gmail.com>, Boqun Feng <boqun@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>, Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	linux-block@vger.kernel.org, rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] rnull: support 64K pages
Message-ID: <axAnotdYZ0ZevLEc@yury>
References: <20261202092332.136789-1-vitaly.wool@konsulko.se>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202092332.136789-1-vitaly.wool@konsulko.se>
X-ClientProxiedBy: BN9PR03CA0842.namprd03.prod.outlook.com
 (2603:10b6:408:13d::7) To SN6PR12MB2814.namprd12.prod.outlook.com
 (2603:10b6:805:72::33)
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
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|LV8PR12MB9644:EE_
X-MS-Office365-Filtering-Correlation-Id: 94a5ae48-024e-4f3a-b2f7-08df507e80c8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|10070799003|11063799006|18002099003|22082099003|56012099006|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	elbe9XdzfSyWJGmDLX0ctl2mlMZobYhD1u6HCUiw/wWsUgq2sOFvNFPE4pIzIBXppFKDNNN64k/Pi64x/UmilJO79zhxFJvNlc1vAwSXi3BchIRPTa7btVruLt6CyzDolxlDRytY339HmrFZhJqFYPZnhkB/fl8AQqcXqkFkSnvVkU4jTNKKJocysIXTjq8+Jvz8uipUwTJ9b3ThP0LPqmEwjIM5vhPRsARBjmGkL4Twpz5FJ2ptRhCtc6iwLsJYOq6AUDj8kptDaDbHYXtsNgRKTEUeLwohWGIwvLX9cX4NO76uehq1qNSWZcFfoz26oRSKQQQGp4Hs4zt+iF804ykNUVedU6U6AjK1Fwn209IwYui2sIUixX04ctMGv9wEbtBIikEq3mw8KVqt++smo4xAFCDzLB8UvmLPkEG5zteEF716grCbcQya5CqoOJ/B9YoANMp+irSox1TY7MSne/MjFQwYzYgJPZzvQH+3rYzCDA73D9d/s+kO7XztJ3d5nl2ySknn8QfiA10kTUyik47xXSBlg5QijgUD5H4cENOoOv0qi5roWudZHerEC9ieW98l6oKk1+tAuIF1iSKEsqOMC+JPRZaX9wFrceJ28FzxsJNQ4eEqoX9oF/BfdnX35pu3nuTWIqbHPbZ7zaUgZMbe/FxTJzTAXVhhO1cpxRU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(10070799003)(11063799006)(18002099003)(22082099003)(56012099006)(10067099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HGQ3aHYuF2N/wwedLZE+ERv9gom9CWmiVkBSumeQ/D9hmHvWdLpcDpy4wWUd?=
 =?us-ascii?Q?H2eAxxDX8wdq2Yhd00YglwHsRATXNEGGhlWtIVl98fdNmkcmQaV+8EJf2mmG?=
 =?us-ascii?Q?d110aA3AfkoDXwDhxxUja4EFJRPGzMkVD1HrnanK4cKl1pFLvyNdF+OdyQlV?=
 =?us-ascii?Q?tB0Kqot4bCZz/dkRYoviP+yVYW5TmFUh5A6BZSWPj2rVPFT5cxnq1jb7ybRk?=
 =?us-ascii?Q?63sf54QlyQYJyvbzV5mba8z34uCFgIQfXuMZupDUUA2zZM85yKzoBER0vrsK?=
 =?us-ascii?Q?QVfhbAM4huVL4dY43coD2AYQkv68WmAzkWVAXTKPze2CRv1OwcYnCZjy3azv?=
 =?us-ascii?Q?oWbl7SYBOJIxDJxiu4xCmhuw9+NL+EOOHLePhNdQTxjLnzXJxQ8yIT9Noosr?=
 =?us-ascii?Q?MY37mwD4hMNaDE1rh7CpHPA2TlJqggbJMv6jI/eRthTFNuz0RNwBf3GN6VtS?=
 =?us-ascii?Q?wVwa+xVFd6+bzUQJ6skZ6xcY33ZOL/9tPO95ATbJgH4usxnSJrRkyYPBjtvl?=
 =?us-ascii?Q?07IIxT6p+E1mJ5SKhRAVnK9UAk4Px/LlCOAY0++Or5kRCyyenGZyz8F6H2bS?=
 =?us-ascii?Q?gEah04JaKwTXz1DtYk1wxS5NrZWqcvFTt5y7hYWRQ5+TgxL208aVFg04mXBB?=
 =?us-ascii?Q?cw+YpBQ/wHAjCe0nHFbz/ttYnE2XbsRrvcbSydRp2IGMXzByMwK+jOypr0qR?=
 =?us-ascii?Q?0ULP7+D9AX72Wi0JslyzJ9oRgMwP3Coj2c9Wj96YbWukyFMTUpsxcL/+xJj+?=
 =?us-ascii?Q?5FczZYuvQAflvrK29wsw4kscQDZzY593HNdQ7yhJ3ttHAB+PcMgyJ8q8PmkE?=
 =?us-ascii?Q?PuKoW42oveNZImlUIQI1Q/o6+53rPT+6rKIlsAcf7DS7Z+Fb/d17R3me8xNM?=
 =?us-ascii?Q?In9nNgibFrFJqMH3DKF6aZmAdQwKTgmFNpNUFxFFgvIFJYFSkaffW2uWQv0G?=
 =?us-ascii?Q?co8zPEdiyvbjRd5ftIiMB61UW1imKmhsiNBnsHUMRFZeNjcp0MQkdZ18bXpT?=
 =?us-ascii?Q?mjs9M8qQtIsI8Hyyvmmwyk+JrgeRkMpcGu6Jkd3sI5g6+/ePUeKq16UE8VuR?=
 =?us-ascii?Q?b/vU1LYxGZptiqFvSpMRUxSfR9iQKpqBAuIYtFiz6ju/8vyz8rFV/vO41HOE?=
 =?us-ascii?Q?s6nyMChFd+h0uWNZa8zqg9+wmobi9gN/0r835A3r4+pmPQx6GIi7JhCN7lCB?=
 =?us-ascii?Q?RQqcAWM6nj3s2xUiLTTWXHaIHcAIXWv87Wqfb+VWRuNxzm3HXuJwwAYRDrMP?=
 =?us-ascii?Q?bh/UdhlXv/NMR3JkuPVrwCsigeUeiCe27yao/5fAoulpC63vL6Zn0SeDskpQ?=
 =?us-ascii?Q?iFa+kSodcNkKSYGXaT7MZNvAXRM8WRwRjhcgcLnA1QIwnZoAID9c3wgpu0Mq?=
 =?us-ascii?Q?0M6vN3YRovK47wQpZGNfsPXasYrJCDokkwMA9seAkosTpzB2/dBm7g/0J/rz?=
 =?us-ascii?Q?YnNfHGx+eRJdMBd5gtMPnErtaXOKK2Z+F5xpccN48QajovFOmSdOMAvZO5wY?=
 =?us-ascii?Q?ni6+YsWvURiihcRlpwQLYe4Qe+sVoWJOufGtXAkFWQ9sbozz5B9r3yaufzcR?=
 =?us-ascii?Q?xEqV8GiahTnmbQneMlGG+/HSkitZCVt9KrLQy7rNjojJkCzT1OIF4GJgN4u/?=
 =?us-ascii?Q?SaX+SaViX0/lfzxV2e00r40Oy7XSHR3Pw8WOBdTWmW9Y1YMPTTvVfDP6WN3D?=
 =?us-ascii?Q?xQqpGAz4kmOSRpGvnlqiz1C4aq3Go5cFA8vcEdyanwJa23Z8vlE8rZnY8BWU?=
 =?us-ascii?Q?quYhqijto+ksg5cObtlNLicmL2rFFEk6F5BgVEu6REVMEjMhi73l?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 94a5ae48-024e-4f3a-b2f7-08df507e80c8
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:13:57.0823
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9/7PpbQkprIMMjaoK1GJzon8gKeYTde+tgZX4I0u1JxF9u1lmOUzvm26gDU95tWcOhIiMHfk18ZIey6ncgdVow==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9644

On Wed, Dec 02, 2026 at 10:23:30AM +0100, Vitaly Wool wrote:
> rnull does not build with 64K pages: NullBlockPage keeps the status of
> a page's sectors in a single u64, and a static assertion limits pages
> to 64 sectors, while a 64K page has 128. This also affects other
> architectures with pages larger than 32K.
> 
> Patch 1 adds BitmapArray, a kernel::bitmap type that stores up to a
> compile-time number of words of bits inline, never allocates and
> dereferences to Bitmap like BitmapVec. Patch 2 uses it for the status,
> sized for the sectors of a page, so that a backing page still needs no
> extra allocation. This also resolves the TODO to use the Rust bitmap.

I'm #3 in the To list, but I didn't receive the 2nd patch. How that?..
