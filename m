Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636116;
	b=UfWHtHurNfZhk4+fRK6WcPvSM1WipGZcfR8/n9jnCLO/qoWXKaYZE1XMV8bBebyodKgV
	 fsc2KLWstp6+dZRSyIwr9vo35bHKT5sMLuM3XkWv6UNsyZb6lJMtP8100E199E6ktdD+L
	 kLXuJPj15zY4wNgzVnU+reDANrQDwNNL2YAju2xayYWnwE6EL18bCZe9l79nOsN8/WlwO
	 /SPEkSXSEfkir8qDj0ZBjzN20JuzqyieYZzVIav6S5XDmUwSu7grTqh1BcufZcSJTzQKu
	 eReKpqrVBofoulqKZGKj1IZRvBkjZ7TrP12pikP66S8/t7GFI83UyRnVqWM0XnzHGDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636116;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kj8hu4BObT9hVjz2TNoEuOEIN09LpNervXlSHVLAErQ=;
	b=dDdVX4AZZEzJclFoA4+mL40VcjrIxayrtiVT8qH5i8+wGRsKAz1eGhFYl86qbq+z/bf4
	 UAxRyVjzHvnmjJbtJ8rckzaRGcCVHQ/ka8feLquz6Daq30IGQ05q6FwKABCKZ+nOUVDRK
	 2CnuLboKt0+pH6T/yavfhrjRYat+kLqMSvEafzMCz4NgpVQe7GOEKUH9FAIYEg62oFgHH
	 wBQzx/5lPM/SZeMISTcSMe2xAsq1YwKZM1uk76rXx3W2QVTGv3Jsj/GF9L7YgINccmy8b
	 ecRe0AU26ixtBhiXDL1N4iwA3tqWc+mD9qbMHyoDqT7P5FyK+DfNrfEJR4hIaW9avpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jSSr9LlK;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60666606A31D
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 09:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60666606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jSSr9LlK
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B770F721474533;
	Mon, 7 Dec 2026 09:35:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=kj8hu4BObT9hVjz2T
	NoEuOEIN09LpNervXlSHVLAErQ=; b=jSSr9LlKFJBBrnSWWXWHfT5CKZtFL2BWZ
	FM3CsjuicGMsqL9JEcxAn2Jfi36Do8beTGTNaO+deiptWsOR/ak/KWcaBUK8x/bo
	MvAWYYXCKEP09q0uBIw0AAToCiK2vytO3HNA6IOG99r1Klg2wMwhy92j1kxyHZpw
	PZcbDK2hnQ7KlgxYKPNmYKawqHToLt0ftH3YJK761GP1MbgIPM3HsZaJAC0pJJwh
	Og17wEQYWfNXl5NOSOcxdpJ/a8uLFRVu+alY+1y/kWYcEgBD+eNb+fVCzy30NXPC
	lPqv3W9vTzuaPBH1VLeWUow0iO8XdnwVMb0bzu5SOK6Y3cXZ43vqQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jc92c83e8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 09:35:00 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76naUm997467;
	Mon, 7 Dec 2026 09:34:59 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5gvbvc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 09:34:59 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B79Yvkg24576476
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 09:34:57 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B5CA958065;
	Mon,  7 Dec 2026 09:34:57 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5E8F358055;
	Mon,  7 Dec 2026 09:34:53 +0000 (GMT)
Received: from li-a84c74cc-2b13-11b2-a85c-acdd023f0674.bl1-in.ibm.com (unknown [9.123.7.57])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 09:34:53 +0000 (GMT)
From: Nilay Shroff <nilay@linux.ibm.com>
To: axboe@kernel.dk, bvanassche@acm.org, hch@lst.de, kbusch@kernel.org,
        hare@kernel.org, mt4022@columbia.edu, mkhalfella@purestorage.com,
        josef@toxicpanda.com, tom.leiming@gmail.com, gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org, Nilay Shroff <nilay@linux.ibm.com>
Subject: [PATCH v2 4/4] block: add context annotations for update_nr_hwq_lock
Date: Mon,  7 Dec 2026 15:02:08 +0530
Message-ID: <20261207093421.2548886-10-nilay@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=eYao7LEH c=1 sm=1 tr=0 ts=6b167dc4 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=hIR0Mv1P9bQyX0IcwFsA:9
X-Proofpoint-ORIG-GUID: gDAj-uFJ4xDwAdpbYJyAXRR8ABWTG-Bx
X-Proofpoint-GUID: 9jAhDsVTrcdsuu3jhIjqp_u05vM-8zTc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX7RugMiKSWp1n
 d2SnPOZ78/WcjE2tHab+dn+t16cWHzPcpDlVBngUXbCTYBvdCoA9KNhWpDghCI/xsDbmkLLmzG7
 tWTpPCHe+inxU7MHXWa1JkzQAmu2r9s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX9/77w5Vlly+M
 a02otEiKXlSlECdM7/KP2oyfWlNquxbtE1SXAO9Lofkzh30b3yaa0qkAStY61T3p+XFWaSnYRmr
 nE9n1LWkwow9Vmy7mA4p+VQOfu+lEnL71WyIsgcqM2kX4BnihmFnGlp0PqZ2LLqGFPANAhfK+eN
 pskcxuRDtBpxEMStjwEATLq7RYfTuLIe5Vt2N4h6nbULpaQ8ZF3pyhQASd9yAxHWgNh9UoKz0Yg
 gBCum3uVP7QPUyTJU7TArRn5ApW6aXlIMk5kHVI1YqgIq6kEkMbhoqoup8RAvCpa0wzaCszzr/a
 E8yIgB+03joGBEk8/DEhPMbu5B8LQUApQMSMM+rg5uhrBNH7iu+KepD8hrLGhOVCuK9L2S9Tjcg
 rpqZKg5FL7hfAj8/ib9ERs7mnGuLgP7dR42Pjfzs4SwL9MyUmiUwUIFR/AuwFIzIPQyoyVQ1rvt
 YQI/P8wLJZvTBR1JcAQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 clxscore=1015 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070027

set->update_nr_hwq_lock is a read-write semaphore. Annotate functions
that require this lock to be held by the caller, distinguishing
between exclusive and shared ownership using __must_hold() and
__must_hold_shared(), respectively.

Annotate __blk_mq_update_nr_hw_queues(), blk_mq_elv_switch_none(),
blk_mq_alloc_sched_res_batch(), and blk_mq_alloc_sched_ctx_batch()
with __must_hold() since they require exclusive ownership of
set->update_nr_hwq_lock.

Annotate elevator_set_default(), elevator_set_none(), with
__must_hold_shared(). elevator_change() is invoked from multiple code
paths where one of those code paths invokes it with
set->update_nr_hwq_lock held in exclusive lock context while another
code path invokes it with set->update_nr_hwq_lock held in shared lock
context. So annotate eleavtor_change() with __must_hold_shared(), as an
exclusive lock holder also satisfies a shared lock requirement allowing
the context analyzer to validate elevator_change() when called from
either the shared-lock or exclusive-lock context.

The context analyzer cannot determine that set->update_nr_hwq_lock and
q->tag_set->update_nr_hwq_lock refer to the same lock. Pass
struct blk_mq_tag_set * explicitly to blk_mq_elv_switch_none() so its
locking requirement can be expressed using
__must_hold(&set->update_nr_hwq_lock).

Finally, add_disk() conditionally acquires set->update_nr_hwq_lock in
shared mode for blk-mq queues before calling blk_register_queue().
Since blk_register_queue() invokes elevator_set_default(), which
requires the set->update_nr_hwq_lock to be held in shared mode, add
lockdep_assert_held_read() before blk_register_queue() invokes
elevator_set_default(). A __must_hold_shared() annotation on
blk_register_queue() cannot express this conditional locking
requirement, as the lock is only held for blk-mq queues. Besides
checking the lock at runtime, lockdep_assert_held_read() also invokes
__assume_shared_ctx_lock(), informing the context analyzer that
the lock is held in shared mode. Add the same assertion in
blk_unregister_queue() before calling elevator_set_none() for the
similar reason.

Signed-off-by: Nilay Shroff <nilay@linux.ibm.com>
---
 block/blk-mq-sched.h | 2 ++
 block/blk-mq.c       | 9 ++++++---
 block/blk-sysfs.c    | 8 ++++++--
 block/blk.h          | 6 ++++--
 block/elevator.c     | 1 +
 5 files changed, 19 insertions(+), 7 deletions(-)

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
index b7c124f7b7bc..5357b7c74741 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -5137,8 +5137,9 @@ static void blk_mq_elv_switch_back(struct request_queue *q,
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
 
@@ -5179,6 +5180,7 @@ static int blk_mq_elv_switch_none(struct request_queue *q,
 
 static void __blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set,
 							int nr_hw_queues)
+	__must_hold(&set->update_nr_hwq_lock)
 	__must_hold(&set->tag_list_lock)
 {
 	struct request_queue *q;
@@ -5189,6 +5191,7 @@ static void __blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set,
 	struct blk_mq_tags **new_tags;
 	bool queues_frozen = false;
 
+	lockdep_assert_held_write(&set->update_nr_hwq_lock);
 	lockdep_assert_held(&set->tag_list_lock);
 
 	if (set->nr_maps == 1 && nr_hw_queues > nr_cpu_ids)
@@ -5218,7 +5221,7 @@ static void __blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set,
 	 * updating the new sw to hw queue mappings.
 	 */
 	list_for_each_entry(q, &set->tag_list, tag_set_list)
-		if (blk_mq_elv_switch_none(q, &elv_tbl))
+		if (blk_mq_elv_switch_none(set, q, &elv_tbl))
 			goto switch_back;
 
 	new_tags = blk_mq_prealloc_tag_set_tags(set, nr_hw_queues);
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
index 105fff157bfb..e10157c37dd3 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -374,8 +374,10 @@ bool blk_insert_flush(struct request *rq);
 
 void elv_update_nr_hw_queues(struct request_queue *q,
 		struct elv_change_ctx *ctx);
-void elevator_set_default(struct request_queue *q);
-void elevator_set_none(struct request_queue *q);
+void elevator_set_default(struct request_queue *q)
+	__must_hold_shared(q->tag_set->update_nr_hwq_lock);
+void elevator_set_none(struct request_queue *q)
+	__must_hold_shared(q->tag_set->update_nr_hwq_lock);
 
 ssize_t part_size_show(struct device *dev, struct device_attribute *attr,
 		char *buf);
diff --git a/block/elevator.c b/block/elevator.c
index 66edf1a5768a..f508179cfab2 100644
--- a/block/elevator.c
+++ b/block/elevator.c
@@ -651,6 +651,7 @@ static int elevator_change_done(struct request_queue *q,
  * Switch this queue to the given IO scheduler.
  */
 static int elevator_change(struct request_queue *q, struct elv_change_ctx *ctx)
+	__must_hold_shared(&q->tag_set->update_nr_hwq_lock)
 {
 	unsigned int memflags;
 	struct blk_mq_tag_set *set = q->tag_set;
-- 
2.53.0

