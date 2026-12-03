Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796290109;
	b=Q34OauiBznfJVGn3V/+yVcCaiAKRWNJMn3YfkXVAIlc0uzMy38h6L5bn4TVgOk0YLDRN
	 H/rZe8J6gXXPR7mpW31nui2HZlN4iWbrFnqZFtnHLUAdbwxVHaEaCCzYVYmV5uFW9WJP6
	 0ZiWdXBEoYQc+zl3FU2NPFIdg1dC7S1LzB2QzWBmCq7OZrf8LpYJc7dtW1DKYoqJv2u3j
	 qGIncSkJI7UrQXX1AV2SEZ5Z65X1+LJb//gGisMTxtotTTgM+DxXSbk4UN1/5rQvxYC27
	 Bmb07ilZxefnawO71dWEpiYuCuy/2mdKRSgEGytxAmlnD/HORDtFrG4Od/81X6J9UVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290109;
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
	bh=j3v+57QaF/1ozEw3zb99Pt5Y2MBM0Ne8zNxJe3A3uNc=;
	b=keh7VdThCmqY0Agk5UgfVQTmwbyNAPEtAECAv/E783VocBLmozub8nlTlPI/sJL0a9M6
	 +vNS/8Mr2PAVqucE0GBiB1HaL6fS6VF9vfnRhwk/wd1fEsFg5IxjRvh4jbNW4cJbJ3jp7
	 eWJc+ivzEpM+yEmUTpu9bGMLfSpe7qjJHaqnHWywnrRsomdQfnHHRJAW/z0b6qJdbIklV
	 ENbXYj2MWY3QgLfpTvPPS/VA4f4tHe/rSym/29EpAx5Wloo/EX3RLNo+Mwf5NOoePrhU8
	 kibgKUOq1uF3u2Bzm5fD9sZbNpc1x0WahSORSGxnB/z20Ce4DgUUfXKakW052rOk5dA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=XE63TAwO;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=jsbxD1xJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA7C606A322;
	Thu,  3 Dec 2026 09:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFA7C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=XE63TAwO;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=jsbxD1xJ
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796290108; x=1827826108;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=6v4UrPNHyiHYUa/74YJ53PQYDDJh4QYBLPs4Q801jws=;
  b=XE63TAwO9zCmePvd6wcnrZk1eAUfCXMdeB2raZbPyksesIQQWbe7aJcf
   4Xj+zXOfX9W5rfM4/QH3W7CiKxEDlgJy3mjOIAfGaFjpj5DsAAFVXy3By
   M778NSvftiM5fHMru/E8P8KchJpPSMHakWgNnoGRQDIee5BYzgxmH15O/
   KftcW1Fn8BWRUzOqFMiTFXlXVjd9DalAX80bRindINENQmPgMsdYgtZ7p
   UpHn8qiTnci98VDATiM+7Ynbu6nzjOgYTUs+oYY01QY5RkFDBcslU4EMQ
   hlbaS7f4Uyjn40f36H6E4Fg+2RDPSgROSMHv9tPPayVcsCiBklmgMHkE0
   w==;
X-CSE-ConnectionGUID: 49vsgt1GRXStVeyl+JX21w==
X-CSE-MsgGUID: AqFoJOtQRLyPTC4i9Pka2Q==
X-IronPort-AV: E=Sophos;i="6.27,248,1786982400"; 
   d="scan'208";a="163374560"
Received: from mail-southcentralusazon11012040.outbound.protection.outlook.com (HELO SN4PR2101CU001.outbound.protection.outlook.com) ([40.93.195.40])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 03 Dec 2026 17:28:27 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t4qeN1M/Pbfq1UwMxZznOPKPrZxs/xYiI0/dUkfJbMy3BM4fRJNXe7Qu7jv3hisbGZECdOhjXqN18AQYK4X4U9l+GOWjLMsNzTM11ujSGzrHLGMcz2upnfSFxtuhPfAEZjiYy/puI2+p4Vaj5Ha6WIrpCBwhotWSMFqm1YgA8adUAc/oeRanzzhu6o/0Ux73/WVL+boeR7oMcGIub8vh1B9lH9Lvnsm3qLJmCgOqK4j19eF3OjirwpQA47jgj6DJEHiu6PJyfcbHLMRK3nmYMyR7zOmpjG+3gCKi6WLyPY194A+v+w2+ruDwkEv5Tt/l99sdFda3Nr4gXHjL2L4CvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j3v+57QaF/1ozEw3zb99Pt5Y2MBM0Ne8zNxJe3A3uNc=;
 b=Wl1+p9gjABMZMwJUQiIeneWr3UEKyElIaRQztgBufyT6dMZwPzU23PuAcynaTC6tJaQxfQn9j5xHEJ1F72jjKNQfYTIz6txe54YVlVhqndq2pwfFJJMh4d0uq9f9gWgnIbQ7xc0elBpZORiiQcMzM1VN2fI/G0ncxzWTwrp+9DGXsP9+zV9z94qjtudmWpstwBHC1plzZHN+smL2H+Z8wMnLr2saQ5hFCnOXteq7uUhmCtiGuUulnAk9RZEyA65gaLW8ggPM7jHdRXuOPW3tmUFaml+mopAx2MPJ/YxniRhaqN0CXLMcyRkrHhQcXhR5uUnsiHOvWJIoxhirg3ch6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j3v+57QaF/1ozEw3zb99Pt5Y2MBM0Ne8zNxJe3A3uNc=;
 b=jsbxD1xJYrGpCl7129SgOMEOI5jdfVQEv3dTzuLxT43xJE/ptq2KrppbZ/K9/aymRwLaAJnEUcCjgqK4F4NJcnq9TPVMPAuItdK4OHwuO0GhzEHmWSwo1PHxhuNCmBU8h2jmR2BB/gEVMSdWeOIUc29knEzu6POwPplhFFqADM0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by DS6PR04MB9917.namprd04.prod.outlook.com (2603:10b6:8:368::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 09:28:26 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 09:28:26 +0000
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
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Chaitanya Kulkarni <kch@nvidia.com>
Subject: [PATCH v2 4/5] blktrace: decode ioprio on ftrace block tracer
Date: Thu,  3 Dec 2026 10:27:47 +0100
Message-ID: <20261203092748.1960101-5-johannes.thumshirn@wdc.com>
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
X-MS-Office365-Filtering-Correlation-Id: f13754d3-711d-4619-aaf9-08df511fc875
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|10070799003|23010399003|19092799006|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	s8u31IQmda6cHmmHpTQ3ZwzjPSifiuc94YGPOsVquFYtARuW7/k8kSLSdfyPVXAHtLeL4ywDWHKNO8VkRn2Cvcg0wfYkre6rw4WRP2qt7muncO34oetrjPkUt1qE62OmewxYd0lKK3dSJ5Qg4AE7bJ+nVSlpVoXz+OMYdJtaboas0WgJZycWOo/wuEF1IEF1/FrWtmt1lwiuCNmAZ/d20lugc2OyAG91/6y4y41ECAEfnosRbHHkCelASl4dcqiuxd4mMKLyxyQr/Vw3N/3ckfs2JwpDnlQDJoS5J/UpbrXUmgkGhFEkWoPF3ivj0/IGVw4ij6sVcp2LPHQoA/DNKsV8odQcqkLF2LTsOSeDvvhFZbjyIV/sjBBakxjsxoNEUdpnhyPJP+qoA54aNfuYyB3pFk/Dvq5Z3gZPZ8BjZeRy9QN4JAK0oE4XQX5oaJ4HXG64DUW1hIgZOjPYCHG2HVSfeyFGvClB5FcMKJlQzDzcijoBFu2O/X5Zf9i2XSMu+jAIzxFNqCnH8r0bRtfOk1+PCqHIljHizVW0kZWYxnOrlrYecxriFhH0syWqh/KKFKqwmLgddy/c/lVZAuTJtLH16t0Jc379AqtO2naCLz8APBUTWqUp1e4xx8HmhFfIkvXkghG9OQKIbEA0gXlVSfdmcet/iRnmJ9UpWp6VAKk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(10070799003)(23010399003)(19092799006)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261009223027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Y+GtIFmmTsOQP34/RpjWNgk3v2Z1YLvV+mQV+pP/rGrVvEixzQb8vnw5xM8b?=
 =?us-ascii?Q?OH+JlRgsj9pK6+Rf0NWfLOkIkZ0kcaGBrcv5naA3Q/Rc3yhdp9c2pam+79pH?=
 =?us-ascii?Q?cyQGDZPVPj+nV8oPiglph3WHdgIvkOM+LyXDPBj8gs4FwM+AuRY0PxV7OB4P?=
 =?us-ascii?Q?kl2l2GAigBG2QZMeySlF8A2OMPU0uXm5QtQmSbtl4F68GnDpxFJSZgn1D0P0?=
 =?us-ascii?Q?OpLg4tGq/BjjXRHb2KDNe+BY3iPsrTCvH/TxEOwxNmCWkdpEFFfgCQIOFYYu?=
 =?us-ascii?Q?B02eCvTtOAtdK/iv9TSKmS5gxqhh5goqAZKPWmMogV2BCSDV8oyeL7r24mDi?=
 =?us-ascii?Q?FQSTu5lPqYfZjnUMucYJZ8Y++WvVY0H1y7LHpZuafX9dcrwjczatpYSFXOeM?=
 =?us-ascii?Q?xpfhEsqLlprxV8xbME5B9x8zo6UlZGQE7NYZPs+nzgGNnASh80UpouNd9t/7?=
 =?us-ascii?Q?TG/l+Yb2L6nqoavPvlrRpwNTPnAJZsRUIOf2ddXgQQ+oxlDSmx+HZebIMAe8?=
 =?us-ascii?Q?l0IKY9avmZbhATIXZIjjqKaPRtUJglqjuYCcWyJL+KYMAxp1mDBJm/6DSY0j?=
 =?us-ascii?Q?z4qja6Ur1G8IGW7zmgL1neHv3NsR6dbCviHp3jXQjpxc8X2H4Lmzi44lh3a0?=
 =?us-ascii?Q?ojUWsoUPldMtQwDd/WfmUgQW9u2thIjIftcAq3XqRAchpL90EQBC4tRkvRg7?=
 =?us-ascii?Q?/QAqP9qgVLIxrcQWOcY3DBL/9E/euApz4ivpxoEnJfx4Oim/JP7JFs/cYc7d?=
 =?us-ascii?Q?E3s6hXfVJLlFd/jKKv8wKqcfFh1AOHjCef4fHqEuksUHesrF1woJEKNnhLF+?=
 =?us-ascii?Q?XGnG9G9n3erAANKIYDXkUGw4muMgrBXyF5q1dR4BOoKwZ5v8iNa9lSKVxh8+?=
 =?us-ascii?Q?wylJSJHI3FpQvPLuYfyF+P31b5bsgssQspv1DjWAyHElcLOVnPaM6Nug8onu?=
 =?us-ascii?Q?lwglR6uvvSKSXPucRl1SDUqnDNRGIvPnI5CVtwi6acpp3HG2r07RzLFza2OA?=
 =?us-ascii?Q?1qVRWQmwsCrTDVCq1vKBBf0SC16inba3Ejhcmw116Lj0IPZn/Vntfj14lz25?=
 =?us-ascii?Q?0yNwg7nTC728Nn+OUvm4jssNqHaZjxHGI+beRZEzr+DSC7Qmli7LpP1KuoMl?=
 =?us-ascii?Q?xIjvm4ETu7KngiV0s2jsU8sI6RhFI6j7ZuR/2ih7W5EV/axXnWRko/Ms1vtI?=
 =?us-ascii?Q?MSoEIGNgAv1Kz7jo1wIjBFm83rQi6m62Hnb6uyIua2eqKpM5eqXO0MCFuXKB?=
 =?us-ascii?Q?q3F/yp/CPYiWlWff9eeMYaKbX9C6LhjxKHp2g7gv2BSX4WmZOaLEuQ7KPETD?=
 =?us-ascii?Q?+D1mlig1m5yEFO4q+qAu7or6wMZqsqWbIlGoffA7p1K+iK2EJ+TgBBBmJTEO?=
 =?us-ascii?Q?yi1NhK6dJ66/l8g6gghz4tkodOvnbEGGC+e5NXc8uVzXamDsM2Oop464yPDF?=
 =?us-ascii?Q?z4yH4210bb2kz/yp+MFyJMDV3dKSk5yJ+PRlHqmrgRjkqqeVK9pJGr4/NACg?=
 =?us-ascii?Q?twmKqhyN4xeMjFdEwj6b+oqtLIbZ81KKZQN1AU/trQ+4JxdM5UFRVfPQS4e+?=
 =?us-ascii?Q?sbnwAC3rCc3p3VXlLy79tQjGb7grs4TV7pPe5ADf8054ARJMPdSTmaCAAFob?=
 =?us-ascii?Q?XGJ8e70LMIMZcIBMYbN+0oJxxoGTavrc3WRla+AQeyEZpH3pDgf0FlHNPaP/?=
 =?us-ascii?Q?NBTaUz5Iv2bzX8E0okwKzOeTH1L0HJu5PEouvrr8POPL4PnBg5T64HgcTh0S?=
 =?us-ascii?Q?0aFnqLbKAueesj28nPHev1h8uM0EYKfcMHF1VbmXyTZccW7xo8DORW8mJBsR?=
X-MS-Exchange-AntiSpam-MessageData-1: j7uV56szECDbj7vXXHrtoD9fneSOkLzjvCA=
X-Exchange-RoutingPolicyChecked:
	LWW0U2xS5vsNTWHpcpirqSP0fElKPr6sXpVGQEq2K8hjBOujFJlXBQIOoO0TvKUrTEEuVvcNoSItk5b3kFgPqhGs83OeOwi3BmoRKz2GasAJXHmMj99ZcveOEI5Sfl1tS6LaZlFefqGgRCZlZkGqUCkwJxeKjybcDfODAb30swkgnpvFpt63RONzWcQUxt/oAEZPi9dPOt7axgxXNeqNx3BlnsypnaV2/S9eOMPmj9jan+H8qJEPx6FfrGOAN+nbP9nzctOIpIeiWEiXkHtRUXHg6+GzJbbQpMWxH0Jm3+srCBPcMXWpE8JfsY+D8sS2LEG8FKGDRn4yhfbVcS4PyQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	9RDpgMEHUOg9un0E8R5FeddQWgRTjBGRe/0koDIXskot6iGNGJPuvuw2svsupcq8JVvyKrVQTq6zEZ+onM5e2K+UI1oPGTkSsBL/aCqEpxW5/ZHpEKaDJ3M3cpSrgvmZjDhClykESXRwv9N9ISotarG/ZWDF9+wkCHGUYFkAlcDvZPCYy3MTxkFExb6oRSTbQZXvTUVj9YBanGFHfJWcHaMhTVQP8nIDIdMmgLqzUQx9J1pYdjWvTsVF5zxMfEj65l8rfS9qCrI16m0roz9ZYkv5qyYwPj9ZSpNaDBTGejRzDed8VoVdaACBT5kQzSjVtv7aFgFQinIl2+L6LX8MM0wFB4HzD5JH0CaBI5aghEHfUkSZXuPYW1jHH9aCuvsc/JoT5jeZa2SzQa+2N0+0ruXM9kzNk22TSTYYMZWaIPe1Zdiq96SnFZbvC+r038MhK0aum8wgDddoir4+ZvV6HKg4BQEm7DlVxHbKk9iV0cF574T71EDhZ2eBTmtDTgV77kmaJg0TOSqZGg6qlxPvqkhY/zyP0+rSmqi4Ud5mc5RxI1abPU3h8yMwGSF9IRqOthHD+6QK3QAfURKkntF3BBZa+fYnV6AhjNXBKSvtsa/1FFjcoqBuMEO3y5kAOw9Z
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f13754d3-711d-4619-aaf9-08df511fc875
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 09:28:25.9831
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1o/kHXC+VCaS7A71ePWXZbiG8KRNmGc5jex3zJ9+w5su1AQHV62rqXKxeVa8IH/8ggB5PSPD4eYrNGHxtDCrSozOBClpBs7ix80/TveIgZE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR04MB9917

Add the blk_ioprio option to the ftrace blk tracer. If it is set, events
with an I/O priority are marked with __BLK_TA_IOPRIO and the I/O priority
is printed as "class,hint,level" after the RWBS column, in the same
format as the block_rq_* tracepoints use.

Mask __BLK_TA_IOPRIO when decoding the action, and when synthesizing v1
records for the 'bin' output, which has no room for the I/O priority.

Reviewed-by: Chaitanya Kulkarni <kch@nvidia.com>
Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
---
 kernel/trace/blktrace.c | 40 +++++++++++++++++++++++++++++++++++++---
 1 file changed, 37 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/blktrace.c b/kernel/trace/blktrace.c
index f1a3407d36c9..c779263d2937 100644
--- a/kernel/trace/blktrace.c
+++ b/kernel/trace/blktrace.c
@@ -49,6 +49,7 @@ static struct tracer_opt blk_tracer_opts[] = {
 	{ TRACER_OPT(blk_cgroup, TRACE_BLK_OPT_CGROUP) },
 	{ TRACER_OPT(blk_cgname, TRACE_BLK_OPT_CGNAME) },
 #endif
+	{ TRACER_OPT(blk_ioprio, TRACE_BLK_OPT_IOPRIO) },
 	{ }
 };
 
@@ -1513,6 +1514,33 @@ static __u64 get_pdu_int(const struct trace_entry *ent, bool has_cg)
 typedef void (blk_log_action_t) (struct trace_iterator *iter, const char *act,
 	bool has_cg);
 
+static const char *ioprio_class_name(u16 class)
+{
+	switch (class) {
+	case IOPRIO_CLASS_NONE:
+		return "none";
+	case IOPRIO_CLASS_RT:
+		return "rt";
+	case IOPRIO_CLASS_BE:
+		return "be";
+	case IOPRIO_CLASS_IDLE:
+		return "idle";
+	default:
+		return "invalid";
+	}
+}
+
+static void blk_log_ioprio(struct trace_seq *s, const struct blk_io_trace2 *t)
+{
+	if (!(t->action & __BLK_TA_IOPRIO))
+		return;
+
+	trace_seq_printf(s, "%s,%u,%u ",
+			 ioprio_class_name(IOPRIO_PRIO_CLASS(t->ioprio)),
+			 IOPRIO_PRIO_HINT(t->ioprio),
+			 IOPRIO_PRIO_LEVEL(t->ioprio));
+}
+
 static void blk_log_action_classic(struct trace_iterator *iter, const char *act,
 	bool has_cg)
 {
@@ -1528,6 +1556,7 @@ static void blk_log_action_classic(struct trace_iterator *iter, const char *act,
 			 "%3d,%-3d %2d %5d.%09lu %5u %2s %3s ",
 			 MAJOR(t->device), MINOR(t->device), iter->cpu,
 			 secs, nsec_rem, iter->ent->pid, act, rwbs);
+	blk_log_ioprio(&iter->seq, t);
 }
 
 static void blk_log_action(struct trace_iterator *iter, const char *act,
@@ -1548,6 +1577,7 @@ static void blk_log_action(struct trace_iterator *iter, const char *act,
 			trace_seq_printf(&iter->seq, "%3d,%-3d %s %2s %3s ",
 				 MAJOR(t->device), MINOR(t->device),
 				 blkcg_name_buf, act, rwbs);
+			blk_log_ioprio(&iter->seq, t);
 		} else {
 			/*
 			 * The cgid portion used to be "INO,GEN".  Userland
@@ -1566,10 +1596,13 @@ static void blk_log_action(struct trace_iterator *iter, const char *act,
 				 "%3d,%-3d %llx,%-llx %2s %3s ",
 				 MAJOR(t->device), MINOR(t->device),
 				 id & U32_MAX, id >> 32, act, rwbs);
+			blk_log_ioprio(&iter->seq, t);
 		}
-	} else
+	} else {
 		trace_seq_printf(&iter->seq, "%3d,%-3d %2s %3s ",
 				 MAJOR(t->device), MINOR(t->device), act, rwbs);
+		blk_log_ioprio(&iter->seq, t);
+	}
 }
 
 static void blk_log_dump_pdu(struct trace_seq *s,
@@ -1762,7 +1795,8 @@ static enum print_line_t print_one_line(struct trace_iterator *iter,
 	bool has_cg;
 
 	t	   = te_blk_io_trace(iter->ent);
-	what	   = (t->action & ((1 << BLK_TC_SHIFT) - 1)) & ~__BLK_TA_CGROUP;
+	what	   = (t->action & ((1 << BLK_TC_SHIFT) - 1)) &
+			~(__BLK_TA_CGROUP | __BLK_TA_IOPRIO);
 	long_act   = !!(tr->trace_flags & TRACE_ITER(VERBOSE));
 	log_action = classic ? &blk_log_action_classic : &blk_log_action;
 	has_cg	   = t->action & __BLK_TA_CGROUP;
@@ -1798,7 +1832,7 @@ static void blk_trace_synthesize_old_trace(struct trace_iterator *iter)
 		.time     = iter->ts,
 		.sector   = t->sector,
 		.bytes    = t->bytes,
-		.action   = lower_32_bits(t->action),
+		.action   = lower_32_bits(t->action) & ~__BLK_TA_IOPRIO,
 		.pid      = t->pid,
 		.device   = t->device,
 		.cpu      = t->cpu,
-- 
2.56.1

