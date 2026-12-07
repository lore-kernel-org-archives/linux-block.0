Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634516;
	b=Ut8pP8Q47GGLBtQmRn4Uxgynvc0Ljss8YmHKfvoezAcaGPC1NXUOYLoAb7jiXks5jDjb
	 vsy7aju0ZsIudfdG+powyMjMQVecm42a2tDFaXis6EO/kSfKkeX1bf+lMA9A/mghD0RuA
	 7M9FX+oEf4DXb7nKhNf4/JWc7jpyiAhYDCBP4wWzdGzidN9hlEP3oHTm1OQB+30Nf5h+e
	 8u4kwabZH6GpRZPa5CTjGvGl2RNLszCk/T112/99NOR/9oLIvF/XJORLD+6BrJ4asse0K
	 IrtaUtYKLFijhsxhr97GWDNinSGjOOgT5lHsKZl+Y0jBbkkCTXJYQiMz5xZxri9nriw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634516;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=teEoAhqpnA6D9+yAfSrnmn5C9fmPTGE9nOKfcF+w2N8=;
	b=TnpG27eN7MjXtLWJ2SkcloSR7pBAaKiMjDfv3/C5uXr8s931NizdQWfQKkzEoUomeMj1
	 ykac45mKzkFJ/V/cjyxP1arZf432JDAY21xUpiBY1A0prlJzxZ0GaSq94vuYJhhdWJSoq
	 h5KsLh+Tv6VzXEzbjypbCPX0WBJuOq6TyBZz5WPrAygPp9PWGSmIqKTB+Ox/k23ahCvGc
	 8obJOKwaFG5OkCnl1EyYyHYYctokGb1Ca/JBxpy7p0R1N7xUDN9iFEM9doH97fEk+Mm5j
	 GYCIMT0cLT1CN54likRuBVgWV/MKThjT4FbZE+kUzM9QsFoYxfySxJHyS5qz6rinZyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QID5OgLf;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79FDA606A68A
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 09:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79FDA606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QID5OgLf
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B770GOa1501065;
	Mon, 7 Dec 2026 09:08:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=teEoAh
	qpnA6D9+yAfSrnmn5C9fmPTGE9nOKfcF+w2N8=; b=QID5OgLfs+I+XkX/ULp6Uj
	6S3CV2d6igiSyqOVXs72EgFHwv7yqWKWS6krBez6yZ4hLCAiiRiHpVhRCdzI0LkI
	RvJTpzFwKhGCWmKVQCeBjzZ3tjp/pPZtREE8fvAZzi5j18TWLd8dLZJ5q+JPMSco
	gnbBMl+462wZeiNY7on6fojAKiyDb04m4xzVeqVjjlwYXUGSTECYtwFKdWrWs9Pf
	tOvgXL4+3PrhEg0K1qz+6iCRjWvWcS+63TPWqfb4KOYOgOp/LZzZA/mcqH7ke9Si
	iSiEDeA8xg7vCgJ4EAvWVlhrIBTOBI/TLafNaI8r2VM9Hi6k83fJEtuGeZorOarw
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3qx6e-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 09:08:24 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nhle1397617;
	Mon, 7 Dec 2026 09:08:24 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavmhct-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 09:08:23 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B798NGu7406286
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 09:08:23 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 01D6C5803F;
	Mon,  7 Dec 2026 09:08:23 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1C5F158054;
	Mon,  7 Dec 2026 09:08:19 +0000 (GMT)
Received: from [9.123.7.57] (unknown [9.123.7.57])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 09:08:18 +0000 (GMT)
Message-ID: <d82bd40d-db1b-4eba-a332-9c807ca83cd1@linux.ibm.com>
Date: Mon, 7 Dec 2026 14:38:17 +0530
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
Subject: Re: [PATCH 3/3] block: add context annotations for tag_list_lock and
 quiesce_lock
To: Bart Van Assche <bvanassche@acm.org>, axboe@kernel.dk, mt4022@columbia.edu,
        hch@lst.de, mkhalfella@purestorage.com, kbusch@kernel.org,
        josef@toxicpanda.com, tom.leiming@gmail.com, tz2294@columbia.edu,
        gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org
References: <20261203152318.654390-5-nilay@linux.ibm.com>
 <20261203152318.654390-8-nilay@linux.ibm.com>
 <9d8dd1c0-e9ee-4329-9d57-3d3eb07a4fe4@acm.org>
 <ac1e67a1-9822-4bc4-b0b4-ec1c88e71faf@linux.ibm.com>
 <af652a20-975e-426b-9b2a-211ddea55510@acm.org>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <af652a20-975e-426b-9b2a-211ddea55510@acm.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNSBTYWx0ZWRfX5HZ2Q4xw2jTj
 DaOOxhG1kg6Y68K8/zL/cu5rbfYcjPQtU4hMMmTrG9LXvid+dvrhsgiuGKTqOnD1NMdqDLxQUA8
 HMdYX51YNL5bW0InO2CAQDK1jcDfHf89WzlpgRtT58nKJuHSVtCjMbHvynAVUO/Ojfx14b3n1pe
 0WCwvGflPKY10n4Af6SVRV/YTwF9d0xIfo5G207oA+SOtV6XkWD81K2mR6puOXZi7obzXmKNX9D
 uv52agO76eBcFFj+HwuraJqzplUtnNGpnZk0ZOkqujg0tvCq9QjTYJmE0r5DzWGTz6REIju2S9l
 nnFRbyB5BrD+HfWZS2IjzS0eIRs2RINoYwQqFJ3RGlJkSZB2CtQI5s/FGZFmkbNtz9NixG+zBWD
 HaCp1n0ynUjGrwbyrN/n1VrXT/CAjbgAyutJ0Vdvj/p/vSMb19cJHQ+tJdtCPGK+YUBDBmLPumt
 pePx/CigNRH2HL5ul/A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNSBTYWx0ZWRfX6w5rQxXjsNGG
 eN0Sh5t0/3aOL/anfUi1gLZZuQ+g4vSNxMv59HCSGSB4oKPjedw1NyJudxF/IlOAV/GJEx9+BPt
 o3hxB0MdyUexr2/Th0N4LslbKT6YSWU=
X-Proofpoint-GUID: TN3nsnOZYuTiddeTtmndh9aaQwSwUQfR
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b167789 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=Tob4gB54JyeEQLur2SQA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: qWzo-bztoOthWKudTgZjQLxqc6bIAaCM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070025

On 12/4/26 9:57 PM, Bart Van Assche wrote:
> On 12/4/26 1:36 AM, Nilay Shroff wrote:
>> Alternatively, I could also directly make use of context_unsafe(...)
>> as a statement expression and add both initialization under it, like
>> shown below:
>>
>> context_unsafe(
>>          INIT_LIST_HEAD(&set->tag_list);
>>          set->quiesce_depth = 0;
>> );
> 
> This sounds good to me.
> 
Will address this in next revision.

>>>  >  int blk_mq_alloc_sched_res_batch(struct xarray *elv_tbl,
>>>  > -        struct blk_mq_tag_set *set, unsigned int nr_hw_queues);
>>>  > +        struct blk_mq_tag_set *set, unsigned int nr_hw_queues)
>>>  > +    __must_hold(&set->tag_list_lock);
>>>  >  int blk_mq_alloc_sched_ctx_batch(struct xarray *elv_tbl,
>>>  > -        struct blk_mq_tag_set *set);
>>>  > +        struct blk_mq_tag_set *set)
>>>  > +    __must_hold(&set->tag_list_lock);
>>>
>>> Both functions have a lockdep_assert_held_write() call for
>>> set->update_nr_hwq_lock. Has it been considered to add
>>> __must_hold(&set->update_nr_hwq_lock) to these declarations too?
>>>
>> Yes I considered doing that but then realized the scope of
>> annotating set->update_nr_hwq_lock is much bigger then only
>> annotating these two functions and so thought I'd address it
>> in a different patch covering all relevant annotation needed
>> for set->update_nr_hwq_lock instead  of adding it in this series.
>>
>> That said, if you prefer, I could add one more patch in the same
>> series to address locking requirement of set->update_nr_hwq_lock.
> An additional patch is fine with me. Leaving this for later is also
> fine with me.
> Okay then I'll add an additional patch in the existing series to
address all needed annotations for set->update_nr_hwq_lock.

Thanks,
--Nilay

