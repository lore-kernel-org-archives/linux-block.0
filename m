Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798433686;
	b=Horo4Tdst5/tcikxRWMbmbhZK53t4qwTCchp61jGZiU3GDxG2JAwhvUbA/PzOA5x/hK2
	 C+PxDSjl8R4Qnytkt6EhSEEb56YqANzFSupILKZCWx25POd/CRhSW1PkFu3DaZAw+RRiZ
	 nokgF1tMSTA7RXySJzmyuCalGJ/4HtiJAMvjhvbZjwPQi9yMY9G6CCGXsutE4WI0nXPh9
	 lt7cp2/uCxlClkJCPBcu3KnvUeH1ie4Jpp/ju+zYiKBlMQMn9BsZIOOtdv52jH200wzk5
	 t2xv120Yu525PlKhWOLVof1jyfTcStBZ1Altw1E1YcF+lj1LKbCn9QDoFeJZtKTdnrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798433686;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=M9rCXRcMmCoL5IG7IaEVELlKPa47dlFJV4FwssIrucc=;
	b=xtL3rSrknTUi0+yxaeOMZcyc4FFp0ltBjF7zN6SnHPFrHQnv/AGO++Hm4KLv/QhIH+vc
	 Ad7mJpP+ibpOoO+PlGl8n+FgwdcmJdTK1Kdl2qGUIOAv3IOBKGs1rMbyUqbweKV/uGSfB
	 Tut6BinYVxO6DXt5kbMH9cFi9L6KXBPNSR1FftM+TUpFzC5X5zs7xhL5nU54m31QQMD88
	 BxaTTWXHLPJ0nZUWOsxp+UEEtTZBPmclN+ZXnUN2Ul74qOfrTKrZhmKUu8oecBFjAqZRa
	 PfDeipmnPwoFXKtUcrYMotd63aDnorNxMVdealTP8uPHXEfAw6RCwJdKixG+2wtXBkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qej3KtJz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.59
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011059.outbound.protection.outlook.com [52.101.57.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AE25606A31F;
	Mon, 28 Dec 2026 04:54:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AE25606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qej3KtJz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BXig9iNIL8BFLRNxqXEvyaW81p1s6KMh+x5OM9u/TJi0o+TrNRp8cTfM04EjG00ihWphqVjR9GsCcHCcT9Cb9SwU9tqmNIFZvrKGbBf89gxe9EX8fdAPdcQR/f1MdSzLMVs/0eAxwM0R4b+Ss8Ba7lPGdfpZ+agmDQksUV58bSKBM6U0EjMOi+IsssdW6KL35A3pdI7jb/Jy0hd6EXfyWjU7yFLeh5IrmBGtYTjdgrKuza0GIc0ifAXzpQ5Ic7fb03GyAKqKwqu+IvID7kK8odDWH0vZD05r5CHIXenjWHpO+LI9BJRxpN+bly/awYYakjrHp/V+DV8lHh3YxGEtCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M9rCXRcMmCoL5IG7IaEVELlKPa47dlFJV4FwssIrucc=;
 b=FrHeypYvvJtuxsUY6SeFejQCVL/jV/j+tncC43ex7BFC5RC3NX+2fcXXjqYsrlS0a8wRO2bZDeAEEeScOGQCiLQDH8Ak+fMqYVOY0ghqb/k8p16QwidaGak5y1wWoo1OL/miw6PCABVwHGlvx6j77EtZh7EmZjPx0got5SMAvl50kFsa5yBCOhDoUP3zfX5Jg2N40EU0xGce+e+u8SivfkA4xoz0q/h1Oiyan+9gTkylsIM9dgnrOdCc1cmBmBL6utbA26Q4ASQ5LdR5hra/5qkjg4NnFPxyBrVT5w3X+kCQ/Goi90nKyeYfG/hbyMv2gxwyrxfXTELVaiW7EfB7Tg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.dk smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M9rCXRcMmCoL5IG7IaEVELlKPa47dlFJV4FwssIrucc=;
 b=qej3KtJzHFbVhgtONXmFcbJue7DnUmexhSTgoBS9ExNkR//5NAK4FIWu4E0DFt56lx+DJY/KKzMP7MV4nbQtN1Tdvy+WxNsgS+62brAyOwdkAXu+kWJL5s+KrRKP3PpFxrb2828bZpOIUcku/IyWloV57A9LK5BIeyIKVO+vRv4DRdKaZbvuEMeezU7Z8R07LZc82+u2Cv0FD5gJEEGWYnbzWQRzYjxCSFrxn2qNqIXpTyj3yavpQft96ggNE4k1RiDKzEXTjFqKt74i5P86fn/qO+uxSP2J5ioRMaHm9dgY05+QbHhzYHV8ZAINM/EZK5vB30E3tKA8G33fMcAxtQ==
Received: from BYAPR05CA0100.namprd05.prod.outlook.com (2603:10b6:a03:e0::34)
 by CH1PPF0B4A257F6.namprd12.prod.outlook.com (2603:10b6:61f:fc00::605) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 04:54:40 +0000
Received: from SJ1PEPF000037B6.namprd05.prod.outlook.com
 (2603:10b6:a03:e0:cafe::9d) by BYAPR05CA0100.outlook.office365.com
 (2603:10b6:a03:e0::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Mon, 28
 Dec 2026 04:54:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ1PEPF000037B6.mail.protection.outlook.com (10.167.244.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 04:54:40 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 27 Dec
 2026 20:54:26 -0800
Received: from robelin-Precision-3660.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 27 Dec 2026 20:54:24 -0800
From: Robert Lin <robelin@nvidia.com>
To: Jens Axboe <axboe@kernel.dk>
CC: Robert Lin <robelin@nvidia.com>, Ming Lei <ming.lei@redhat.com>,
	"Christoph Hellwig" <hch@lst.de>, Keith Busch <kbusch@kernel.org>,
	<linux-nvme@lists.infradead.org>, <linux-block@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] blk-mq: Always rebuild the queue map in blk_mq_update_nr_hw_queues()
Date: Mon, 28 Dec 2026 12:54:09 +0800
Message-ID: <20261228045409.117554-1-robelin@nvidia.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261111032154.49207-1-robelin@nvidia.com>
References: <20261111032154.49207-1-robelin@nvidia.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B6:EE_|CH1PPF0B4A257F6:EE_
X-MS-Office365-Filtering-Correlation-Id: 28165699-ba6b-4566-ff47-08df649eae41
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|261223233116899003|376014|36860700016|23010399003|1800799024|11063799006|56012099006|261009223027099003|18002099003|22082099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	zTz+Ixj0Ii5gFVrAXYli7frrvARV5y3DurApd47R8Ns6tNtsxrvd61BK4cyeRY1oa4If/v6uG4yF6hrdj0L1iBvwq1/bC14NqDuSGBPPbtzQEkZ8phYZzIw1TeagSbeSwVG/SSCi1eoZIV9SvBtnN1IKP96NfZpEocwGF65fFPJnQ0BT62NnPGl+xHEpNQI5BKY1a3EXKuXYVdLK5eWQk90rtTuKoyt5Qv0cWeXhCUcCWuCKp0XTwM0LvfGmKPnRkPW3P84RhwTWlKHYkue6F/pah9j32rpS51bYoCquM264LwPF/J39uhmiMqLyAZICTp26skNkw60IBqQSrFkKPaV5PUmNp4i7AgahThgrdsdULIKG9CY4kS2+1gnJR4VFQaXv2P/8BGVF/MF1fk0SlCcMaOZkVZnqnbm1xJzOiPJAujqP5bcIxi8aIXfq7bRiOA744mr5djhnYe1sE8RKbj8sQzWgKMWlIw+NSlzEcA1oX0ahGBpjetUlNfBlAqJIIMZD0Ul+BveF2j/7uQeRBM+0AWbmtxq0BhV/BVxwBtCire6W3RmB9PmXGuktolTQ05GsE0LlZig8p3J9frOVkTkDgN1kylpt2gUM4c1kgiHctHovn7/riegXVYg1Qgx+LO9xdX1A/OZnet6iAovl2+joQlTPcfDT8XyRlzyUlzCdNDcc1lm8jJuBU8Cze2IEA6bS26CJmn4fOmHjPg0pYQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(261223233116899003)(376014)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	/zRpbZlxO2X4G62hJhX4zJnvDtbNPaiveb683xDLzcZsl/5JxwUFqK0OIeKqsjvA/0F4ktWRAKZlgIlZ6CmEE64tiMCiNxcBIWhHdZYsvnPHvkh82FtH08WP5FUYJ4YlAc/rJep8LQUqnROSb2guE2rAKmZnLExt4T8SFwAMj6wfz2eKAXQ4JxuI3Dv4NnCOXVTpT1mC1pKllm9v9j3hWs4JFYwfE0wbRgz1MRQiKrNeNelvYoPORaWHNSqYoGh59Wv5LoYX5vqqBq1eFq7f+jnBUAva3tKWIho7WBf8zs1wtZT797F5BqTrDgGrcjtTuPQtMYQq/Dgm9Um+B50+cUyIJQ2adkJFoPlIda16ITA3rXN/ZxvCZTp9ndv9WxUPWCDisz7ZhApunISrjbH/mTZ9l35orM2MY83IHUNNcKbXeMt7QdkLXCs9tCYulXDz
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 04:54:40.0637
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 28165699-ba6b-4566-ff47-08df649eae41
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037B6.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPF0B4A257F6

Hi Jens, Ming, Christoph, Keith,

Gentle ping on this patch. I have also added linux-nvme and a few more
reviewers, since the affected path is the NVMe controller reset.

In short: __blk_mq_update_nr_hw_queues() returns early when the number
of hardware queues is unchanged, but for NVMe the managed IRQ affinity
is recomputed on every reset, so the CPU -> hctx map can become stale
even though the queue count stays the same. I/O from some CPUs is then
sent to a queue whose interrupt is affine only to offline CPUs, and it
only completes through the I/O timeout (23-30 seconds on my Jetson
Orin).

It can be reproduced without suspend: offline CPU4 and CPU5 shortly
after boot, then write 1 to reset_controller and issue direct reads from
CPU0 and CPU1.

Any comments would be appreciated.

Thanks,
Robert

Original patch:
https://lore.kernel.org/lkml/20261111032154.49207-1-robelin@nvidia.com/
