Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671574;
	b=jX2QPyEDNh/tAbYMfHYCmC7JGxRAUOIIhnRKOiyAxxcEnOJSphSrXmunMO2XQLjsddCP
	 0ThIYgkNn4vWBDxJPcmqEHa1qX9AUhbzCdlXp0H0c6aqoOPwnkf40aEz33iC0LXb1SHSb
	 VFMsglVi+gZFouOZir+gfjYu2CkvL/M76saqsD62BJfqnwYNirA58wM0VvQRMaACYM8OE
	 CT/I/MZwegumDjJmr6yi8kAaySLaSu3k2scwbfuhKieAp9+HLpu8E1xeVL0Od8L7ubfYP
	 qDeH/zuWGu51lu5YY2gkCz2vUdxJW4Ab9phPFMYGxu4Ywyv34/Z9wEr8xU80yhAWGfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=obBoTXLT6iSX14M4lFDg0p9Igr4KQkl2f7Ue04kKu1g=;
	b=l+h0ilySrGdb0/GZPYgLcsU6fRtIK9GrI4babIJN7xMmRj+pW+XdtmUx5a5tfPX/R4SP
	 jrxHf+sJihBikqO9QdLkPwkTxohhYz98UqagPj/NaoLt/phqUvjRS95ZRoY8XWSw8gIhR
	 z2Dy0FERHuj7Kjl9c74Golw2utswNqSWnhqU9C7ssKr3SlIsGXY50LsSDcHTF9WwEKHJM
	 ckp2mrpVt0lSFeCcGtZuvW5EHYxS/HhIcU2sLdpM3BM7Q9MJw5gSrRKfHWDiKyMeNieV4
	 QIDSI4Fq02rhnbuwDcughSFkP6zsWNgWFjGlwNSET2vfjjfdvykNZavq7PPZE8LOVQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=bebhpuGJ;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B93606A31D
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 19:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87B93606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=bebhpuGJ
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jjsXP0Cwfz1XMFwj;
	Mon,  7 Dec 2026 19:26:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:content-language:references:from:from:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796671570; x=1799263571; bh=obBoTXLT6iSX14M4lFDg0p9I
	gr4KQkl2f7Ue04kKu1g=; b=bebhpuGJewmkrJslN6Bkmhvx551RSX/9s1Tt31V/
	Ct1gEBlp6QVFQQuj+gPfRG4u+gxRHV94L1vjXaNsKl9YpZD3cWAJAb4ODCLYyU/g
	OPTSAFi/oysiitcid/8fEzNsQhmGzQytAJd4gMGsXQBPk7NCFamHedypPuOGj/GZ
	DUepN9qiP5ivbg+qWYZNLwm0n9t2yOFHmX7/vPd0AzQRFQYYVp/peElxiutzN7WH
	xalQBP1KR4HWDFAZqhLbUJ1tFU0MkgOn2JmBCEdlOpj0SGRl8PjctdQQak4ZVk3H
	lsm9SDC99u5MaLSeu7ZSlyyP/RNqQe0hyvVrojcOyIYpcw==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id sVEf8FSWlE26; Mon,  7 Dec 2026 19:26:10 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jjsXK6w4wz1XM6Ht;
	Mon,  7 Dec 2026 19:26:09 +0000 (UTC)
Message-ID: <3997e473-f5cb-46d2-8dc9-1643b31ece42@acm.org>
Date: Mon, 7 Dec 2026 11:26:09 -0800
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
From: Bart Van Assche <bvanassche@acm.org>
To: Tao Cui <cui.tao@linux.dev>, Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Christoph Hellwig <hch@infradead.org>,
 Damien Le Moal <dlemoal@kernel.org>
References: <cover.1796422079.git.bvanassche@acm.org>
 <b3a0aaec-0cd7-45aa-a18a-811125c50f18@linux.dev>
 <769c8cc9-941e-46ee-8ef5-ba09bd87c09b@acm.org>
Content-Language: en-US
In-Reply-To: <769c8cc9-941e-46ee-8ef5-ba09bd87c09b@acm.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 11:19 AM, Bart Van Assche wrote:
> On 12/5/26 11:42 PM, Tao Cui wrote:
>> A few small things. block/blk.h:346 still warns about try_cmpxchg()
>> passing a pointer to a restricted req_flags_t, but that's pre-existing 
>> and
>> outside this series. In 3/4 the assignment "__entry->is_reserved =
>> alloc_flags & BLK_MQ_REQ_RESERVED;" in TP_fast_assign still narrows a
>> restricted value into a bool; current sparse is fine with it, but if your
>> pending sparse change starts checking assignments that line may warn.
> 
> Feel free to implement this behavior change and submit it as a patch to
> the linux-sparse mailing list. Please include an analysis in the patch
> description of Linux kernel statements for which the behavior is changed
> and also whether or not any of the new warnings are false positives.
(replying to my own email)

It seems like the current behavior is on purpose. From the Sparse
history:

commit a6aaa59cec44972513f1544eb4c2d389eadf14a6
Author: Luc Van Oostenryck <luc.vanoostenryck@gmail.com>
Date:   Thu May 11 14:23:11 2017 +0200

avoid useless warning for 'bool <- restricted type' conversion

Conversion to bool is special in C since this conversion
is essentially the result of the comparison with zero.
As such, some operations which are normally unsafe to
do with restricted types, like casting to an unrestricted
type, are in fact safe to do when converting to bool
and issuing a warning in those case is useless, confusing
and causes people to add useless casts in the code in
order to shut up the warning.

Fix this by catching such 'bool <- restricted type' conversion
and avoid such warnings.

CC: Al Viro <viro@zeniv.linux.org.uk>
Originally-by: Al Viro <viro@zeniv.linux.org.uk>
Signed-off-by: Luc Van Oostenryck <luc.vanoostenryck@gmail.com>

