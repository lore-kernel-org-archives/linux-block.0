Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607368;
	b=wt/5F22jAtatu90aN7QUntGaye7Maxkydy1RtHHfOSXAp8puo4HfIYl0Zj8yc2tgYrYx
	 caq99PgzmnzIZ4xoVqpqbc0tWFv/jiVrtk4/Y+RNapxVbwcvy7VVN3mHvoulbM/Koirj9
	 unXnMdq97fVt5uvw+g8/oBFgamWYyRmoop6OIE2ut5qU56w/VZs0Z9ASOKFefUYPXeswP
	 3GaRIJinLPl3gweCPE00sWZbgUoXbYrt4iKGlkE6sqpR/ttZEVbsss3MpnQEEdO4AiBvm
	 KiQSSjhjfHFwCcyYfctEpAQX0rNfEha0ocJuo97MvGp+LruHkXwfypU3vi9nrKMqMYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nz/uUrnZCrqCl0qHpO0IhX3TnBjzSP0tXdhcANOqu1A=;
	b=iIn4/VaOB3Vz4ZNq814YW678wKLoEkjwW/8YogZMVbnHpqj7fRxFHPb/LEXb2zNVxDr1
	 s9uZEeh+wTpnqwTqPpZu3axrH9tSY/J88Wuk6+oFs+nl/PTQIOt2Ct09/kHzMhnLijjNq
	 R55gBKX6BEYoHR3BaouyfKoFpTelwl3BFnI3rn5m/mbeO2GwynQKGU9u8T+AKvIzqgnpr
	 HZedIHgdxTHYZuwy3SvH1wJAjqaAabhaFPdY7oDf0HlgKGSNyYTd9a+imiK/kWla2cWGn
	 d9Y/3RqUqoH2+3tPyd9YNYD70NRy0SBDGGe5BlU6faU6/RWxFcx2+4aVayq8QA88z3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=R4oGyojQ;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C220D606A33E;
	Fri, 18 Dec 2026 15:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C220D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=R4oGyojQ
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jrWcN2CmFzlfhPN;
	Fri, 18 Dec 2026 15:22:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797607361; x=1800199362; bh=nz/uUrnZCrqCl0qHpO0IhX3T
	nBjzSP0tXdhcANOqu1A=; b=R4oGyojQdwsVlTHAjJ1aMtxfvcraicF5CagvZvnb
	5P0Tn+267TBuP6O5qWSPVT5F4HC9Zozqem9E/Fz6+wpXkQJU7eRCpMki2jrrbfWs
	sp8scrAC3IBiJyVg6hW7ziG/POWOuJ8feydLoSYsWUoi3kEXhET95aemg8AI3vD4
	dSMTkJZSxmCDaWvbMQyihg86+15mF9ySHLZO24CBLI2gPMKKs9Y3+kBESDkzB/3Q
	csFWol5pEigfgWJzk1tguv9SzqHY3uNSgG50nuom97d77qBdKbKfMa8OgSdmdZRQ
	V7FwV7jTBPPA4fCHnm3Q4gtaiQM/yIgwwAV6cN4F48Bnmw==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id GF2Jgac2L48r; Fri, 18 Dec 2026 15:22:41 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jrWcK0yvvzlfpMf;
	Fri, 18 Dec 2026 15:22:41 +0000 (UTC)
Message-ID: <61dc38c2-e085-4770-aeb9-e41656da594d@acm.org>
Date: Fri, 18 Dec 2026 07:22:38 -0800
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
Subject: Re: [PATCH v3] block, bfq: serialize debug stats with scheduler lock
To: Haoli Zhang <26031212468@stu.xidian.edu.cn>, yukuai@fygo.io,
 axboe@kernel.dk
Cc: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org,
 lucmiccio@gmail.com, paolo.valente@linaro.org,
 syzbot+1aa50774379f0420d8f9@syzkaller.appspotmail.com,
 25031212117@stu.xidian.edu.cn, byu@xidian.edu.cn
References: <20261218083910.590780-1-26031212468@stu.xidian.edu.cn>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261218083910.590780-1-26031212468@stu.xidian.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/18/26 12:39 AM, Haoli Zhang wrote:
 > -	spin_lock_irq(&q->queue_lock);
 > +	/* bfqd->lock protects the group association and timing state used 
here. */
 >  	if (idle_timer_disabled)
 >  		/*
 >  		 * Since the idle timer has been disabled,

Please also remove the comment under "if (idle_timer_disabled)" in
bfq_update_dispatch_stats(). Its last sentence ("Thus in_serv_queue ==
bfqq, and is therefore guaranteed to exist because of the above
arguments.") now refers to the comment block that this patch deletes,
and the lifetime justification is no longer needed once
bfq_update_dispatch_stats() runs under bfqd->lock while
in_serv_queue == bfqd->in_service_queue.

Otherwise this looks good to me. With that stale comment removed, feel
free to add:

Reviewed-by: Bart Van Assche <bvanassche@acm.org>

Thanks,

Bart.
