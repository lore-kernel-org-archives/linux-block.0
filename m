Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671198;
	b=JsUDo1tOTyvLf6maPdFEKylFinSpZWnk4fTDab28iTVp0jTHSSSsy+VvRi54tv152Qq1
	 XSc73e6tU344CAy4PrxQn2I3VZOr9kq7jdusUHSajV86bu8+WqOB+lyP0s1FuC03tu4Rd
	 lQfSEtslRT8PFNy0MDoGCAWOGqi9gBgOj3ErTWBLxNtzM7iyFGdJOkLPCwarkwDP46aNX
	 zxdLEySk2v1wysdem+vZ6g5UmDLMHr/VoKXqwVSSkaXylEEl/Y2W899k6NyCf0UOGg6mz
	 +f3NsCZjkmcntbLptI07wx/7iw/sP3bjzrWCdYHjlo3LtynNf0cbtrbeb2LBSmK8GdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0fFWXil2jDg5zqj5UVDF9Rg/U5YXjGgES0GP5JCuWjQ=;
	b=ol6DxJ6RCE/GbQqyqwNfKxcc+GbSfg+YZdnWKpbaKSUgaMbZ7oxyjczkyT6tzMk4BJwL
	 WilwSFdknbRu3Y3IVWFWN+Fax0cW14NQsv+ufRUg5qk0S+oxjsz47psLMwcTDkgvCufM6
	 aTf24dYCy6Ybwn+05k2qED+kCwADAry4TRmzmceUmTwC3sc343T4cur9hsdqEo+CWw9ns
	 YOmWpFBUWBH7WdTLK5O6tdt/vqCoDXz0qnlkYhjvSbiFzMXPmutLEV8F9lXyeQp7f/0K+
	 sCinr9UuSCIE3y5p1Inq+h5iPInwEQKrsB+gb/qzZ/FhdZmV1rBhIhHNHc2ZACAoK1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=fgdyCVLB;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2980606A31D
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 19:19:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2980606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=fgdyCVLB
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jjsP929L8z1XM6Ht;
	Mon,  7 Dec 2026 19:19:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796671194; x=1799263195; bh=0fFWXil2jDg5zqj5UVDF9Rg/
	U5YXjGgES0GP5JCuWjQ=; b=fgdyCVLBX3gFaDh9a4yKEyXVntaZQjMkDoBE9hkP
	Nw6mwR+/Qdq7Si91+kGlsxmH1mTkCYyBxWkpu6lY7LCYS7pBAgcVFPpAXk9/ucQN
	4gTb01lkJm3g4CitwLaIJq15EALPOGgz/MhrBcMuA63gjyuSJzcTGc4h/ueOAygl
	Yuz6+qf4Upfr4mn13+H5SF7mI4mnpahrpzrBNOwg/0/e5n4ynWO60XgUsVIwAUZ9
	Rv1FKPMaCvzzHNcYuQl8fsifIBcXMeOlLIbQzqUl7Szsgi23THkSVSmljpREw+D9
	YaeOUdd+RcKjB6bcUmS0f9XC80is9KczfTGxmnFtBURxPQ==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id esaPnHyg4uqj; Mon,  7 Dec 2026 19:19:54 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jjsP6543yz1XM6JG;
	Mon,  7 Dec 2026 19:19:54 +0000 (UTC)
Message-ID: <769c8cc9-941e-46ee-8ef5-ba09bd87c09b@acm.org>
Date: Mon, 7 Dec 2026 11:19:54 -0800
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
Subject: Re: [PATCH 0/4] Fix sparse warnings in the block layer
To: Tao Cui <cui.tao@linux.dev>, Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Christoph Hellwig <hch@infradead.org>,
 Damien Le Moal <dlemoal@kernel.org>
References: <cover.1796422079.git.bvanassche@acm.org>
 <b3a0aaec-0cd7-45aa-a18a-811125c50f18@linux.dev>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <b3a0aaec-0cd7-45aa-a18a-811125c50f18@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/5/26 11:42 PM, Tao Cui wrote:
> A few small things. block/blk.h:346 still warns about try_cmpxchg()
> passing a pointer to a restricted req_flags_t, but that's pre-existing and
> outside this series. In 3/4 the assignment "__entry->is_reserved =
> alloc_flags & BLK_MQ_REQ_RESERVED;" in TP_fast_assign still narrows a
> restricted value into a bool; current sparse is fine with it, but if your
> pending sparse change starts checking assignments that line may warn.

Feel free to implement this behavior change and submit it as a patch to
the linux-sparse mailing list. Please include an analysis in the patch
description of Linux kernel statements for which the behavior is changed
and also whether or not any of the new warnings are false positives.

> Also wondering if 4/4 should carry Fixes: 89e1fb7ceffd, since that's what
> annotated queue_hw_ctx with __rcu.
My understanding of Documentation/process/stable-kernel-rules.rst is
that the Fixes: tag should only be applied to patches that change
behavior and not to patches that fix sparse warnings without changing
the behavior of the code.

Thanks,

Bart.
