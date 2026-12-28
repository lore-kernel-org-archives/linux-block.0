Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466946;
	b=SoKzDNTtYMcPbJzYYZLEbpsUtTxznIjCEtwSmfjpsyQtmS8pRk89AClMKb+AHEm3woQk
	 7DxdOCfJcu+mIRhiIDBUuJrXxzGi0sN7yI0OaGWqhU6norALs3eruUR2nRm3cgz7VealU
	 6Ct2VtCFS1Tn5nitHsAcL+WiZaAiZhM7km5zwH6MHtlePTg7bPmOdpQdkudhlCXOfmag6
	 jaJC4wxr+JEA3d8u42NPVNkqyvUf6zqyE+SULphT3oiRHycBTg+pCuq0gEYfcw0ZV44m3
	 CGViZx1U2eGLe3KuzmBtJy1/cDchNsSslHjFdi+Lq6OAGAj19gVw8i8P31Rc7Kb67qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466946;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:Sender:
	 X-CM-SenderInfo;
	bh=6qAvYI1pgGPjuA9dOOd4t8Jaq1f4Ks7BMolRJFsdTUo=;
	b=h+r/T+5nAQktYmgCJy//50eVXIsUWRJq7dPe8wVbJS3jc6auUBbQjSsYAsuNEUZw1ABM
	 ACcQpR3dSB6cc35+iAkqQXe1WBcnrC83fw1nwWQ/ZUppj51Fja9qinDm6h5Sjv3IAreja
	 Zq7/QYUi5PRMe7a3c4YWDQuz19F42LiiGWui+tEo7mmXzNnvE/J+9Wwo1arO765IZXphs
	 AukTmI3pTlGDlY6/pduIJ3JL9kXRYexW+X752s22kLKK1KvmyiU8cDOMjIaFF1aggkSCn
	 t3PV9AhoOAJjodg7PhFd9HV4zOy9YoBo4vVM/F1Bn6M9Ojv66HesaUPARyi+JUhV8Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=huawei.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.99
Received: from dggmsgout11.his.huawei.com (dggmsgout11.his.huawei.com [124.71.93.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAF3606A682
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 14:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAAF3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jydVb1bVsz1c0yl
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 22:08:55 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id C86C440573
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 22:08:58 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.85.155])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgBnT5Z3bTJrlhh2Cw--.51559S8;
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
Subject: [PATCH v2 4/7] nbd: decrement nbd_total_devices when a device is removed
Date: Mon, 28 Dec 2026 21:57:37 +0800
Message-ID: <20261228135740.2532786-5-yangerkun@huawei.com>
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
X-CM-TRANSID:cCh0CgBnT5Z3bTJrlhh2Cw--.51559S8
X-Coremail-Antispam: 1UD129KBjvdXoW7Xr47XrW7Cw1ftw4xGr43trb_yoWDXrg_Cw
	17CF4kurWvkF45Cr4ayFWfZry0y3WIga1F9F1aqFZ3X347XFn3JanFvr9av348WFZrC3Zx
	Z345WrWvyr4xWjkaLaAFLSUrUUUUbb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbBkYFVCjjxCrM7AC8VAFwI0_Wr0E3s1l1xkIjI8I6I8E6xAIw20E
	Y4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7IE14v26r126s
	0DM28IrcIa0xkI8VCY1x0267AKxVW5JVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xG
	Y2AK021l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14
	v26r4UJVWxJr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAF
	wI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2
	WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkE
	bVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7
	AKxVW8ZVWrXwCF04k20xvY0x0EwIxGrwCF04k20xvEw4C26cxK6c8Ij28IcwCFx2IqxVCF
	s4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r
	1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVW8
	JVW5JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr1j6F4UJwCI42IY6xAIw20EY4v20xvaj4
	0_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_
	Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07j7CztUUUUU=
Sender: yangerkun@huaweicloud.com
X-CM-SenderInfo: 51dqwvhunx0q5kxd4v5lfo033gof0z/

nbd_total_devices is incremented in nbd_dev_add() but never decremented,
so it ends up larger than the number of devices left in nbd_index_idr.
nbd_genl_status() sizes the reply from it, so status allocates for
devices that no longer exist.

Decrement it in nbd_dev_remove() under nbd_index_mutex.

Fixes: 47d902b90a32 ("nbd: add a status netlink command")
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Signed-off-by: Yang Erkun <yangerkun@huawei.com>
---
 drivers/block/nbd.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index 1c7b6bbbaf13..bcefbf9ab6d7 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -277,6 +277,7 @@ static void nbd_dev_remove(struct nbd_device *nbd)
 	 */
 	mutex_lock(&nbd_index_mutex);
 	idr_remove(&nbd_index_idr, nbd->index);
+	nbd_total_devices--;
 	mutex_unlock(&nbd_index_mutex);
 	destroy_workqueue(nbd->recv_workq);
 	put_disk(disk);
-- 
2.43.0

