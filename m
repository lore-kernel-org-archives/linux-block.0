Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714838;
	b=yaDh4AIMRT4tOkqofZQpaRdYJ0FpxGw7JDLjHCIWODbWwgz4fldYCH5cDyFhXhJ8WRkQ
	 hdr1myxx/DBJ6o/2l1csCaHACr2atkpbdipltFjaGFYHgsEU+aOXKeXIOk9IdzznHVCYU
	 m0ATV8ghLKqSsm/nzbsg5pcuTghbxWlvpDWN/LZB76w0zgba7B/qwc0QiaWnprrUUnWaR
	 j24c5XRrwHJCLvf3Qv1aZp01FFGJtYhNQVn6U11OaPWbf7VOboMJaPMyNJoC077fwvuwE
	 vyzG9FFaG2KI9w1Z4KhbasnHlOXYPqWUXcbnN00OvSK+IqlHP9q3tlj2pxrv3lsdHVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714838;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Gqk6/q/FdmSYkEzgmp6OKQtgsYQ3OleQ4wcHH8iBdgM=;
	b=0W4XdrWx0Fo/vEmUFx5/l6/jeUFTo1PUBVNF9XuxwLCC47G4h9C0OabCSemW86otNxXR
	 ZVTZqsB54JPtnBLjlWjGavCyJZ9+hy23Ffm/PI5l2mpua2tfiyRElhPYmg6vF3vRTKJQA
	 SyvtjgjatWhbG1qXMvO7bBczZNfpHXniH2xqUnq55F8gz0FoFpElgZVIXOqQSsXK/Kb/O
	 m/dtGK/b+XN3j85+UM5vZdWJ7iyI4/cDzqrDwMDyaWa5dUAPNa5K7vFtTFPefQmfPZZjw
	 ZBMIJX6iu3f/ubMciiJjIbgsshNjbN4W1C1PZx8YXcFA6UAxMv3JUIjdxvsDsWkbfAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KPZRRAoY;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F86A606A31D
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 07:27:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F86A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KPZRRAoY
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUmVv1381497;
	Tue, 8 Dec 2026 07:27:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Gqk6/q/FdmSYkEzgm
	p6OKQtgsYQ3OleQ4wcHH8iBdgM=; b=KPZRRAoYh998LzOjwyjk+BtrJzvm/oqwC
	2E9S2n/DzkwvRiA+uWe8ktBfa9jHtR5COsF5Sb67LQ9B/1bR6OqmdMyMaz5RjTjH
	/ETDKsrAe5XkW+6DtoiyJbWQu+E4/WFC+W6RYsYAqCnMRawJaUtiQc38d6druRRp
	pTz46RCXTyTvrOg7R5ZAKlufSg6d1xFn8smfaAGlMwwpLT9mldgZ2uqwywy18aSd
	z6BFoMuxNB/UEMDmLfqvaa7Rq15Fh3SW4tp0wF/HTH/5soiPb2NuJMNnDOV6hV2c
	NW4k/NiKE/WvJNa993b5E9hF3OkAK+xGHd/QjCQ1WK+mLxshI2tyg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qn05u-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 07:27:02 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B834pdt4102871;
	Tue, 8 Dec 2026 07:27:01 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh9c4c-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 07:27:01 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B87Qxjb13239012
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 07:27:00 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A699A58241;
	Tue,  8 Dec 2026 07:26:59 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A4A2058244;
	Tue,  8 Dec 2026 07:26:55 +0000 (GMT)
Received: from li-a84c74cc-2b13-11b2-a85c-acdd023f0674.ibm.com.com (unknown [9.61.22.61])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 07:26:55 +0000 (GMT)
From: Nilay Shroff <nilay@linux.ibm.com>
To: axboe@kernel.dk, bvanassche@acm.org, hch@lst.de, kbusch@kernel.org,
        hare@kernel.org, mt4022@columbia.edu, mkhalfella@purestorage.com,
        josef@toxicpanda.com, tom.leiming@gmail.com, gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org, Nilay Shroff <nilay@linux.ibm.com>
Subject: [PATCH v3 1/4] block: remove RCU protection for tag_set_list
Date: Tue,  8 Dec 2026 12:56:21 +0530
Message-ID: <20261208072646.3132859-7-nilay@linux.ibm.com>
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
X-Proofpoint-GUID: 8E_Dloz25rwwEzAOqjGKpRGlG6ljyG02
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX6i4cTcOC3D2G
 fwA0u0F/hzXaLs2dyEzYH+qAP5wb+FBBVV1sHMdP6FO8ux/BzDWhuMytqfUmod9JVEuHW5w0Gcm
 0hf1NNHgxDtrnYSHbrq4nQ1i5Yi+x5BWFd7vUxiO4w0ReeaWdiKzJc21AkG1QyVve+2eRfKsDcG
 0J+ggeOhU8ec8g/a+3GssciTM1IVorlnchbdcEDu/GtsFOQ2N40xTmAltzRkAYdspglyW+DHCAF
 F5X8FLjRfkMIDKxbGJ6yPrBxdMGsAKoVTfiKfmkJOGGliTCgffcQfd86xvq7bFf6JsjJcxUosQS
 1OV47QwiPkWR92N/3wJMUByjpuBtMCEffNvfcLYm4ET2cncb915i1ORLq3XSMahD6XEbLPHVa1R
 AZrCc+YSP1uT+uSby+aOC/WPkuxV4SLNpWX+6+8VRHBLSJstgqQF/pCJ33ldKXY9Fzz6bcNzBzP
 aHoqmNtT6YPZ5JxDmCQ==
X-Proofpoint-ORIG-GUID: 4vJgOVH9GpB-Kc7GGeTTYqcVCjAfqq9Q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX0BSynlJXBUTS
 OtwI5Fm4gmqCInru17cM6IoToR7hJw2aajtPAOrYeKts6ft6zTYSZImgCo6Le/kpavS0swjyLoL
 dP2ND1DMoM/LBvZyXt813C7J6NhVaCM=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b17b146 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=N54-gffFAAAA:8 a=VnNF1IyMAAAA:8
 a=Tf5PUGQkid9mkvnYuXkA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080025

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

