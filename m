Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442896;
	b=fr6GCGZhuik0Az0ABQEYcpNIYnVVnoKIFcoAPS/pMYcrUVivysLdu2LfTS9vcOg1+2UI
	 Bqm7uBX/udHxXorwgg9t8rQdP0HMaW/C8YSUjjs2VUwsOQKof5nEdfvoPC1YdXSjW9CQC
	 0sfML7oachCmlxCaquz0tdj1Io6HjhmuPsGB+WRiQHUAUmfB+xcV8aPBLoMTeLSJc84nx
	 dTGUoBO4sQj+pWiilE+5pFGMNDIh7ZAGBFtPw+f2vrkfl40FCUushHU5QrEdKFm1YN1KJ
	 9c/MtaPQwk/WEuJ8VXZr0navXUlYAjIUgi+L3+CrrtmN+i6UOFfE+BwtA0/ylFryscw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442896;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=thfpYrnlpnGV9dUvwZd82zac33IRIcBNJWZaydkmX3E=;
	b=bhbWBhpsnNZTl7F6QnZR9ZsoRh5mHJzzKZF/XT58xYZmbAhB+HFwFMXc4lHa7QCS1iSj
	 PwbcSHROC2p8kw4QjAhWn5VlBZA77XgGUdoRNaM+kqUxEBbG95dP7FOQ6bPzen1ySnggM
	 ayxcMDhiCae8+jGSJADeYCQuNXG/5/dJtBtKhkZLql1tqHldBN9GQZUrLoDWQ6p9C/WK0
	 o5yDO7ZPnnu/q6H8648Mh/Yz3XiA4+uhHwEo9tfoF44TjA1DOAxBAZgsHDPmijVbQNTLH
	 ti6NsSF5VmCfG1a1eycoP3GrA51I0lKoOF8eCmgiBTWiu+LoEHkzaMOtXkBbTvmCtkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=C2rbNHCG;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC40606A334
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 17:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DC40606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=C2rbNHCG
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGG0JNK4109538;
	Wed, 16 Dec 2026 17:40:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=thfpYr
	nlpnGV9dUvwZd82zac33IRIcBNJWZaydkmX3E=; b=C2rbNHCGpcMAYE0jOMcQzn
	Tz6Kh+IQg+CYrzRlbn8OdsUdj70nYkhcNp7otx30uF3riQxwASpUtZKIPG6ARFCB
	P5irZfWAYZ0zVEqDXfRMrv+78L7ll1A43//+wB7+DX9dUeF3berH6tGWC75mCgiG
	9mS8JrlL/yRsXc5/34qgJiKEjLSJAfwvKRVf8KyNn+7+ZvrOwDEwfOgNzQ4zU43+
	DTWT0WAVbBXaEyLMyXkpv4w2OZHKgtcfHC4HVTQDlj+fz+fTMqUKpPWBucheo7R+
	Zg5zuYe8IDcfWTrUWjPW/J8zAhaqPsdcV9eqlSH2hxYnFATWqXmJ5jlcq4GLd0zQ
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbpawc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 17:40:39 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFnMVI3571233;
	Wed, 16 Dec 2026 17:40:39 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jknvfa2uv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 17:40:39 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGHecha25493870
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 17:40:39 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D716158064;
	Wed, 16 Dec 2026 17:40:38 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6A11858054;
	Wed, 16 Dec 2026 17:40:31 +0000 (GMT)
Received: from [9.61.108.98] (unknown [9.61.108.98])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 17:40:31 +0000 (GMT)
Message-ID: <cfb2cdf8-11c6-4d1b-aed9-3abb9a9bfa1a@linux.ibm.com>
Date: Wed, 16 Dec 2026 23:10:29 +0530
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
Subject: Re: [PATCH v6 2/3] blk-cgroup: use a request_queue rhashtable for
 blkg lookup
To: yukuai@fygo.io, Christoph Hellwig <hch@lst.de>
Cc: Jens Axboe <axboe@kernel.dk>, Tejun Heo <tj@kernel.org>,
        Josef Bacik <josef@toxicpanda.com>, linux-block@vger.kernel.org,
        Tao Cui <cui.tao@linux.dev>,
        "Shin'ichiro Kawasaki" <shinichiro.kawasaki@wdc.com>,
        Johannes Weiner <hannes@cmpxchg.org>,
        =?UTF-8?Q?Michal_Koutn=C3=BD?=
 <mkoutny@suse.com>,
        Jonathan Corbet <corbet@lwn.net>, Coly Li <colyli@fygo.io>,
        Kent Overstreet <kent.overstreet@linux.dev>,
        Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
        Mikulas Patocka <mpatocka@redhat.com>,
        Benjamin Marzinski <bmarzins@redhat.com>, Song Liu <song@kernel.org>,
        Andreas Gruenbacher <agruenba@redhat.com>,
        "Matthew Wilcox (Oracle)" <willy@infradead.org>,
        Jan Kara <jack@suse.cz>, Andrew Morton <akpm@linux-foundation.org>,
        Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>
References: <20261216031855.937946-1-yukuai@kernel.org>
 <20261216031855.937946-3-yukuai@kernel.org> <20261216054823.GB19461@lst.de>
 <b600c7c5-ae27-44ba-8287-26108c943b3a@fygo.io>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <b600c7c5-ae27-44ba-8287-26108c943b3a@fygo.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: Oj2pLcbDQ0sjw4G8R-LwSy5qvDJ5_8KP
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b22cd17 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=kuCcETgn_Hl8R8Cd8AsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OSBTYWx0ZWRfX7o4UUScFJ0yJ
 PzVcRj27FIs57FOKcDtlcLkWUgDysuCECOV2NE4kBYvxid+RR9DJEoYHo3mfNr65p2MuSMASSDO
 H36xbgTBtjRXVQCZu2fhkRBBiBfve1APNBUzRs1eRYulKmLpn+JxLEZbjY5B1TXvInngTyYT4VK
 l+/r6zyHFG/rmULvN2SVeZPRtm3hnfMOQCN5MH9Cn5VmsvKUO+hQPCIYNyqcBlykyJ4oyjtyLPX
 L5OwQLCdfdd5jBWTr0lFa6pATP6EXYhuFSiEzW0otLUW+aU9MMnHGq5IMkhTWtC6ieWE0ZQi/rO
 K03vT2f+45OyKX9ULumWKgkyaUQL0NVJPAZU9q22ZSbyUfhbYrQ6Zt12ZyElcsuZiYds54/uOr8
 npKc66UqTnhtZqdd6qgkydchwYfDdxpRkGYc90ZdgXpq3PXQa/kmKjmgV1M6530DHJ0VSFC8Be/
 2fA4HHdEHpHCOIP/gkQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OSBTYWx0ZWRfX2P87fjtHTeDj
 9bGZznHWqVec0PdPpwOkBg1AyzgdQ1QSzsIXnA7NK/mpcuICojYghnO6mD9TdN208vulfG8znLT
 uue6wEQp9YSFAgVmNf0TezuWL81M/DQ=
X-Proofpoint-GUID: Oj2pLcbDQ0sjw4G8R-LwSy5qvDJ5_8KP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160069

On 12/16/26 1:12 PM, yu kuai wrote:
> Hi,
> 
> 在 2026/12/16 13:48, Christoph Hellwig 写道:
>> On Wed, Dec 16, 2026 at 11:18:54AM +0800, Yu Kuai wrote:
>>> +static struct blkcg_gq *
>>> +blkg_lookup_any(struct blkcg *blkcg, struct request_queue *q)
>>> +	__must_hold_shared(RCU)
>>> +{
>>> +	RCU_LOCKDEP_WARN(!rcu_read_lock_held(),
>>> +			 "blkg_lookup_any() requires an RCU read lock");
>> What's the advantage of this somewhat clunky annotation over
>> lockdep_assert_in_rcu_read_lock?  Or do we even need any of them,
>> as rhashtable_lookup surely should assert the rcu usage itself?
> 
> The __must_hold_shared(RCU) is added because Clang build will complain without it.
> This is raised in earlier thread:
> 
> Re: [PATCH 2/3] blk-cgroup: store blkcg in bio instead of blkg - Nilay
> Shroff <https://lore.kernel.org/linux-block/49d724b8-57c6-48fc-8099-69cd1b072351@linux.ibm.com/>
> 

The __must_hold_shared(RCU) annotation is required because rhashtable_lookup()
is itself annotated with __must_hold_shared(RCU). Without propagating this
annotation through the call chain, the Clang context analyzer reports a
locking violation.

The clang context analyzer requires every function in the call chain leading to
rhashtable_lookup() to carry the RCU read-side lock annotation. This includes
all intermediate functions, starting from the function that acquires the RCU read
lock and continuing up to the function that calls rhashtable_lookup().

The annotations allow the Clang context analyzer to verify that rhashtable_lookup()
is called with the required RCU read-side protection along all possible call paths.

Thanks,
--Nilay

