Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466946;
	b=K15wh15QGwoN3TAOV/ieldV0mOgQS6kPsgAZmeYTIGuXwlNKJMLNhzzVrt836vNpzNGe
	 QM7+58YLoddjwAK9RobTSP6haB+DuLBbTrx1upiuHtJYIA4i7Gm7/Yq57pqutCrYhCYl+
	 ujQtp7soJbERiKTQFcSKPIv3P+ri8+/qD456IqPMCna7KSFrvjCl2hghakexHju5Di12U
	 iWhOBO8Kkt1BK904Tn60Mqkpd+cW3mSIah9KbAjzOpDhIPz4SOAidIbHa8aYrtMPP8zOR
	 ieGdznB3J4ceO28hECVzZYsf2MnOnWv0oxcWUDrtXRvOWXtIgW7CLnZj8UfYc7vtKRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466946;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:Sender:
	 X-CM-SenderInfo;
	bh=caW251E2d7eXPXt7UrsDzAX1VPkJP42OB6H32blUcIM=;
	b=JZHfQaufraEfL88xLNDVt3vvnlmQh8OMuRlKk056qVp/2mFtGZGtYP0gVjbVzOgJIPw3
	 drVj4N7dVrwX/P14N7M3nal4XCjEwMacPynsCMhspHeNAaI6pG9M2VI4PdsPZXyE4EB0k
	 O4Wpgh3uwOMj+/XaBfnealt1xhIrEdXw1LF8Pe67GS4dFqkeNQwW9xGNr8pHWTHb97pbU
	 QHXLicnVMNCVbu1Jz6v00zh3TWDLB1XcBkYNWilQFTfXKJrH8WJeOmAE350p94GZvkAHj
	 HXFAWtLqRXezdc633DlWZ6zOFI98cTCewziBhfZMwam+/9kYYv7R827x5f4CfliPZFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=huawei.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.99
Received: from dggmsgout11.his.huawei.com (dggmsgout11.his.huawei.com [124.71.93.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88804606A31F
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 14:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88804606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jydVb196lz1c1Z6
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 22:08:55 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id B996E40577
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 22:08:58 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.85.155])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgBnT5Z3bTJrlhh2Cw--.51559S7;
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
Subject: [PATCH v2 3/7] nbd: validate the backend identifier under config_lock
Date: Mon, 28 Dec 2026 21:57:36 +0800
Message-ID: <20261228135740.2532786-4-yangerkun@huawei.com>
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
X-CM-TRANSID:cCh0CgBnT5Z3bTJrlhh2Cw--.51559S7
X-Coremail-Antispam: 1UD129KBjvJXoWxCF18Wry7Ar17Cw1kuF45Wrg_yoW5Cr4rpF
	WxGFy7Gry8GF1rWFsYq347uF15Kan7AFWkWa93A3Wfury3Ary7Zr97KF1S9FZ5Gr97Jr17
	Ca4F93W0k3ZrCFDanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmlb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUWw
	A2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	W8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMc
	Ij6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_
	Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI
	0_GFv_Wryl42xK82IYc2Ij64vIr41l42xK82IY64kExVAvwVAq07x20xyl4I8I3I0E4IkC
	6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWw
	C2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_
	Xr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7xG6r
	1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4U
	JbIYCTnIWIevJa73UjIFyTuYvjxUxUDGDUUUU
Sender: yangerkun@huaweicloud.com
X-CM-SenderInfo: 51dqwvhunx0q5kxd4v5lfo033gof0z/

nbd_genl_reconfigure() reads nbd->backend with only nbd_index_mutex
held, while nbd_config_put() frees it under config_lock.  A teardown
running concurrently triggers:

BUG: kernel NULL pointer dereference, address: 0000000000000000
 #PF: supervisor read access in kernel mode
 #PF: error_code(0x0000) - not-present page
Oops: Oops: 0000 [#1] SMP KASAN NOPTI
CPU: 0 UID: 0 PID: 819 Comm: a.out Not tainted 7.3.0-dirty #11 PREEMPT(lazy)
RIP: 0010:strlen+0x4/0x30
...
Call Trace:
 nla_strcmp+0x20/0x100
 nbd_genl_reconfigure+0x1f7/0xd00 [nbd]
 genl_family_rcv_msg_doit+0x1e5/0x2c0
 genl_family_rcv_msg+0x35f/0x5b0
 genl_rcv_msg+0xa3/0x130
 netlink_rcv_skb+0x12a/0x390
 genl_rcv+0x28/0x40
 netlink_unicast+0x7b2/0xb30
 netlink_sendmsg+0x6fe/0xb90
 __sys_sendto+0x325/0x380
 __x64_sys_sendto+0xe0/0x1c0
 do_syscall_64+0xc1/0x5e0
 entry_SYSCALL_64_after_hwframe+0x76/0x7e

Validate the identifier after taking config_lock and a config
reference.  A device that still has a backend identifier but is no
longer bound, for example because it was disconnected while the block
device stayed open, now reports "not configured" instead of a backend
mismatch.

Fixes: 6497ef8df568 ("nbd: provide a way for userspace processes to identify device backends")
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Signed-off-by: Yang Erkun <yangerkun@huawei.com>
---
 drivers/block/nbd.c | 32 ++++++++++++++++----------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index b5c0fd49cf1f..1c7b6bbbaf13 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -2439,22 +2439,6 @@ static int nbd_genl_reconfigure(struct sk_buff *skb, struct genl_info *info)
 		pr_err("couldn't find a device at index %d\n", index);
 		return -EINVAL;
 	}
-	if (nbd->backend) {
-		if (info->attrs[NBD_ATTR_BACKEND_IDENTIFIER]) {
-			if (nla_strcmp(info->attrs[NBD_ATTR_BACKEND_IDENTIFIER],
-				       nbd->backend)) {
-				mutex_unlock(&nbd_index_mutex);
-				dev_err(nbd_to_dev(nbd),
-					"backend image doesn't match with %s\n",
-					nbd->backend);
-				return -EINVAL;
-			}
-		} else {
-			mutex_unlock(&nbd_index_mutex);
-			dev_err(nbd_to_dev(nbd), "must specify backend\n");
-			return -EINVAL;
-		}
-	}
 	if (!refcount_inc_not_zero(&nbd->refs)) {
 		mutex_unlock(&nbd_index_mutex);
 		pr_err("device at index %d is going down\n", index);
@@ -2479,6 +2463,22 @@ static int nbd_genl_reconfigure(struct sk_buff *skb, struct genl_info *info)
 		goto out;
 	}
 
+	if (nbd->backend) {
+		if (!info->attrs[NBD_ATTR_BACKEND_IDENTIFIER]) {
+			dev_err(nbd_to_dev(nbd), "must specify backend\n");
+			ret = -EINVAL;
+			goto out;
+		}
+		if (nla_strcmp(info->attrs[NBD_ATTR_BACKEND_IDENTIFIER],
+			       nbd->backend)) {
+			dev_err(nbd_to_dev(nbd),
+				"backend image doesn't match with %s\n",
+				nbd->backend);
+			ret = -EINVAL;
+			goto out;
+		}
+	}
+
 	ret = nbd_genl_size_set(info, nbd);
 	if (ret)
 		goto out;
-- 
2.43.0

