Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714842;
	b=tStG4V3kOj3a7aeSYJChn3FvgcdcmLyoP7OlJMJs9FBzLaf/D8vi3H6syeDlQQHFw/Id
	 39pc7Zri0lDd8j1AS0njEdpPDsIpCkNSh1AQV4KJt1Krrf1V6pTUmfcMfKMEplvJ7gYfY
	 m8mYxjdlvZArhyloMjqUlTX1stMkuRRIn+iQ4XCLVJdcXxxeMrjDGPIvty+rbjReKRcRR
	 IgDomi4c3QNembY59lTFVxBIK5XPUVUSR7UJXj8ukwxoJgVeJymxfzteLY3h5TEEd3SI/
	 NLuVr3zFx/x0iJC0efQYmjC7495azqlXwIH7tc8ECAnEh3Paq7kEQbxROBiTUVgP6fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714842;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GLFgPZ2XsZdsdeT98Rks9bveZiV1ATPWD/tyTa+YK0A=;
	b=JS18AM69WCqKqmBg4lzN/vFl6s+inNqDxa5ZSiFb3xeyL4U74+sQ/YKWJM8faH+Go4GP
	 TuwXktQDh09UK4THZ3OBCOk6qAyNCp0jNkYxw0j7QJdlqqqL7r98Wnqe7fwQE/uoyYS78
	 047GAZtmQujgm53ldG1RBcuQ7MDmSvWanHPIEOIeudj4zfzUlKWh/yB+D9W1O3mbSXWjF
	 z12ep8BTA9xQTHd4AjkGh6/6ZD74Pu4kz0s62pvHfEYPPbIeDh1sD2hTfMbpiTNIadh2L
	 oU3JYu/XHP2vJj9KcUOzdIPlWiWoGKDw5iPoCZo0Y1kE4rF1j4yfK+tJ/9/2DvZ/U3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SL49rY4o;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8EFB606A32D
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 07:27:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8EFB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SL49rY4o
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUuBu3040137;
	Tue, 8 Dec 2026 07:27:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=GLFgPZ2XsZdsdeT98
	Rks9bveZiV1ATPWD/tyTa+YK0A=; b=SL49rY4oUKv/j/NLrk4jCMkxxhX+vnnRy
	XKJC8NURDkxkLOhOem8nfP1dm48XttuonzolPlpZqy+JLKINPw+FevACG0SpLuFj
	Jybc4FYmltbCIWklTcpphqAVwwm+sFwAUpkiztHL41YEYwHDpa3Jh60kcfFKZ4UV
	Ttlzpv+QKuANxGJY90m402w8HLY7x8qcLFnTk4HSmqgy6kiX2q67xYwvZsCAV4oK
	2SSP6mCh87CvhrPtr6dl8MnYAb/+t8cEq9fu8kdp1Xjy+F5lUjNj1bDatPtL7esP
	SXBpZEBouzFOAgzDvjJwUZV2JwTEaikP48FSgYDbcSw+/1qIztlNg==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3vy9d-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 07:27:11 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8329r63029615;
	Tue, 8 Dec 2026 07:27:10 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxs630-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 07:27:10 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B87R9qW30867984
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 07:27:09 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7686B58246;
	Tue,  8 Dec 2026 07:27:09 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A069158249;
	Tue,  8 Dec 2026 07:27:04 +0000 (GMT)
Received: from li-a84c74cc-2b13-11b2-a85c-acdd023f0674.ibm.com.com (unknown [9.61.22.61])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 07:27:04 +0000 (GMT)
From: Nilay Shroff <nilay@linux.ibm.com>
To: axboe@kernel.dk, bvanassche@acm.org, hch@lst.de, kbusch@kernel.org,
        hare@kernel.org, mt4022@columbia.edu, mkhalfella@purestorage.com,
        josef@toxicpanda.com, tom.leiming@gmail.com, gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org, Nilay Shroff <nilay@linux.ibm.com>
Subject: [PATCH v3 3/4] block: add context annotations for tag_list_lock and quiesce_lock
Date: Tue,  8 Dec 2026 12:56:23 +0530
Message-ID: <20261208072646.3132859-9-nilay@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208072646.3132859-6-nilay@linux.ibm.com>
References: <20261208072646.3132859-6-nilay@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX3PuogIGcS8sL
 /QROSSoBF2NAxCcdKYjf9jFxxz3cEfCJLUXdozxdmt477NWcB63ZI1ipJuxLgyKvDwwX7rAXwoK
 8Jw0TOejbwsZ0xlXqBCPCMDOHBX842H2YTtszo4p8bQUqi7asoF0ZxndSsSqqpJGdQwUGuZKch2
 UzhyIVoJqiz/Rf+Z+37IllcYxu4E2rSUWM8zDRP1jkI//r0IZxySv2Dc0EMAhKY9ovQhBGIiJha
 81mepOioYuXqMo1QrNwyLwWr38a2K5/ZUBF9R8/WFUlO7M4X1Idh/PS7wmYC+gSknvQ3lGZr9P+
 J4pWfhU5XVevHCde+kzbRP2ZHHr9GvJ7N21xDYGJ5JPGQ1qgqYlUYHpRKKztgh0UV6+FEl6hIPF
 1xS2jWNqrnHsDRJ1L1xoxMw+GhMBbVLKZLwZcHgwozL7lIyYDNXCthghSn+Y4hHLIQVEBJevDfB
 gweV/7LlJmwBUcYtzVw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfXwCnL43HCgP2T
 qrHFvH3vKb1ddVcmcVghFdNPHSThP7LP+IKJdyBroZ5A3JQKvUuOM7KFCReY6TAlQgZqDtaxVUl
 gOAPN0iEQ8Vded3ISCasDE2N3bBw0gs=
X-Proofpoint-GUID: rRQbrOOhY-IGEXACXAwicBOUnaheU7MH
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b17b150 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=N54-gffFAAAA:8 a=VnNF1IyMAAAA:8
 a=Vi1zz1rjk9gje0WFpJIA:9
X-Proofpoint-ORIG-GUID: JBzTHMrPMx7cm0-SQiVPI-w-_xzMuoEm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080025

Access to ->tag_list is protected by either tag_list_lock or
quiesce_lock for reads, and by both locks for writes. Annotate
->tag_list with __guarded_by(&tag_list_lock, &quiesce_lock)
to document this locking requirement. However, note that the context
analyzer cannot enforce the requirement to hold both locks
when ->tag_list is passed to list_xxx() APIs. Since these APIs take
&set->tag_list as an argument, the analyzer treats the operation as a
read access. Moreover, when removing a queue from ->tag_list using
list_del(&q->tag_set_list), the operation does not directly reference
set->tag_list. Consequently, the context analyzer cannot validate
the locking requirements associated with ->tag_list for this operation
either.

Similarly, all accesses to ->quiesce_depth are protected by
quiesce_lock, so annotate it using __guarded_by(&quiesce_lock).

Additionally, annotate blk_mq_alloc_sched_ctx_batch(),
blk_mq_alloc_sched_res_batch(), blk_mq_update_tag_set_shared(),
blk_mq_del_queue_tag_set(), blk_mq_add_queue_tag_set(), and
__blk_mq_update_nr_hw_queues() with __must_hold(&tag_list_lock)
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

Reviewed-by: Bart Van Assche <bvanassche@acm.org>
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
index 3c9667854c46..9e55a96f4af9 100644
--- a/include/linux/blk-mq.h
+++ b/include/linux/blk-mq.h
@@ -520,12 +520,17 @@ enum hctx_type {
  * @shared_tags:
  *		   Shared set of tags. Has @nr_hw_queues elements. If set,
  *		   shared by all @tags.
- * @tag_list_lock: Serializes tag_list accesses.
+ * @tag_list_lock: Serializes tag_list accesses together with @quiesce_lock.
+ *		   Updates to @tag_list must be serialized using @tag_list_lock
+ *		   and @quiesce_lock, while reads must be serialized using
+ *		   either @tag_list_lock or @quiesce_lock. See also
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

