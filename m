Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311440;
	b=wdI1MVgJ5dlGApUsEdfN6hM7y5Ke9QWTgpiFQ60YoB39hMiqbUk/eI3g+iFSYXyuAxIA
	 hnl4DWxtMkrLyAyGfXlAwW4iSnoN2TKwYWHeIjs64sFGuAtiOO9mwTJ13szuXuGr0VbCv
	 RAeqb5pUWecbT4vGYV79ypb94SLrOANQQv1RwbW+ntOZLNy85TNaT6LFYUrRhmwXPKKoq
	 3tc68vKxl+i8MDi3tShMAddRipX4Ka3R7Xd2wtg1id+IoKiuF0ZEoRHH9+r/ZGuVc7goF
	 1vqwfp5v2DEZj1Edu2K8kE9cMuUwiRy3s1IyR6pWL21Uzj3PwFCcu+HhR63jglSYN0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FQpiQzFivC5luJ1MPVdX+x/d5ebvljlITgLRTEUww/g=;
	b=Uzh8Hm986zSYTZsEjjpYLuN8810QTB9O9B8Wb+XSgowQ8cooW9MlMv5uH1EPm1hdDkJU
	 A3KlK94FbVmXiohrmLVZjEdcSMEX5VjO747UPGu2MReASocGnJoMOD/07LHt5NUn0qnOl
	 WqJQTTBNqzAKmqYOXjf9rvPxt4ZudN3avCpI58eo0uJQbDVuKNdfhM18PYcNoRxiHLCoL
	 Ljt/DwJtP6pYNSzbVvE8PBLmg3AwuFPWawXdvapsd/RbNNmuZi+8oHlmplQJIO70LdQH1
	 vADlXuW2BexLkBupxCOe7zahBKp+yQPm9SBWC86PSwwkEkKI0i1qX4HLZcg5xtjby8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Rg2qdpYk;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9EF6606A322
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 15:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9EF6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Rg2qdpYk
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3F4dCj3856790;
	Thu, 3 Dec 2026 15:23:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=FQpiQzFivC5luJ1MP
	VdX+x/d5ebvljlITgLRTEUww/g=; b=Rg2qdpYkM4r8NhqFl8/RVVD0bLnPNUagf
	uiGWMAhG9AttBy/heDHIsJq4cyIqXG2JMby7ynRcjjZsqzIy3rmotHOdNuKjOKxL
	8q4ejZfkc5uqxl+VJF3Ev52Rkhv/iIrt5EaGED2USLYPGbZUe/Bb2VPWxGrU4TIx
	hm5gGlw07DgrfpbFUs0+6PTCaEw9grSU1RxQjvzIfaxI7MbpvVSuHN0xm0BR5VgS
	Z92WT5P9ax3A/shZs/cRad5olbUjGdFhGpVXNC5bqAMotSoSJrqhbYyBUmxx/2fM
	YaPK5NcTEX6I+7vREVYaXMwVaLOg4GDYyeAyziyXypCzsbkpR5hcg==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf47new-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 15:23:37 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3F4WFf2100185;
	Thu, 3 Dec 2026 15:23:36 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jb2wa1twm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 15:23:36 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3FNZCX21561966
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 15:23:35 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A0C1C5805E;
	Thu,  3 Dec 2026 15:23:35 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 88FFD5805A;
	Thu,  3 Dec 2026 15:23:31 +0000 (GMT)
Received: from li-a84c74cc-2b13-11b2-a85c-acdd023f0674.ibm.com.com (unknown [9.61.163.177])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 15:23:31 +0000 (GMT)
From: Nilay Shroff <nilay@linux.ibm.com>
To: axboe@kernel.dk, mt4022@columbia.edu, hch@lst.de,
        mkhalfella@purestorage.com, bvanassche@acm.org, kbusch@kernel.org,
        josef@toxicpanda.com, tom.leiming@gmail.com, tz2294@columbia.edu,
        gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org, Nilay Shroff <nilay@linux.ibm.com>
Subject: [PATCH 1/3] block: remove RCU protection for tag_set_list
Date: Thu,  3 Dec 2026 20:52:37 +0530
Message-ID: <20261203152318.654390-6-nilay@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203152318.654390-5-nilay@linux.ibm.com>
References: <20261203152318.654390-5-nilay@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MCBTYWx0ZWRfX389s6Z+xLBEt
 9xqh0BRIHbol/ZyTZNi8ccBiK/88TPqpHuLfS6yK3HOMD+7CRKsAjrF8On2aW45msfG8JsPBpOO
 mL5GqvQIG4FrURhrembX1woOUvyZ5uA=
X-Proofpoint-ORIG-GUID: WR6J3Apo4c_vyrrDl5phQG3_KAJ3fV1z
X-Proofpoint-GUID: KBJpauSr-n6I1nOMUT6kopRLoRWZSBGC
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b11897a cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=Tf5PUGQkid9mkvnYuXkA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MCBTYWx0ZWRfXyTwF+h5Q9j0G
 Hb/DGzqz988QGoLcZEfDwQLvxdJgAz8szufs25a7OXnlnpoCpZVuj9G/ISSr3/+NCfbDwAiWcvg
 XKb7OuECxePsr7KYoesIgs5+O2Q41qu37Dwa1CfOeewe34Ma+ujliFCo9TYInK5t6VuDC/eRHKd
 0jUItpBwVJixF2q9PXO/toxWRi88xSJ98gq0xf5Do3Zl5BcjdHQfjxrC5Iun5QOG4RQvhGUuHr/
 wF1kiYvO3KhARHTLw/k2bi8GaJCilRbzE3N/lOcIAUhgLsZlhdV0Bg85hUTFmNebnCydHmnwzjr
 TC2DL/XmqYyq/QrZ+EAh4elwxuoPofMkVFY7NRe6/wpoupaXnMtbiR+Ob43pXbkgmuH7hqstVh1
 xJ58ksF1s5iQlz8QPCFj5AqO4jMpzcnGOYXWLllExH7EEReNvEImi+IRL3KsNMKWRZdFXitVCSc
 g5Y7mzIlZDYq+hGbTMQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030060

Commit 495f22c5a99a ("blk-mq: take quiesce_lock when removing a queue
from the tag set") ensures that set->quiesce_lock serialize both
traversals of set->tag_list in blk_mq_[un]quiesce_tagset() and
modifications to the list in blk_mq_[add|del]_queue_tag_set().

With both list traversal and modification now serialized by
set->quiesce_lock, RCU protection is no longer necessary for these
operations.

Replace the RCU-protected list APIs with their non-RCU counterparts
and remove the unnecessary RCU read-side critical sections from
blk_mq_[un]quiesce_tagset().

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

