Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466948;
	b=Bh5S0F2qiIWtec1h8d6uu6amqg13d9C9V6f3nRRBG9fjqd7CMLbfst4NYP8xnaEpHldP
	 Zcl8yEojmfCpcfAw0oJXdt921EBzxG6FPDcxfjxCtUrnz4GyxFFQF/Rv/FKfAT7fP7eQz
	 YfQswKVyKYQVC0waFbcm84/ereAopm5gmfiL0L62K8BtF5zi/8TNBKw0AP2UVgyQSmDYz
	 OuW77saV8Z1DWgQ+m+pkSrLaSjqJReVcwJh+Yo32tU8fdn1B31I04BK7TTfgXGk+inPU3
	 huIlLME2ykyi4HJ8foLyiYZNuHWUe5mQ++YHCGE7nB3UvAzO+dAAQlaXbEYsF/Ec5lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466948;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:Sender:
	 X-CM-SenderInfo;
	bh=tjShY6sxgeMk8JPCjx2b0v78ka5QOis0i32KKpuQvq8=;
	b=SMDXU3lOL6ZnfN3OWbPmSdb2R8pXUSAlMacOe4a1OxFbDbaqNScG82QJGUIMmBsxnKlm
	 JU7K/87i3mbuLhPo652DWp4pxanI54URyZ3V5xhz5gPcYGovndnmH6YvO0/Ctc59F1+Zv
	 WBBxROwIMeg21TQT8MiEo/pzLguGkzGhaVgJtp8SBzZM/ydkAR7P7q0mjRr3O48LnyeoR
	 AzzkVCuBPOier0MwgQ4Ri/2loKHAFAnetGRV4/W726RLbgDIUAsQiT0iBJWbkLnR9MS0F
	 5LK5cte+g7qy8gm+VpufTKD3hCi64wLFc0Wkrg0bK5ygsbMSxQrurzIglFxMBSsbRQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=huawei.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38748606A31F
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 14:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38748606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jydVc5K9Pz1rr4Q
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 22:08:56 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 0B7A240561
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 22:08:59 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.85.155])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgBnT5Z3bTJrlhh2Cw--.51559S11;
	Mon, 28 Dec 2026 22:08:58 +0800 (CST)
From: Yang Erkun <yangerkun@huawei.com>
To: axboe@kernel.dk,
	josef@toxicpanda.com,
	prasanna.kalever@redhat.com,
	yukuai@fygo.io,
	nilay@linux.ibm.com
Cc: linux-block@vger.kernel.org,
	nbd@other.debian.org,
	yangerkun@huawei.com,
	wangkefeng.wang@huawei.com,
	xiujianfeng@huawei.com,
	chengzhihao1@huawei.com,
	yi.zhang@huawei.com,
	houtao1@huawei.com,
	leijitang@huawei.com,
	huawei.libin@huawei.com
Subject: [PATCH v2 7/7] nbd: allow genetlink operations to run in parallel
Date: Mon, 28 Dec 2026 21:57:40 +0800
Message-ID: <20261228135740.2532786-8-yangerkun@huawei.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261228135740.2532786-1-yangerkun@huawei.com>
References: <20261228135740.2532786-1-yangerkun@huawei.com>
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
X-CM-TRANSID:cCh0CgBnT5Z3bTJrlhh2Cw--.51559S11
X-Coremail-Antispam: 1UD129KBjvJXoW7Kw4Uuw4rCr15tw13XFy3twb_yoW8GF1DpF
	WUJFZ7KFWUGFWruF4vva1xWFWjq3WDZryIga4qkw1Y9ry5CrnIqrs5tay8tw18Gr97ZFnF
	yF4UXa4Iya48u37anT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmKb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUAV
	Cq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0
	rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267
	AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E
	14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7
	xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Y
	z7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2
	AFwI0_GFv_Wryl42xK82IYc2Ij64vIr41l42xK82IY64kExVAvwVAq07x20xyl4I8I3I0E
	4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGV
	WUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_
	Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7
	xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j
	6F4UJbIYCTnIWIevJa73UjIFyTuYvjxUxF4iUUUUU
Sender: yangerkun@huaweicloud.com
X-CM-SenderInfo: 51dqwvhunx0q5kxd4v5lfo033gof0z/

Each nbd doit only touches the state of one device, and the global
state (nbd_index_idr and nbd_total_devices) is accessed briefly under
nbd_index_mutex. However, genl_mutex still serializes the whole
genetlink doit path.

The expensive part is teardown: nbd_disconnect_and_put() calls
flush_workqueue() while holding genl_mutex, so one device teardown
blocks every other device for the duration of the flush. The previous
patches make sure no handler relies on genl_mutex for correctness, so
enable parallel_ops now.

A minimal netlink client on an 8-vCPU KVM guest, 32 devices x 10
connect/disconnect cycles, median of 3 runs:

parallel_ops=0: 378 ms
parallel_ops=1: 27 ms

Connect-only and status do not change.

Suggested-by: Xiu Jianfeng <xiujianfeng@huawei.com>
Signed-off-by: Yang Erkun <yangerkun@huawei.com>
---
 drivers/block/nbd.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index 626de94f9ac5..403693418f86 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -2594,6 +2594,7 @@ static struct genl_family nbd_genl_family __ro_after_init = {
 	.hdrsize	= 0,
 	.name		= NBD_GENL_FAMILY_NAME,
 	.version	= NBD_GENL_VERSION,
+	.parallel_ops	= 1,
 	.module		= THIS_MODULE,
 	.small_ops	= nbd_connect_genl_ops,
 	.n_small_ops	= ARRAY_SIZE(nbd_connect_genl_ops),
-- 
2.43.0

