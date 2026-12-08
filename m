Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751321;
	b=dnCZ+9YS7pm/B9Jz5vhjHX/17bbG++CwLgBCKe5mwO74lIea2Wq5YgR6mgd0HuqlBwyV
	 /vwq3cELf2H/fxzdgrUr1iS6cJq6ENBuYFpQNo/afcPyRnmathYzAbrAy8rrJN9VmZWTm
	 76/r+e8cMM/+CbouMf2Cg+B3ULsjOvyDtciy1Rr2pKAZ9yh6GaSZSc25rFXp+8B+m63nQ
	 gPfIBHLgkK68KA1n+Ze/oOTdEVjqxmrLOhroezwHN66VrOgxGWePh4Qz2XROhBP4/842+
	 ckGO33/7kHN5ru3r8RXongHD47Vhoae9E2Vavg+CTVNc89wWFFR3qkX/ElRShlCYTIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=O1qCJadEju9WBcnIxgiXbq2LuR8biBScIU/ptRLUTzk=;
	b=bLpcavMujwKhEgcyhSdacYLa7x8mjhQPeuleYD+9XHhvcvB74ly1pTgp9OmKxISxajy9
	 wD9H9QRg6NpLN6OYl7se0kPtR2VvuIGWjq4k5RFgKjvgkQKqBn/cen3lY1/U25aNo2NxG
	 9bKk+m7+wVhUmq/YrZHnf3M5r//gSTU4B0fRTyCpuF9eGQ1zzKLCsBLWJLfLkDFsHufXo
	 ji6+qQsgJ8MqqbZ2ag/hZldZwHg0bfJtwigSqUImnoQU5STCc6Yo1yBt6jBqbXR7SoQSy
	 2DdYEveKaPgsfFUDyFPpbt1mlkgaTG4B0W93/tFMcfbs802eiry0KQOomsU0sFJKAXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=YDuPeM1Z;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE59606A31D
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 17:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CE59606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=YDuPeM1Z
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jkR206gMxzlfvpy;
	Tue,  8 Dec 2026 17:35:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796751319; x=1799343320; bh=O1qCJadEju9WBcnIxgiXbq2L
	uR8biBScIU/ptRLUTzk=; b=YDuPeM1ZdpLsAv3NexDaRUvCw991UN+2fRealkNk
	x5D2lC3K7oAh6xzoIUVcV2+/dhFDj9AfOnmiAsAzUpOWlLWDhNZ9VeU79FbBqjou
	X0e3sChIoxn0aT5IRZ37I9bR3p2H6rcmZtFcA5O0BwvETVb1WjdYTo1/aNRdud0G
	GiCpQApzommpM5tppbSULO9iBlrwfziYhBt3l27PWOSOC9Kya3YBmLRa3dePwC2/
	9fROASGxEK1Frqh6uAQnsgaYwyzKrqYOsB2YXoBjIdnwc6iAeMozudwZwre/ecK2
	GtLaEKo787u3zo1MhX9yH0C7D5Luhgnp49e4PWMJ2lZUQw==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id ikT_Z-JdLSlu; Tue,  8 Dec 2026 17:35:19 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jkR1y6Jrszlfvpq;
	Tue,  8 Dec 2026 17:35:18 +0000 (UTC)
Message-ID: <8388e836-f851-4cca-8849-df8c8a79cd66@acm.org>
Date: Tue, 8 Dec 2026 09:35:17 -0800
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
Subject: Re: [PATCH v3] loop: retry short writes
To: Ville Baillie <ville@vmb-tech.com>
Cc: "axboe@kernel.dk" <axboe@kernel.dk>,
 "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>,
 "hch@infradead.org" <hch@infradead.org>,
 "christian@brauner.io" <christian@brauner.io>
References: <20261201204920.2835539-1-ville@vmb-tech.com>
 <23d08711-7a1b-4d69-8e4d-a438ba9b6ef9@acm.org>
 <uuexofvt6c366m42lnxth5hjknoocy2qyf33gnt7sz3vt76rfn@ts3rhsx4g2u4>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <uuexofvt6c366m42lnxth5hjknoocy2qyf33gnt7sz3vt76rfn@ts3rhsx4g2u4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 9:10 AM, Ville Baillie wrote:
 > I do wonder if we've seen unaligned short completions in a few places,
 > should we be supporting this explicitly in a future patch?

Please don't do that unless there is a strong reason to add this
complexity.

In the cases mentioned so far (a truncated regular backing file or the
sysfs file from the syzbot reproducer), the unaligned short read happens
because the backing file hit EOF, so retrying at the advanced byte
offset would just return 0 and still have to fail with BLK_STS_IOERR.
For direct I/O, retrying at a non-sector-aligned offset would also fail
with -EINVAL because DIO requires sector/block alignment.

Because struct request and blk_update_request() track progress in
SECTOR_SIZE units, supporting byte-granular retries would require
maintaining separate byte-offset state in loop instead of relying on
blk_update_request() + blk_mq_requeue_request(). Without a legitimate
backing filesystem that produces retryable non-sector-aligned short
reads or writes, failing unaligned completions with BLK_STS_IOERR seems
like the right trade-off.

Thanks,

Bart.
