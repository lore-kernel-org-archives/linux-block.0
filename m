Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796290105;
	b=UvEPl6KEFBIAzbdktCm3gsXI8DDGnU8hw8VZ100xT5hSdKCurWRAvDZ0W/k+y4X/p9v1
	 zvVKJJsF9Zqrs+Ar4vt69pJFXuNoRUl1CyYfM+BGxRdG/vE2PlrDERtUSYbHHwQREiCR7
	 8WW3HEzhvlOISwGfFhr0nDSgN6kYyEy73mK9x7BEfd9gXETNRe1vFU68tuAqIVzNjlF8Z
	 vEQrkLH99aeZ6Pe96FHDmB8+C87eRsW89+RKBVybYsNDPEaOyFLjUcsMwUhGi3F2bD7dH
	 IvV5UeeX91p8lD/JADBmzmi/QltdQ4F2/m+PN1bZAc40S7PjZuQ7o0fWV7fVZpFHo1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290105;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=7OqtR3oH7yaTVuVS+hCLykGUCRmG34P409xVD5AmJko=;
	b=nKi6SSS+gZaBuj6iJnikVdvwkyCOLYDEDe7vWSwL/G3qOo5Bb0RFi5EnvA3LMums7HAS
	 Bqe2JQs4tTRNEnz0h4IUPqJ7UnrRGdF+QLL9Ri9un7ljIIdmrKLmzYH1YWjUVLozs7EfM
	 sGdx+dzncrftiMGXN1tu6VgLlhSdV/lJdBkUbO9BDd4G2/mGSauIk0iO3wAJzSi9BMG0N
	 DbwEypEV+s5LP4RomfWVDK7opWbHJRfQJlEcWXKPT/TjmTlMZW78pvR5FfkzBNg6TyQ+y
	 Y2uX0m406chFamLbHYbSnmntJjzckmMz998lWvRlIK7tLpctf8HL/G3VtR1BEj5+s1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Y5WeZztC;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=G2DY1BQi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39EFD606A32F;
	Thu,  3 Dec 2026 09:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39EFD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Y5WeZztC;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=G2DY1BQi
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796290105; x=1827826105;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=Ha6zvGfnieZSMlm+8mEDTSbYHAvPVOnEh7RiC2M3GjQ=;
  b=Y5WeZztCYxqrTYqVhQexNufoB+hPfhX6dVahD3qsUQjq24qCzMJmkZg5
   j9Ni/Coa6lOSm51nsTtsKsbKjVxxrtPkpgW2CnKokRXUBsIexNuxSaC7W
   MwN63UG+iLrZK/e7jCBvqYa0m49Y0qg4IvBWEfFsPIR5K02a8hsKn1byy
   AcByvqAB+iLMhJlCAhsTyFEUqwskVMP4fwz7EbPxKfh4RcChe5gQTaS+Q
   nthJVSJlzADTNfTeeMDUuAbPyqJDxPoAPnQp2SzoZ1SIUo3wchymySdwP
   dOKtndzdbyQ8Kpw0CfNNxjjdVvuHJW+Fg6tQNlsRLJXZ4KSYAWjsDslIa
   Q==;
X-CSE-ConnectionGUID: aK5KBRceRvmCYPCXZvsb6A==
X-CSE-MsgGUID: Km76p3ORTqqfIKGcr2Fulw==
X-IronPort-AV: E=Sophos;i="6.27,248,1786982400"; 
   d="scan'208";a="163374550"
Received: from mail-southcentralusazon11012056.outbound.protection.outlook.com (HELO SN4PR2101CU001.outbound.protection.outlook.com) ([40.93.195.56])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 03 Dec 2026 17:28:20 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qZM0I/2zCPtGAf/WVfqzVli/hmM37t6i+PtwQjTCLRU/5PdVm5UxlIc6uZC9lcKHo03qFDt1jAbVuhwYIdrUts+fYrL4dUEiLurCkaNuqjNfYDsAhWLGCziitN0AcfH7PXo45E3cYKG1g+txPbybqT1w2j4iNilgO3G3/gvaGKtmWMZGeB9hnnnYqn6nIu6SzIN8L5jYnjbMScT2Pdmkml+YPi0xneNkQ1nSTKvxucLk/3r+O+GzunTs/groNYdlyrMcDjwDv/SB7/pHYtJkHygepiiqjmIWyTuZY+IovF7QLYh7G1qOE7McuZLVOXCc+d+AJJD7WZQoSUKgElupCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7OqtR3oH7yaTVuVS+hCLykGUCRmG34P409xVD5AmJko=;
 b=bw+rbdVBxIFjjtItr3El+B38xyoJbwLURtp6fR4QgUgkvgfmwq1RN4wcqCdRoKO+uKWhjsMLf+7PfZYHyDwDwVlLmeVH++YAcGl08KyaI9vtgv3LTfWrsqpwN6HJUDQs93SYtlsdhdXySkITEryXOJWHt6ly9uFYF1yfr0t8E2sRcT8ZCps1ePKCxQUKndYlPp8gfnu8CRqeFacdRt8r4YBY4r160+88FA7jLmZYsy0zTI3iZ99VTTCcJmJ9EK+mD0vjUKkntafSKS1KQoNH0Pz8jEiNopmjpdGTkPrqrBkdLFS7O/cDXzOaMAJhPeb0pNb9D/81MIZXHd/AU/qfQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7OqtR3oH7yaTVuVS+hCLykGUCRmG34P409xVD5AmJko=;
 b=G2DY1BQiLkuTaWPXnCpy1Hy6+YLDx9/a4UkorgbWm4sv7wbD0tkbhA3hHjjBkEzhfrC6/CeHneJei6BkmwxOdOFs08MX61/qL6cyYVD74ylTK+RlsXWixdFTz3LBaCG6tBQbi2dLkRdkdQikOCUER9xUau6sEFf6HrqlnYJt9pY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by DS6PR04MB9917.namprd04.prod.outlook.com (2603:10b6:8:368::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 09:28:18 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 09:28:18 +0000
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
To: "axboe@kernel.dk" <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
	Chaitanya Kulkarni <chaitanyak@nvidia.com>,
	Christoph Hellwig <hch@lst.de>,
	linux-btrace@vger.kernel.org,
	Hannes Reinecke <hare@suse.de>,
	"Martin K. Petersen" <martin.petersen@oracle.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: [PATCH v2 1/5] blktrace: add ioprio field to struct blk_io_trace2
Date: Thu,  3 Dec 2026 10:27:44 +0100
Message-ID: <20261203092748.1960101-2-johannes.thumshirn@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203092748.1960101-1-johannes.thumshirn@wdc.com>
References: <20261203092748.1960101-1-johannes.thumshirn@wdc.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR3P281CA0074.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1f::12) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|DS6PR04MB9917:EE_
X-MS-Office365-Filtering-Correlation-Id: 32db2ff0-fe66-427f-fc7a-08df511fc43b
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|10070799003|23010399003|19092799006|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	4G2PdCLN4kpWCcVxogTrinMzgfFDqhiPByIzvGgIO3wF6/Krconr/FZzAC0GQJnKZAjn6YT5wYnLaEwVGsH9aI2/SjXtLy7p3AA7SWHG5GCPSt390KwZKbeZB/rpMEXOeZldYlyxcoxaOXHUVloRgVKJoETx6Sxkt4fVDNVp9P7+2sVmiyaimPxnlos/zmjHdwEQVFnLC+P88zFP9zjsehmb7KLh/1/EgLLlEe9hL7/BK9L+nkW278eKSd8LO7aLufGI7GoRVENexTrhqLtmtz7icZbd9Q4kNHgMIdam3MNkhnSNcVuMxfNotNd5/9egMqrbgjQobAy9A71O87zpLm5OiH97QgB8dNuwCCRlI2KoJKlEmSFBV0Dyshh2rzN/I2oUmi/jzx1fN0dmhpBWkOQAOFjNdk8IaEjs/j/0UNGPC+cUPEtxbNmQJfTHV5sVQfiOnje4bArXf/PZEas7QM93FFWN4jcdJdXAF5X/EmFEe1nmpVakBcy3ER02/15ncoKjfU+IJPJq3V875dzdLgcZOQKCbFtP1VY7Ac97l06OxjhCe9cg+QRKL1eSBkNLQaloostUho6/qVtrASmV7hiD8CVWRN7ZMqiMzV99oMQFSOdvvNjvN2F1Ri4igfNEe0LTkh/BrWosdfVnyniDDvDBqPFAo1lHPM647sFJWPU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(10070799003)(23010399003)(19092799006)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?BlkpSDiUMH9jw9KiK2QdqWg66HT4K7USZ3eoTdf9UxBlJruuFFHa+WJTYOX0?=
 =?us-ascii?Q?A5uzVssQDBxtbquBKcjYz2irJmGN1B5pLiRqP6gYx2GUD9CK7p0w1mUmjQB8?=
 =?us-ascii?Q?v1yVqyAzqH3T0lvj0c9zyXRB+Vwj0mKH7bT4JK/NCeyToi34wU7RF8Rq7ZRo?=
 =?us-ascii?Q?Wvvvd22y0YDcn2Rs+K1JXTpxDOCTptdEOPS/FN+pkzh0dLboX//nrVgokszE?=
 =?us-ascii?Q?oKn05293XXa1SmIa1o0mBeTj+vOXpC0XJIpYAI38AXKiRBhbAHbqw7atd61/?=
 =?us-ascii?Q?4pVtPepdJhO4drAidwqbEqgcKI5FOR3cTInOdfiovAczriepo1oMZHYd1omL?=
 =?us-ascii?Q?yu7iYFpChjqfmig0o8Nt+xwokEe8M2eHGtXtH3tFmeJE65RGKBmv6/3aOdac?=
 =?us-ascii?Q?0eaDhf/8sEPWscO7q0mHKSq8FSt8A+XQNHHsRTmGh7RU2cn/rYUh2gxNg8mN?=
 =?us-ascii?Q?VE5W2teRsWaAsFECRPFj53m7dKBIrSsXk3TQ9Ccj0dlT319/oB/JxmPd6mSI?=
 =?us-ascii?Q?c7XNOi3SR8C2VJMhaijXa1uXhVpwgnRh/c1xtyEKfMRKXaTfN4Fp4JHUNUFJ?=
 =?us-ascii?Q?3YjShX7fDZ40hI359U3KvxZp1i0ItGuTf5OhZTwOCPK3RAx1jD9Xc29Lo8L7?=
 =?us-ascii?Q?1RQ52/WPIPwshCSuXskEQHo6pggQY37pWozeaxt44pdvcEUMj/a3yuo2l3cn?=
 =?us-ascii?Q?e5VyZhvbVPQ31f0HH7hAtpT/xj5Q+PKPIpltBWD0Pm1+3Z019PJZxNbDfx+N?=
 =?us-ascii?Q?ytGmF1fHi2gHIl71Nu3NojTXS/A0oZspjtFmMhxqh7dQX/oybsQ/0rinYowx?=
 =?us-ascii?Q?9cGnQz/omvxsZ9y4VuoZHituoK5visTip/Hrx2yP58+96FPf134oTNGDeGo0?=
 =?us-ascii?Q?I5jnHj4i9ZsU0APAWFYWR2NX9tCBAA7inYRP4tG0bdifrtQgI7QqgE0lk54c?=
 =?us-ascii?Q?rTXEmp0RoHi9KTnwyYp4YjtVycjoD+Vf0J41VOdUA83kYWGqOnptBhGAEJBU?=
 =?us-ascii?Q?WMHjJass+t0gqRT8VYU5JV73jenpBc8H+6/5GoO1pi2oqvsAUrQJnxNIPg1T?=
 =?us-ascii?Q?KmZyeqtdqUFqbtqDaXTR4ymJDqpWL1zlPin9o+I04q4NSj7WxjjI2CdKU63Q?=
 =?us-ascii?Q?963sCVjxINJ3e5Om1ccZ+naByEkDJGhFLJ2TXxfpocY73kwBsAW/LymDeQYv?=
 =?us-ascii?Q?Oh/anWR0jZrFL8PwbkhQq5iu/4yhjWxCkXWwlYG+jutWxcHxtohCSCeLvcoa?=
 =?us-ascii?Q?Wud8InJgLB6iETqT+TBAy5GGE9vh9Yw8jLnpzcDL7xArP3xQEmYzi/fbrkeF?=
 =?us-ascii?Q?oTeVQs5RC4L1+c8uPRouWd2lMPQfzN02bPuiVv7Dk2GkWkrMWKcz3YwqZR2j?=
 =?us-ascii?Q?hT/tmat2UMCSGD9pj8xAhQfjcXz/8A2VRztrWi+YNoUwx8S8Ocym62Lc5hqQ?=
 =?us-ascii?Q?5WYe1i02VWqevbNuKlHRfT3E0yGWUWl6DX23uIBzVArgOcu4jQJt+dgt0U3m?=
 =?us-ascii?Q?BAx+Pl9RGcBts+Awbe3aNFdBfdZeBPSvcRoxUSQqhlkig3v/ZSgOKzmwFgOX?=
 =?us-ascii?Q?O6V8BVJwC/pLggWvSYsYLBh9gcyZREXZ7dcikxOYGqE2LU5jkhIaR+/dDqsQ?=
 =?us-ascii?Q?C1fh4MoWSa8JtzAiqi8Dds1h8GeZ4oID+sW0/OlTsXhQw3taiNwCBteEMxzM?=
 =?us-ascii?Q?EXsprfdwp7nyGjW0z3ZHryplUdee+v5sEB3OtlDxNtoVrxU2z1s3hV48EpEo?=
 =?us-ascii?Q?/c31S1iiE0BE2d9NeVi01BiuxGGR8NXPd6fBPBQPKgwLSlKgblXlRxwR43hx?=
X-MS-Exchange-AntiSpam-MessageData-1: wJaUhF9A5e53MgBNHmZkoD6wrWFIt0Uk0MA=
X-Exchange-RoutingPolicyChecked:
	dojcr9V7ytwewtqvFjkV/p383CNpzf/cUi4JghTsV8AUtQ47DVCV4Ik/B8HTq369eSjZ0pNKT26VdpOQis2HvEYhpnywkyXKVYvGv2U4oq/HUK+LZnMVrM2iUZflRSIEu82a9uSXlBfnEVVu8rZlvHQMBJyw7W1mjII8ITsWgAAAVcaylKkMFUhTWn4SIXHw1S7aGyMlAZdGfweJOZ4ixGIx5qINSVc6ulFH3l9I5cCOj9bTOPLeZCeCradVbCTBKkUgrUs0jS2b1bfxSEPwYBX9bSKCBKlEn5rdbXpRM6YcjQ7d5re5jnTQ3PukfkO/4eXJrtbXlCk/5bRHKMyg6g==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	nDKgJblNCaGn3noiCEhf+G5q3qfh0FlMz8wxUB/mFYPaF8zo6Mlo7Pcu1xW9LGSjglt2XzQGNAmvbwPhFjZryfAAUaYp2bkIKDhHveTbGg4ojfEKgJeLQNv7OEffcBYzidwDnbPDXEl4AscFYXCx0bBPrgjsjIrAybUfcHYb5rhrW0etHt8TR60CEd+f+DsWv38wSILzWCwIefI+bFB9PoEr8s/ysECiV9jfkFRGc2CcYJqgHHfbNxBi+XgUxKmYIbUqiyItT1+oPkqs8g9ktcjbF+G0BsbxqkrdqxtSmMEH6yL+jr1h3x2DEqZ4dvVvByjGtC91DKuH6/xJeuuAgF1F2Vf8xrzI9WvoHiOTe8GA2/J6hDpLbNO9wL5q+vY4rhPOoL8O4al2kFIY5qq/7/N9+VYE7H4dI7I3r1+d/1rQ90uZFUzbdIHEnIZU4ec3ZNxi85em/WiZQxLxQyzhav5rzhmVGqIhEO5muvuaZTOceUyoGd56+isPNs8axSd+Zi0YDBhkofzp0FPbsJDZIX7CX6FWANX7GVRF1oOuhCMmI5Y7opq+yjt4DFeSGeXepDVNunkWK5xBzFsOFB3VerY46hZZO4+KnEeCR4cOjmaQ2IyhwGxBW3rFD9uGOC2Y
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 32db2ff0-fe66-427f-fc7a-08df511fc43b
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 09:28:18.8846
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JAatNiESAEMW1pr26/uUnRvKGrszHvuNaT/t7VAzJ3wLulkugqUk15AvbVxa/hBzoyxxPhrpMEvStuDe8E1RxwuyDtSv5rhXGu8meeVX1QY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR04MB9917

Add the UAPI definitions for passing I/O priorities, to user space:

- BLKTRACE_FLAG_IOPRIO in blk_user_trace_setup2::flags to request I/O
  priority tracing,
- __BLK_TA_IOPRIO in the action to mark events which carry an I/O
  priority, and
- an ioprio member in struct blk_io_trace2, taken from the reserved
  padding, so the size and layout of the structure do not change.

Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
---
 include/uapi/linux/blktrace_api.h | 10 ++++++++--
 kernel/trace/blktrace.c           |  2 ++
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/include/uapi/linux/blktrace_api.h b/include/uapi/linux/blktrace_api.h
index 7c092d9f3aa4..7c580e5f62b5 100644
--- a/include/uapi/linux/blktrace_api.h
+++ b/include/uapi/linux/blktrace_api.h
@@ -67,6 +67,7 @@ enum blktrace_act {
 	__BLK_TA_ZONE_PLUG,		/* zone write plug was plugged */
 	__BLK_TA_ZONE_UNPLUG,		/* zone write plug was unplugged */
 	__BLK_TA_CGROUP = 1 << 8,	/* from a cgroup*/
+	__BLK_TA_IOPRIO = 1 << 9,	/* blk_io_trace2.ioprio is valid */
 };
 
 /*
@@ -145,7 +146,8 @@ struct blk_io_trace2 {
 	__u32 cpu;		/* on what cpu did it happen */
 	__u16 error;		/* completion error */
 	__u16 pdu_len;		/* length of data after this trace */
-	__u8 pad[12];
+	__u16 ioprio;		/* valid if action & __BLK_TA_IOPRIO */
+	__u8 pad[10];
 	/* cgroup id will be stored here if it exists */
 };
 /*
@@ -190,8 +192,12 @@ struct blk_user_trace_setup2 {
 	__u64 start_lba;
 	__u64 end_lba;
 	__u32 pid;
-	__u32 flags;		/* currently unused */
+	__u32 flags;				/* input, BLKTRACE_FLAG_* */
 	__u64 reserved[11];
 };
 
+/* blk_user_trace_setup2.flags */
+#define BLKTRACE_FLAG_IOPRIO	(1U << 0)	/* record I/O priorities */
+#define BLKTRACE_FLAGS_MASK	(BLKTRACE_FLAG_IOPRIO)
+
 #endif /* _UAPIBLKTRACE_H */
diff --git a/kernel/trace/blktrace.c b/kernel/trace/blktrace.c
index 04a450542389..4d39edc6730d 100644
--- a/kernel/trace/blktrace.c
+++ b/kernel/trace/blktrace.c
@@ -1860,6 +1860,8 @@ static int __init __init_blk_tracer(void)
 	BUILD_BUG_ON(__alignof__(struct blk_user_trace_setup2) %
 		     __alignof__(long));
 	BUILD_BUG_ON(__alignof__(struct blk_io_trace2) % __alignof__(long));
+	BUILD_BUG_ON(sizeof(struct blk_io_trace2) != 64);
+	BUILD_BUG_ON(offsetof(struct blk_io_trace2, ioprio) != 52);
 
 	return 0;
 }
-- 
2.56.1

