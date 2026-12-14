Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275684;
	b=bPpUBK0h6KzJL9eq2VHr9Ibi1qxK2OetibL2fONWi+I0W+//SUzPrweJLpATu/WBJxeu
	 lyghR8du9TVqq8rB5adKMS7IvI6JzCkd9F9LzK061o9Nur0x7MhFn8vvQJdiL2JXMUSlA
	 J0ffV+FNdzVphxrZvreuK9xStPr1do3tbjszdKUVp2RnJ8xUwv/uuRTSj1jhAZq119H4x
	 ybzTwAr8Senxrbf2TBqDeNu5/CDfXADR10ORubWIoJAEWWlQ68d9o2jpP+QkOK+ESsAEM
	 wHUek+r0tiG+vmky1VQRQTfuuKDh+rCZJEUd/CsqWUWy6JcOl/r7uogTf2lsa2dB6nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=E23mkp6GzCjiJPIzk/bXUTgqNB9jft2l9pFKjMtMSc8=;
	b=RmONP0IVBNzZBn3F76Ifg7wW74ailNXUDyGqfBVo69+LTLk6FUaLMbullcUIpx88FfXs
	 KHVk3pKiLMheMdU+H5jv2qug2+QFp8ZP9YObHFKXbssaKtz+v6xKDP2+K8zjcC0Lv1ue8
	 cY8X13JOw/Pk5f7HRImbb+S9WagcymWv1pVoUFGQRivNGrFPvB704XTNDOHC4f1xxLtdE
	 dgOOFRTkeT4E3TpBTQXoso43ioGcru7dmLVeojY1zk3K/Wvs0DycRPLFjOCSjsCl8ja04
	 Bosc+v7ZqGp+9mUFGyRu9k/VRV2mYOe6Svb6RDkZLlzLIbUqAMtnCctoEXQzzwFnJ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=FqmJX6Lp;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B6C606A31D
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 19:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79B6C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=FqmJX6Lp
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jp8xv6Hdyz1XM0nl;
	Mon, 14 Dec 2026 19:14:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797275680; x=1799867681; bh=E23mkp6GzCjiJPIzk/bXUTgq
	NB9jft2l9pFKjMtMSc8=; b=FqmJX6Lp74mda4cVfo+2xZMh/n5hNKhYczXPL5xp
	+ZrF86JKSTrMCr5m0C5BzmQYOXhHfWlyKsx0fl88Du58ul1ZuKZVAIQFRsIaoikN
	3AWWjMYUrkLRvzzfnCqxEyuwR2KdS/ZGlgldNTzST0rIWgteFE2bC/UCZv6/Ptsa
	Z12JVwI9HezoZsoKO+yhaI0Ul3JuGWu/w6GeCuIx2BnebbeVKYErc0PO62v2zzY/
	kiRacs+Yxj1gpTIxyvJBYkxq/TTt3xjAITbJiKtBWs+CzKxLmFGXWxokNTxXCr4I
	A2YDxhx46vCgYffWDKynJlP/apm0eD1gigKiiQPmMAL+tA==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id HDg1TKBOfrbj; Mon, 14 Dec 2026 19:14:40 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:ba2b:b9c8:cf31:b683] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jp8xr4lBXz1XM30n;
	Mon, 14 Dec 2026 19:14:40 +0000 (UTC)
Message-ID: <953be4c9-b656-4ff3-9651-7db37293f045@acm.org>
Date: Mon, 14 Dec 2026 11:14:39 -0800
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
Subject: Re: [PATCH] nbd: refuse sockets whose lock cannot be reclassified
To: Brahmajit Das <bdas@suse.de>, Josef Bacik <josef@bacik.io>
Cc: Jens Axboe <axboe@kernel.dk>, Deepanshu Kartikey <kartikey406@gmail.com>,
 Eric Dumazet <edumazet@kernel.org>, linux-block@vger.kernel.org,
 nbd@other.debian.org, syzbot+38cb8629e443a9be91ff@syzkaller.appspotmail.com
References: <6b10099c.3ba11d86.1c9c77.0033.GAE@google.com>
 <20261214084930.204893-1-listout@listout.xyz>
 <1797239854.456428ba999af512@bacik.io> <ayAsfx-ai4JzMML5@suse.de>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <ayAsfx-ai4JzMML5@suse.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/14/26 9:52 AM, Brahmajit Das wrote:
> +	/*
> +	 * User space still has the socket and may be using it, so its lock
> +	 * must not be reinitialized.  Change the lockdep class of sk_lock
> +	 * while holding it instead.
> +	 */
> +	lock_sock(sk);
> +	sk_owner_set(sk, THIS_MODULE);
> +	lock_set_class(&sk->sk_lock.dep_map, name, key, 0, _RET_IP_);
> +	release_sock(sk);
How much do you understand of the Linux kernel?

Do you review your own work before posting patches?

A lockdep class must be set after a synchronization object has been
initialized and before any synchronization operations are invoked on the
synchronization object. Calling lock_set_class() while holding a lock
violates the principles on which the lockdep infrastructure has been
built and corrupts the internal lockdep state.

Bart.
