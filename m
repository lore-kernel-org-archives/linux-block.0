Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466946;
	b=5Iaqt1BBqKzhvQOJQhz73UaUwNXKxcpA2m29U4DdkoLlk9R1kzjBx+muQAv0IwhOz5sj
	 GmRp8H35839cdd8lRN15OFjaCmMcAtVDI2X+ylKKqVGKfpqtyDdE/579P3Xx4zsLDZTjy
	 QgybNhl4wCJxbROKqOE8dHOlSC/KB1F+yUYSRkMTrhILkywXX/FAIzJS1KTLWGYMg4/sX
	 iM+sE4P5JOGdz6JvaN60XwHJvq4fpM025c07LDMXraCXlmMUtv2g3XbMdxlwMmgNbvAw9
	 voFn6eR778LiDItiEijOH/ZgajEowYOkCw3y3nyogoyOuWgy6vsr4D6OedHj57IgjfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466946;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:Sender:
	 X-CM-SenderInfo;
	bh=X2pOhvqNn17rmLLCrXehzLhVtG7qhOqJKVeNRL8BZWY=;
	b=SvFEYnbY8aXqCDcwfaZfXWVkqcWoB8xAR58U3AfsPrzRkjaIRN1yKj7nh4o6a6r+IMN0
	 mH97f69cwctPWj2o1D/iPNlKjusfzFAuLLCA/65hX9FMh/0QK4N2pdxUb9U/S41dwtGwz
	 ByaqBdRWynFs1/EupqJL5FKcnwxWaCBf0TareVpew6szGY/Lnc3LjnrB5GEkPnKorubW6
	 b/npwREKDooio1ejPEOeEtlxY1DpyxCF0avWLC6I2eYeTPUz1Sb9CXopOJOGJhcuP5Yfk
	 nTKZfGuz1/pXhXbM+3B0rTWjNwusuCbUuCg1bSDiGGaWExFpwA+u5L9nYo15FFApLJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=huawei.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9705C606A683
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 14:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9705C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jydVc5DWWz20ZT
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 22:08:56 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id DD4694056E
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 22:08:58 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.85.155])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgBnT5Z3bTJrlhh2Cw--.51559S9;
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
Subject: [PATCH v2 5/7] nbd: publish devices atomically
Date: Mon, 28 Dec 2026 21:57:38 +0800
Message-ID: <20261228135740.2532786-6-yangerkun@huawei.com>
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
X-CM-TRANSID:cCh0CgBnT5Z3bTJrlhh2Cw--.51559S9
X-Coremail-Antispam: 1UD129KBjvJXoWxJryUWr43KryUWF1DZFy3twb_yoW8trWxpF
	W5tFW7Kry8C3yfGF48A3Z8WF15Jw4vyayrGrWUJ3429rZ3Cr9xK34rtFy5t3ZrJrZ5AFWk
	tFW7Z3yvka1DJ3DanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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

nbd_dev_add() inserts the device into nbd_index_idr as soon as it has
an index, but sets nbd->refs and nbd_total_devices only after add_disk(),
the latter without nbd_index_mutex. With parallel_ops enabled in a later
patch, a status walk can then report the half-initialized device while
nbd_total_devices does not account for it yet, and overflow the reply
(-EMSGSIZE).

Set nbd->refs and nbd_total_devices together under nbd_index_mutex, and
skip devices with a zero refcount in populate_nbd_status().  Then
nbd_total_devices is an upper bound on the devices status reports, and a
reply sized from it can't overflow.

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Signed-off-by: Yang Erkun <yangerkun@huawei.com>
---
 drivers/block/nbd.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index bcefbf9ab6d7..dcca1adc9cae 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -2049,10 +2049,15 @@ static struct nbd_device *nbd_dev_add(int index, unsigned int refs,
 		goto out_free_work;
 
 	/*
-	 * Now publish the device.
+	 * Now publish the device.  nbd->refs and nbd_total_devices are
+	 * updated together under nbd_index_mutex, so a concurrent idr
+	 * lookup either sees a fully initialised device or one that it has
+	 * to skip because its refcount is still zero.
 	 */
+	mutex_lock(&nbd_index_mutex);
 	refcount_set(&nbd->refs, refs);
 	nbd_total_devices++;
+	mutex_unlock(&nbd_index_mutex);
 	return nbd;
 
 out_free_work:
@@ -2575,6 +2580,16 @@ static int populate_nbd_status(struct nbd_device *nbd, struct sk_buff *reply)
 	u8 connected = 0;
 	int ret;
 
+	/*
+	 * nbd_dev_add() inserts the device into the idr before it is fully
+	 * initialised and only publishes it (sets nbd->refs) after
+	 * add_disk(); skip a device that is not published yet or is already
+	 * going away, so that the walk never reports a device that
+	 * nbd_total_devices does not account for.
+	 */
+	if (!refcount_read(&nbd->refs))
+		return 0;
+
 	/* This is a little racey, but for status it's ok.  The
 	 * reason we don't take a ref here is because we can't
 	 * take a ref in the index == -1 case as we would need
-- 
2.43.0

