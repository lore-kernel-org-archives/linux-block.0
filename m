Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798698352;
	b=FWH1JuUDvkklBu5KuJwjBAWwPcHdNyizKZxK14LYvyVdi8cLSAVwrC0hIpUSozTgYJX5
	 ZGKo4yLrPjSlyEANdNCuql2s4SrDZ7LdaC/X17LRaL8VYikZ/ao8gsFf0DXRZepQepScg
	 U4QdZIrdXXQEP0e4vgMSiOVYl270CSrOUGlHJaPf3hHEWXAn5wrHn7ox+eGz5VagPxxq8
	 uflDAFCU3OITpS23VcP9VwzPtyMg2idZT7Fwt/6/SI1n/Zm3UE+nSGNkLcq7su8xgUsGQ
	 R5awleKzZGC/H/4FDaKTB/qw1jlnhFqtZO6G/qapJ49CqYu53UdVNMjD2ZAiO30hTRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798698352;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=kbYRIavNcUzA5CnyeatHIMdwgalZtZHxEdbMlTy7xx4=;
	b=R2e85d/6OmaD5M2KWkXvxpY1jxUDwYWfmDDQLRNSmkExjmOCC3nww3l4Ocj8r1gGORZ0
	 3w0mtHTfHq5Yey7XIW0ebnamJ98MBL3+9q5wQ2oz96juf2XFNXj20nj+qlEKBvHzlHpIc
	 MqVxSh2j9GSV8b3eWODB2f6YYf2NUQit/0cNdnbfVxjC2nTvUp0xdLhg/hWKpacTscUYa
	 MiT2H6owZs3qUQtADrKDiMMW5MNMhk3ae2Q0+LZY5Oif7PDgul7IQm2/5l8dEjxHMglgV
	 GyEk/Unftn+Ak17sLW1L2U6cZ/QO2KJDfIUDwMYEalshuYM1Aq5w4FOwIkuLwusxS0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=isvCHVgV;
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82DAA606A31F
	for <linux-block@vger.kernel.org>; Thu, 31 Dec 2026 06:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82DAA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=isvCHVgV
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=kbYRIavNcUzA5CnyeatHIMdwgalZtZHxEdbMlTy7xx4=;
	b=isvCHVgVTTrthwZBjn40HvTV8uc+N+SWuEun9mkRPuSJJ1G4TfFcK8c5AW8N57xcQ8H7VjxyR
	kapsV7kcXBQUOv1y5q6d3AURZb+FFidOkgkkTYedwIjezQWFegalZ3+nWreAsiFXC0fVsEd8kCM
	0Pob+gmNZoa5CbvsjiuqdFw=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4k0H2l2GSfz1prKm;
	Thu, 31 Dec 2026 14:23:59 +0800 (CST)
Received: from dggpemr500011.china.huawei.com (unknown [7.185.36.200])
	by mail.maildlp.com (Postfix) with ESMTPS id 6F1BE40580;
	Thu, 31 Dec 2026 14:25:40 +0800 (CST)
Received: from kwepemq500005.china.huawei.com (7.202.195.208) by
 dggpemr500011.china.huawei.com (7.185.36.200) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 31 Dec 2026 14:25:40 +0800
Received: from [10.174.178.131] (10.174.178.131) by
 kwepemq500005.china.huawei.com (7.202.195.208) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 31 Dec 2026 14:25:39 +0800
Message-ID: <8d05e8cb-5ec5-4bad-8b87-002caf75bc1f@huawei.com>
Date: Thu, 31 Dec 2026 14:25:38 +0800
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
Subject: Re: [PATCH v2 0/7] nbd: allow parallel genetlink operations
To: <axboe@kernel.dk>, <josef@toxicpanda.com>, <prasanna.kalever@redhat.com>,
	<yukuai@fygo.io>, <nilay@linux.ibm.com>
CC: <linux-block@vger.kernel.org>, <nbd@other.debian.org>,
	<wangkefeng.wang@huawei.com>, <xiujianfeng@huawei.com>,
	<chengzhihao1@huawei.com>, <yi.zhang@huawei.com>, <houtao1@huawei.com>,
	<leijitang@huawei.com>, <huawei.libin@huawei.com>
References: <20261228135740.2532786-1-yangerkun@huawei.com>
From: yangerkun <yangerkun@huawei.com>
In-Reply-To: <20261228135740.2532786-1-yangerkun@huawei.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 kwepemq500005.china.huawei.com (7.202.195.208)

Hi,

Sashiko give some advise, please ignore this patchset, I will try to fix
them in v3.

Thanks,
Erkun.

在 2026/12/28 21:57, Yang Erkun 写道:
> Each nbd doit only touches the state of one device; the only global
> state is nbd_index_idr, accessed briefly under nbd_index_mutex.
> genl_mutex nevertheless serializes the whole genetlink doit path, and
> nbd_disconnect_and_put() sleeps in flush_workqueue() while holding it,
> so one device's teardown blocks every other device. This series enables
> parallel_ops for nbd.
> 
> Patch 1 is a cleanup. Patches 2, 3 and 4 fix bugs that are reachable
> without parallel_ops. Patch 5 makes device publication and the status
> walk consistent for concurrent genl handlers, and patch 6 makes other
> genetlink operations leave a device alone while a netlink connect sets
> it up. Patch 7 enables parallel_ops.
> 
> A minimal netlink client on an 8-vCPU KVM guest, 32 devices x 10
> connect/disconnect cycles, median of 3 runs: 378 ms -> 27 ms.
> Connect-only and status do not change.
> 
> The series was developed with assistance from an LLM coding assistant.
> It was used to analyze the races, draft the patches and changelog, and
> write the QEMU KASAN stress and functional tests. All changes were
> reviewed and tested by me.
> 
> Yang Erkun (7):
>    nbd: drop the dead NULL check in nbd_open()
>    nbd: don't open a device while a netlink connect sets it up
>    nbd: validate the backend identifier under config_lock
>    nbd: decrement nbd_total_devices when a device is removed
>    nbd: publish devices atomically
>    nbd: don't touch a device while a netlink connect sets it up
>    nbd: allow genetlink operations to run in parallel
> 
>   drivers/block/nbd.c | 138 +++++++++++++++++++++++++++++++++-----------
>   1 file changed, 105 insertions(+), 33 deletions(-)
> 

