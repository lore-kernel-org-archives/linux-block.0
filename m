Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796237987;
	b=X0Bz8WWZ4vvTKXtyNhbRg2mB9f2JGIFn1S6bArkgQCZ/Txz3vBH3tj6lsuiDUbvOahGy
	 DNG7TZmt8/lDX9uhLkoJlLDxb+abM+qSaaOM6JE1hykRg2c+IkFSI7i8WDw6NH5AmLH5q
	 7sylCwUmIAh/A3SYBw5I6o6wmZJPUKvd08iQ0k/oiiQ7nfNJhVswNqMjtFYUchzs4PxxV
	 jebHrgMq7wLG6wW6cSPriZvTNIAYEDUjitSrtTqekBlFrEghSKi4v7qdm4otZCF8p1j8o
	 GN6oujiW0TDux7pBAw4hNHuQMYhMT4j30tiUFw5brwynhrIOVnHqRbE5xVknOksdEeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237987;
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
	bh=ooOENSg9CsPC2k8DaLjqoOXGTX3LWdbKxic6iTh/Og8=;
	b=ABGNeD9+4wkx3fVqypYQEfdco/Nr+92Lw6l+Bs7UCVIon1tnZhrQKJfV5+WCI8oXJZod
	 Oe0PPq2fL/riccS2xmufWEo2tQG0zM3NjFemma9kOoiXqzuAUZFTD/LumCDGIr/oMC5hB
	 VqZCb9djDlgT3Nww4LrLXiM92JlyZvOYwqpgPoEW6v1obc1j94K0AUdLTPLOYq0bbUZLX
	 pbd+Gm9SFSkZu/swsD0cDELBtEMRXOAx1gfDZb15sAdxjERHYtXSx2xuTt07EWV+GRvc8
	 igMWcL/oLRP+agfCdBkQ3x+vlBCRbLGE1Xqf18xeN3C4aNhVMowzcHdz6r2eJ4nMDXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DZDTfnSQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.38
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010038.outbound.protection.outlook.com [52.101.46.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E36606A32C;
	Wed,  2 Dec 2026 18:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1E36606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DZDTfnSQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DEUIECf9nDZ98tt7kybxWoYDIcJuUYUQ/k5VNTIg3CBcJeqKmOEBfIgVTsWYcnblm7F9NVzDND4LRi/bUuY1ZoVQ2aqP+KqwUf3zN+GJGqHdix2GW77uQUrtzeRVZ7HwhxXb7KOgVVFDf1DdBx2l/V5XqODk+QEypFTf1zOkMiCgPjxvSkshql2HvqJVHsEqp6GtDlD6pt+ePuO4CvqG5VZHUa8iUhAqbSmMOVTHh1068snKW5Cs3eB+6/LFgk3ID4AnKDO11DFc1ZI1A4LDFR3eOAt4ZFTFX0sdcOIp8PtUPoCWm2GpH6Wek/DderlQCCNAVVussaH8t/MH1o1iew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ooOENSg9CsPC2k8DaLjqoOXGTX3LWdbKxic6iTh/Og8=;
 b=UDM9mYitiu89iQwBrldfu+7CGyx9fAC+2G3AW474VaQKoiu+V7bJ3ekZCVgvxEs57J4GLMGVgNvd20XbIhRGwgFUXFMMN58ghXLAE/+WgesX5bCa6hBvzywMn3EDeJ5lI67AqUYR587WI9M91wYW3TNjY8MH+6+YIDd3eIyQ8t7Fgr1aU7s41teOGSxqBQcZwRBGFVnQM0iVyHeloVWvjVvGT5e3DhTSgOUAR/nk2bXx/6tfFoOGLmxhzFx79XaTgZbYjoEwqp8p6hpV6IXTJj9biQnwgs5GiKXfQmufLr0A6IESOoq5fsj1xTYXVX8JiFD951cE6xCnOlNWaYV2VA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ooOENSg9CsPC2k8DaLjqoOXGTX3LWdbKxic6iTh/Og8=;
 b=DZDTfnSQ4wT0R3/RjtfRx7bJemYwFOEVN3vN0YRfNnfbbcrzkYkA90geFExnE76GpkT1CjmW+t2oMMWkqwOBv949QaQuMOE95FQL7SU1J+v0vJUtlexoFMznV3UeW2CywjiZsF12bZG9iSkiJQL4aaLwdTFJmhoFjoPlG3deDzGqnpuVg2tSzM1XfdIqx6qOpk/PtrPQJG3H5f5WTumX/thbj+7b3GKn9LKQQDxmWO01jG2eRwujqTVMueuTsiu7sEvXYfUJcg7qqpN0fZ4h8b0Jeu1d1HWXLv+QRxWYRKcbEVfLUt1ETCylsqxD10twyp/s++hY6hdXjpIRPFe4PA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by CH1PPFF9270C127.namprd12.prod.outlook.com (2603:10b6:61f:fc00::62b) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.10; Wed, 2 Dec
 2026 18:59:39 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%6]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 18:59:36 +0000
Date: Wed, 2 Dec 2026 13:59:34 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Vitaly Wool <vitaly.wool@konsulko.se>
Cc: Andreas Hindborg <a.hindborg@kernel.org>,
	Yury Norov <yury.norov@gmail.com>, Jens Axboe <axboe@kernel.dk>,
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
Subject: Re: Re: [PATCH 1/2] rnull: support 64K pages
Message-ID: <axBqlhDjiOaWK2wH@yury>
References: <axAy76kn7CqAU8vQ@yury>
 <20261202180530.825141-1-vitaly.wool@konsulko.se>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202180530.825141-1-vitaly.wool@konsulko.se>
X-ClientProxiedBy: BN9PR03CA0161.namprd03.prod.outlook.com
 (2603:10b6:408:f4::16) To SN6PR12MB2814.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|CH1PPFF9270C127:EE_
X-MS-Office365-Filtering-Correlation-Id: 871f212a-90a8-4ebb-100a-08df50a668fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|10070799003|7416014|376014|1800799024|366016|56012099006|10067099003|4143699003|11063799006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	9S299WlIgZYz4jTEz39C3cvIiRQBY8XIWBgX0BYAPXGLEo2aTyXdZgJHqOc76ZsgEUB4gqJBGVjGwaAIJVXROYTWkv6RPfKraLI/RwfkMns6m/232lW/GqmeATJcCgy9B4WQ4LpJAD/TcRcqjntLHgNzjJx1vsVU98UQ3B3O3mXhFhGHzg4aCOJTGGaQIcbCiXSRpt+bRQUHIPsKBxIyV1W+o4XEPsGQ/fPZb+ugXxihm/dzIyDnxS1ywoKiIkjxDm3a1Sz90kyAB+8ZXTX2s0lzWjgQHj0rYZCt3Md/KXiPIquQsjgJwdC2AZpBuvgSzSLg414r6X7Vuhkbd74nAi5nHU9H5qYZgvAeOmB35R03A4e3wpgd87r+cBenan6mY/p+hYhnu/G6zvwKjy2Jet4Sjq4YexIn9WaxSiQyZ83HwmDahNPqK1ZkzfPRC3vF/LjUeIlb6dFKgW+Fqkpx+omMhW9YRG1LfrA77cOT2o2BM4Z61w1w9N/N/i8Gl9sWtym8805ZZX8iiUmuuoz8urKMBMuaLcV1+TETcnow0WGQLiTxpjTC27JEFysTOm/XV0xTnRwoaOh7PLuCPI39aUHshIvRuU365kVqGWgK5ZmdJAPfwPVCQEmwL7Ms42br+/+X33t9794Q9Ruix0X/iN2WPfe7MMsvfbJtroOe33I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(10070799003)(7416014)(376014)(1800799024)(366016)(56012099006)(10067099003)(4143699003)(11063799006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?zPu4JKrJ1kadIqyGLZnA/gjAzjKBzzBFEWpju7zLVfa8DYYw2zgVsJGVWNeP?=
 =?us-ascii?Q?yyaMpuNIVIjObIa/lI9kgW+7iIUF0SYRhUYIToRuTqxe/AzgHhEv45hynjyS?=
 =?us-ascii?Q?IYQFiCuE8kmsH1v5fxAny5Ow/DtTn3er4F3IUf5eoqGnOIKFoTH6BS4MjzhV?=
 =?us-ascii?Q?YNdbQEGTP9fYkRifTIByVuVIhmVzwm+vTgw38Drw/kPAmat1RLhv2TzQqlYb?=
 =?us-ascii?Q?vaaVIpXJRPKWN0vAOvN2Yo7v5nkBASyZst5CuPDyjfO6U6V/uxMPnGMlqWK+?=
 =?us-ascii?Q?SEmdq+/1cPZZa08YCMUddiM+0xFmWN/Z/C07KX02Bmzt/HE2P1TAQ880ojhF?=
 =?us-ascii?Q?jwT0RTiu00/C3DF61Sp05UPlEkFhX9bP76W5RiRSG4CcEL6cT/PNMphycY2s?=
 =?us-ascii?Q?yMJl20pvmQWKphiBotFpmETyasXihR8j+QQ+daLJZJKkxkidYDXb0Q+gfnwo?=
 =?us-ascii?Q?PdW+diV6GOCHKJJs8mg23AxXP3G1yy+9rRXJF6qwXvsiKFH83Zp9jUPxpLwA?=
 =?us-ascii?Q?9pkO7aGZEM4sbWcgGgG8Tcbot/rdmc5DmYGyzXTkebrDZQHsNSDDzusjtoc/?=
 =?us-ascii?Q?f0/tzaRqpCj52gKvrVk/aYNuSjIdocPSk5nvpBjtXV4n675RGf6qJmEUSm+K?=
 =?us-ascii?Q?c8qxUQSKEyLXEhYSKvH80HGmKQ7ie6gxOxfcv8dx8I5LxkmYWQ1kEkgWQmNH?=
 =?us-ascii?Q?6q4mLSAqeo+NScQ+M7m+DwSZl9EbEQXbCKCcmkWUO04hFc57FxhSrzeyXkom?=
 =?us-ascii?Q?11OsdMukxHnAmNb/YgaoofLiJVGWhgV/Ht6zEiss2qsTmwNbkWRA9w3TRUKD?=
 =?us-ascii?Q?BJzmO26X3Twu7LSt6c6RBh98Az+XFpdAxwrJVJz+YRMMdHxZbOEZ2yajAUXC?=
 =?us-ascii?Q?Gf8MSKkpXW2EYLeh5p5GCLz7J1OCBGsWT26w0jnsb+14HUUJ7F3yLL7AfhNa?=
 =?us-ascii?Q?GXJ9cEWFCQ2neBApdSbMB4eDZiTh8drYbSemgowpMWuLQ2SbOHD5/MwxWJS3?=
 =?us-ascii?Q?HCxaob0P1wZHU1fyfcq5fc4wiJ7dFbU/pq03tteT04CllqXAAOA7bLFRQeJt?=
 =?us-ascii?Q?nuL/qygPuTQT+CthDg8uch9st89CLtBd6AoFHyhM3E3GuJS9TL/YI5wG7hsv?=
 =?us-ascii?Q?1oJkq3h/Kk6iApR++yY324FkDUrCAf3sue1W0I06tMycjpzi3xD81hkVYPeK?=
 =?us-ascii?Q?tAHo2pxvYDkTKiEd7hKiw7PiWH0qvF/YrWorHcgPw9t+NN5bm9mscGHYOTOp?=
 =?us-ascii?Q?1Gw8cOrORqIsktSIVHxOW3nJoFSAR6/7cMq2Sd2xepc6YrwSv4isAHBqk4iW?=
 =?us-ascii?Q?0ZeNpYlgEJoM/AUz6orn6sLKkUQNXm+yeCEMv1aw08oIzSqMDeHuFwro5nju?=
 =?us-ascii?Q?tfFCUb6Ypo2g5HlW6sCpMvb6JyoaweXYsksGFhjMRogYznb4u8nqYlau7n9a?=
 =?us-ascii?Q?1Lvn9ufNuAsIrjkWos1oBkbfYEhXamVzQt+8X7aS7R+RCqlENLZZoj5BXh1B?=
 =?us-ascii?Q?rSoXw9LNdJjFEW9paiX9KfcaRbAUuzzba0vdkjKj78R7OwUapxs9v9bPVwZ2?=
 =?us-ascii?Q?zCpthWecDxXqf3jJlcT+7YF0X/hRCWAlacsEMMyOTtbL8G8MvuFKX451yL3k?=
 =?us-ascii?Q?MkZBtKYI+yNQVopcCgffFhtwze0KQlQpIgGCufMyXn/dFux+0KOBy6ZkHsn0?=
 =?us-ascii?Q?Pe9kcP16YjNrMJ1vMzBti/2s3GYOrRFQpm1a+pLuRdwjqd6EaTtl6T1iQDWZ?=
 =?us-ascii?Q?cABDMZX0XprRCjbZ/PJUAsz+sx7JTolD3zPKoetUcv8I6TB0Z6r2?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 871f212a-90a8-4ebb-100a-08df50a668fa
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 18:59:36.7299
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UsLDvxuF0CSvJmVzkU1Gf8FGfi6sC/vIBPhr0btwLct0nRrdTL35Z+tz5VUNZXJ/KMgi8TeqaVFoQJyqeYPyoQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPFF9270C127

On Wed, Dec 02, 2026 at 07:05:30PM +0100, Vitaly Wool wrote:
> <snip>
> > > A `BitmapVec` keeps up to `usize::BITS` bits inline and allocates its
> > > storage with `bitmap_zalloc()` beyond that. A bitmap embedded in a
> > > structure that is allocated anyway, with a maximum length known at
> > > compile time, then needs a second allocation and a pointer to follow,
> > > or `unsafe` code that wraps an array with `Bitmap::from_raw()`.
> > > 
> > > Add `BitmapArray<WORDS>`, an owned bitmap of up to `WORDS` words of
> > > bits stored inline, which never allocates and dereferences to `Bitmap`
> > > like `BitmapVec`.
> 
> > BitmapArray is a tautology. Bitmap is already an "array of bits". So
> > unless you're talking about 2d bitmaps, the name is wrong
> 
> Well, this is a theological thing in some sense. One may argue that a
> bitmap is a _vector_ of bits, so BitmapVec is also a tautology. I would
> prefer we didn't go into that rabbit hole.

That's true. I overlooked that when BitmapVec was proposed. The
proper name for it is BitVec. Feel free to submit a patch.
