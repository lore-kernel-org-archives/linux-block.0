Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035659;
	b=LYu9s9EVWKXIbCyTcoVUkXRFobQf9xQgTzcgk5GsE3NpH07sUDeZtl5FGLHOHtMO/2o8
	 Xh+vf4P0QkyN4y3sAABSpTnmu9KY5EIWyWo87aGzAysqD94jAaNKhnz5GuLdYktKmI63D
	 jT80o164Mn4EjdgaKHETWNRTrQ1oe/GnW9+aJHPRFLFA3dJF1xauUXXYIEWiY0eK0GfqA
	 evNywd9RhtQZhGHCKE9nxz79RTYocroebfosyYrFDhBVH4fvKOoACWOv5KuS693sAF6p3
	 lweBfoYGnCU4XuT9Of0darnxT96oKUDFzIxCbOCrq+t+mJv6auopWJp5Fhp202JF2PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035659;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=90Umf066W8/E8rCFKPUIN7+mRrBVKSUNx+4nKABbXiM=;
	b=iq+HCaS/u+MfHlYdgUhzIS2VbvNYbwN8rsVolFiTy4pwFeI2WG1F0Vtp0OPta3p98v1s
	 nUatOK7qgMZBIteQODRVQ81G71RRtBKyLyGNT51J17hJ80Eeydaw+YsqxtW7CLehTs4Ne
	 8Pq2bgCaUk768WrHTY4VEL76Mhndj53E4OSd/2KTRETvirbb3Z8rRrvo+FwvpI3Xjb8C+
	 wCYul9jkOqG5Xo5rGGBNvb0rvd03W1wDUFuiRPuG+xLYUbzDgdSqNIeS21McbGeZY+Ex6
	 len++mopgDl/YkH1M7oa1oBDodPM4wrqk8JFWXDo0HXZVWneKPuczoMw1DowhH2FrZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hsnsF7Df;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F05C2606A31A
	for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 14:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F05C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hsnsF7Df
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BND0IUG3593901;
	Wed, 23 Dec 2026 14:20:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=90Umf0
	66W8/E8rCFKPUIN7+mRrBVKSUNx+4nKABbXiM=; b=hsnsF7DfH8EITvEuaRzVAt
	3t7fyULa8U8fpjCvJWwRw34631LIQVgRIJ4DFklnQiC3+ac/hOw8D4N0DfZJ/sAo
	Z0XIiPEj61UYRymR5tkt7E/rKRcx0MwIASG3iM6VF3UWKiHY91aiglguHZ7fO5YE
	CoX+8iuS9gUlJsrkfrpx9DnUQWPiMAFpPeRjFaC34DHsYLFyruOj+UN27yWfQn/+
	5ICVufQt18MG2w16cLeXc2D/sLaG5BZG77oPfZFkkdNo5yKmUn8gupLHDV45vWoF
	Heuf9orVqHHyvaiggduLOkt9KOc5QFBXg9calTlstIK4EVNbo0See+MM9HngS0Bw
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jqeefptta-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 14:20:50 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCYU0k2179668;
	Wed, 23 Dec 2026 14:20:49 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqswtku2b-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 14:20:49 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BNEKmtr5702406
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 23 Dec 2026 14:20:48 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7170F58056;
	Wed, 23 Dec 2026 14:20:48 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4B3DD58065;
	Wed, 23 Dec 2026 14:20:46 +0000 (GMT)
Received: from [9.61.17.191] (unknown [9.61.17.191])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 23 Dec 2026 14:20:45 +0000 (GMT)
Message-ID: <8721dc6a-80d2-46c2-ba20-72f9215a4e15@linux.ibm.com>
Date: Wed, 23 Dec 2026 19:50:44 +0530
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
Subject: Re: [PATCH v2] blk-mq-sched: preserve nr_requests and async_depth
 across nr_hw_queues updates
To: muness@gmail.com, Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Yu Kuai <yukuai3@huawei.com>,
        Ming Lei <ming.lei@redhat.com>
References: <20261223-preserve-nr-requests-v2-1-5f98daf7747f@gmail.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261223-preserve-nr-requests-v2-1-5f98daf7747f@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=d9NgWhjE c=1 sm=1 tr=0 ts=6b2bd8c2 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=pGLkceISAAAA:8
 a=VnNF1IyMAAAA:8 a=wolUQ0DjrIV74tCB1EMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: yWA3K4z_vHabzy_UxYDaBJlMj8no33tH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA1MyBTYWx0ZWRfX7cI1Lepew73G
 RmTCG3XZ7YRCclL1iCmJWHYhhyvtsmjfiM4Swoo70rPYBFBbhGLAKem5HShzuS8aw92nbAsfc3a
 wMyJmel81lILpOAL2A7w9bhZZHZr/bmUdZ8Al58e7WkXkv67ue16Q1Zsri3RtWy2M6vXi/+JvPm
 DylEdBhCo5f/unrSIACJw+/R3EoKDYY2XwMclca/9NEpJVZFYhPVECubtkUFW0H5OkcEQhIEi30
 FU1tjrJUIV6X6XVEzJllrdqxnscaXIR5pL+8RTvverIV8uQHhFDCNpihyqsUnCqVoEntZrBZpWa
 5te2nEhFAE50muIjZqnwjKGb9vh2VVA10qx8/Xcy6aE/hbxf+q4UzQ9gwRH6LFzXBZgNU154bAa
 Lr2EY0Ql+kZ10OHqL529vHy+xBiW/jBUzCld9E3gT+gNehnOmU79zDleLNGSlzrL4Ox/UnkpZVf
 AXPRuVp9vgz9esB5e+g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA1MyBTYWx0ZWRfX8Fuggdaqzzcn
 ZnNh/XEklvVcVNfJJJ9De/bDoJV2W9CsKE+nQKFAsuegoDbRTivwOHBf1Hqm5dfrCMOzNpsayCm
 +SFwdwWyKezwEaKrEcj2j3AA8TChDNM=
X-Proofpoint-GUID: 9CHOML3G3awk0mkbOUgV90V2NnLmahbw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1011 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230053

On 12/23/26 2:00 PM, Muness Castle via B4 Relay wrote:
> From: Muness Castle<muness@gmail.com>
> 
> When __blk_mq_update_nr_hw_queues() reallocates scheduler resources for
> queues that already have an I/O scheduler attached,
> blk_mq_alloc_sched_res_batch() calls blk_mq_alloc_sched_res(), which
> always sizes scheduler tags using blk_mq_default_nr_requests(set). On
> reattach, blk_mq_init_sched() overwrites q->nr_requests with
> et->nr_requests, and each scheduler's ->init_sched() resets
> q->async_depth back to the default derived from q->nr_requests. This
> silently reverts userspace queue/nr_requests and queue/async_depth
> tuning after events such as controller resets, queue-count changes, or
> resume.
> 
> Pass nr_requests into blk_mq_alloc_sched_res(). Keep
> blk_mq_default_nr_requests(set) for explicit scheduler switches in
> elevator_change(), and pass q->nr_requests from
> blk_mq_alloc_sched_res_batch() so the existing queue depth is preserved
> across nr_hw_queues updates.
> 
> To also preserve a user-configured queue/async_depth, save
> q->async_depth in elv_change_ctx before switching the elevator to none
> in blk_mq_elv_switch_none(), and restore min(ctx->async_depth,
> q->nr_requests) followed by ->depth_updated() after reattaching in
> elv_update_nr_hw_queues(). Guard queue_async_depth_store() with
> down_read_trylock(&set->update_nr_hwq_lock), matching
> queue_requests_store() and elv_iosched_store(), so reading
> q->async_depth in blk_mq_elv_switch_none() is serialized against
> concurrent sysfs writes and writers get -EBUSY rather than a spurious
> -EINVAL while the elevator is transiently detached.
> 
Maybe the above paragraph should also add the reasoning,
"blk_mq_elv_switch_none() reads q->async_depth outside elevator_lock and
so we need to serialize concurrent update to q->async_depth in
queue_async_depth_store() with down_read_trylock(&set->update_nr_hwq_lock)".

Other than above, this looks good to me:

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
