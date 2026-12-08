Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720307;
	b=0UccBUxp+b2xUFOd3UaBkrIv0YFwqVwsZ5+NG5dK710FqIPx1pO9yHeCxM+TFbP6Xhx5
	 U6LThag9ajEuvXFEBvaYMBLa+YPT+190Ocs0aQnee6vetHrRG3f352PsLyxxo3qfvHj0T
	 jFxwAYjPrAJ4pvjJzFkSpkZUMVH1sd+tzr7Mr0EJL1aK17RijXflXL0f1lhM7pBXXqvq4
	 p5siNC+GY6HtkR15zIEiOFKQcPJnYowqfEVi6y52E4qU+nxgBq9duP44YAeXhDmNcYalI
	 fn7MdDE1H1vDYX1u0a5SMPReG5zmymiDyjlD0hRW1+Rb8oh5pr2tuEAmbFRUa3t3jEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720307;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NpV7bIZP3SmmfG/b91jXVZ1ncRaQow6bn62vMWgIvvg=;
	b=b8Y0ISPqR7DVlpI7iucI6xIBN3DZTl44E/f9cPce2ITowAnsNJmsyqeWMYd5/6KEt9Cr
	 53yUnKrMupCjo9pGfQ79c7BPGcQ1L33SRKAwf7SbIDVLEqb5cio371qNyqf0U3Ux/6BVl
	 H8ixtiop0WmBNn8ztlGu+aQsqmeKEExEKYLOFWqpYJ6PmOFJKX+ZlITSlvPa6+vUn54DV
	 iUk8NHTADWy9RREi8HX01yZgMlIHq6gAr7YCX73UNkdBn8GJicEkDASHTOkuvE8HzYOR+
	 LhafOKn9X6EgYMs7dsNoZRMIDsaEpHxyib2TA+dKb/FVkz5WxaeY+32RX+7vY3p4Pnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bTh3pXXe;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EA20606A338
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 08:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EA20606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bTh3pXXe
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUmEn3039982;
	Tue, 8 Dec 2026 08:58:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=NpV7bI
	ZP3SmmfG/b91jXVZ1ncRaQow6bn62vMWgIvvg=; b=bTh3pXXeCLZHvcdS5xq0Hb
	nWHSpBvepjDeHv1rIvFlmwCLG2eudJoOIgIq9T25CRn8ZQNjFblRJi9+8SUERx0k
	itA9bEpzNOa4ffZQDOOhv8ldE8h/kWTiciJ3Y/TtwPI6JNsvwlNAMQwMnNChoRiD
	VtfG56UpLteENMF1rssrJ3SUQXp5sFJE5sSx4Y+GBrOsABSLBZRJwkb9TD4vaoHZ
	MkXH0ZDxDw2v5oaxx8JbpgrWc2kOctCkE5abPVgVntL85yTtfaaFswBusc843Bun
	VJzM8AE4a671yfjWBYm/D2gxtsPqGPpOKmS8fCPlSc8l2w6hfEyig/giG78tGC4g
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3w92r-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 08:58:15 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88nwrD3029570;
	Tue, 8 Dec 2026 08:58:14 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxse4d-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 08:58:14 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B88wDgD64094614
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 08:58:13 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8D8DD5804E;
	Tue,  8 Dec 2026 08:58:13 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EB1395803F;
	Tue,  8 Dec 2026 08:58:07 +0000 (GMT)
Received: from [9.61.22.61] (unknown [9.61.22.61])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 08:58:07 +0000 (GMT)
Message-ID: <c9a3f999-5c7e-426e-b76e-20732a25aef1@linux.ibm.com>
Date: Tue, 8 Dec 2026 14:28:06 +0530
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 4/4] block: add context annotations for
 update_nr_hwq_lock
To: Hannes Reinecke <hare@suse.de>, axboe@kernel.dk, bvanassche@acm.org,
        hch@lst.de, kbusch@kernel.org, hare@kernel.org, mt4022@columbia.edu,
        mkhalfella@purestorage.com, josef@toxicpanda.com,
        tom.leiming@gmail.com, gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org
References: <20261208072646.3132859-6-nilay@linux.ibm.com>
 <20261208072646.3132859-10-nilay@linux.ibm.com>
 <f7d18d38-68ad-4280-adf0-8b1a386911ac@suse.de>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <f7d18d38-68ad-4280-adf0-8b1a386911ac@suse.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfXyPo4djWYsSyA
 KvTl/NTCoCkKAhTAz+KFOn2O1s3vQG0cXXO6CGaT3yjSKPKjuKwpzcXTpCZ2VzrZC+CkJVhVj6D
 bCnrDYHoiqkmNzcsxHEu6BEurZihclKnjaLN7rXwysV272w3NgScqteePluR1gBSfiODAMauUZB
 i7ksLSI1d1Z/rILjoutcm7GlO75yIBYYT/Lzqmmylqafb/MQRYsNTqx4GJHesEYtsh5/kSELJej
 OVHv4B+IA8fIR6QKzHwdTtRzKB6w2hH/xzXT1g5aPhqJkv3EHa20gSAzIVHlXa8thYOzXb059le
 EIMSKQNBHB/iF1ctaBr3D9CpToqGAf7EpClQbsXkCuFejjea8ZTZ8bNdON6FDWy0xT/7FOzqfG7
 7NjIFd3aFz2SJjD55cxDnn/N0ZNciFu/XNPGe+KbG0it6TpMLEJivSk5flXuSze6sVUY7O0/cyI
 rHkj4KA+o1w9207HcgQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfX3dNcjFmsE92k
 nqgz4BNTwKZ6v3ZfdBrkY0xZWHSrwMQ5qKdGUX+DdxXtHksGpHKAsRKwCFJiJh1pgvymerAP3Z+
 4iiaEO/bA6DcuGXCJmLThuXQEpTrVFM=
X-Proofpoint-GUID: IH7RI7RBkJGcOEB0SfM1AHiVBlE_9VEi
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b17c6a7 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=mainLegG7hRlEbo-M7kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: YmPhqLB8DGwDbEDk8TOF9T10LBrow5df
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080029

On 12/8/26 1:32 PM, Hannes Reinecke wrote:
> On 12/8/26 8:26 AM, Nilay Shroff wrote:
>> set->update_nr_hwq_lock is a read-write semaphore. Annotate functions
>> that require this lock to be held by the caller, distinguishing between
>> exclusive and shared ownership using __must_hold() and
>> __must_hold_shared(), respectively.
>>
>> Annotate __blk_mq_update_nr_hw_queues(), blk_mq_elv_switch_none(),
>> blk_mq_alloc_sched_res_batch(), blk_mq_alloc_sched_ctx_batch(),
>> blk_mq_elv_switch_back(), blk_mq_update_nr_requests() and
>> elv_update_nr_hw_queues() with __must_hold() since they require
>> exclusive ownership of set->update_nr_hwq_lock.
>>
>> Annotate elevator_set_default(), elevator_set_none(), elevator_switch(),
>> elevator_change_done(), and elevator_change() with __must_hold_shared().
>> The elevator switching functions are invoked from multiple code paths,
>> some holding set->update_nr_hwq_lock exclusively and others holding it
>> in shared mode. An exclusive lock holder also satisfies a shared lock
>> requirement, allowing the context analyzer to validate these functions
>> when called from either locking context.
>>
>> Additionally, add missing lockdep_assert_xxx() checks to relevant
>> functions that require exclusive or shared ownership of
>> set->update_nr_hwq_lock. These assertions verify the locking
>> requirements at runtime and complement the context annotations.
>>
>> The context analyzer cannot determine that set->update_nr_hwq_lock and
>> q->tag_set->update_nr_hwq_lock refer to the same lock. Pass
>> struct blk_mq_tag_set * explicitly to blk_mq_elv_switch_none() and
>> blk_mq_elv_switch_back() so its locking requirement can be expressed
>> using __must_hold(&set->update_nr_hwq_lock).
>>
>> Finally, add_disk_fwnode() conditionally acquires
>> set->update_nr_hwq_lock in shared mode for blk-mq queues before calling
>> blk_register_queue(). Since blk_register_queue() invokes
>> elevator_set_default(), which requires the set->update_nr_hwq_lock to
>> be held in shared mode, add lockdep_assert_held_read() before
>> blk_register_queue() invokes elevator_set_default(). A
>> __must_hold_shared(&set->update_nr_hwq_lock) annotation on
>> blk_register_queue() cannot express this conditional locking
>> requirement, as the lock is only held for blk-mq queues. Besides
>> checking the lock at runtime, lockdep_assert_held_read() also invokes
>> __assume_shared_ctx_lock(), informing the context analyzer that the lock
>> is held in shared mode. Similarly, del_gendisk() conditionally acquires
>> set->update_nr_hwq_lock in shared mode for blk-mq queues before calling
>> blk_unregister_queue(). Add the same assertion in blk_unregister_queue()
>> before calling elevator_set_none() for a similar reason.
>>
>> Signed-off-by: Nilay Shroff <nilay@linux.ibm.com>
>> ---
>>   block/blk-mq-sched.h |  2 ++
>>   block/blk-mq.c       | 20 ++++++++++++++------
>>   block/blk-mq.h       |  3 ++-
>>   block/blk-sysfs.c    |  8 ++++++--
>>   block/blk.h          |  9 ++++++---
>>   block/elevator.c     | 11 +++++++++++
>>   6 files changed, 41 insertions(+), 12 deletions(-)
>>
>> diff --git a/block/blk-mq-sched.h b/block/blk-mq-sched.h
>> index 5f3583fdfd47..530706a0d732 100644
>> --- a/block/blk-mq-sched.h
>> +++ b/block/blk-mq-sched.h
>> @@ -31,9 +31,11 @@ int blk_mq_alloc_sched_res(struct request_queue *q,
>>           unsigned int nr_hw_queues);
>>   int blk_mq_alloc_sched_res_batch(struct xarray *elv_tbl,
>>           struct blk_mq_tag_set *set, unsigned int nr_hw_queues)
>> +    __must_hold(&set->update_nr_hwq_lock)
>>       __must_hold(&set->tag_list_lock);
>>   int blk_mq_alloc_sched_ctx_batch(struct xarray *elv_tbl,
>>           struct blk_mq_tag_set *set)
>> +    __must_hold(&set->update_nr_hwq_lock)
>>       __must_hold(&set->tag_list_lock);
>>   void blk_mq_free_sched_ctx_batch(struct xarray *elv_tbl);
>>   void blk_mq_free_sched_tags(struct elevator_tags *et,
>> diff --git a/block/blk-mq.c b/block/blk-mq.c
>> index b7c124f7b7bc..430c45603ea4 100644
>> --- a/block/blk-mq.c
>> +++ b/block/blk-mq.c
>> @@ -5064,6 +5064,8 @@ struct elevator_tags *blk_mq_update_nr_requests(struct request_queue *q,
>>       struct blk_mq_hw_ctx *hctx;
>>       unsigned long i;
>> +    lockdep_assert_held_write(&q->tag_set->update_nr_hwq_lock);
>> +
>>       blk_mq_quiesce_queue(q);
>>       if (blk_mq_is_shared_tags(set->flags)) {
>> @@ -5118,11 +5120,14 @@ struct elevator_tags *blk_mq_update_nr_requests(struct request_queue *q,
>>   /*
>>    * Switch back to the elevator type stored in the xarray.
>>    */
>> -static void blk_mq_elv_switch_back(struct request_queue *q,
>> -        struct xarray *elv_tbl)
>> +static void blk_mq_elv_switch_back(struct blk_mq_tag_set *set,
>> +        struct request_queue *q, struct xarray *elv_tbl)
>> +    __must_hold(&set->update_nr_hwq_lock)
>>   {
>>       struct elv_change_ctx *ctx = xa_load(elv_tbl, q->id);
>> +    lockdep_assert_held_write(&q->tag_set->update_nr_hwq_lock);
>> +
> 
> Hmm? Why did you introduce a new parametere 'set' here, while
> keep on referencing 'q->tag_set' ?
> 
In the call path leading to blk_mq_elv_switch_back(), the callers are
annotated with __must_hold(&set->update_nr_hwq_lock). Without passing
@set explicitly, we cannot express the same locking requirement in
blk_mq_elv_switch_back() in a way that the context analyzer can validate.

Although set->update_nr_hwq_lock and q->tag_set->update_nr_hwq_lock refer
to the same lock at runtime, the context analyzer cannot establish that
equivalence. Passing @set explicitly allows us to annotate the function
with __must_hold(&set->update_nr_hwq_lock).

The lockdep_assert_held_write() can still reference
q->tag_set->update_nr_hwq_lock, since it performs a runtime check of
the lock.

Thanks,
--Nilay

