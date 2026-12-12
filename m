Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797082791;
	b=QrDjGW/6Qwg4knrpa0NLPJRngX+ODiAIDA/IOrUDLYoZXTH7EdostiojQiOpsC/gu0AZ
	 A+j3Lvoxoshm55q8vU3X42BgyZLeahJnJ1QpORXpx8PajPeO7lgE4AdqY8apsc23O8V3j
	 C1CqTkSWlk9nKt64Wo7f8b1VPDuf5FcLrVBKSjyykxpfzlVo39un1kjLS23veasa3h/kj
	 QPcmHKwWss/j+V8tgOmL7yJ0jwG1N6SErbP2IFDCyP732q+EfKrGxvjVOggkQNYxP0ldS
	 zwIsr78EPbSzTcZ7pCJ6XxmfNYm7/fVe7HxdvsNy06xy1K2oPs69JbkrTogN734Euvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082791;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+SioVIVq4F9K/ZPC5K6tKQVrFPomXf46mCxjI9/3guI=;
	b=lZmPVu2oVDkAp0PqTvdCDPH0Zcg6L57K0vMjWvULu2/g64gV+E4WafFACLUxzL7mdoHR
	 MWqY8oQSbzjyR67be0T47BRttM/eSlI7ngXUrb8fLnaY2AfDG7dnm4d2Frd+qu+zCn8wC
	 qA/yYEt7xJ+0sLzmerxo1FEw+IVKyHI65lEYwAKFQuE1bk7hWsCrd+9I67CkLfXqh0oVm
	 7V5AqtDZ00H/Km+yP12q/B6vb5kJIjsl+6hvn9kAFeuiTYPf1w0XOOPjffrBqg4MkXZTd
	 LOcHk7ILzLLFehKXoaMqloGgvSU8hejnymshD5kCfNUL8OEZ5TZ6F+g5WAFfv8tEJ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=eDa7XRe5;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C20606A331
	for <linux-block@vger.kernel.org>; Sat, 12 Dec 2026 13:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38C20606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=eDa7XRe5
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC6q6O42286494;
	Sat, 12 Dec 2026 13:39:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=+SioVI
	Vq4F9K/ZPC5K6tKQVrFPomXf46mCxjI9/3guI=; b=eDa7XRe5m0+huj4PP2DGKG
	YMuX3UdwPbY6S1VXrLGTsHAjRnedEYbNNlm3/L2BW9bIL+BF1Hb8V25tpRU1YgyG
	QWh77XutqXxT0elN5K774BBqITfoOkWEwXCk1fe5clVtWQUrUKT/0PfsndiSUKLQ
	xgTOg98OlakSHuOk/izWqo7dqfDZohFP/HOB1rM7zVtcAfMs1SSctVUQ0CT2XIEh
	z8RLyDmtrgpS5LaRn3pjT0aX6M1eXTOuzSLgot3SEviJP6KO9L59CMSgEjTPJhu8
	kcztj7MFD9YZX6IyU/hHeH70qrJbhyuA+XrE4MNGEbW2LuHANQ5f/ICWgjH85t/A
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygf9h6b-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 12 Dec 2026 13:39:38 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCAPX1S1571370;
	Sat, 12 Dec 2026 13:39:37 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jgynw9mrr-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sat, 12 Dec 2026 13:39:37 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BCDdbrj28115674
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sat, 12 Dec 2026 13:39:37 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0D70758052;
	Sat, 12 Dec 2026 13:39:37 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AA5C95805E;
	Sat, 12 Dec 2026 13:39:33 +0000 (GMT)
Received: from [9.61.177.59] (unknown [9.61.177.59])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sat, 12 Dec 2026 13:39:33 +0000 (GMT)
Message-ID: <bf57e6c6-6a04-4b5f-b5c5-fab9fb34faf6@linux.ibm.com>
Date: Sat, 12 Dec 2026 19:09:32 +0530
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
Subject: Re: [PATCH v3 0/4] block: remove RCU protection and add context
 annotation
To: Jens Axboe <axboe@kernel.dk>, bvanassche@acm.org, hch@lst.de,
        kbusch@kernel.org, hare@kernel.org, mt4022@columbia.edu,
        mkhalfella@purestorage.com, josef@toxicpanda.com,
        tom.leiming@gmail.com, gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org
References: <20261208072646.3132859-6-nilay@linux.ibm.com>
 <6b7edf2f-215e-4090-9ece-0b6eb5c28d76@kernel.dk>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <6b7edf2f-215e-4090-9ece-0b6eb5c28d76@kernel.dk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: KSZPTeCn3MYDkPU6_2FCep7dk3GGxM2a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA1MyBTYWx0ZWRfX0Ijerf4odBVh
 pz8IVGAi/Tnpt1RB9ZlZSjmPs16ZsroT7zaPLRimscMoLawZ8fE7unPV1bJFxACNeDe0mLf2T21
 3inHhSQfLUfM0HkELUeTScwc/Y6+tPg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA1MyBTYWx0ZWRfX5acXZ0g47qbl
 TwEKvhZ3fna6q2Cx0lE/eT4N/UC3NiNwlSgvX/N3ZbPNIG0ND9D/RMFtbghWIutaQtCneB9JadC
 KYoYcw/Jb0KKa6Tw7WbXDPKUPaGCLR1Z+Z1d5f92cKJzV2BfdwQwsD+YPgqdD5J5eLyvFUa7cOZ
 2lHMNBPakpAQs1c1lO47Pxb7KehPEi4uuvyN2FLLYYp5636+6yGPTh9ahxoNI+qejq9t4yIQgRB
 vjbffd9p//H/1jRzdPCnI+NmHgZ0OTuOp38rbjTUZ4ZJOYwr3SHuJKmZeDXPBNvlM7Xb/e+8Arc
 Bn4hdZx7Mh6fO+30ZslUA7BX/jiFwZPcTV/LoR/S+9qRgKIFjvi3RG+yGCEHFS6bHKOeFJ94hs/
 HP2IbtdIK2nRRs/F1dCyTpTqzADjt1ouV3rMxmUvQCWMGmHKMDNQpUKe6W9M7Kbs5FakGCJEzy2
 PeGADDYbK6gdqG1jLbg==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b1d4e9a cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=DjPReIM-pgwa-q7vgzQA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: KMCcooUZsvj0jR9TR8hHzMWIRE-zChZ9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120053

Hi Jens,

On 12/12/26 2:50 AM, Jens Axboe wrote:
> On 12/8/26 12:26 AM, Nilay Shroff wrote:
>> Hi,
>>
>> This series removes RCU protection for set->tag_list, as access to
>> the list is now serialized using set->quiesce_lock. Both list
>> traversal and modification are protected by the appropriate locks,
>> making RCU protection unnecessary.
>>
>> The series also removes the unused blk_mq_free_sched_res_batch()
>> function and its declaration.
>>
>> Third patch in the series adds context annotations to struct
>> blk_mq_tag_set and relevant functions to document the locking
>> requirements for set->tag_list and set->quiesce_depth.
>>
>> And the last patch then address locking requirements for the
>> set->update_nr_hwq_lock.
> 
> Doesn't apply to for-7.5/block, please respin.
> 

The series depends on commit 495f22c5a99a ("blk-mq: take quiesce_lock
when removing a queue from the tag set"), which is already in mainline
but isn't yet present in for-7.5/block. Could you let me know if you plan
to rebase for-7.5/block on the latest mainline soon? I'll respin the
series on top of the updated branch once that is available.

Thanks,
--Nilay
