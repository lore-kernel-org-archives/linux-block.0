Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636112;
	b=efppoBSWgalkhnTLG3vYqlDrxDkVd0dgg4ga5uOV2x7l3ZRnqti72KcbZt3KdG1q84V0
	 Mrko3rsUBs1og7hiwRPP5RvcSEw0N5+nbDEuYSc0e+lfFHkEuJyxkxNypcMUNVtekymQN
	 J7P9uvyAaY8q6GLzn7IzSDF2WHvIgY/UpZQCL9OO7lnZQ947YLqtRfSjjIwt7jtZ8UQ1k
	 n1SvC79BCvyQMYm50Xy94QjrUOg7PaF/mpDBBHBv5p9DJ6DUPwNF0BQahRZNIb7Cauzs3
	 ZYiBA+6/nYU63LZccSRIsrCaYUsS2hDsChJM0KD/yQnGVyUXhcfXF770tBcdXHwr/0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636112;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mSvx+c/n7rYuUIsawHeNq6O2CMppqyWAp14KFkvIZpE=;
	b=JX/TUxp14M4jY/JAGP+pvwJO/rWc5vuIwFQCcajFjfRJHeJKpuMiGWrmfjKP1G6BT8bj
	 XAcNBf78rhSLmvLztT3+rBffrzj12lT1bWJBfn5tVDdrRgsUZ8jOCeh7OamYdUSxuf3r/
	 KCcguEB1MkjzYdhehdfaIENZWdG0ie/uHDW4E7nWtY4zWj1QvpWG6Da2WcObxpmQDxlXk
	 HmQshNzcw8AIAHGz7wVZe3HuXnTXHJeiwMeyElx1z/PX68hf8C0YCX47ewEG6Uzzc654k
	 XrZHDznRO6sKVZ0iP3l9kwyyUWR5CuZeCwEzq7EOcYFDWyfvxVRBAC3rikasa+2nMjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="VIhu9d/P";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB3E2606A31D
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 09:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB3E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VIhu9d/P
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B770HQH209563;
	Mon, 7 Dec 2026 09:34:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=mSvx+c/n7rYuUIsaw
	HeNq6O2CMppqyWAp14KFkvIZpE=; b=VIhu9d/P02MuZ5JilIwEn0GspajLu7ZGO
	kNyS/awmsZB1SZPJ2hLlYhUp98qbN0r9Asv2+hW2Zrh4qcrPZiE7MzKXc3Rd3P7b
	yeqKsjxaZXaDDB4Nae1Y5HO/GNqDhe+IuJcejbRdtjqwSeqahKZCCQ66nRrWFJzT
	HBpEYd91/NYiK/Ks1QSSH4irfciA+WeRJEbZhY8PQyjt3q7CCQcSVtBBrfR21Cta
	+guTMIsLA7tMyr+oSrcsOxjJ6NrMEVOhgV7cyOQ9K02jTOjK+xJI8th4y4UZjiIJ
	ZEMWwkN7Fz/KCLmQN1ecJy5ENiAUhdxDShBkWM13GCK/6NL3UYGmg==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7d7rt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 09:34:54 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nFQb2034465;
	Mon, 7 Dec 2026 09:34:54 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcvxpmp4w-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 09:34:54 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B79YqUF17760792
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 09:34:53 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BE23958055;
	Mon,  7 Dec 2026 09:34:52 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 72B4758065;
	Mon,  7 Dec 2026 09:34:48 +0000 (GMT)
Received: from li-a84c74cc-2b13-11b2-a85c-acdd023f0674.bl1-in.ibm.com (unknown [9.123.7.57])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 09:34:48 +0000 (GMT)
From: Nilay Shroff <nilay@linux.ibm.com>
To: axboe@kernel.dk, bvanassche@acm.org, hch@lst.de, kbusch@kernel.org,
        hare@kernel.org, mt4022@columbia.edu, mkhalfella@purestorage.com,
        josef@toxicpanda.com, tom.leiming@gmail.com, gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org, Nilay Shroff <nilay@linux.ibm.com>
Subject: [PATCH v2 3/4] block: add context annotations for tag_list_lock and quiesce_lock
Date: Mon,  7 Dec 2026 15:02:07 +0530
Message-ID: <20261207093421.2548886-9-nilay@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207093421.2548886-6-nilay@linux.ibm.com>
References: <20261207093421.2548886-6-nilay@linux.ibm.com>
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
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX9YHDbZ3JOcEs
 shKTuo91fTTtVA47BRlZSoXy2qEaD56dCMHxDYJgwCCoabCSrQI4cjufIBZDv9Nj9wFQTlxDOKL
 E16Wimdy7BmMEsr/KiE4L+OohZy7X6ZX0JTm5tZrDqhINdX7MnxGDQpYdO7/aW9GynFGo2NmaaG
 pOkJU+eemNZNAlcQs58fitf4YmqkOZuWV2eS8gAKr1tTLABzsQojcL0hjjUILOY5aFGmAYZVz1W
 FSvVVgwi0Q9pxxaWBGPXl/h9+PS6x/2thYQB0vVkVjYbRBf57eVAlSq+bemyhCws+/bo0+NWRU4
 e0lvGcS7Q+M7rif22nqvivSTcpjHtYzHKePu8TExyxOQu37/S4KvAPT8KivWgfTWYdQf4NfhCFe
 3pNo7FC8Jf4V61HuuhdhCr4GKXChu/TQCmWtf2xT8SQcFDGs12x1T+msAngSDYNMLztDwGskRmp
 oreqdXSYPn6cUy500lQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfXwwRm50gEcVGL
 iYZcX2n92f7uMcnostVLta+bBlm7aotwkB0hkKbPEj5sl0L7Hr4G8dvO3MMJ3oLTAdjUFFufayc
 2vxh8VJxgTJ0Xx9LgfLBS+J1mA+X4+k=
X-Proofpoint-GUID: lZ4MJIfKhVXeNwAwJ3QWvRW7aCCiqJhy
X-Proofpoint-ORIG-GUID: aAJZJmu-FOntH3MtvI8LXjsdRDUgF-5m
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b167dbf cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=Vi1zz1rjk9gje0WFpJIA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070027

Access to ->tag_list is protected by either tag_list_lock or
quiesce_lock for reads, and by both locks for writes. Annotate
->tag_list with __guarded_by(&tag_list_lock, &quiesce_lock)
to document this locking requirement. However, note that the context
analyzer cannot enforce the requirement to hold both locks
when ->tag_list is passed to list_xxx() APIs. Since these APIs take
&tag_list, the analyzer treats the operation as a read access.

Similarly, all accesses to ->quiesce_depth are protected by
quiesce_lock, so annotate it using __guarded_by(&quiesce_lock).

Additionally, annotate blk_mq_alloc_sched_ctx_batch(),
blk_mq_alloc_sched_res_batch(), blk_mq_update_tag_set_shared(),
blk_mq_del_queue_tag_set(), blk_mq_add_queue_tag_set(), and
__blk_mq_update_nr_hw_queues()  with __must_hold(&tag_list_lock)
to document that tag_list_lock must be held when these functions
are called.

Add lockdep_assert_held() checks to blk_mq_alloc_sched_ctx_batch() and
blk_mq_alloc_sched_res_batch() to verify that tag_list_lock is held at
runtime.

Finally, use context_unsafe() when initializing ->tag_list and
->quiesce_depth in blk_mq_alloc_tag_set(). These fields are lock-
guarded but are initialized before the tag set is published and
accessed by other contexts. This avoids false-positive warnings from
the context analyzer during initialization.

Reviewed-by: Hannes Reinecke <hare@kernel.org>
Signed-off-by: Nilay Shroff <nilay@linux.ibm.com>
---
 block/blk-mq-sched.c   |  2 ++
 block/blk-mq-sched.h   |  6 ++++--
 block/blk-mq.c         | 14 ++++++++++++--
 include/linux/blk-mq.h | 15 +++++++++++----
 4 files changed, 29 insertions(+), 8 deletions(-)

diff --git a/block/blk-mq-sched.c b/block/blk-mq-sched.c
index bf501f772f9c..3f3287d1b541 100644
--- a/block/blk-mq-sched.c
+++ b/block/blk-mq-sched.c
@@ -464,6 +464,7 @@ int blk_mq_alloc_sched_ctx_batch(struct xarray *elv_tbl,
 	struct elv_change_ctx *ctx;
 
 	lockdep_assert_held_write(&set->update_nr_hwq_lock);
+	lockdep_assert_held(&set->tag_list_lock);
 
 	list_for_each_entry(q, &set->tag_list, tag_set_list) {
 		ctx = kzalloc_obj(struct elv_change_ctx);
@@ -551,6 +552,7 @@ int blk_mq_alloc_sched_res_batch(struct xarray *elv_tbl,
 	int ret = -ENOMEM;
 
 	lockdep_assert_held_write(&set->update_nr_hwq_lock);
+	lockdep_assert_held(&set->tag_list_lock);
 
 	list_for_each_entry(q, &set->tag_list, tag_set_list) {
 		/*
diff --git a/block/blk-mq-sched.h b/block/blk-mq-sched.h
index 50e19f5ca90a..5f3583fdfd47 100644
--- a/block/blk-mq-sched.h
+++ b/block/blk-mq-sched.h
@@ -30,9 +30,11 @@ int blk_mq_alloc_sched_res(struct request_queue *q,
 		struct elevator_resources *res,
 		unsigned int nr_hw_queues);
 int blk_mq_alloc_sched_res_batch(struct xarray *elv_tbl,
-		struct blk_mq_tag_set *set, unsigned int nr_hw_queues);
+		struct blk_mq_tag_set *set, unsigned int nr_hw_queues)
+	__must_hold(&set->tag_list_lock);
 int blk_mq_alloc_sched_ctx_batch(struct xarray *elv_tbl,
-		struct blk_mq_tag_set *set);
+		struct blk_mq_tag_set *set)
+	__must_hold(&set->tag_list_lock);
 void blk_mq_free_sched_ctx_batch(struct xarray *elv_tbl);
 void blk_mq_free_sched_tags(struct elevator_tags *et,
 		struct blk_mq_tag_set *set);
diff --git a/block/blk-mq.c b/block/blk-mq.c
index b3d26f0ec1a7..b7c124f7b7bc 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -4331,6 +4331,7 @@ static void queue_set_hctx_shared(struct request_queue *q, bool shared)
 
 static void blk_mq_update_tag_set_shared(struct blk_mq_tag_set *set,
 					 bool shared)
+	__must_hold(&set->tag_list_lock)
 {
 	struct request_queue *q;
 	unsigned int memflags;
@@ -4345,6 +4346,7 @@ static void blk_mq_update_tag_set_shared(struct blk_mq_tag_set *set,
 }
 
 static void blk_mq_del_queue_tag_set(struct request_queue *q)
+	__must_hold(&q->tag_set->tag_list_lock)
 {
 	struct blk_mq_tag_set *set = q->tag_set;
 
@@ -4363,6 +4365,7 @@ static void blk_mq_del_queue_tag_set(struct request_queue *q)
 
 static void blk_mq_add_queue_tag_set(struct blk_mq_tag_set *set,
 				     struct request_queue *q)
+	__must_hold(&set->tag_list_lock)
 {
 	unsigned int i;
 
@@ -4979,9 +4982,15 @@ int blk_mq_alloc_tag_set(struct blk_mq_tag_set *set)
 		goto out_free_mq_map;
 
 	mutex_init(&set->tag_list_lock);
-	INIT_LIST_HEAD(&set->tag_list);
 	spin_lock_init(&set->quiesce_lock);
-	set->quiesce_depth = 0;
+	/*
+	 * Safe to init lock-guarded variables before those are published or
+	 * accessed.
+	 */
+	context_unsafe(
+		INIT_LIST_HEAD(&set->tag_list);
+		set->quiesce_depth = 0;
+	);
 
 	return 0;
 
@@ -5170,6 +5179,7 @@ static int blk_mq_elv_switch_none(struct request_queue *q,
 
 static void __blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set,
 							int nr_hw_queues)
+	__must_hold(&set->tag_list_lock)
 {
 	struct request_queue *q;
 	int prev_nr_hw_queues = set->nr_hw_queues;
diff --git a/include/linux/blk-mq.h b/include/linux/blk-mq.h
index 3c9667854c46..aad5dce8c8ff 100644
--- a/include/linux/blk-mq.h
+++ b/include/linux/blk-mq.h
@@ -520,12 +520,17 @@ enum hctx_type {
  * @shared_tags:
  *		   Shared set of tags. Has @nr_hw_queues elements. If set,
  *		   shared by all @tags.
- * @tag_list_lock: Serializes tag_list accesses.
+ * @tag_list_lock: Serializes tag_list accesses together with @quiesce_lock.
+ *		   Updates to @tag_list must be serialized using @tag_list_lock
+ *		   and @quiesce_lock, while reads  must be serialized using
+ *		   either  @tag_list_lock or @quiesce_lock. See also
+ *		   @quiesce_lock.
  * @tag_list:	   List of the request queues that use this tag set. See also
  *		   request_queue.tag_set_list.
  * @quiesce_lock:  Serializes blk_mq_[un]quiesce_tagset() against each other
  *		   and against a request queue being added to or removed from
- *		   @tag_list.
+ *		   @tag_list. Also serializes access to @quiesce_depth. See also
+ *		   @tag_list_lock.
  * @quiesce_depth: How often blk_mq_quiesce_tagset() has been called without
  *		   blk_mq_unquiesce_tagset().
  * @srcu:	   Use as lock when type of the request queue is blocking
@@ -552,9 +557,11 @@ struct blk_mq_tag_set {
 	struct blk_mq_tags	*shared_tags;
 
 	struct mutex		tag_list_lock;
-	struct list_head	tag_list;
+	struct list_head	tag_list
+		__guarded_by(&tag_list_lock, &quiesce_lock);
 	spinlock_t		quiesce_lock;
-	unsigned int		quiesce_depth;
+	unsigned int		quiesce_depth
+		__guarded_by(&quiesce_lock);
 	struct srcu_struct	*srcu;
 
 	struct rw_semaphore	update_nr_hwq_lock;
-- 
2.53.0

