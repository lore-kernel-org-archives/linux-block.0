Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404499;
	b=3b4sqrrRVkSOo6OHORMP6EiocU0RYrBlQYvkMXPIuJ6nvtkCVASntl+pzsgC9ekrXb2l
	 /n+Zw8zWG03LHV4JyUaNrLmq/GYRfsJ9MbRIwnIOovuEtmfrVBQVFaRNAlem7WnZ6reOm
	 iUOCbNKwGKAnA1MOAhAj5FxiOrN9sSxZI+G+0Z8ICm+5rgPGDM6cvNUgo6rA74WtBGyVy
	 XZ9cZhL2dTi3UxqLWEN/CsTTPSFeRDAMRle+P4aInrVcbgV2EdtX+m6TetI/HJTFYVjR/
	 70I7iW+9VF3e4P5HnwKBZ6G4vZYmol6KFOPH1lqUQhiVI/rIURTITJ181wg2OnO0sNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404499;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UfGOdJp6z4zgix1taRSwg5CygZtys5hC6B57ElKd7ek=;
	b=NKbkGtzRFyoL8XDSyMsPPWazWaal7yf3QX/MvgpeI8JxfRR3+CWJKgukyPJc+pBhZwna
	 +wHYKcPkMzpwD0WaxRFuzlJHFPRXOlixXkfcukNDwMZj/yN8jXxhirPyE59iTFSa9jGEq
	 CnDUVr/ueW/+/LLxDBBRM6YcwWkHKcKcUK2CkuD/poshltE01ke1b88VTalLyxXmWKLij
	 QQA/QefvN3C8PJiSI+nhfqCTmfpCIl5zSDKjmqL/WwrKwiIrPe4EoUAqF68bB0tk/JQjm
	 NKVHN54sccIca8Rw074yDx176c4u0ti8SN/xPQ6K6pprcRqmzLfMWEEgyNjt/iy5ksQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tZ2+CTXB;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF4C606A31D
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 07:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAF4C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tZ2+CTXB
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG20Oj62395859;
	Wed, 16 Dec 2026 07:01:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=UfGOdJ
	p6z4zgix1taRSwg5CygZtys5hC6B57ElKd7ek=; b=tZ2+CTXBoS6DspFVzBaxQY
	azcii9aTy2yI85iDg9tsnCGBNtnfW7nEcng7HTHXcaIrnXzDEYOXNkq/+fLkn2bk
	sN+Hhh2ju00rC6tJxBxlPgsmGY9pt6h2YXLJCZSEzcdBe83vTvQ3r3K3wXhycClG
	9gN3BLfX/bBEmQGKUM2o33g6dRm3HCA22Daeiu0JqJrKjJsLLh7HF44j7plAWIra
	Wckxgi3e6dhyyCY8nsXU8A/cQjXt3Am1UZj3qw1FHVp+AVo3T/54rR1n5XzoYFeu
	gYIXm4n2iVt3dUSIgqysEKUEE/nuoYUJ3HMVUBHBJgGwbb5ydNUY8YBIoa1ddjKw
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygmkwkj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:01:04 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1nTh83384237;
	Wed, 16 Dec 2026 07:01:03 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk725uk51-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:01:03 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BG713Bl15794930
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 07:01:03 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EFD9958050;
	Wed, 16 Dec 2026 07:01:02 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2501B58054;
	Wed, 16 Dec 2026 07:00:58 +0000 (GMT)
Received: from [9.61.50.65] (unknown [9.61.50.65])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 07:00:57 +0000 (GMT)
Message-ID: <6f41a983-dbd7-4e79-b80a-110110792e68@linux.ibm.com>
Date: Wed, 16 Dec 2026 12:30:56 +0530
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
Subject: Re: [RFC PATCH 4/5] nbd: hold config_lock while updating nr_hw_queues
To: yangerkun <yangerkun@huawei.com>, axboe@kernel.dk, josef@toxicpanda.com,
        xiubli@redhat.com, prasanna.kalever@redhat.com, ming.lei@redhat.com,
        yukuai@fygo.io
Cc: linux-block@vger.kernel.org, nbd@other.debian.org,
        wangkefeng.wang@huawei.com, leijitang@huawei.com, yi.zhang@huawei.com,
        chengzhihao1@huawei.com, houtao1@huawei.com, wozizhi@huawei.com
References: <20261107064629.4093489-1-yangerkun@huawei.com>
 <20261107064629.4093489-5-yangerkun@huawei.com>
 <2a7b447d-cd7e-47d6-8955-243915932b22@linux.ibm.com>
 <ade98023-90ff-4d9f-a69b-2f57605bc282@huawei.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <ade98023-90ff-4d9f-a69b-2f57605bc282@huawei.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b223730 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=i0EeH86SAAAA:8 a=pGLkceISAAAA:8 a=1XWaLZrsAAAA:8 a=J_H24F2kHj3Xu26iFFAA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: szqdHL2SOYqkPtFbfzE_9ss4zGwWce7Y
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyNyBTYWx0ZWRfX49t9mtsPNZpr
 TMRKOobWrDrebVQdD4/nGxkc8givPXVYYKVIyTWxoXVTRyq/8xZBDzB63UIuXbET2jV2whi5hs0
 K/2GVFVvslpCn1bxEdYfHsWYj4Ypifs=
X-Proofpoint-GUID: szqdHL2SOYqkPtFbfzE_9ss4zGwWce7Y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyNyBTYWx0ZWRfX/rojp0idOert
 xhlP4p850n1q/LJQwwL3jEBCR0Li98S4do7rpMnTjFdgoO1JbpfErSV5A+YRQNESUEBmsBHvk+U
 req4MSQVkhkgw+VoTjscC8LvE5kqbks+3LOQMKIlWAbIeAnnNEsL0hnj7XeX7sZvZc8LtPfQOmQ
 LZwb8MaKR58GPNZsswJhd5GxehRK6WZEX+XmEXou6QIwk8NjnRNjMm/JgHnD2DHgk2la1gRrFBV
 v4F6mLSE8Un9KIylDK9uyzxfqsGwaCcm4+5LQ2+6H+H0uIGK/pruRg6ywVF0oKXfnlNGJ8Vzq18
 Q5CZcwmDSegFqPoDomCt66U14dEaght7lSCVpwBCAzxWNMsNCGFROhT2zy3DpGA+o1CTUl+Ti0I
 eal+pmVim844R0EC2lMuU8oxZ8AWa8LS0u4cDE3i0wa8ggO0WLu7zBk34WwiWTuXcE2olwSMe+D
 5V457Sfn0jVlIbGi0nA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160027

On 12/16/26 6:51 AM, yangerkun wrote:
> Hi,
> 
> Thanks a lot for your review!
> 
> 
> 在 2026/12/16 2:17, Nilay Shroff 写道:
>> On 11/7/26 12:16 PM, Yang Erkun wrote:
>>> Link [1] reports a possible deadlock, and the discussion there shows that
>>> it is impossible.  In order to silence the warning, commit 8b428f42f3ed
>>> ("nbd: fix lockdep deadlock warning") released nbd->config_lock before
>>> blk_mq_update_nr_hw_queues(), and then relocked it.
>>>
>>> But releasing the lock has a real cost.  While nbd_start_device() runs
>>> without config_lock, a concurrent disconnect can shut down the sockets,
>>> and setup continues and reports success with a config that is already
>>> dead.  This patch fixes it in another way, by using mutex_lock_nested().
>>> Only nbd_genl_connect() and the NBD_DO_IT path in nbd_ioctl() reach
>>> nbd_start_device(), so only these take the separate subclass; the other
>>> ioctls keep the default one and stay fully checked by lockdep.
>>>
>>> Fixes: 8b428f42f3ed ("nbd: fix lockdep deadlock warning")
>>> Assisted-by: LLM
>>> Link:https://lore.kernel.org/ all/6855034f.a00a0220.137b3.0031.GAE@google.com/T/#u
>>> Signed-off-by: Yang Erkun<yangerkun@huawei.com>
>>
>> This is already fixed here:
>> https://lore.kernel.org/all/20261107064629.4093489-5-yangerkun@huawei.com/
>>
>> I think you should drop this patch from the series.
> 
> I guess you may mean?
> https://lore.kernel.org/all/20261214033353.481-1-luob87709@gmail.com/
> 
Yes I was referring the above patch, I think by mistake I pasted the
incorrect url.

> The patch, in my opinion, has no issues with its logic. However, what
> I'm thinking is that since the deadlock described in 8b428f42f3ed ("nbd:
> fix lockdep deadlock warning") does not actually occur, it would be
> better for us not to add new fix patches on top of the issues introduced
> by this patch. Instead, we should directly revert it and use another
> method to avoid the original lockdep false alarm. Nilay, what do you
> think?

I think introducing a nested lockdep subclass here is not justified. Typically,
we use nested subclasses when multiple instances of the same lock class are
acquired in a well-defined nesting order.

In this case, I don't see evidence of any code path that acquires ->config_lock
of one NBD instance followed by ->config_lock of another NBD instance. Therefore,
I don't think the startup acquisition needs a separate nesting subclass.

I suspect the original lockdep warning might instead be a false positive caused
by lockdep treating ->config_lock instances belonging to different NBD devices
as belonging to the same lock class. If the reported dependency chain is indeed
constructed using different NBD instances, perhaps we should investigate assigning
a separate lockdep class key to each NBD instance's ->config_lock.

So I'd rather suggest you to remove this patch from the current series and
you may then later propose a different patch to correctly address the lockdep
warning. This way, it shall get the focused review/attention for your proposed
lockdep fix.

Thanks,
--Nilay


