Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636095;
	b=RoeOC+MOHtfyMtE0JOC5Q1c7OpG+l3ByVMfv98rNU3nurbnTyC8eM5uHTdh+xFkqczNB
	 nDib4vx49vho3KIHGSv5zdknJLylckuEy5fD+SomxvqULFuDTNZdeEduYzBjmkyoezpGH
	 QvR6awff9YRyK9IRMotlYpkkBl0XEcjUT/HeGUwkZyXDJqd27PPPz371NPkVWFC+UxHsw
	 eSgNfrmNBIu8kjexniEpl5ljCRMy24hOUWFqVwU/P7E1WLYxbO0e+w9fjLWOaDxPTo6vZ
	 zNlRNl9tOacHR1rCh5ryNq4xsm8LEABkLSoJiUBpdQs4zV8tBap6Sq2Dr2+k0fAfglw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636095;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Gqk6/q/FdmSYkEzgmp6OKQtgsYQ3OleQ4wcHH8iBdgM=;
	b=rYhuolqWfTGXuQrSZZlHCTvkl3WhGZrQnS+oZB/x6/c8+qvAFbU3BRY7lWh4p9Z3FWyI
	 RMVqG4m0u0/NePGimJyFFe461faaFNRe52Ssevcbo/O4LjYl5J1QhVzXXhb85xtB3cnpr
	 emw6GznliBD2wI19fk48q2NWTwrvPk+Js7xJW4NPjEfh4f+SCBzOq0AXGP7Tp5DV6haGx
	 iQdyknuR9dw5tTupLzfZtWTiIcn+lMSXzTQtAwR3EQcIUWry+YtcxaegNzPx0uPiIRj8/
	 NDQwGNpouw32sVZEODoYfpMQRJ5A+60agZq0GRl1KI4tKiBJh14SsnCpO5fpcuVnb+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IvibB72G;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D20B606A31D
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 09:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D20B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IvibB72G
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B770GIx4036963;
	Mon, 7 Dec 2026 09:34:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Gqk6/q/FdmSYkEzgm
	p6OKQtgsYQ3OleQ4wcHH8iBdgM=; b=IvibB72GIRFJCRe8HsSIGuuO3D9Nz9FjX
	SsWwE/MGzdm6DOc8MrkwuU0KxbhqIVEfvSCLbzgqaT06Gdc3KIUqq9TKv59ELFgF
	VxR6czJI1dT5+N4e8G5100uvPfQzL4H5zUqWaJd5CGwrVVTRM7XTmElT4qsw6kq3
	9GI1+dRnqZzlTPeukoUqH9uTbepEWSgAGCFQeCyTKFAUfNedmzoTBxyMUxpcifk4
	u/DIetzxFu+jADjDMk6sww2ibbtJvB2rwAeBrqk2iqot2B90XKsYsB5fn9epabln
	zO9nBbF4i9yvcYnAnKPxJHpDsVaoqkkMygx6KxkkrQtBQmR+zCWGA==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qg2vc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 09:34:44 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nMJT3554356;
	Mon, 7 Dec 2026 09:34:43 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk4hg1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 09:34:43 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B79Ygw128443390
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 09:34:42 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AEA1C58059;
	Mon,  7 Dec 2026 09:34:42 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 59CC658067;
	Mon,  7 Dec 2026 09:34:38 +0000 (GMT)
Received: from li-a84c74cc-2b13-11b2-a85c-acdd023f0674.bl1-in.ibm.com (unknown [9.123.7.57])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 09:34:38 +0000 (GMT)
From: Nilay Shroff <nilay@linux.ibm.com>
To: axboe@kernel.dk, bvanassche@acm.org, hch@lst.de, kbusch@kernel.org,
        hare@kernel.org, mt4022@columbia.edu, mkhalfella@purestorage.com,
        josef@toxicpanda.com, tom.leiming@gmail.com, gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org, Nilay Shroff <nilay@linux.ibm.com>
Subject: [PATCH v2 1/4] block: remove RCU protection for tag_set_list
Date: Mon,  7 Dec 2026 15:02:05 +0530
Message-ID: <20261207093421.2548886-7-nilay@linux.ibm.com>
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
X-Proofpoint-GUID: ersSADRJ6vR9l1bKNjDsvsmOPT1SD2sh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX6SPBvTmLKYF2
 g8lqeN8mRhHgU35PtPZQjvCM3ZS78XystOEzJ/3gBsyUCy8rTmQEMmDKnU98VFc8LlGWV+PPDYk
 ha/tyekCn4au7SCaCyOTf590CnGqD71StPb33HX/H9aUJAYEGPRwAFi8iJvXfZwDbRFZip81HSz
 U3uvua/OXMT30kiy2JGLJ1M3QMXR0h5dzbmjaZKKmyMjauN/jwA0KMFRfbFOkEw/o2OTYq1JSoL
 keHjH+ajjz2JeMwEIbafbN8XsV4cGwpP42pMZu33jVUomMWVOM5C/dz/r7R6Ild2GHyN7n1zZE+
 Bh8ewaWDoNBayTX7YM4EXe6uF70KT870VW3EWBcJAEWz1ecUaZGXs/T6mk4Fwd7Rzj7y8mgUfGr
 g3qPq7sQyTFAqS5IoMv7AzuipJnmp6pwHGeLGVJLcdAIQXveakMMB2Nloy/ZhIVkQ4slR9kPgWq
 0SLdmIC+/kxSUsFZCKg==
X-Proofpoint-ORIG-GUID: IFUlrqmDhybBdW8XM0ZU0t8HhQ048iY3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX8ShhNE5d/wcj
 vPg17YJf3lenUaOp5f2W1cSVDaYS278FbsnkjypyK4X0qjVFTUjIADzG871SBlcPEqsaZgjURAP
 MDGYwION9stSQDPWivFqNBKbJarER2c=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b167db5 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=N54-gffFAAAA:8 a=VnNF1IyMAAAA:8
 a=Tf5PUGQkid9mkvnYuXkA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070027

Commit 495f22c5a99a ("blk-mq: take quiesce_lock when removing a queue
from the tag set") ensures that set->quiesce_lock serializes both
traversals of set->tag_list in blk_mq_[un]quiesce_tagset() and
modifications to the list in blk_mq_[add|del]_queue_tag_set().

With both list traversal and modification now serialized by
set->quiesce_lock, RCU protection is no longer necessary for these
operations.

Replace the RCU-protected list APIs with their non-RCU counterparts
and remove the unnecessary RCU read-side critical sections from
blk_mq_[un]quiesce_tagset().

Reviewed-by: Hannes Reinecke <hare@kernel.org>
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Signed-off-by: Nilay Shroff <nilay@linux.ibm.com>
---
 block/blk-mq.c | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/block/blk-mq.c b/block/blk-mq.c
index 54ccfc43c27c..b3d26f0ec1a7 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -338,12 +338,10 @@ void blk_mq_quiesce_tagset(struct blk_mq_tag_set *set)
 
 	spin_lock(&set->quiesce_lock);
 	set->quiesce_depth++;
-	rcu_read_lock();
-	list_for_each_entry_rcu(q, &set->tag_list, tag_set_list) {
+	list_for_each_entry(q, &set->tag_list, tag_set_list) {
 		if (!blk_queue_skip_tagset_quiesce(q))
 			blk_mq_quiesce_queue_nowait(q);
 	}
-	rcu_read_unlock();
 	spin_unlock(&set->quiesce_lock);
 
 	blk_mq_wait_quiesce_done(set);
@@ -357,12 +355,10 @@ void blk_mq_unquiesce_tagset(struct blk_mq_tag_set *set)
 	spin_lock(&set->quiesce_lock);
 	if (set->quiesce_depth)
 		set->quiesce_depth--;
-	rcu_read_lock();
-	list_for_each_entry_rcu(q, &set->tag_list, tag_set_list) {
+	list_for_each_entry(q, &set->tag_list, tag_set_list) {
 		if (!blk_queue_skip_tagset_quiesce(q))
 			blk_mq_unquiesce_queue(q);
 	}
-	rcu_read_unlock();
 	spin_unlock(&set->quiesce_lock);
 }
 EXPORT_SYMBOL_GPL(blk_mq_unquiesce_tagset);
@@ -4354,9 +4350,8 @@ static void blk_mq_del_queue_tag_set(struct request_queue *q)
 
 	lockdep_assert_held(&set->tag_list_lock);
 
-	/* blk_mq_unquiesce_tagset() runs the hctxs, which are not RCU freed */
 	spin_lock(&set->quiesce_lock);
-	list_del_rcu(&q->tag_set_list);
+	list_del(&q->tag_set_list);
 	spin_unlock(&set->quiesce_lock);
 	if (list_is_singular(&set->tag_list)) {
 		/* just transitioned to unshared */
@@ -4390,7 +4385,7 @@ static void blk_mq_add_queue_tag_set(struct blk_mq_tag_set *set,
 	 * and blk_mq_unquiesce_tagset() finds what it is going to undo.
 	 */
 	spin_lock(&set->quiesce_lock);
-	list_add_tail_rcu(&q->tag_set_list, &set->tag_list);
+	list_add_tail(&q->tag_set_list, &set->tag_list);
 	if (!blk_queue_skip_tagset_quiesce(q)) {
 		for (i = 0; i < set->quiesce_depth; i++)
 			blk_mq_quiesce_queue_nowait(q);
-- 
2.53.0

