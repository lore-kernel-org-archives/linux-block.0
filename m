Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714847;
	b=nI3e6WVw7hdmsifGkQ+8FP8vnijRy5jzU5LkYuIqypGJoQMVW1CuQgbqA2YIXJff3UH4
	 Ag6UUnSRXsfWj7DDSvDMpo9qLB7LgQD+KrvVPLUa/wfrvj+2CAuJ1HKWNj96utKh0d+O6
	 wWz+epYhzVSAAAcdc0V6YKlCzov3XsbBoh3560CjHDpdptMWtjQp+OF6Lj2PUI4pt1qL+
	 D8x6qyulLfIxoBLNN+gDd1k+MUQmdsGAhBBIA9Z2qucy4sMWfKnlYMOg1/13Kv1o+kT+I
	 FWgc9z3j1lzQn/YDLm2ooqHpFV8OUHAjAXbW/03ONRfZhoFxe2rnxqjhnOetEGCNEXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714847;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8ZWwcRCE0C9e4YeZCnShCRRFUqEiyp+0hLjPDdGOJhc=;
	b=iRaeKYzdf1BPSJnwLzQ1BmX4d2OYiwI0yh7C3wo/SNnHkLJyjxpb8Raq1e2bLHFUaEe2
	 mUuLP7qK5DAiYpOinbs+/qGwJEuG0yFLbp2yP2I+s2mXDHzcJ4kBXKy1CKmHuv6ZCGl+u
	 2DnX4Kgq5BKEIERkpAiMvnIRflp268OQaNMBeXqjIw3Kz3Zm77Motkgh+vK4mBQ4sA/cY
	 9MpQFi1iS0SmoyD6xyf//0H9tUf8HfLXAE/RDtqP6pi9zTi6M2LjKuZ8kTzeip0KJwYtw
	 sLcaf2B6sxcKTMTIotcaukTFaz5ncThTMMcDs2USx04dxZxBmMhEevxMoo1HiwaJw/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HrskIzPl;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 696B3606A31D
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 07:27:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 696B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HrskIzPl
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B80K1dN3601075;
	Tue, 8 Dec 2026 07:27:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=8ZWwcRCE0C9e4YeZC
	nShCRRFUqEiyp+0hLjPDdGOJhc=; b=HrskIzPliu/3CyTOPQonPlZoItzP+QHOJ
	qrgWffETX297jj+5rxqFY9PjsicNgW83ASk6bc+WMvEXDFF43sf2SV/ZXWoxM6hm
	bTF62U9lkadU4b/RAVz09wCD8amtsyUVMbwoBbZWQe5M5zUaRUJZqk7HrTf5l0C0
	0UhqoaqaaLHr/GtnhesOxJHdzHfKSiuCG9jazPyd3ENas1OotKxp4NW4lfp2Xo/l
	WRYtgMtmAbeEpbaRtdT91x8CbVrhgpcBoASd5XF2l0P4o532ZtStHuo+82WZ+N7T
	Oqrc1M6Wz+ObdKn3ScTnpvzbfuy3KEgH7msdWIpSrzyztenJL9D4g==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78u9aq6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 07:27:15 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B83ALZB234630;
	Tue, 8 Dec 2026 07:27:15 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk9eru-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 07:27:15 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B87REPf3277590
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 07:27:14 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E102658249;
	Tue,  8 Dec 2026 07:27:13 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 049355823A;
	Tue,  8 Dec 2026 07:27:10 +0000 (GMT)
Received: from li-a84c74cc-2b13-11b2-a85c-acdd023f0674.ibm.com.com (unknown [9.61.22.61])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 07:27:09 +0000 (GMT)
From: Nilay Shroff <nilay@linux.ibm.com>
To: axboe@kernel.dk, bvanassche@acm.org, hch@lst.de, kbusch@kernel.org,
        hare@kernel.org, mt4022@columbia.edu, mkhalfella@purestorage.com,
        josef@toxicpanda.com, tom.leiming@gmail.com, gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org, Nilay Shroff <nilay@linux.ibm.com>
Subject: [PATCH v3 4/4] block: add context annotations for update_nr_hwq_lock
Date: Tue,  8 Dec 2026 12:56:24 +0530
Message-ID: <20261208072646.3132859-10-nilay@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfXyZLOKE6iYmc+
 nrd1z2sKLjbLF00+MaeerPX/sLYtJkDc+/3o9HUtNEpLdBlBC+iva0raDvZtyQ4no6bczMp1Y6U
 GAbtc2mntZBlnqT4npuFmbPZmEpPLpDJqc1uHSSIzcwo4bIKAXxMCNX2ZvWSv/qmd0JonTXvBRi
 uLy1NvBQqDX6gcjHJyssMAkkNI4eBfqV3N3/7NYeJwy0VUiy8qh+qWg/wdbz63jovP6SnFUgoXR
 5YkxDkOVr9jQG2aL1ZXNLceRQ/MjC0DCsuoIc1Nhpd7iJ/v2fSXm8W7/88PNOWl3iRKOiH/WONJ
 pupHKf3mw1CqeoR1edWu9XLX2737B8Nprd9CSRE6NKpwsx02ZIdyKs2Tdi3UhehzmCEVs6CcTST
 9dJnACXvcUGevezWWJ1GF+mwayxcoTAIxAxeHbCo6WGTIeexAOlxZ9GhLiudvICI9M1sTsZDgZD
 UhfK93Ey6meRW6STsvw==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b17b154 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=AsQKqwHKoDmG54WDYzwA:9
X-Proofpoint-GUID: NbOVT83sWTr6hLuMOZmmvt-8IUHyqnw1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX28z7W3DhsFEi
 wAu8BVwZ2zQwfnqA6PB9Sf7he5dCH6PYRAeRO/fZbYw1dLe5Tlz+k4t90Wh0xYXt+cp/8GzbAnp
 Pb2x/haO9LSKafqAhhpuODLqoTUol8g=
X-Proofpoint-ORIG-GUID: Bve_iBCm0hGLlXnifkvOFe6FRh0kJUYI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080025

set->update_nr_hwq_lock is a read-write semaphore. Annotate functions
that require this lock to be held by the caller, distinguishing between
exclusive and shared ownership using __must_hold() and
__must_hold_shared(), respectively.

Annotate __blk_mq_update_nr_hw_queues(), blk_mq_elv_switch_none(),
blk_mq_alloc_sched_res_batch(), blk_mq_alloc_sched_ctx_batch(),
blk_mq_elv_switch_back(), blk_mq_update_nr_requests() and
elv_update_nr_hw_queues() with __must_hold() since they require
exclusive ownership of set->update_nr_hwq_lock.

Annotate elevator_set_default(), elevator_set_none(), elevator_switch(),
elevator_change_done(), and elevator_change() with __must_hold_shared().
The elevator switching functions are invoked from multiple code paths,
some holding set->update_nr_hwq_lock exclusively and others holding it
in shared mode. An exclusive lock holder also satisfies a shared lock
requirement, allowing the context analyzer to validate these functions
when called from either locking context.

Additionally, add missing lockdep_assert_xxx() checks to relevant
functions that require exclusive or shared ownership of
set->update_nr_hwq_lock. These assertions verify the locking
requirements at runtime and complement the context annotations.

The context analyzer cannot determine that set->update_nr_hwq_lock and
q->tag_set->update_nr_hwq_lock refer to the same lock. Pass
struct blk_mq_tag_set * explicitly to blk_mq_elv_switch_none() and
blk_mq_elv_switch_back() so its locking requirement can be expressed
using __must_hold(&set->update_nr_hwq_lock).

Finally, add_disk_fwnode() conditionally acquires
set->update_nr_hwq_lock in shared mode for blk-mq queues before calling
blk_register_queue(). Since blk_register_queue() invokes
elevator_set_default(), which requires the set->update_nr_hwq_lock to
be held in shared mode, add lockdep_assert_held_read() before
blk_register_queue() invokes elevator_set_default(). A
__must_hold_shared(&set->update_nr_hwq_lock) annotation on
blk_register_queue() cannot express this conditional locking
requirement, as the lock is only held for blk-mq queues. Besides
checking the lock at runtime, lockdep_assert_held_read() also invokes
__assume_shared_ctx_lock(), informing the context analyzer that the lock
is held in shared mode. Similarly, del_gendisk() conditionally acquires
set->update_nr_hwq_lock in shared mode for blk-mq queues before calling
blk_unregister_queue(). Add the same assertion in blk_unregister_queue()
before calling elevator_set_none() for a similar reason.

Signed-off-by: Nilay Shroff <nilay@linux.ibm.com>
---
 block/blk-mq-sched.h |  2 ++
 block/blk-mq.c       | 20 ++++++++++++++------
 block/blk-mq.h       |  3 ++-
 block/blk-sysfs.c    |  8 ++++++--
 block/blk.h          |  9 ++++++---
 block/elevator.c     | 11 +++++++++++
 6 files changed, 41 insertions(+), 12 deletions(-)

diff --git a/block/blk-mq-sched.h b/block/blk-mq-sched.h
index 5f3583fdfd47..530706a0d732 100644
--- a/block/blk-mq-sched.h
+++ b/block/blk-mq-sched.h
@@ -31,9 +31,11 @@ int blk_mq_alloc_sched_res(struct request_queue *q,
 		unsigned int nr_hw_queues);
 int blk_mq_alloc_sched_res_batch(struct xarray *elv_tbl,
 		struct blk_mq_tag_set *set, unsigned int nr_hw_queues)
+	__must_hold(&set->update_nr_hwq_lock)
 	__must_hold(&set->tag_list_lock);
 int blk_mq_alloc_sched_ctx_batch(struct xarray *elv_tbl,
 		struct blk_mq_tag_set *set)
+	__must_hold(&set->update_nr_hwq_lock)
 	__must_hold(&set->tag_list_lock);
 void blk_mq_free_sched_ctx_batch(struct xarray *elv_tbl);
 void blk_mq_free_sched_tags(struct elevator_tags *et,
diff --git a/block/blk-mq.c b/block/blk-mq.c
index b7c124f7b7bc..430c45603ea4 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -5064,6 +5064,8 @@ struct elevator_tags *blk_mq_update_nr_requests(struct request_queue *q,
 	struct blk_mq_hw_ctx *hctx;
 	unsigned long i;
 
+	lockdep_assert_held_write(&q->tag_set->update_nr_hwq_lock);
+
 	blk_mq_quiesce_queue(q);
 
 	if (blk_mq_is_shared_tags(set->flags)) {
@@ -5118,11 +5120,14 @@ struct elevator_tags *blk_mq_update_nr_requests(struct request_queue *q,
 /*
  * Switch back to the elevator type stored in the xarray.
  */
-static void blk_mq_elv_switch_back(struct request_queue *q,
-		struct xarray *elv_tbl)
+static void blk_mq_elv_switch_back(struct blk_mq_tag_set *set,
+		struct request_queue *q, struct xarray *elv_tbl)
+	__must_hold(&set->update_nr_hwq_lock)
 {
 	struct elv_change_ctx *ctx = xa_load(elv_tbl, q->id);
 
+	lockdep_assert_held_write(&q->tag_set->update_nr_hwq_lock);
+
 	if (WARN_ON_ONCE(!ctx))
 		return;
 
@@ -5137,8 +5142,9 @@ static void blk_mq_elv_switch_back(struct request_queue *q,
 /*
  * Stores elevator name and type in ctx and set current elevator to none.
  */
-static int blk_mq_elv_switch_none(struct request_queue *q,
-		struct xarray *elv_tbl)
+static int blk_mq_elv_switch_none(struct blk_mq_tag_set *set,
+		struct request_queue *q, struct xarray *elv_tbl)
+	__must_hold(&set->update_nr_hwq_lock)
 {
 	struct elv_change_ctx *ctx;
 
@@ -5179,6 +5185,7 @@ static int blk_mq_elv_switch_none(struct request_queue *q,
 
 static void __blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set,
 							int nr_hw_queues)
+	__must_hold(&set->update_nr_hwq_lock)
 	__must_hold(&set->tag_list_lock)
 {
 	struct request_queue *q;
@@ -5189,6 +5196,7 @@ static void __blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set,
 	struct blk_mq_tags **new_tags;
 	bool queues_frozen = false;
 
+	lockdep_assert_held_write(&set->update_nr_hwq_lock);
 	lockdep_assert_held(&set->tag_list_lock);
 
 	if (set->nr_maps == 1 && nr_hw_queues > nr_cpu_ids)
@@ -5218,7 +5226,7 @@ static void __blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set,
 	 * updating the new sw to hw queue mappings.
 	 */
 	list_for_each_entry(q, &set->tag_list, tag_set_list)
-		if (blk_mq_elv_switch_none(q, &elv_tbl))
+		if (blk_mq_elv_switch_none(set, q, &elv_tbl))
 			goto switch_back;
 
 	new_tags = blk_mq_prealloc_tag_set_tags(set, nr_hw_queues);
@@ -5261,7 +5269,7 @@ static void __blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set,
 		/* switch_back expects queue to be frozen */
 		if (!queues_frozen)
 			blk_mq_freeze_queue_nomemsave(q);
-		blk_mq_elv_switch_back(q, &elv_tbl);
+		blk_mq_elv_switch_back(set, q, &elv_tbl);
 	}
 
 	list_for_each_entry(q, &set->tag_list, tag_set_list) {
diff --git a/block/blk-mq.h b/block/blk-mq.h
index 1e64236d34d4..14b9743b20ba 100644
--- a/block/blk-mq.h
+++ b/block/blk-mq.h
@@ -48,7 +48,8 @@ int blk_mq_poll(struct request_queue *q, blk_qc_t cookie, struct io_comp_batch *
 void blk_mq_exit_queue(struct request_queue *q);
 struct elevator_tags *blk_mq_update_nr_requests(struct request_queue *q,
 						struct elevator_tags *tags,
-						unsigned int nr);
+						unsigned int nr)
+	__must_hold(&q->tag_set->update_nr_hwq_lock);
 void blk_mq_wake_waiters(struct request_queue *q);
 bool blk_mq_dispatch_rq_list(struct blk_mq_hw_ctx *hctx, struct list_head *,
 			     bool);
diff --git a/block/blk-sysfs.c b/block/blk-sysfs.c
index 520972676ab4..7e04acfef60c 100644
--- a/block/blk-sysfs.c
+++ b/block/blk-sysfs.c
@@ -988,8 +988,10 @@ int blk_register_queue(struct gendisk *disk)
 	if (ret)
 		goto out_unregister_ia_ranges;
 
-	if (queue_is_mq(q))
+	if (queue_is_mq(q)) {
+		lockdep_assert_held_read(&q->tag_set->update_nr_hwq_lock);
 		elevator_set_default(q);
+	}
 
 	blk_queue_flag_set(QUEUE_FLAG_REGISTERED, q);
 	wbt_init_enable_default(disk);
@@ -1069,8 +1071,10 @@ void blk_unregister_queue(struct gendisk *disk)
 	kobject_uevent(&disk->queue_kobj, KOBJ_REMOVE);
 	kobject_del(&disk->queue_kobj);
 
-	if (queue_is_mq(q))
+	if (queue_is_mq(q)) {
+		lockdep_assert_held_read(&q->tag_set->update_nr_hwq_lock);
 		elevator_set_none(q);
+	}
 
 	blk_debugfs_remove(disk);
 }
diff --git a/block/blk.h b/block/blk.h
index 105fff157bfb..611a2029c8f6 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -373,9 +373,12 @@ bool blk_bio_list_merge(struct request_queue *q, struct list_head *list,
 bool blk_insert_flush(struct request *rq);
 
 void elv_update_nr_hw_queues(struct request_queue *q,
-		struct elv_change_ctx *ctx);
-void elevator_set_default(struct request_queue *q);
-void elevator_set_none(struct request_queue *q);
+		struct elv_change_ctx *ctx)
+	__must_hold(&q->tag_set->update_nr_hwq_lock);
+void elevator_set_default(struct request_queue *q)
+	__must_hold_shared(&q->tag_set->update_nr_hwq_lock);
+void elevator_set_none(struct request_queue *q)
+	__must_hold_shared(&q->tag_set->update_nr_hwq_lock);
 
 ssize_t part_size_show(struct device *dev, struct device_attribute *attr,
 		char *buf);
diff --git a/block/elevator.c b/block/elevator.c
index 66edf1a5768a..1370e36babb5 100644
--- a/block/elevator.c
+++ b/block/elevator.c
@@ -560,6 +560,7 @@ EXPORT_SYMBOL_GPL(elv_unregister);
  * to restore the old io scheduler, so leaving the io scheduler being none.
  */
 static int elevator_switch(struct request_queue *q, struct elv_change_ctx *ctx)
+	__must_hold_shared(&q->tag_set->update_nr_hwq_lock)
 {
 	struct elevator_type *new_e = NULL;
 	int ret = 0;
@@ -626,9 +627,12 @@ static void elv_exit_and_release(struct elv_change_ctx *ctx,
 
 static int elevator_change_done(struct request_queue *q,
 				struct elv_change_ctx *ctx)
+	__must_hold_shared(&q->tag_set->update_nr_hwq_lock)
 {
 	int ret = 0;
 
+	lockdep_assert_held(&q->tag_set->update_nr_hwq_lock);
+
 	if (ctx->old) {
 		struct elevator_resources res = {
 			.et = ctx->old->et,
@@ -651,6 +655,7 @@ static int elevator_change_done(struct request_queue *q,
  * Switch this queue to the given IO scheduler.
  */
 static int elevator_change(struct request_queue *q, struct elv_change_ctx *ctx)
+	__must_hold_shared(&q->tag_set->update_nr_hwq_lock)
 {
 	unsigned int memflags;
 	struct blk_mq_tag_set *set = q->tag_set;
@@ -703,6 +708,8 @@ void elv_update_nr_hw_queues(struct request_queue *q,
 	struct blk_mq_tag_set *set = q->tag_set;
 	int ret = -ENODEV;
 
+	lockdep_assert_held_write(&q->tag_set->update_nr_hwq_lock);
+
 	WARN_ON_ONCE(q->mq_freeze_depth == 0);
 
 	if (ctx->type && !blk_queue_dying(q) && blk_queue_registered(q)) {
@@ -734,6 +741,8 @@ void elevator_set_default(struct request_queue *q)
 	};
 	int err;
 
+	lockdep_assert_held_read(&q->tag_set->update_nr_hwq_lock);
+
 	/* now we allow to switch elevator */
 	blk_queue_flag_clear(QUEUE_FLAG_NO_ELV_SWITCH, q);
 
@@ -766,6 +775,8 @@ void elevator_set_none(struct request_queue *q)
 	};
 	int err;
 
+	lockdep_assert_held(&q->tag_set->update_nr_hwq_lock);
+
 	err = elevator_change(q, &ctx);
 	if (err < 0)
 		pr_warn("%s: set none elevator failed %d\n", __func__, err);
-- 
2.53.0

