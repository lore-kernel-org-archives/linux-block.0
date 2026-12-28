Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486877;
	b=YgY3cbLVvIr0huaO0ZKDcJCHSq2mbpNFJkAYQIKhF8U0Yzl/FORuHo2nX9BqoMp04kOf
	 fK6KX9qsNEMN0nLEYdFVdc7XElh+YoBAuwhLWgorAEOp8B+6jy8sNQIBRv9m2C/n5Bcbq
	 35y8WNSHqHFx/fgGECWEjDZwwkf4POESYL7uhS8msjSokgtUbl879EwYXPgywetWMT4bY
	 vqvd4mqQCdbd7N2G4uQMTdSv9Xq7HS+zqgtoFmAhorsPyNrKc0f4bXBOJFT6qlL7pRRqU
	 D5CqYfSP/PN1MjjN1bE4Ll6o5xNMlLHwqWSr1tQNAPuO/KJrGzGClUiw61RbLEWKCUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=P+QVr4xbPjwylPozSkIUawOyjQcaWTf2RSpqeSHhV8k=;
	b=y8j6ultBtDTr2O3XuIaQwJlNnqy52OAE8mcAf8udfxnTwPpQW8MiIgqp5vdsF3T1Cdya
	 GCM3LQqRT6MCVCPPJsR3HeC0AvOaHXqJZiJIKP8vjSY0D+dgLG18463fBae8ApKLol0aQ
	 99eHRoR4B5h0+Vzsas1wYMARuunnsogw8yQ8FW8T0iZOSqBSwAIu1WSfNcZsW4T1SDRa5
	 OiSgJt5sy6PUsmB5VmnhevGKsdOJo4TQSsP6Ceai+qV3R1U0u/iAFORIbeXykGSR02nFn
	 bfwgJtvR67WpgfpWJPfXZQpwk93H2qUoq5xn3sp7vvyBOQ4bWxK5FW1OuXIDw0U7Fog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=WL8EhB5C;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D6B606A335
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 19:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1D6B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=WL8EhB5C
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jymt41z27z1XM30w;
	Mon, 28 Dec 2026 19:41:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798486873; x=1801078874; bh=P+QVr4xbPjwylPozSkIUawOy
	jQcaWTf2RSpqeSHhV8k=; b=WL8EhB5CdGdV6xyXXfl1vRDTckpnj5+6mHJOFml1
	8fnvcm+IPE/OZGyo7iU+MYf5HVzFiWxbS4jZX+9EeGFyDGmWWPyWnJ3DMgF1YAm3
	LylbgnqIvwXZZT48jqzqbZiuRg8QoIJ4gyUujBwlLcU7nMCYHXSWdDtMwZxnPvrI
	4dPrBiMw2AhTN4FrKXJf30kZdA7GxGcTa6xgdeCDiaSeB2JTlFjC1SRD3D2PVhsF
	lESDjuPhwRVLOFC51UAwyGchOzFX71gmFZ5ymAT2fhqhfKWN19XHurSFUlxxT8/2
	GGHadoabR4TWidP3cwTf/PVFRArIzaLwU5RQM1DQ+sQuyw==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id OOQkyHr6SM-N; Mon, 28 Dec 2026 19:41:13 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jymt14Snpz1XM30r;
	Mon, 28 Dec 2026 19:41:13 +0000 (UTC)
Message-ID: <a62dcad0-a2c7-4859-a983-5c6c808f32fe@acm.org>
Date: Mon, 28 Dec 2026 11:41:12 -0800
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
Subject: Re: [PATCH 0/8] nbd: Defer request transmission to a workqueue
To: Josef Bacik <josef@bacik.io>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org,
 Eric Dumazet <eric.dumazet@gmail.com>,
 Aibing Chen <chenaibing@cmss.chinamobile.com>
References: <cover.1794865298.git.bvanassche@acm.org>
 <3868f992-20ee-4b04-9416-40a5a333cc27@kernel.dk>
 <8de875b7-e7e7-47b8-8cf9-6d07c791a53c@acm.org>
 <cfbce18c-2a13-48ca-b2ac-938ad40ae892@kernel.dk>
 <87756f6e-4104-4b31-804f-aab3b376cd7a@acm.org>
 <1797494506.0dfd8ce16162@bacik.io>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <1797494506.0dfd8ce16162@bacik.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 8:11 AM, Josef Bacik wrote:
> I want to go with this series, it's better than the lock_set_class()
> that I asked Brahmajit for.  But I'd like three things changed first.
> 
> 1. It doesn't build anymore.  553d28925fde ("nbd: Reclassify sockets in
>     the reconnect path") added another call of nbd_reclassify_socket()
>     that has to go too.
> 
> 2. With WQ_PERCPU instead of WQ_UNBOUND the QD=1 loss goes away.  For 4k
>     direct writes over loopback I get 22.6K IOPS before, 17.9K with your
>     series, and 22.6K with that.
> 
> 3. Reads now wait behind all the writes that are queued.  Before, every
>     reader sent its own request, so it only had to wait for the one that
>     was being sent.  If somebody does buffered writes at the same time, a
>     4k read takes
> 
>                                  1 Gbit/s    10 Gbit/s
>      before                         35 ms       0.8 ms
>      your series                   930 ms        28 ms
>      your series + my patch         35 ms     9-11 ms
> 
> My patch adds a second list for writes, which the worker only looks at
> when there's nothing else to send.  Everything else is just a header, so
> that doesn't slow the writes down.  It also has WQ_PERCPU, and passes
> MSG_MORE while there's more on the lists, which gets QD=32 from 156K to
> 206K for writes, and from 152K to 174K for reads.  At 10 Gbit/s reads
> are still slower than before, I haven't looked into why yet.
Thanks Josef for the feedback. I will implement the requested changes
and post a new version of this patch series.

Bart.
