Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384098;
	b=SpjRPOZYWPEnIDiWIxnlW7RP53z1pXZZx+2Bq3WyrPHTZ2pm/cmFuw8Q/gJcmPsEi7/I
	 dO0jHO3KIcEfEePOdPm/CJ+PRld3SwIho5brf0XV/QVK5ZgFiM+u5CAWVg+Onfq+B13Nc
	 Ty0O32p0lpC/m9uQuEhX5BPro3fIqNQxKn0Cp4pFVbn4B+ORrihupegq9iR0tPQ2UUabC
	 1EyG7k/nfi7D/pPoPW9njGWQ30cDJ2mQp1k5RBr+eRhuWbNK3C66kc1e7rx5DAJIFFExd
	 1x+xDjuv+uKUnQkhFfR/SZ5Z3xo8DnaKsObpkQwlatug2xpZhQIxbsoZTHAW1Xg1PPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384098;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=xI/lK9ypPKh/OD+mV3R90uc4XgCDsUoG+FhiicEJw30=;
	b=wB+g1G/z+CQgAvME6PW9mdi4BY86W8VeaNQs4h063ZqR6j6OentnY89Js3VJGYXRnjS0
	 cpvZYIFhCWC8qGf0HCW4g2IVlSaFgm9L3n6mw4lOXQGwwvpAWkrlli2Q1+ZpIL7qfc+uU
	 R6MZ1lGkrmdog7H843B+NwkpYKJfzb+yR12FDt7Sk3EcMspYs/nskzyu/hWRIMielYIh8
	 HiPgIR1RQD+vgLVXinIy7SSgToosddOx79DqMUg3uAemqkvSjvxq+nSbPArU/ejmKB8ci
	 P0X+uxqk3BH+dDruZ8IeLzXpyvTdIierRGzn9dpeRB9gcPRP7nplWuE74fw/3x4q5xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=PilU3osz;
	arc=none smtp.remote-ip=113.46.200.223
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9A5606A31D
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 01:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C9A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=PilU3osz
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=xI/lK9ypPKh/OD+mV3R90uc4XgCDsUoG+FhiicEJw30=;
	b=PilU3oszZAoq8husRV+uJKNRuyukXc07XlM3ICx77zSHvcCWq+0gc7vNEx47Fndx4h9fG83IZ
	a8s6pwom1wmYvBXhOm7HcozUyVOLCnjiL2zTWw/83rf+BBjAHJnMs6mMneoy5UHSgJOWuO/v9gf
	dT8tjU9gewQCin7/YvHgmZc=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jpx0Y2TrxzmV6F;
	Wed, 16 Dec 2026 09:19:41 +0800 (CST)
Received: from dggpemr200004.china.huawei.com (unknown [7.185.36.180])
	by mail.maildlp.com (Postfix) with ESMTPS id 6A63340561;
	Wed, 16 Dec 2026 09:21:20 +0800 (CST)
Received: from kwepemq500005.china.huawei.com (7.202.195.208) by
 dggpemr200004.china.huawei.com (7.185.36.180) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 16 Dec 2026 09:21:20 +0800
Received: from [10.174.178.131] (10.174.178.131) by
 kwepemq500005.china.huawei.com (7.202.195.208) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 16 Dec 2026 09:21:19 +0800
Message-ID: <ade98023-90ff-4d9f-a69b-2f57605bc282@huawei.com>
Date: Wed, 16 Dec 2026 09:21:18 +0800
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
From: yangerkun <yangerkun@huawei.com>
In-Reply-To: <2a7b447d-cd7e-47d6-8955-243915932b22@linux.ibm.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemq500005.china.huawei.com (7.202.195.208)

Hi,

Thanks a lot for your review!


在 2026/12/16 2:17, Nilay Shroff 写道:
> On 11/7/26 12:16 PM, Yang Erkun wrote:
>> Link [1] reports a possible deadlock, and the discussion there shows that
>> it is impossible.  In order to silence the warning, commit 8b428f42f3ed
>> ("nbd: fix lockdep deadlock warning") released nbd->config_lock before
>> blk_mq_update_nr_hw_queues(), and then relocked it.
>>
>> But releasing the lock has a real cost.  While nbd_start_device() runs
>> without config_lock, a concurrent disconnect can shut down the sockets,
>> and setup continues and reports success with a config that is already
>> dead.  This patch fixes it in another way, by using mutex_lock_nested().
>> Only nbd_genl_connect() and the NBD_DO_IT path in nbd_ioctl() reach
>> nbd_start_device(), so only these take the separate subclass; the other
>> ioctls keep the default one and stay fully checked by lockdep.
>>
>> Fixes: 8b428f42f3ed ("nbd: fix lockdep deadlock warning")
>> Assisted-by: LLM
>> Link:https://lore.kernel.org/ 
>> all/6855034f.a00a0220.137b3.0031.GAE@google.com/T/#u
>> Signed-off-by: Yang Erkun<yangerkun@huawei.com>
> 
> This is already fixed here:
> https://lore.kernel.org/all/20261107064629.4093489-5-yangerkun@huawei.com/
> 
> I think you should drop this patch from the series.

I guess you may mean?
https://lore.kernel.org/all/20261214033353.481-1-luob87709@gmail.com/

The patch, in my opinion, has no issues with its logic. However, what
I'm thinking is that since the deadlock described in 8b428f42f3ed ("nbd:
fix lockdep deadlock warning") does not actually occur, it would be
better for us not to add new fix patches on top of the issues introduced
by this patch. Instead, we should directly revert it and use another
method to avoid the original lockdep false alarm. Nilay, what do you
think?

Thanks again for your patient review!

Thanks,
Erkun.

> 
> Thanks,
> --Nilay

