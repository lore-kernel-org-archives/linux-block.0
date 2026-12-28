Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466946;
	b=jUeNqaLz0YdZQjNg1j/lpQjh6jJnJhbTVtx6EuzQQBSKlL7CosPNsS7G7AzLvZGt2I1y
	 YljuHdCvgp0pJeVrOyc4m7NuhOwfrQL2bsTkVne+kCFTilZp+PqEtoYavjM+5YxqEnteo
	 FK6LhAoMG/GDZ07uncTsAwiLWG9yG2fO86qTSwg+vnHsBjE7xzDi53fCDyxzpO790S1Zm
	 qVCfLAyW8T5L9q8dv2M7TxiLP0jfrA/tQu0rosp8YcPpEIMf+ndP9qkj2qSNVZ6+IL4+x
	 1faebNrTV1jkR4uY4kQfRlNeOnUf7jmFdt4QwHkLXPAPQKR/lTtEVksC47UZvA3mmTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466946;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:Sender:
	 X-CM-SenderInfo;
	bh=ZfZNgKpypdDGvjayI8W7nVcRtz5ie/aHT6SbV2C5RVY=;
	b=3RpFKTiiF/uPDa9bzzapy4whXlld6fd8npfgp0prge9ifeOfQ2Z7qWMmZizM9uxn5hZY
	 slpgYRdPEgGJezAVs7w7lYJj8I/BCWaQVgJDjGYXjCYoUkJwxlgicf7HhOaf3TPyZ36gN
	 wHgC+Mf9pslgUDJURqRx1/z+KNp/MgI15W8DB5Y4jcRGWYrtCjK1SvopHfxXMocfaNZ7T
	 2PblVIWAgojx8vLPpUPFxEvU1rdeNKy7hXDzHwxsPso0KZ2CpLKL8aGZpSkN+AuV4+M9I
	 UzcEI6XLdpxAuHq2w0EKb0NFPUsof0boei5D7ZJEfmsOpqXK9lnGJkSgfjXMyKBwYvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=huawei.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 970E7606A684
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 14:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 970E7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jydVc2zdgz1ykb
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 22:08:56 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 91304406E2
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 22:08:58 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.85.155])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgBnT5Z3bTJrlhh2Cw--.51559S5;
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
Subject: [PATCH v2 1/7] nbd: drop the dead NULL check in nbd_open()
Date: Mon, 28 Dec 2026 21:57:34 +0800
Message-ID: <20261228135740.2532786-2-yangerkun@huawei.com>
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
X-CM-TRANSID:cCh0CgBnT5Z3bTJrlhh2Cw--.51559S5
X-Coremail-Antispam: 1UD129KBjvdXoW7JrWxZw4DAw13WFy7KrWxZwb_yoWDKrc_C3
	45uw1fXr4rCF9xAr17KFn8ZryjyF1fXFs5ZF1SqF9xZasxWas3AFWUAry7A3WDWFZrGFyY
	yrn8Zr4jvFs7ujkaLaAFLSUrUUUUbb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUb9kYFVCjjxCrM7AC8VAFwI0_Wr0E3s1l1xkIjI8I6I8E6xAIw20E
	Y4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7IE14v26r18M2
	8IrcIa0xkI8VCY1x0267AKxVW8JVW5JwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK
	021l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r
	4UJVWxJr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx
	0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWU
	JVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxV
	W8ZVWrXwCF04k20xvY0x0EwIxGrwCF04k20xvEw4C26cxK6c8Ij28IcwCFx2IqxVCFs4IE
	7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI
	8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUCVW8
	JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJV
	WUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUv
	cSsGvfC2KfnxnUUI43ZEXa7IU0G-e5UUUUU==
Sender: yangerkun@huaweicloud.com
X-CM-SenderInfo: 51dqwvhunx0q5kxd4v5lfo033gof0z/

nbd_open() checks disk->private_data for NULL, but this check is dead
now. disk->private_data is set in nbd_dev_add() before add_disk(), and
nothing clears it. The check used to catch the NULL stored by
nbd_dev_remove() before put_disk(). Commit 4af5f2e03013 ("nbd: use
blk_mq_alloc_disk and blk_cleanup_disk") replaced that cleanup and no
longer clears private_data, and commit 327462725b0f ("nbd: fix uaf in
nbd_open") moved the free into ->free_disk(). So remove the dead check.

No functional change.

Signed-off-by: Yang Erkun <yangerkun@huawei.com>
---
 drivers/block/nbd.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index 3d000a3d1f38..a58e6b92a775 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -1768,10 +1768,6 @@ static int nbd_open(struct gendisk *disk, blk_mode_t mode)
 
 	mutex_lock(&nbd_index_mutex);
 	nbd = disk->private_data;
-	if (!nbd) {
-		ret = -ENXIO;
-		goto out;
-	}
 	if (!refcount_inc_not_zero(&nbd->refs)) {
 		ret = -ENXIO;
 		goto out;
-- 
2.43.0

