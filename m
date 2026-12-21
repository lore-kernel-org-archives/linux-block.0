Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837241;
	b=QX/h1qe3SKoaEEkAU3r3OhUr5qRDap6gbmrcAl2m2sxI6O/acP/27Ym2ie8IHd7hyBe8
	 nruK6WAwetszWXiTCaD9OnEoc4JoLJkE7cZnk/NhIU1ko726yLNWcOHBwIK3tKN4/VuAu
	 22B+1SeP0jF7eB2yL4P/whVznDn2wIBfOuVRz2tgfbMHUBUiJL6X23gz0n/Mzeu7egdlt
	 G0zKjjQZKoQqjagBN2dRPnHZVqKfsdQyZ2s9HS7UF/VcQS8vArCiwsdG10eRXwX2FnxWJ
	 WtO8eKUm11kKffMeevslkZXpkS5W5YqGKx+JNs1fXu06JgGQivjH/fkbj6BOOh07a8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837241;
	h=DMARC-Filter:Received:Received:Received:Subject:To:References:Cc:
	 From:Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=VxAxj/rMHFGgejghBs2sIAXg2DS5Cxr6mZ0uarz+qiA=;
	b=z7+lro6YD56YhbhP65kwqIIw1mgMBtsi4mdr6/JkTt9jfMBbg00P63vCW/dpZ5IQ+IrE
	 4YWVI4Q5bcmjSvsDjl6MXSHBFy0TfhtB3zgCN3fN2IROqQAqYW6SbhmjDzYbJjK47KWJ8
	 nWBM9Ou8ReUUle4BClAZ86/mWcL2nNC87nxqXq05lq8C+atcOC4s4rYvCNSodX+WITVF8
	 5t701fHSGuvkfteCrGPeTDbM7JCqCe5eRdW+Qya79CSG0RItdEmbR2iJ3EMsHnE00LE+A
	 yc8PRIAt/x+CkRnGLLGjAfGgpJmsLRVgO4W6LZPJsn2QtTleBfXQceNm3QWc23ZpANw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D842606A31A
	for <linux-block@vger.kernel.org>; Mon, 21 Dec 2026 07:14:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D842606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jt8bx35vGz1xqK
	for <linux-block@vger.kernel.org>; Mon, 21 Dec 2026 15:13:01 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 8B99840577
	for <linux-block@vger.kernel.org>; Mon, 21 Dec 2026 15:13:51 +0800 (CST)
Received: from [10.174.178.185] (unknown [10.174.178.185])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpWu0ShrwfOvBw--.34320S3;
	Mon, 21 Dec 2026 15:13:51 +0800 (CST)
Subject: Re: [PATCH v3] blk-flush: fix a possible deadlock in the nvme timeout
 path
To: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org
References: <20261116132943.419435-1-yebin@huaweicloud.com>
 <6B248626.4080303@huaweicloud.com>
 <e3062e94-13cd-4b2a-870c-5f6da7a2d741@kernel.dk>
Cc: ming.lei@redhat.com, bvanassche@acm.org
From: yebin <yebin@huaweicloud.com>
Message-ID: <6B28D1AE.5040808@huaweicloud.com>
Date: Mon, 21 Dec 2026 15:13:50 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:38.0) Gecko/20100101
 Thunderbird/38.1.0
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <e3062e94-13cd-4b2a-870c-5f6da7a2d741@kernel.dk>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:cCh0CgDnzpWu0ShrwfOvBw--.34320S3
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUU5R7kC6x804xWl14x267AKxVWUJVW8JwAF
	c2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII
	0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xv
	wVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84
	ACjcxK6I8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8C
	rVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AKxV
	WUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7I2V7IY0VAS07AlzVAY
	IcxG8wCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14
	v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkG
	c2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4U
	MIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07UWHqcUUU
	UU=
X-CM-SenderInfo: p1hex046kxt4xhlfz01xgou0bp/



On 2026/12/18 12:04, Jens Axboe wrote:
> On 12/17/26 6:02 PM, yebin wrote:
>> Hi Jens,
>>
>> Friendly ping on this patch. It has been reviewed and is ready for
>> picking up when you have a chance.
>
> What reviews, I don't see any? I do see Bart having some questions
> and comments, but no response to those.
>
Sorry, I replied to the wrong email. I have already sent the V4 version, and Bart
has reviewed it. I have also replied again on the V4 version.

Thanks,
Ye Bin

