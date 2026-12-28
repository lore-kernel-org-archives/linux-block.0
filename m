Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466949;
	b=wPDc0FX980ResMfr1YhgOaHj525LUaQUvc9brUutFNkG1t3wTnmgtffUkh+AlQ7rPb0W
	 p/wcbMdDYRiAC6MW6vFVrehvDgH0vW2ZU/WMn8TtlR0DghtkSVSL62jmkN0SmWqGagx96
	 BwJ6H05NtM1g+TtdcFNvVsZA6VKZ5qVXhAgSW1yrzRbNfrKz/pAwIV1RIfcf8cTnsV7Nk
	 wjngTKCm7OjoUoOsI3gIEHU+CXAtdLj3jueWtbVMoUpMtSJ3mplApeuXDQSOiJwACkELf
	 hmEVmXE6UfRghkCY6xO9QXkpMdLpFLxXDfulJrmV1Wys5tku+7JlvFwmn+m23nQxnFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466949;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:Sender:
	 X-CM-SenderInfo;
	bh=VWN82QqZXDvDrF/C0BsYDgmwdr9qzC0LlHU4K62g4b0=;
	b=H86g/TUhntJr4oTqhsgvfWgtBo4I69COM0cLJBdoZutAGA14aPTF5jA+ZFag//WYw4ng
	 2MzzlvKK9AR8C6fiM4oDDeDq6TmZK6yddaqGtk3MVvkLdpOyVslfchXwKu5jgH2uc5cMq
	 9kpyop+tD07D5j0JYR6MPxlWVNA03Hs2RhK9nnZa5xJVZNC8v0Jgj6Uf7t20f8EQJ00Ec
	 gWfJxQ+dxxMNpXeh8HIjL9aywKyfMpppHqu0aMEh6SFRGIy0HBgLdW9qe77QnNaR6GtjV
	 9fa5M/Kg+2dAPLwFgNQsmYDaxedJS8eRcHwaQ7X1+P9CBsimjsBzStbzbaVf0WleK6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=huawei.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43669606A697
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 14:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43669606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jydVc52prz1rrTs
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 22:08:56 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id F2B624056B
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 22:08:58 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.85.155])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgBnT5Z3bTJrlhh2Cw--.51559S10;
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
Subject: [PATCH v2 6/7] nbd: don't touch a device while a netlink connect sets it up
Date: Mon, 28 Dec 2026 21:57:39 +0800
Message-ID: <20261228135740.2532786-7-yangerkun@huawei.com>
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
X-CM-TRANSID:cCh0CgBnT5Z3bTJrlhh2Cw--.51559S10
X-Coremail-Antispam: 1UD129KBjvJXoW3Gry3WrW8uFyrJr4kZF1DJrb_yoWxJw13pF
	48AFZ5Kr1DKr4furs2ya4xWr15Awn7u3WfArWUJF9Ykr93AryakrWkKFyfAwn7JrZ7CFyY
	vFWrW3Wvka4xKw7anT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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

nbd_genl_connect() publishes a device in nbd_index_idr and only then
takes nbd->config_lock and allocates config, so the device looks idle
to every other operation during that window. With parallel_ops enabled
in a later patch, a second genetlink command can reach the window and
go wrong.

NBD_CMD_CONNECT with index == -1 can take the device from
nbd_find_get_unused(), which only checks nbd->config_refs and
NBD_DESTROY_ON_DISCONNECT, and then the creator fails with -EBUSY. For
the same index, connect, reconfigure or disconnect can see nbd->refs ==
0 while nbd_dev_add() is still running and report that the device is
going down. Reconfigure and disconnect take a config reference before
blocking on nbd->config_lock. If the connect then fails,
nbd_config_put() does not tear the config down, so NBD_RT_BOUND and
nbd->pid stay set, and the reconfigure reconfigures a setup that never
completed. Besides, they take the reference after dropping
nbd_index_mutex, so one that is already past the lookup can take the
config a connect has just created and tear that setup down, which
nbd_start_device() then reports as -ESHUTDOWN. Two connects can also
both take a reference on the same idle device, so one of them inherits
NBD_DESTROY_ON_DISCONNECT together with a base reference that the other
one already dropped.

A netlink connect already marks the device it is setting up with
NBD_SETUP_PENDING, and nbd_open() leaves it alone. Make other operations
respect the bit as well: nbd_find_get_unused() skips a device that is
being set up, and an explicit index connect, NBD_CMD_DISCONNECT and
NBD_CMD_RECONFIGURE return -EBUSY while the bit is set. NBD_CMD_STATUS
does not report such a device.

NBD_CMD_DISCONNECT and NBD_CMD_RECONFIGURE take their config reference
under nbd_index_mutex together with the NBD_SETUP_PENDING check, so an
operation that got in before the connect set the bit can neither tear
down nor pin the config of a connect that is setting the device up.

Signed-off-by: Yang Erkun <yangerkun@huawei.com>
---
 drivers/block/nbd.c | 50 +++++++++++++++++++++++++++++++++++++--------
 1 file changed, 42 insertions(+), 8 deletions(-)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index dcca1adc9cae..626de94f9ac5 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -2085,7 +2085,8 @@ static struct nbd_device *nbd_find_get_unused(void)
 
 	idr_for_each_entry(&nbd_index_idr, nbd, id) {
 		if (refcount_read(&nbd->config_refs) ||
-		    test_bit(NBD_DESTROY_ON_DISCONNECT, &nbd->flags))
+		    test_bit(NBD_DESTROY_ON_DISCONNECT, &nbd->flags) ||
+		    test_bit(NBD_SETUP_PENDING, &nbd->flags))
 			continue;
 		if (!refcount_inc_not_zero(&nbd->refs))
 			continue;
@@ -2238,6 +2239,12 @@ static int nbd_genl_connect(struct sk_buff *skb, struct genl_info *info)
 	} else {
 		nbd = idr_find(&nbd_index_idr, index);
 		if (nbd) {
+			if (test_bit(NBD_SETUP_PENDING, &nbd->flags)) {
+				mutex_unlock(&nbd_index_mutex);
+				pr_err("device at index %d is being set up\n",
+					index);
+				return -EBUSY;
+			}
 			if (refcount_read(&nbd->config_refs)) {
 				mutex_unlock(&nbd_index_mutex);
 				pr_err("nbd%d already in use\n", index);
@@ -2407,14 +2414,28 @@ static int nbd_genl_disconnect(struct sk_buff *skb, struct genl_info *info)
 		pr_err("couldn't find device at index %d\n", index);
 		return -EINVAL;
 	}
+	if (test_bit(NBD_SETUP_PENDING, &nbd->flags)) {
+		mutex_unlock(&nbd_index_mutex);
+		pr_err("device at index %d is being set up\n", index);
+		return -EBUSY;
+	}
 	if (!refcount_inc_not_zero(&nbd->refs)) {
 		mutex_unlock(&nbd_index_mutex);
 		pr_err("device at index %d is going down\n", index);
 		return -EINVAL;
 	}
-	mutex_unlock(&nbd_index_mutex);
-	if (!refcount_inc_not_zero(&nbd->config_refs))
+	/*
+	 * Take the config reference together with the NBD_SETUP_PENDING
+	 * check above.  A connect that starts setting the device up after we
+	 * drop nbd_index_mutex would see a zero config_refs and create its
+	 * own config, and we would then tear that one down while it is still
+	 * being started.
+	 */
+	if (!refcount_inc_not_zero(&nbd->config_refs)) {
+		mutex_unlock(&nbd_index_mutex);
 		goto put_nbd;
+	}
+	mutex_unlock(&nbd_index_mutex);
 	nbd_disconnect_and_put(nbd);
 	nbd_config_put(nbd);
 put_nbd:
@@ -2445,14 +2466,25 @@ static int nbd_genl_reconfigure(struct sk_buff *skb, struct genl_info *info)
 		pr_err("couldn't find a device at index %d\n", index);
 		return -EINVAL;
 	}
+	if (test_bit(NBD_SETUP_PENDING, &nbd->flags)) {
+		mutex_unlock(&nbd_index_mutex);
+		pr_err("device at index %d is being set up\n", index);
+		return -EBUSY;
+	}
 	if (!refcount_inc_not_zero(&nbd->refs)) {
 		mutex_unlock(&nbd_index_mutex);
 		pr_err("device at index %d is going down\n", index);
 		return -EINVAL;
 	}
+	/*
+	 * Take the config reference together with the NBD_SETUP_PENDING
+	 * check above, so that a connect cannot start setting the device up
+	 * and create a config that we then reconfigure, or that we keep
+	 * alive if that setup fails.
+	 */
+	config = nbd_get_config_unlocked(nbd);
 	mutex_unlock(&nbd_index_mutex);
 
-	config = nbd_get_config_unlocked(nbd);
 	if (!config) {
 		dev_err(nbd_to_dev(nbd),
 			"not configured, cannot reconfigure\n");
@@ -2583,11 +2615,13 @@ static int populate_nbd_status(struct nbd_device *nbd, struct sk_buff *reply)
 	/*
 	 * nbd_dev_add() inserts the device into the idr before it is fully
 	 * initialised and only publishes it (sets nbd->refs) after
-	 * add_disk(); skip a device that is not published yet or is already
-	 * going away, so that the walk never reports a device that
-	 * nbd_total_devices does not account for.
+	 * add_disk(); skip a device that is not published yet, that is still
+	 * being set up by a connect, or that is already going away, so that
+	 * the walk never reports a device that nbd_total_devices does not
+	 * account for.
 	 */
-	if (!refcount_read(&nbd->refs))
+	if (!refcount_read(&nbd->refs) ||
+	    test_bit(NBD_SETUP_PENDING, &nbd->flags))
 		return 0;
 
 	/* This is a little racey, but for status it's ok.  The
-- 
2.43.0

