Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797824505;
	b=vfL2Ox5OSb/YmY0BsUhbwRSbAEGEoJFm7TzAdkIvv+64kX3BY3SFm+TBhNTQgeUiyPtW
	 Za9ksfz6nVhtU2vP3IRnhB80CufvYpyRoS57BxWBYWJvKc/nmAwcooM73GeXR11/Flmgk
	 Z3c1t3Bxj1lR/5xUZNOLfLNp0Ga3302mGiI86L1y6c5p6KOsZq6f4fL+kGJ3+CCmez50B
	 gkbnoWxjZd/q2cDWLO2rCJeNHa0HYnFR2Y1Wr6k5p9w2IKCoDwF1DXXUJWDpEm5p8NFcK
	 sa1iEZ3zaNxLHRkXgZMSH6Sv3g9hmIRYKqALyU6kShL18BWagJaNnj6Xlo/vg+uaL6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797824505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pnka7YALM65a1xM+UpNjnRSdZyJ2F6n7jcbbPwLYJlY=;
	b=0qsv4Yc54Rrl5BJpBY+eXeOGAtsBTtzn9xIlEruDDUIPRmx+Iee7mNKtJmbChQmFVB/t
	 WmjtZD3NxndFuPaQdCi9J/tTMKoF+jwtcWLnPEj6v19KEFxJXOgaqrRm+F6q841mEBR4j
	 FU2KG94GpkmflMNyoJYim3RtxR2ckAOtJrlLLadxTb3C/p0Zqz8HcBGtqLFPkPbbqDaNP
	 F4u5EBEZCLC6EF1Ol2lY/JEaQ+Ett1x+Lld+6CUcleNJBat5bxMlAS2S0SU0qVPr1n8Br
	 fCkiS/j0vibQd6dBHNmJ7u2a4657IHhkcL3yrg/0oSW0WklVEM9/45miMspb0fz0/MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=vsq8ntC6;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD4D7606A31A;
	Mon, 21 Dec 2026 03:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD4D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=vsq8ntC6
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jt3w76xZDzlfvps;
	Mon, 21 Dec 2026 03:41:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797824502; x=1800416503; bh=pnka7YALM65a1xM+UpNjnRSd
	ZyJ2F6n7jcbbPwLYJlY=; b=vsq8ntC6NsOiB2xAAv+HRTYsu15U/WDVeo+bjOBT
	CuWaoGKEe2luRsee8uu32FCxGS0mGHvE4TzyXxPpV3ZsZlc8fsRalXr5IsAsing7
	TIzykoLftc9NgNaArSWegOl1cd20aIxaOgIT9kDwYaf/5louSaKHGqNLD8WrTEsX
	RX64j/AOMtFhnO/nNvR5SzsgEzrx499jxe1xi9hnar13WoGTc1C9RgEY1pyELSSl
	949CMOHw4ZeSe30sYiEfFC0QzHhC94oa3P/5qWXsnFng3KfDEWDKyrZZO1Mgl1uQ
	5vul6aGUNLKcdj4vC4k/oWWGaSNMZbpLXcBxnNQKev6cSA==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id LlDbO8LPrAeW; Mon, 21 Dec 2026 03:41:42 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jt3w56tvmzlfvpH;
	Mon, 21 Dec 2026 03:41:41 +0000 (UTC)
Message-ID: <039317d4-8725-45f6-bee9-e1946c80f8a5@acm.org>
Date: Sun, 20 Dec 2026 19:41:39 -0800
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
Subject: Re: [PATCH v3] block: call blk_zone_write_plug_bio_endio() before
 bio_endio()
To: Miroslav Cimerman <mc@raidlab.org>, Jens Axboe <axboe@kernel.dk>
Cc: Damien Le Moal <dlemoal@kernel.org>, Hannes Reinecke <hare@suse.de>,
 "Martin K. Petersen" <mkp@kernel.org>, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261221023009.393071-1-mc@raidlab.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261221023009.393071-1-mc@raidlab.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/20/26 6:30 PM, Miroslav Cimerman wrote:
> A failed zone write aborts the plugged bios and sets
> BLK_ZONE_WPLUG_NEED_WP_UPDATE only when its bio ends, in
> blk_zone_write_plug_bio_endio(). A situation can happen in which a bio
> with raised remaining count fails, and until its end, the next plugged
> bios are sent to the device, even though the zone's write pointer is no
> longer known. This happens for example in the case of the original bio
> of a btrfs mirrored write while its clone to the other mirror is in
> flight.
> 
> Call blk_zone_write_plug_bio_endio() when a request completes a bio,
> before bio_endio().
> 
> Found with FuzzyRAID, a fault injection tester for RAID.
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
