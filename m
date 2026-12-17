Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501394;
	b=F3UnhJ4PMsKi+R/xCJZJiTZ+DbGDkYd9+pqPtwX7c9B0a6DxKtbMFT2iTorCB8IliQbB
	 KrbaqlkwAFml30WhTv9pFeyGIrlzY10HihS+lR0l0wjpkIplqs9WNU2Uvq+1BO74sUfb5
	 1X5LrzxNisYHgys9H1bWYMSBCQpYWsIvTFODcOxRivD9kaTGo4tlknknt7ug5LMGhVP6i
	 Mw0b8z/R8ux3WVwEgYYdYZIkwedIH3e7vwOnsvjpn+yRFSaor/0EZZ7KDADz2hYKniDp6
	 fuvDdfDOwoGWMVHkEY0qa/BIOFcTxSQlKgb5iDM0nQZJH3pMAEIL+rb+9z6HckmA0jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501394;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=drs5kU7vz7GwEbRCvB3Ho43SZIKcIbuVLf0ZzyFqYC4=;
	b=lyJjaYWdwYyVBQ+SQVS8BVrBWoDmU9RIrBXhb+ywh6ZbAtcsrVSoeoOMEGMqgdoYREY0
	 VFFTKZhqCUeDIkwDOpnd9CG71TvhHDqGmH9vZlHplza8iubspo4vESn355Ay3Ua4GxU1H
	 WyFbFPIdmHhRPeA4OPVuS109aKWFU6f2UJP/yXlAwIT12ULHpR/beLo8QC+Ku/WrbQmX3
	 +sKyFvDgeZ/vJv4rApw5P9RcFXWGmpAnJ95bfOwalyohF36M4IyASqOK2vUewdS3SsLvm
	 4gMZGpZCRtdO4ok7tqqWG0DBVYNb2yLA0w3BEnjRDE6sw0ockW62D9l1AYfN6WW9oAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=uFKcWrU3;
	arc=none smtp.remote-ip=113.46.200.223
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00781606A336
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 09:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00781606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=uFKcWrU3
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=drs5kU7vz7GwEbRCvB3Ho43SZIKcIbuVLf0ZzyFqYC4=;
	b=uFKcWrU33iVfGjupbTASm9I7UUcp5BRviCLCX+1OBHpkpcnOWTYGuRMEc9F6E2r/ylCG7z6Mz
	BI84wvLYRFWm/8dlwIXloprus9NdyCiMqrmzNQxNW86LEVWfJ9BxJhDzBCZl4SU9+yOkaGEquMd
	0u0+mH1lsUJeGO/htX4kLYY=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jqmNR2j34zmVCr;
	Thu, 17 Dec 2026 17:54:47 +0800 (CST)
Received: from dggpemr500010.china.huawei.com (unknown [7.185.36.210])
	by mail.maildlp.com (Postfix) with ESMTPS id 4618E40580;
	Thu, 17 Dec 2026 17:56:27 +0800 (CST)
Received: from kwepemq500005.china.huawei.com (7.202.195.208) by
 dggpemr500010.china.huawei.com (7.185.36.210) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 17 Dec 2026 17:56:27 +0800
Received: from [10.174.178.131] (10.174.178.131) by
 kwepemq500005.china.huawei.com (7.202.195.208) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 17 Dec 2026 17:56:26 +0800
Message-ID: <f47602cf-985e-4fde-b7bc-20553977ed6c@huawei.com>
Date: Thu, 17 Dec 2026 17:56:25 +0800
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
To: Nilay Shroff <nilay@linux.ibm.com>, <axboe@kernel.dk>,
	<josef@toxicpanda.com>, <xiubli@redhat.com>, <prasanna.kalever@redhat.com>,
	<ming.lei@redhat.com>, <yukuai@fygo.io>
CC: <linux-block@vger.kernel.org>, <nbd@other.debian.org>,
	<wangkefeng.wang@huawei.com>, <leijitang@huawei.com>, <yi.zhang@huawei.com>,
	<chengzhihao1@huawei.com>, <houtao1@huawei.com>, <wozizhi@huawei.com>
References: <20261107064629.4093489-1-yangerkun@huawei.com>
 <20261107064629.4093489-5-yangerkun@huawei.com>
 <2a7b447d-cd7e-47d6-8955-243915932b22@linux.ibm.com>
 <ade98023-90ff-4d9f-a69b-2f57605bc282@huawei.com>
 <6f41a983-dbd7-4e79-b80a-110110792e68@linux.ibm.com>
From: yangerkun <yangerkun@huawei.com>
In-Reply-To: <6f41a983-dbd7-4e79-b80a-110110792e68@linux.ibm.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 kwepemq500005.china.huawei.com (7.202.195.208)



在 2026/12/16 15:00, Nilay Shroff 写道:
> On 12/16/26 6:51 AM, yangerkun wrote:
>> Hi,
>>
>> Thanks a lot for your review!
>>
>>
>> 在 2026/12/16 2:17, Nilay Shroff 写道:
>>> On 11/7/26 12:16 PM, Yang Erkun wrote:
>>>> Link [1] reports a possible deadlock, and the discussion there shows 
>>>> that
>>>> it is impossible.  In order to silence the warning, commit 8b428f42f3ed
>>>> ("nbd: fix lockdep deadlock warning") released nbd->config_lock before
>>>> blk_mq_update_nr_hw_queues(), and then relocked it.
>>>>
>>>> But releasing the lock has a real cost.  While nbd_start_device() runs
>>>> without config_lock, a concurrent disconnect can shut down the sockets,
>>>> and setup continues and reports success with a config that is already
>>>> dead.  This patch fixes it in another way, by using 
>>>> mutex_lock_nested().
>>>> Only nbd_genl_connect() and the NBD_DO_IT path in nbd_ioctl() reach
>>>> nbd_start_device(), so only these take the separate subclass; the other
>>>> ioctls keep the default one and stay fully checked by lockdep.
>>>>
>>>> Fixes: 8b428f42f3ed ("nbd: fix lockdep deadlock warning")
>>>> Assisted-by: LLM
>>>> Link:https://lore.kernel.org/ 
>>>> all/6855034f.a00a0220.137b3.0031.GAE@google.com/T/#u
>>>> Signed-off-by: Yang Erkun<yangerkun@huawei.com>
>>>
>>> This is already fixed here:
>>> https://lore.kernel.org/all/20261107064629.4093489-5- 
>>> yangerkun@huawei.com/
>>>
>>> I think you should drop this patch from the series.
>>
>> I guess you may mean?
>> https://lore.kernel.org/all/20261214033353.481-1-luob87709@gmail.com/
>>
> Yes I was referring the above patch, I think by mistake I pasted the
> incorrect url.
> 
>> The patch, in my opinion, has no issues with its logic. However, what
>> I'm thinking is that since the deadlock described in 8b428f42f3ed ("nbd:
>> fix lockdep deadlock warning") does not actually occur, it would be
>> better for us not to add new fix patches on top of the issues introduced
>> by this patch. Instead, we should directly revert it and use another
>> method to avoid the original lockdep false alarm. Nilay, what do you
>> think?
> 
> I think introducing a nested lockdep subclass here is not justified. 
> Typically,
> we use nested subclasses when multiple instances of the same lock class are
> acquired in a well-defined nesting order.

Indeed.

> 
> In this case, I don't see evidence of any code path that acquires - 
>  >config_lock
> of one NBD instance followed by ->config_lock of another NBD instance. 
> Therefore,
> I don't think the startup acquisition needs a separate nesting subclass.
> 
> I suspect the original lockdep warning might instead be a false positive 
> caused
> by lockdep treating ->config_lock instances belonging to different NBD 
> devices
> as belonging to the same lock class. If the reported dependency chain is 
> indeed
> constructed using different NBD instances, perhaps we should investigate 
> assigning
> a separate lockdep class key to each NBD instance's ->config_lock.

At first, I opted for that method, but because the lockdep class has a 
MAX_LOCKDEP_SUBCLASSES limit, I changed my mind. Nevertheless, I agree 
with your view that we shouldn't disable the warning as this patch 
suggests. I'll look for an alternative solution with another patchset. 
For this series, I will drop this patch.

Thanks,
Erkun.

> 
> So I'd rather suggest you to remove this patch from the current series and
> you may then later propose a different patch to correctly address the 
> lockdep
> warning. This way, it shall get the focused review/attention for your 
> proposed
> lockdep fix.
> 
> Thanks,
> --Nilay

