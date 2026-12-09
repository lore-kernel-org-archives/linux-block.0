Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797296;
	b=ac9UOQ9H3pkg+gUhB9Jt2VQXUAZ9B/cGkW8HNYFQTNKnEuRFvsvS2/4da8EbiTC10031
	 qargKtbUXQPPTdqoY1S/iDNei1qJhk5cKYeeoJFEglhD8HBP1Devr0e6tDy/gO/rGP7w8
	 EzL1s1XUY0RPem2bMqsPKWO96uh/u+As75SJ5slr8KO99AyHUc77GF7t8mk3GlVQUUjs5
	 Whc8aVcbVGw4aMTer/b313IJnEgR/aMi20uNpJcEZx4Q64p521SlaBIyeNtAP6UhggCp8
	 efEKZ/4v6MIHSLfQ0RdRb3fTCNsYoqUtLouFYn8v8OeB5d+4uy5Olk6RfUWGVoEQbCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797296;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+V464ULNjAZkKMDXmVzJGazrj2Vg91MvgsVq92zPhYM=;
	b=xK3sc11V3wPZZ0iiZNGB/MIpyJMJY+7U63SmNuudWz4xYAFCSP++N4SWu41f5ZwfjzUo
	 CYcYMUQvJzkFb/Ne4WVtjy7m4Tjw3xTcKMeb8C1f15sKTN7UXhNKrE4FHoFiwg41/hzN+
	 2OcpTQATzT38jFx8diF1NjmFUfm5W11wlD4oFkIVLmIaMOvYXWp7+MvtFYf9G3zD01aGh
	 sghndyMqTpiD+/lKrDcusVQ7n7vj6EVq4YMxi8oWupfuE3Y871Y8pObU1LQaBVPtqNT4C
	 FZ9RCEC2hFErQjO9aigHTuOVEdAc5oU8llUCB4ORdLNASLTpDtoGlA0vMRiPn3ilBMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="YS/JgZr3";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 418DD606A31D
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 06:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 418DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YS/JgZr3
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8L0Jgq1887171;
	Wed, 9 Dec 2026 06:21:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=+V464U
	LNjAZkKMDXmVzJGazrj2Vg91MvgsVq92zPhYM=; b=YS/JgZr3+XQslg01UwRRms
	qQ0sfsomLuOjwPLSkeXmPQP4DXcdDscn7gJB4VDFxAgVJgRBqJWuw82sUKPwN5sQ
	+fXjevKwnlrW81CXRjw8oEJLg1NueqafQwHooG/5MIz9+hRugPTOEI9am4eMWvsr
	mLOHZgIFAqLHfuOqEQa3pMG4EK/+Yjmw5cQjQjO1665FkNVQEtjYjE/q6NGc4eIE
	cGDBQxi7p2pCJc+4rJ0EfXGJ8C/8dWhX2gpOu/AIeNqWKfZZ8EuZn3iCZe5G0XjR
	TeGJzbshAE6tFACyB50ua/dhGtVVBNoBdza0EWdB4BOgClcxdWTLZ8vOk6wlYnhg
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qepbd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 06:21:20 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B956Yhc292250;
	Wed, 9 Dec 2026 06:21:20 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j685v0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 06:21:20 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B96LJxR29229648
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 06:21:19 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2162B58055;
	Wed,  9 Dec 2026 06:21:19 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BACFE5803F;
	Wed,  9 Dec 2026 06:21:15 +0000 (GMT)
Received: from [9.61.101.134] (unknown [9.61.101.134])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 06:21:15 +0000 (GMT)
Message-ID: <5e18fe79-72c9-4de7-a7e4-32ee0d1ab709@linux.ibm.com>
Date: Wed, 9 Dec 2026 11:51:13 +0530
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
To: Bart Van Assche <bvanassche@acm.org>, axboe@kernel.dk, hch@lst.de,
        kbusch@kernel.org, hare@kernel.org, mt4022@columbia.edu,
        mkhalfella@purestorage.com, josef@toxicpanda.com,
        tom.leiming@gmail.com, gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org
References: <20261208072646.3132859-6-nilay@linux.ibm.com>
 <20261208072646.3132859-10-nilay@linux.ibm.com>
 <5fd3ce1a-27a8-40be-bd76-38b0f62e3b02@acm.org>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <5fd3ce1a-27a8-40be-bd76-38b0f62e3b02@acm.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: mc-fmxDBIhw7hsACveOqKc-C_Cwz_sJL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMCBTYWx0ZWRfXwIloyOflvPRC
 waDly45eahEZEcHel4da7PDiFv65dIWk5239bO+noJtF2+lA5VOq/P4WlCKOVHCZ18JA+bgcZUr
 IL65Ucl2z1yl2b90yPgm4Z/7J54LFOo46hJl3PLE9Dnt5ZAsDDNLSNkMnXe5IMrPSwLw5n8Sl41
 qCDKf0Hc8fLSgZb7TVJujJ/MP5HGhJ9R7q5Uef1IyBs4HRARNExp9ExmgR/8MYKqSbWKwv+o7uk
 GsXnypGxngffnOStKlAjFRSClAT2jsk/lUFGf6mhwhklOiRBuHSnS8sIMokWOpqqkIm81jGqhOo
 8C86/DvmyIzQlCq3hvYR9+7K1cLOz4xlnjmaCb9wmHD7y9p3p6+UYnxUPzT3YTo5bLzGHPEcg0s
 4qvgIbFmQHpMoC9BQacsIbvH/wKbY5s6yuHolCzCUA7e7yBlZ+urJ1PnOl7+vBn9MLDMERLSuJZ
 dp7cdT/zC0pMos9TSsA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMCBTYWx0ZWRfXzezeJ0HpXSvq
 HG5ecDlckH9FkV47lXsZOHNc/jfP0WeDfvSQO1esqAyFvCiuZgzTEb3cAHMXBTBWOfnZ2pJZEBC
 JH/4N7/t9oAze8acMqdLJPGkMMQCKu4=
X-Proofpoint-GUID: MZNXIFiSgx60P3J5dK8nQWAu7fxM4tHb
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b18f361 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=bz8gn-yFZm2ef_OTX_QA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090020

On 12/8/26 11:28 PM, Bart Van Assche wrote:
> On 12/7/26 11:26 PM, Nilay Shroff wrote:
>> +static void blk_mq_elv_switch_back(struct blk_mq_tag_set *set,
>> +        struct request_queue *q, struct xarray *elv_tbl)
>> +    __must_hold(&set->update_nr_hwq_lock)
>>   {
>>       struct elv_change_ctx *ctx = xa_load(elv_tbl, q->id);
>> +    lockdep_assert_held_write(&q->tag_set->update_nr_hwq_lock);
>> +
>>       if (WARN_ON_ONCE(!ctx))
>>           return;
> 
> I prefer not to add a lockdep_assert_held_write() statement here because
> it is redundant since there is already a __must_hold() annotation on the
> function.
> 

I understand your point. However, __must_hold() provides compile-time
validation through context annotations, whereas lockdep_assert_held_write()
performs runtime validation through lockdep.

I think retaining the lockdep assertion would still add value for kernels
built with compilers that do not support context annotations, as the locking
requirement would continue to be verified at runtime in those configurations.

>>   static void __blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set,
>>                               int nr_hw_queues)
>> +    __must_hold(&set->update_nr_hwq_lock)
>>       __must_hold(&set->tag_list_lock)
>>   {
>>       struct request_queue *q;
>> @@ -5189,6 +5196,7 @@ static void __blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set,
>>       struct blk_mq_tags **new_tags;
>>       bool queues_frozen = false;
>> +    lockdep_assert_held_write(&set->update_nr_hwq_lock);
>>       lockdep_assert_held(&set->tag_list_lock);
> 
> Same comment here - the two lockdep_assert_held() statements above
> duplicate the __must_hold() annotations and hence should be left out.
> 
>>   static int elevator_change_done(struct request_queue *q,
>>                   struct elv_change_ctx *ctx)
>> +    __must_hold_shared(&q->tag_set->update_nr_hwq_lock)
>>   {
>>       int ret = 0;
>> +    lockdep_assert_held(&q->tag_set->update_nr_hwq_lock);
> 
> There is a mismatch between __must_hold_shared() and lockdep_assert_held(): __must_hold_shared() checks for a reader lock
> while lockdep_assert_held() checks whether either a reader lock or a
> writer lock is held.
> 

elevator_change_done(), it is called from different code paths, where
update_nr_hwq_lock is acquired in either shared or exclusive mode. I
used __must_hold_shared() because an exclusive lock holder also satisfies
a shared lock requirement, allowing the context analyzer to validate
calls from both locking contexts.

Similarly, as you mentioned, lockdep_assert_held() checks whether the
lock is held in either shared or exclusive mode. Therefore, I think using
lockdep_assert_held() here is appropriate and consistent with the intended
locking requirements.

> Otherwise this patch looks good to me.
> 

Thanks,
--Nilay

