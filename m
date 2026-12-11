Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010858;
	b=xl+Z/s3QTx3ueEQLTRR1X+EodjOsECJk/KT9rWSeLk2t+SpnAh/HRcVGHuWvuVNtjm7J
	 n7K7oHpEP0yrtqn1mHgR/aI01qImgvqsXHnC2WH8zRuUQ2UpgToxOz5FN6ZoEeQnP+cGo
	 wnhmCefb5BAkiHOpjyLKHb8tWUaS4ztJcrLxYCsWijYqVd7cOLB6mDbcF5ls/+nvTPgpI
	 7Rc6xvbOwFiJ0Pq2vtV2lErXDEzun+h0x/cXorCbd4oJczYVBjCrv/4dmSsvtgJ0BlMbQ
	 9BH/MZObEXyZ6Gr00dl3Mr/sAO0NU0KVeoxuP8hQCOwcjhFHqW7AdmJrCk93YnvRlxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=O86v3BmPW33Of2uFNIIWcgNBt+2NMpqdEyuyUphxyhI=;
	b=Cz1BJXjwm2vv9ANClvhzZX4wcdlytd9RYQQro652lkePEEG2Ckof59D/rsZR+PwJgIUp
	 bbyOcE7C++CR4rWz5wzV/oUgd7pFnxZF1zbu2kzU/ioBO95ysujKUkeJewh9+uU3tWE9k
	 yuvGNkuyGe1l2I5ErWD1sImOAC6KwaTHOjGnXIA7GWnJPubf6CFfeuyenX3U59dVtMW3R
	 PJTDm22kqY0F1SSpN/I1SfdLJt8rrN2JbCaOsiUMsqb2ihJziiQBPcGvEJR6qYOUDRxxV
	 e4LNXOlRFPqFxZMjIPBlxjMesYmPodMBLGpNPCTQUyTl9u3ZlcG3C0nfqFlc+eXiKUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=cZQtfWb0;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5013606A31A;
	Fri, 11 Dec 2026 17:40:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5013606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=cZQtfWb0
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmH150lptz1XM0nl;
	Fri, 11 Dec 2026 17:40:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797010855; x=1799602856; bh=O86v3BmPW33Of2uFNIIWcgNB
	t+2NMpqdEyuyUphxyhI=; b=cZQtfWb01G2GANLo5wZa2tRyzVpBogUDhYZhz7yu
	j5eyME31cl4j/WFS3vHd2QYSa+K2rbwKkKainqlB6+jp+FDLLxnSEu/Zj8Xc6+Kk
	mXzaFfKWrdYA/xF/vCiqEKHclo25/uUZVWeYkoB/8EKyDz2ZJmVyHZ+/yPwS5EHX
	OSj6dm9kX/Fn+5IIUjeiGQGqh4rHLtp9XxXh9W2LMQWsDmIZp3WSuwFYfc6VWdeI
	V6gs5AYBRb1XWqW3K/uTJCVK+TVB3DJO6vcF/wHQGnJvMn2Qnvhp3OdlWzqoh1zL
	zy5PPO3cx3F6iF7Svorhbyi++4+yXHaRHGSwtCZVFx5UKg==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id vaeQ2IEKeJut; Fri, 11 Dec 2026 17:40:55 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:84ef:7533:5981:7d5] (unknown [104.135.182.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmH126clQz1XM30r;
	Fri, 11 Dec 2026 17:40:54 +0000 (UTC)
Message-ID: <0b09f892-0d49-4b89-985c-f328f0f7a2ec@acm.org>
Date: Fri, 11 Dec 2026 09:40:54 -0800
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
Subject: Re: [PATCH v2] block: release freeze lockdep maps before the freeze
 state can change
To: Brahmajit Das <listout@listout.xyz>, axboe@kernel.dk
Cc: ming.lei@redhat.com, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 syzbot+0c1cc7a4dd90af186bc8@syzkaller.appspotmail.com,
 Brahmajit Das <bdas@suse.de>
References: <1f56fb2e-345f-4cc6-beaa-c78eeebfbb93@acm.org>
 <20261211082547.447493-1-listout@listout.xyz>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261211082547.447493-1-listout@listout.xyz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 12:25 AM, Brahmajit Das wrote:
> blk_unfreeze_release_lock() decides which lockdep maps to release from
> q->mq_freeze_disk_dead and q->mq_freeze_queue_dying. They are recorded
> by blk_freeze_set_owner() when a freeze starts at depth zero.
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
