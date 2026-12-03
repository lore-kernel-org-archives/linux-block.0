Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796290105;
	b=nalUaZhOzsdrJSNT66pZigfIS5mO3BQtWk4REMM2NSK6KfLhx+Q/9bU9pS2nJ2joV5lO
	 pW+7H+lN9ws91l35SOu3SafNhGsjG6XnR7HzAsbQkosuTppXanCYlTjx5j5K4gajNivUC
	 PEzXSI+ZHRra/hTrJqA7o4j2NzYuWzUORiXG+mqvtnCpSUD9LWcE8BIjUz1cftkZJxr6E
	 Vi6G90ubqascegNAWsJ7rAKySU7xs9uQtDCAvSsTdoFs8znajjCIUEPx646Wci+hci/pj
	 UVvZ6gkNVenXFdS0grJHvp9scm55WQlapNbQ+7/p/cK8iRkFMP4+R/osTq47ZkxpXyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290105;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 WDCIPOUTBOUND:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=ofOtbURF7JtVhgKOvf5UtTyAKHRcEMbkiElSWnaSg4U=;
	b=FlgIGgbNqLO/ce+6TRfgpKxoNePvY/C3Nl+TW5S/rjVcCodPAqhw8L8cphpAA4tlWRZn
	 hdP1GoFBfqsSgbrwZjIVN/HTvHpoMXyn+6nNV+SGePSg/STK7B0+UZtxpobTY2uE6r9Jm
	 5uw/019FA7K1o0VlcAaIbFINrXLvb10FvuVbIRh1LlJCFXjFlYHtzvS1kVqcLStuJHAdL
	 RZj4tGG/8D0G/bmXThiROH5AmT4HnMAN4N7tsl2fyyCm6M1NuC2jxb4ChgRS4wtfqM+XH
	 en6H2soBFC2XO2xXZuqMypxT17HH9BTtHVITHzCPPa6QYkqWNDxyhIxjwxPKj+YkgQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=L3C+lQV8;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b="ifjF/O0T";
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD00606A32D;
	Thu,  3 Dec 2026 09:28:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DD00606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=L3C+lQV8;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=ifjF/O0T
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796290104; x=1827826104;
  h=from:to:cc:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=Ja/IiHtAj0s3j1REQMuhQyAMnpn3qsZAxrPgc3YGTLo=;
  b=L3C+lQV8IqgwH6cMtX7l/RgoXIfhTIzoRYhHQLuwjZc2CW8tg2wKsFcb
   B2B4theSZ2CI8RS1p/WvGcy80PJBIp5otyApomV2jGrjK+Y+59btQBPFu
   M9fwRInM4Kn5C2ZxKKbqjtnplW4t/0e3zclAsXoeZNhDIvOOETOpnT4KY
   +stfLSS0/t+t1GLWYS9n6h5ve46byaslwWAguypSNVrzPf4kV66jWTUlc
   M9Y/FTrW4nTCqsgQBDxKY5hy2wDUuuKsrXql3pQE9U/yjprfUI6QbprSn
   RUGHlekotsTIzJS0uMNuo9xvJ+gt8hcXUyhyKD4d3P5AB76xzGhDwqPE+
   g==;
X-CSE-ConnectionGUID: dNSMPB/KTjuwK/HsNB7Vsg==
X-CSE-MsgGUID: E3OZOHqfTk2qWqObKr58Ow==
X-IronPort-AV: E=Sophos;i="6.27,248,1786982400"; 
   d="scan'208";a="163374546"
Received: from mail-southcentralusazon11012040.outbound.protection.outlook.com (HELO SN4PR2101CU001.outbound.protection.outlook.com) ([40.93.195.40])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 03 Dec 2026 17:28:17 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aXrrLqB8xUG73iW/8tq07om6GQmcrovGBNoyJB04uHTKX/RbgIBFYt0pG7biGLrcMRKN85RpoTbUs0LT2+IA9BSjvHBw2NIKuTXUbMBYYPbsUPN5bLNtgraM8uVB1mLaRzXVDENDUzplGivYsa6I23KSBrG9FWEEmb5v5ZF5ySnXUrS0bleYXXsyYKi38lNnmF5ab7Z02aq0BpURPe+DQGw2kdo+d90BJbPebf3ozwA1RXZB+0PK+jdMOqWaWv2rhhN96Bbr/MdzMk3jg+gkpvDbc70slhTwffgqEFkbsF/u6VY45y3QJ3RSGMxTkXu6HPGv8kwiQ4bgBWRd4L2nsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ofOtbURF7JtVhgKOvf5UtTyAKHRcEMbkiElSWnaSg4U=;
 b=tgY93kiPqs7OgpCwLTDXZy4hjt85Jbyqh9okHaRhqVYHWfvRzeqmpBZwvRAGSCByvUAwNPnOovlO/G8kVcoPVhedBH1hvCzVlScSmuA8K5uHGXSqlD/j1DrGAbchoyXmrmJqxl5+f6ikNYn7jpKH3gRgyAvhAkh9lFam4MJO6g1ywND+yHBTlPDbL46zw+iEtfgjaEktJAfZGgzvVV7HgLEbjq7O2Q7PWBNqT3KsF3apkrECffeyKc1qWH8z0r7ImQxXAa8I0KONqDqRhOiVGgGcdMbJT+hbvUN5NqveHub5/YtRA40N5cZra/BJxw7Six7g8adG5SxSvCDEtmpRcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ofOtbURF7JtVhgKOvf5UtTyAKHRcEMbkiElSWnaSg4U=;
 b=ifjF/O0TdJdu0LlIWpXJazOrp23C4hMkjnfUBY/vcxmrXaboL9GhFLD6murYHTUVjvVWr9GYWMhBahmse5sOY+VoeoAYvT3UapvY9TnJYy10lpFSJWCaLs5WzCM/15CU57phoEC5I1cThRSzTLeH21mwts37eUqepW9Jmd7oDYE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by DS6PR04MB9917.namprd04.prod.outlook.com (2603:10b6:8:368::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 09:28:16 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 09:28:16 +0000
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
Subject: [PATCH v2 0/5] blktrace: add support for tracing I/O priorities
Date: Thu,  3 Dec 2026 10:27:43 +0100
Message-ID: <20261203092748.1960101-1-johannes.thumshirn@wdc.com>
X-Mailer: git-send-email 2.56.1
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
X-MS-Office365-Filtering-Correlation-Id: aa621d4e-c151-41ce-3be5-08df511fc2c7
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|10070799003|23010399003|19092799006|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	R/hpXJqsmalSh1yWSqT3JTPSA7RHTcWtmc6RJYapBOeOpw5if13ZyzflQc8Vj1pmhHSI3d+5+b6WvfSKkUHbpeZVkH1G+XoKLDhr6vS3fGb/9UVWw1K+yjBreNQd/jqxhIV9EcweHKBa2/ndf3QurSdnGjH9ZWV2j6HmnhnUZxMvW9+BKsaJrBc32VlRv1gFfKmYd18hgN+Jg7zaR1b+ed4yii1Mcwgl/KcLCd4E3BPxA6qcKsO97W+ZY2ZTyGWKUBoLITAavIjaLfljJo17jsRHuhiAqgnTOViovIUKzR3qKU1DSPbCZY7s3aoURHA6ffUqpO6KhskekQJyn/TlLd3mTIlrExnFMQIdtxwZdVhFqFEdrU4Q4N2/i1ltzdTIw1rBXx4AXV1jUfUjMe04GKGyB5KihLOpQQcX27CUPQpaJbYGNnR3OrNkVXqtz/jiZAwHPE7T666qRDMljo/PiL+SsG5qLyeNIL4Iw3l7Y4J9sFyCOFo7fCe5DD5puZhWf0TmQf4sd0WQh5f+YgEHlbsWHO0dStirvXloM8QPwvxwLqL+qfj+VBsxnj37Xg5wtLYT+FtmYPBJMA5lAYABtmGcLDdBaoquefOY5Zi3sQWzVrk4L33hRM3YZjXt8SWc2gLBmBk0pBe9q558IqKlCxkGOV7SYYIexoRXzIpoTi8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(10070799003)(23010399003)(19092799006)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?rgNd507xgPTVZuHgVVHvNopARJb9N7D7unX2/T7r38ntqohZWEsBMOzZlcGU?=
 =?us-ascii?Q?VZ7g+SsLTg3jAYAK+y+C5BC0vj6u+ntA5VSvOii+LZ+/selUhGT0miFJlUhY?=
 =?us-ascii?Q?7mOEDFlEzPZ9a8sVOoIOTKN/Q7mA4m+cBsNJbt/XuYk/OlwCfm2NJUvqSNra?=
 =?us-ascii?Q?0t2/YRXILOFecYZNNWI3XgDtkjvjCEmBKXpbAhvfWXExfG4H7kD1rng05Gg1?=
 =?us-ascii?Q?f4sbRk0a+3HrACmkM0Fh86EtE8gyeUsFEZmdTxnaKtcnnEbfPwxE+vG4YORQ?=
 =?us-ascii?Q?3/JNVLLA0bd1+Ndo57/JS9j32eBBEpi/JppE5HATvEWRqRsTeEvQtDr7I15N?=
 =?us-ascii?Q?sM19ZF4ewuXsC3kAfHuwT+o17DK8ULaXr1PrfJfTOJpxDPhj110aaOEcBmCX?=
 =?us-ascii?Q?sVyxwn/STS9wPs9L4opTwrYap0707fASTrj0vZdH1U3141sps2PaLA3Uej7F?=
 =?us-ascii?Q?Um1Sr7xTP22n3LWm2vDiQTEZpqo+opWoT0XhaxzIVcQe2hlNRvnq9z27ZaJo?=
 =?us-ascii?Q?0THOCzGPOr4dbKkxU7fNez2j8p1hbZmEyj1lWQrV4+c1A5814+RAXocNN623?=
 =?us-ascii?Q?0h3qH9rMsETp+sUqcWvKWwWw4TgRTSISxMGdgxqWMZvefxKDbNHF818asKzd?=
 =?us-ascii?Q?LoDNzx3sfjtscF/nJan9ZpY7+p54jTv9uE6gPoimLAdLox/l24Zj9hZ9bLaS?=
 =?us-ascii?Q?C3UN8TAKPTrwb4S0YThnDMtH0fy2Q/pwKMA8xxga0K6l6TmqDO3I5MvL78co?=
 =?us-ascii?Q?IzZ94p5BlYZSYZdcsaTBELYmWB7m7qT50I47L1w9eF5dfVEi6W14WjoJ67ij?=
 =?us-ascii?Q?swKtwbpYjJ+R+Q7wcdKOQBaDsC8CC6isIO6f5cg92fO7aczEMYBJnbcYQpGE?=
 =?us-ascii?Q?mLj+zLKsCqbNw8bcE/2U4QrMFD2TFfJnOCM9vllpwE7SkeeVyd18kp3hiiF0?=
 =?us-ascii?Q?d/oqN6hjo3TrVaP55SjfhjC9fqQqOSs7i2x4kppEjaxga3UG9hzStJ2qagPg?=
 =?us-ascii?Q?K5JMPgDMc91xOLpNtDI7XXa8ymD/FSVNxQztLFeJu8jMCnJnYXTi8ps/eyDH?=
 =?us-ascii?Q?MuKidZNVi5O7bO1bvIWVRwp2F9GmGq6ylB2gBnVBqWIT8/JE/qjfpBXYAT8z?=
 =?us-ascii?Q?WHuOaL0AGJvhYDkwNGqJm08nEARS57oonhtHS8en1hxF++g07ymzIs0kzR9B?=
 =?us-ascii?Q?zRM+D8YbglT9jr5QF4mNhhaUM5AVuvgfg0k34z3Sszo2O8M7eau/gHIQK84N?=
 =?us-ascii?Q?GWJFoVmUNPNcocjkut8HVsWVSH/2fOE/mobz2XgVTFSL0ghFGmZALukp3/PT?=
 =?us-ascii?Q?pvNZierKPNF6Emxz5wfxv0MF1NdVYGTp2CEkz1ksk2ymMh//SMCJCr8QdQRH?=
 =?us-ascii?Q?4YjBf4HZjGMQf5ReYfKeH/6z4zg88/yJA2VRa87KSXbNKEV8ycN86xKUY72R?=
 =?us-ascii?Q?9Jr5yzgdDAANacvROTWMpneGgG7mgXMMR7GZsc/Geaskm2LhiYyxz6H/pOAh?=
 =?us-ascii?Q?aYQAG41/SC+29vuf25NB4uQE2hhAurq04CjteJtLeYRW4L1DNbDGjH9YN2JY?=
 =?us-ascii?Q?UMM4l7e5M29eLZIZhvC2Qj65uutKWQA3dVLkIq0Anp6mdZZDV6nxSDeiHxdv?=
 =?us-ascii?Q?l2/0QF9M9TVozCk+sn4LDs7SHZbbXCS2/Q1G/KSXTVQ9ahRDz03ZUvcs3Kfz?=
 =?us-ascii?Q?BfqZqlF0Ix9J6iOLLxuDBdero3KVB7tuvwgZC1ZRU32bqhr0nFIJPJONvcty?=
 =?us-ascii?Q?wsI4bK2wYp8opUaKe67nef6srf4koGiCwqczlUK+As4n6XXBqdszcSQX2mxX?=
X-MS-Exchange-AntiSpam-MessageData-1: wlHESempXpgnmiLeSSNuqgcP6eNvuJZp7O8=
X-Exchange-RoutingPolicyChecked:
	o84IF/CBJNpYxM1vhe6XpEK90wHTTfSSlfz4DhPWtt92/VLRL37nqWn4QuM0EZ5kvP0QwwnuhqUmFpDIUqhuvVVqK4RBcbNDBvwpBeuT/n9ENBNF1tbUSRkFJ67t3EPMiO26bdo9OsAdWFDMytnhIrXG70gVgrZuvPMsrB3z1pE24UBYyKqm/u55qqZsGybY2eoUqz5s54zcmGqMYMg/L4mmoyemWARGU0u86tZG4KrYI0RT0gZ/WjiFHllruqwv70wO1jWTYi92UdK8azNdmjx5635+n51BAnftRi4AmHZChsW++h6yGcqAdDGMcruawCffc2GF7xdB0TCZFiuznw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	rYyKD5Jom0qlZjKxhUgTBQa2EQ6OMgZ1xh86djt++aFonei514EhHOYKkC3RH+xhfVhKfibgB/WWp9GhhaNkMPZhuwIleBicm3TnVacbOD5Hph8AUPyvjEZ2IbRlJngiGGrNzPUyGX4dDIdU0PmnbxQ8iBKoOGe/Ryss7XM9E3hEmhxlrQzTncUAeURBRiyPx85Zuarq7aHXtzsocf9y6WsoUh2NwR3fYBntFXPSI8loyIwRyNp5lOJ4dJpg8sji4BBjkGM6DiT0zTbYPiVCos7Y/IYKXCUfMqZOioEOXDEGt3qSyYmvJIYDsXHQVYdXzIHihnFaql0oXjdVgrF+MnRaY51uYDrle5xBx67YufPSs1v6SC4RQeOgl3H2M23r74UD9/uV2wbSQ1Xxeg1Z0J6usoc0pMkCXwnv4an0mUXEXWzX7ZRS18o0X09sow3gF7FsjwLEe+tuT/4GI4I7/91wjZZZlNl671XQxAmIapJnuti52VCq5BA6vxMOXuDge2l4AdebXAkPdh5u1kjpWkFXmIqCmkjwPpYynTEgMTDHymykPvUK6n6UKipkbFuWdFRW9N9StW68STNOGzK3OL5FgyChun7GoWdCYkgErWoyHaTAn5R4WMrpXPPEEvOo
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aa621d4e-c151-41ce-3be5-08df511fc2c7
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 09:28:16.5985
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tBYndJU7BvkFx3FGrvTuvy0kZ4T39IdyIrcBpE/QRDIj2z+NyNdawd1k7lKXwNqlPdeUYl4pj3ZIg8gpVdNoE3YIBPpho7ANzGiknBVBCFM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR04MB9917

Now that we have a new format in blktrace, we finally also have a chance
of tracing I/O priorities.

This series adds tracing of I/O priorities to both blktrace and the
block layer's tracepoints.

Changes to v1:
- Remove mentioning of SCSI Command Duration Limits

Johannes Thumshirn (5):
  blktrace: add ioprio field to struct blk_io_trace2
  blktrace: pass ioprio to tracing data
  blktrace: record I/O priorities if requested
  blktrace: decode ioprio on ftrace block tracer
  block: add ioprio to the bio based tracepoints

 include/linux/blktrace_api.h      |   1 +
 include/trace/events/block.h      |  50 +++++++++++---
 include/uapi/linux/blktrace_api.h |  10 ++-
 kernel/trace/blktrace.c           | 105 +++++++++++++++++++++++-------
 4 files changed, 131 insertions(+), 35 deletions(-)

-- 
2.56.1

