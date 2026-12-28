Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466948;
	b=zs15SE5kqMBylkTWDLDV5pjL5OhVctkMlpVkgdVjQObwthjLbP3bcxpRs+KXnG4hS+qK
	 aK7T4p0l3UUEv9Od35bp1hGb0zZYOLieJqmHl5j8+FW00q0OSKrZGiebx2fJajPDah+lq
	 5CD9E2aVfCJp08KHxTizJQB1YUN0LKLCJEOX69rv8/es+w0vSG8i0HvoDc8ZpW+hzLw70
	 4NMFbirDTjTEpOUTQ6iE2/mKVi0F6i4heFRlKY1ex3gto+3Qk1nkj/BO2ug6lp1C+O9wu
	 52JQJzsTuVlTS+RlCOZTDU8JQHjnQikIU7AFGCnmPp0aXnc5utpJnN8AfmuHK4FYdDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466948;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:Sender:
	 X-CM-SenderInfo;
	bh=jB9+E0vqhYZF8LAzg/DBk0vHDfMN5GctBEa5/iQ5EgM=;
	b=QhqdOP4Yqcv0vGlbHa+Bk5VLDzSS5hyYk+iRpMSCHxYPWrjkDfyqUG6nmu2uPQxxgX9d
	 lsDU0cuwipeXmI3dXrCbzsxNgW+zsGnYEy/cYVqlAGqLdOgdySKpl2ARIxHI/ferwtX4B
	 dExzkY7GRG2uHokBtC3tpB8qY5JdUZFHjWjND0E0p0Db1RkI/XdQvG1Nd93oyD2IMpaFb
	 qy3JEEStwVKIMc5DTRY8QHhQKH8a1jwQLnv+6kt1hznycTucovWRjHqQFV9OSQbu9ni1l
	 l1kr0rg26f4nUYepWG4tiQK3u4so3LHJt3Jy61FiRZXs1gHaoyDsg5rJQyKZzBNWk5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=huawei.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38815606A696
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 14:09:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38815606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jydVc2lHtz1rqCj
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 22:08:56 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id A831F406F2
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 22:08:58 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.85.155])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgBnT5Z3bTJrlhh2Cw--.51559S6;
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
Subject: [PATCH v2 2/7] nbd: don't open a device while a netlink connect sets it up
Date: Mon, 28 Dec 2026 21:57:35 +0800
Message-ID: <20261228135740.2532786-3-yangerkun@huawei.com>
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
X-CM-TRANSID:cCh0CgBnT5Z3bTJrlhh2Cw--.51559S6
X-Coremail-Antispam: 1UD129KBjvJXoW3AF4DXF4kZw4fCF4kur4rXwb_yoWxtr1UpF
	4jkFZ5KFZrJr1fuF4DAa48Wr1Ykwn7AFn3GrW7Ja9Ykr93AryakrWkK34SyF1UGr97AFWY
	yFW5Wa1IkayxtrDanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmlb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUXw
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
	JbIYCTnIWIevJa73UjIFyTuYvjxUx5l8UUUUU
Sender: yangerkun@huaweicloud.com
X-CM-SenderInfo: 51dqwvhunx0q5kxd4v5lfo033gof0z/

The ioctl interface opens a device first and configures it afterwards:
nbd_open() allocates nbd->config, and the NBD_SET_SOCK and NBD_DO_IT
ioctls then fill it in. NBD_CMD_CONNECT works the other way round: it
creates the device if needed and configures it in one netlink command,
so the setup has to complete before the block device can be opened. In
fact, nbd_open() should not see the device while it is being set up,
whether or not the setup will succeed.

Nothing enforces this today. nbd_genl_connect() publishes the device in
nbd_index_idr and starts setting nbd->config up before it knows whether
the setup will succeed. An nbd_open() in that window finds the
half-built config and takes a reference to it with
nbd_get_config_unlocked(). If the connect then fails, nbd_config_put()
cannot tear the config down, so NBD_RT_BOUND and nbd->pid stay set and
the device keeps looking configured until the block device is closed.

Make the connect announce that the device is being set up:
NBD_SETUP_PENDING in nbd->flags is set under nbd_index_mutex when the
connect takes the device over (in nbd_dev_add() before the device
becomes visible in nbd_index_idr, in nbd_find_get_unused() and in the
explicit index lookup), and cleared in nbd_genl_connect() once the
connect's own config reference is gone. nbd_open() returns -EBUSY while
the bit is set. Devices pre-created at module load are published
without it, so opening them first and configuring them through the
ioctls keeps working.

A connect for an explicit index rejects a device that is already
configured in the lookup before it takes the device over, so it does
not mark a device that another connect has set up. The config_refs
check under nbd->config_lock is therefore kept only for the index == -1
retry: once the bit is set, no path can create a config on the device,
since nbd_alloc_and_init_config() is only reached from nbd_open(),
which tests the bit, and from other connects, which are either
serialized with the lookup or test the bit as well.

The connect reply is sent after nbd_setup_done(), so userspace cannot
race ahead with an operation that sees the bit still set and fails
with -EBUSY. Also take a temporary nbd reference before
nbd_config_put() and drop it after the reply is sent. When
NBD_DESTROY_ON_DISCONNECT is set, the config reference can be the last
one, and nbd_config_put() would drop it and let the device be freed
before nbd_setup_done() runs.

Fixes: e46c7287b1c2 ("nbd: add a basic netlink interface")
Signed-off-by: Yang Erkun <yangerkun@huawei.com>
---
 drivers/block/nbd.c | 47 ++++++++++++++++++++++++++++++++++-----------
 1 file changed, 36 insertions(+), 11 deletions(-)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index a58e6b92a775..b5c0fd49cf1f 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -89,6 +89,7 @@ struct link_dead_args {
 
 #define NBD_DESTROY_ON_DISCONNECT	0
 #define NBD_DISCONNECT_REQUESTED	1
+#define NBD_SETUP_PENDING		2
 
 struct nbd_config {
 	u32 flags;
@@ -1768,6 +1769,10 @@ static int nbd_open(struct gendisk *disk, blk_mode_t mode)
 
 	mutex_lock(&nbd_index_mutex);
 	nbd = disk->private_data;
+	if (test_bit(NBD_SETUP_PENDING, &nbd->flags)) {
+		ret = -EBUSY;
+		goto out;
+	}
 	if (!refcount_inc_not_zero(&nbd->refs)) {
 		ret = -ENXIO;
 		goto out;
@@ -1959,7 +1964,7 @@ static const struct blk_mq_ops nbd_mq_ops = {
 };
 
 static struct nbd_device *nbd_dev_add(int index, unsigned int refs,
-				       int nr_hw_queues)
+				       int nr_hw_queues, bool setup_pending)
 {
 	struct queue_limits lim = {
 		.max_hw_sectors		= 65536,
@@ -2002,6 +2007,8 @@ static struct nbd_device *nbd_dev_add(int index, unsigned int refs,
 			index = err;
 	}
 	nbd->index = index;
+	if (setup_pending)
+		set_bit(NBD_SETUP_PENDING, &nbd->flags);
 	mutex_unlock(&nbd_index_mutex);
 	if (err < 0)
 		goto out_free_tags;
@@ -2074,13 +2081,22 @@ static struct nbd_device *nbd_find_get_unused(void)
 		if (refcount_read(&nbd->config_refs) ||
 		    test_bit(NBD_DESTROY_ON_DISCONNECT, &nbd->flags))
 			continue;
-		if (refcount_inc_not_zero(&nbd->refs))
-			return nbd;
+		if (!refcount_inc_not_zero(&nbd->refs))
+			continue;
+		set_bit(NBD_SETUP_PENDING, &nbd->flags);
+		return nbd;
 	}
 
 	return NULL;
 }
 
+static void nbd_setup_done(struct nbd_device *nbd)
+{
+	mutex_lock(&nbd_index_mutex);
+	clear_bit(NBD_SETUP_PENDING, &nbd->flags);
+	mutex_unlock(&nbd_index_mutex);
+}
+
 /* Netlink interface. */
 static const struct nla_policy nbd_attr_policy[NBD_ATTR_MAX + 1] = {
 	[NBD_ATTR_INDEX]		=	{ .type = NLA_U32 },
@@ -2216,6 +2232,11 @@ static int nbd_genl_connect(struct sk_buff *skb, struct genl_info *info)
 	} else {
 		nbd = idr_find(&nbd_index_idr, index);
 		if (nbd) {
+			if (refcount_read(&nbd->config_refs)) {
+				mutex_unlock(&nbd_index_mutex);
+				pr_err("nbd%d already in use\n", index);
+				return -EBUSY;
+			}
 			if ((test_bit(NBD_DESTROY_ON_DISCONNECT, &nbd->flags) &&
 			     test_bit(NBD_DISCONNECT_REQUESTED, &nbd->flags)) ||
 			    !refcount_inc_not_zero(&nbd->refs)) {
@@ -2224,6 +2245,7 @@ static int nbd_genl_connect(struct sk_buff *skb, struct genl_info *info)
 					index);
 				return -EINVAL;
 			}
+			set_bit(NBD_SETUP_PENDING, &nbd->flags);
 		}
 	}
 	mutex_unlock(&nbd_index_mutex);
@@ -2233,7 +2255,7 @@ static int nbd_genl_connect(struct sk_buff *skb, struct genl_info *info)
 		if (ret < 0)
 			return ret;
 
-		nbd = nbd_dev_add(index, 2, ret > 0 ? ret : 1);
+		nbd = nbd_dev_add(index, 2, ret > 0 ? ret : 1, true);
 		if (IS_ERR(nbd)) {
 			pr_err("failed to add new device\n");
 			return PTR_ERR(nbd);
@@ -2241,18 +2263,17 @@ static int nbd_genl_connect(struct sk_buff *skb, struct genl_info *info)
 	}
 
 	mutex_lock(&nbd->config_lock);
-	if (refcount_read(&nbd->config_refs)) {
+	if (index == -1 && refcount_read(&nbd->config_refs)) {
 		mutex_unlock(&nbd->config_lock);
+		nbd_setup_done(nbd);
 		nbd_put(nbd);
-		if (index == -1)
-			goto again;
-		pr_err("nbd%d already in use\n", index);
-		return -EBUSY;
+		goto again;
 	}
 
 	ret = nbd_alloc_and_init_config(nbd);
 	if (ret) {
 		mutex_unlock(&nbd->config_lock);
+		nbd_setup_done(nbd);
 		nbd_put(nbd);
 		pr_err("couldn't allocate config\n");
 		return ret;
@@ -2325,13 +2346,17 @@ static int nbd_genl_connect(struct sk_buff *skb, struct genl_info *info)
 	if (!ret) {
 		set_bit(NBD_RT_HAS_CONFIG_REF, &config->runtime_flags);
 		refcount_inc(&nbd->config_refs);
-		nbd_connect_reply(info, nbd->index);
 	}
 	mutex_unlock(&nbd->config_lock);
 
+	refcount_inc(&nbd->refs);
 	nbd_config_put(nbd);
+	nbd_setup_done(nbd);
+	if (!ret)
+		nbd_connect_reply(info, nbd->index);
 	if (put_dev)
 		nbd_put(nbd);
+	nbd_put(nbd);
 	return ret;
 }
 
@@ -2753,7 +2778,7 @@ static int __init nbd_init(void)
 	 * the queue-freezing blk_mq_update_nr_hw_queues() call.
 	 */
 	for (i = 0; i < nbds_max; i++)
-		nbd_dev_add(i, 1, pre_defined_connections);
+		nbd_dev_add(i, 1, pre_defined_connections, false);
 	return 0;
 }
 
-- 
2.43.0

