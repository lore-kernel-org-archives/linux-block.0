Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.100.114
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796148521;
	b=06KOXURNOvQMWbUW6ZvKLl9OFtixBFpykgwc6kVGNAa1If6+WnIDGyLlVQD6a+ouEyS2
	 kKScr5BfJMj0BfnXg1hBNSi/RPRLmSIFsQeb8zieAwVheOMpflUK1DrywNdXd0r2/uvJt
	 VuuPKgKjR9ppvjw8Z6y7GYj7wQPYUG/NnIIBebNh/YvVA0vKoWsFTbg5TsE7TqtJAfXvt
	 fOEjhjsikVvt9OwFwh30kvNNRFDBOL/hk4knguK0GeWHhF4+JY1mCRD1Hs7YoJjA41pbU
	 si1FTcs1RbL6rXmtJeStftEojzXaozpjR/3e2jQpAXsodxLzrksI7hJGL/rn5Nt8zyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148521;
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
	bh=UV94zaEF3eqjRVZg3vFEr1jnZc+o2G2TXEQAexzk2oU=;
	b=wgkIgC2NcdVpNmLkh/7M5/OOukHIxFb3K2wuiFGS55FQqVdeDFSN6c4/uGc6Ubd606sH
	 HONVFASZaZXTQk5VdAQvyV6wl7Ar335XKmNKUds6/32KSFoEkIysp3KdlYXP4TKxzNWVa
	 gQi1arePfjaMS4lDQXOjNqNKqkVtl0coO66U2Ja+pPy46eRtlYdWIYw/7xLTMrGXcb4/r
	 UIDNW/IbrqZkeRv9Bie+iJEv8eChsjj9MzZ5nL1mE66TmWHqDVg4dj6q6FgulA26RLqBB
	 wZ0MZvLQ6suq1JH1HOWMpkiMF43KrQxLnsNnFMeKjcLVSNCjF4wWXVevyQWGtwJrnzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=vmb-tech.com;
	spf=pass smtp.mailfrom=vmb-tech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.100.114
Received: from CWXP265CU009.outbound.protection.outlook.com (mail-ukwestazon11021114.outbound.protection.outlook.com [52.101.100.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB765606A31A;
	Tue,  1 Dec 2026 18:08:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB765606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=vmb-tech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vmb-tech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ce+G5r8F175V2zGEZn0QQcSdyv00+Xmz8+JcdCphhF/VqkyjhgMudbtNG+4AEVZ1yKf9enRUwrtiUB20Xkpe8QL/WfIql6wnaSv1rJ1C7PEVjX4Y7Ru6+5RzOIqjNzoVtlxIlNhcqawzU4CNCcdcjspREoUmHOTRvijzyNmJiUuqlVU2N/7Z4CMW3SAGd/IFclXI54DMRIlK7Uy2vDahLLwuH5IqWCtbbHCdw7xU8GmS1kiy9epJjXw9IMaJJoNArdc8BurXWVuNbP3g2dolgFJp8GN9LA38q33SPrgYzgUCQqOG8kjmJxFOPUg3rlMo3Zcymj2FrVgoB6TCk5KrxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=UV94zaEF3eqjRVZg3vFEr1jnZc+o2G2TXEQAexzk2oU=;
 b=AshBp+1E3UtueidSxbjr2vVrOLuDwpnmclFaMTQ3FQTA1wuFCwLteo0PgoXSt5on+oQpeaD7Q+du8IMohZk8EsRPvgjD+Lomf1KQYC5VF/EJSlfJ4Tnm+ijMRu1/wkFoa7eWb0dyIVK0rRqfLNb1lPRGwNQGxrUeIYEkvDJeek3j/G8Tw2N6rh+/9b5Qtim/9ffUU4GFuonz9XuAF/QqAC1Vn/7N+javFhEf4GCzK9sQ0/HNMwHQoRpYieCq+TmeyPf2gq/NIEYJdvqvzfe0k8RmZsMSSC/LAE0eFq11vsVBwvd0H+pnimL5svnE/JtKfBC9C6eLkNC1HmSx+ntzHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vmb-tech.com; dmarc=pass action=none header.from=vmb-tech.com;
 dkim=pass header.d=vmb-tech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vmb-tech.com;
Received: from LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:490::15)
 by LODP123MB950928.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:4ef::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 18:08:32 +0000
Received: from LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM
 ([fe80::da2d:8a3f:ff90:b208]) by LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM
 ([fe80::da2d:8a3f:ff90:b208%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 18:08:32 +0000
Date: Tue, 1 Dec 2026 18:08:30 +0000
From: Ville Baillie <ville@vmb-tech.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>, 
	"axboe@kernel.dk" <axboe@kernel.dk>, "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>, 
	"bvanassche@acm.org" <bvanassche@acm.org>, Christian Brauner <christian@brauner.io>, 
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH v2] loop: retry short writes
Message-ID: <35pi5fkvewef5pyku6x4gdwnwhldjasy7kcljoz5d3354d7527@gojg5zsyh7jx>
References: <20261129111351.2240027-1-ville@vmb-tech.com>
 <aw01dLsDzqvY8wkp@infradead.org>
 <icpqxm3hk2jp5n56epejnpzerjmnecaqobkurbfsor54b4r63s@vxpak6td5tnc>
 <20261201-kolossal-riskant-gezupft-5d44e4377faf@brauner>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-kolossal-riskant-gezupft-5d44e4377faf@brauner>
X-ClientProxiedBy: LO4P265CA0247.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:350::6) To LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: LOBP123MB8521:EE_|LODP123MB950928:EE_
X-MS-Office365-Filtering-Correlation-Id: 6e8e05aa-91a4-4d80-b8de-08df4fd61c23
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|4143699003|56012099006|10067099003|261021135927099003|261026140227099003|261028144727099003|261022105027099003|261022115727099003|261022075727099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	AkuH0q+SKVTl4CueVgOyfFnkYyMIMNupmqRBNHhL4rpnQZ1DERPtopgigrjVow0o52hrR+W3DKBffd17WIJoGkRLe/YibzuG2yk7CmXRD1iaPmbUx6nTkZFJxiKO3sVkSKs/Hb2vpAN8XgrwK6btJToWRocN/vXwt1koV3fEJQ5huhWzVRoyMRapsPuoJZEw3D/Q/A1ZFbXmDlK211hK69t0AwBYj0d2QbCDGwDZuWlwNpb/jttNhcr6tA1GXRc1KbkkMRTqPHBJspm90AGNres5IvJ8bi2EMA+2sKnD8tY7W/GMJYpz0nNSCOV7Qxul/9hwQce+9vFXgtN9eNCcDXtSlzQc/NIw/WStWTGIahpfAYi+Ou4UnVfZD0xGULPow4jREg3JLYp8IkG3+w71k9VKnqcnm5V18pRLE1MZo0ENU+SZIZT7zgTd1jxuTjikiPDcA8YOvygymZBopeEqpHgAucemonc/fWNgI7DRgCd5Yju7nuhhU9SoqpkWsmOz8UmfgPqPOpfR0o9yz2d1howTvl8H7tqGivyFsk1qWhcZVeivsq+Qcyw/aLBPnS+G97wbIwA0Tt6WYl361H2GFX5mOeOmaFAmhvRg5ASHOalrU+9Jr4mTsfJXmLSwwulf9JNfZA0GOD/o99s3CUvsQcM6vt0CWVVR4ys5C1+PyWg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(4143699003)(56012099006)(10067099003)(261021135927099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022115727099003)(261022075727099003)(22082099003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?8aacLCJIQA7wyl5sjadyEkn04SKSQ1lMc9hh9ncRhG6tbIOoiPpaqZk7PxTO?=
 =?us-ascii?Q?Q9Ghj5pTnnKYwBb1xgoIentJKZReUxzE1nqPlg6X7/w6XgLKKC3KklYOHAlH?=
 =?us-ascii?Q?ST2oVMNpkSWGUU4cDXU2LZEyAdc/gz+bwpmpMjDvM5bcOruURCLHOgmMsE0C?=
 =?us-ascii?Q?BfI4qXNYRWr4G+X+zXEPHqegOUDnizrwWzoh99fV7UyehgsXCzOCUPiNj+CY?=
 =?us-ascii?Q?TQ4o3mQs3TRZ47qVC08/B/bdBEmpX7sXGYVas59enEvv9czP/10ZWEosKKww?=
 =?us-ascii?Q?Ug5VMeLcaAaTDpnJ7X8xwGq9WuCZA4DyfuLWeEmjzepMN+Fgc33E3NJP2Fym?=
 =?us-ascii?Q?cLP38rZkuf70vpv81UmWPxEZIao8wvVAM8O21JzN51Ciz7IS206uywuU1/Fw?=
 =?us-ascii?Q?E/RbwxQUJw04yQ99KZzQ3eATV1wwHroVX5Hri9J06Bdouw8G7vC1PA7C+m1A?=
 =?us-ascii?Q?nmpI7NNBWeGo+wuFo0mW0m+PrOyAOT2DazcLYQC0ig49U3wKG3nGdvvGUM3+?=
 =?us-ascii?Q?1WiBraXu6H1h18jbMwHKi+nxPZP3MqYHUJcQ3nxYjpCaZ6vtbEfhQyVvRQUM?=
 =?us-ascii?Q?l7zn5fivNcJzuFlypkaB5u9n9tpATAsnRfJCoP7OJvfl1/x9KspvNlmDDo5Y?=
 =?us-ascii?Q?tj/bZtk1pjqAexVJOhbp1bQsHpN1LtNrEDcZaGtmADKLWJhjUuo5L2rfr5OZ?=
 =?us-ascii?Q?nFA+Tby8klowk9RSLP7uJe5Ld7EIBTZBLbckfidkgWa0CmmUuymTacFGaoKd?=
 =?us-ascii?Q?7SvhmuiW6OoF/+VQJDkyrjemT8f6zZlT/SV5uvxp2PhTEuwFhjXnUnfzTna9?=
 =?us-ascii?Q?lB4qKZmADnrjWMWOeW5rhNNku2lrhfq52GUTKoniaNJA36leo2I49DncShRs?=
 =?us-ascii?Q?MxjiNG0j2/36F6ZQInRf2adIu1cMpRh+wNGAdzC3qv4uQiinarhThQW7DJK2?=
 =?us-ascii?Q?fEXkobpi8n4BuSLA7r5orhGcrDcgBSoTfN5jkvpRp9Y44+MtHJXhxEHBfQvK?=
 =?us-ascii?Q?vpKIiTtoervby69vRRlyqVX0MLMXoKNAF86xD4ZyKVKO7yUcAoQVYfXvVWpZ?=
 =?us-ascii?Q?TFrQMsD5PUm0JBlquNWNEJw5bv+rrxn41zGXq6+//pGD8hNBAIElfmEvt+Sd?=
 =?us-ascii?Q?yHq07yfgKsThhld0FCJKC5N6JrwQ85zio8As9fClQFox6oicbWzn72W5gBDS?=
 =?us-ascii?Q?P7XTodcGjmx6xO/Pizi4g+Zkvlk5UAFhKb2BBGGOU/xG7DebqUP1FxYpjh2c?=
 =?us-ascii?Q?gNxkQmOXE6Uk8vCRLhSlDkKbcz3lJNkcGMUNoNBijDnnRydge8ml7hpxQtgc?=
 =?us-ascii?Q?3/Uz2cw5O+N3Dn2LUjPrEjIeWfNQ8a9Ng/c6yUifvgwq3OXG1Bcxs5CrPC/p?=
 =?us-ascii?Q?D+sRNceLPzuNka0TX8foZNTZETNJclwjDhddJ3ooCy0HNT3eNQqQnbvs3NCP?=
 =?us-ascii?Q?ZWuc8o2b5VpSsx72cY9SXhS6Tq+21m4im5rBx+x5qFlL31n/hnvw0ASyzsgc?=
 =?us-ascii?Q?a0Q/zvTTxvMwZv3nIOPJ6O+LSzSEE4BlHtc1BJMwuely/XI2gvl6/gkmq+Ww?=
 =?us-ascii?Q?h67LVPY9LsB+lE6hlTIa3+5qkH/Nd29ZXRazxII/roi34DOTZQgoMDb1PRgB?=
 =?us-ascii?Q?dCJ41MJDy5pQMjkhLXDAzeiCWI5+hBFyQ8rxMO5TqI03umZy3flpMRh0eynO?=
 =?us-ascii?Q?56D7BrtmdxmA3dYhqxsCbgal4d/ZZPCmH17+v5jw9efrXDRnBoG2iTdxgoCz?=
 =?us-ascii?Q?++5Gj2r5Rw=3D=3D?=
X-OriginatorOrg: vmb-tech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e8e05aa-91a4-4d80-b8de-08df4fd61c23
X-MS-Exchange-CrossTenant-AuthSource: LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 18:08:32.4550
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e8919be-361e-4fdd-b7d0-79a9f2e3ed0d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YBMF5oL33YOauz4TabgXia1pcIAIW9okmHxAxFuA/cF7X3C4+1t1VC84sjbjdCVPpWgV8wCusaBOMCe9ZQPoAQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LODP123MB950928

On Tue, Dec 01, 2026 at 11:16:05AM +0100, Christian Brauner wrote:
> We're not going to add in exemptions for specific sysfs files to be used
> as backing storage if we can at all avoid it. This is insanity and
> inherently insecure and there's no way to tell generically that it is
> safe so we would have to allow-list specific sysfs files. This is
> madness. Let's just add something dedicated and see Christoph's later
> question.
> 
> sysfs as full of black magic and I'm really not interested in drowning
> in LLM security issues just because this is a nice shortcut. The
> existence of this whole bug class is a travesty.

I understand, and that's fine, if I can reproduce with a FUSE backed
file store then I'll raise a v3 patch referencing that and not sysfs.
