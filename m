Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951413;
	b=kiZ9CzuaFNhY673pZIsOBMZyL02wgaojXjkMBEfKmqFM8b14lNW/4QbocnbMByPVnmxq
	 cDuWmzKq/CaPMPaWTv71PnSvnK3JPQ9tTq2FpE8I3nQ9XmYD1P8uX3W7Cx336vh1vccS9
	 EZ56gyVv77kOz4wTekRn/uzEt2YQuE4ZpNhaeQLrXfTvG1/B/E1BTpZrIByxR0QsNGmTR
	 I08JSjIAKC3l6XFFQN10I8ugHitvIvEI39/BZCpXbfnf2PBawptcAGJVpM23FPEWlC/mS
	 L3dI2q79eJjAJs8hM89qolEL/46FnD9iPRffzq+vqfXEh7Z3Xtkho5tiqeq9pkA4TzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DNc173ZspcCdRCAWJn8c4GcOGUZFH6JG2cT6koSkd5k=;
	b=i6E/gySBz/NoXbRxrq43uuD+QeDplme9Pr2Bb9DP2lO9X7fi7UkJ8VYbIBn4xDpZWWVq
	 DK5/Wi1AvRvEJrMY/nw4Ywbnduv++akMZOXyyT9y4O7m7jkMWyn7JD1qNx3xi7XthVq7U
	 4DL/4EA9H+3Lv01XyKig8qMeMjaNUstI1b2vstOSMdE+uS5WvN/CUcBCoacQcbl3U6cyY
	 MAVZjXS+WM2YPcO5/tX3UpQBN/fBvH2/3d1XCQi+8Q+IR9ThyXO9t7KrjpyViT5JUxaCD
	 mDYlGXJljLhKI36Btm539prO7gVB0ZRosgYCha5KJymWhUxqxWy8TvN1ZwMiprMQAWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=DXZDk3t2;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F45606A31A
	for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 14:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66F45606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=DXZDk3t2
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jtyrb3p4kz1XLwX5;
	Tue, 22 Dec 2026 14:56:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797951405; x=1800543406; bh=DNc173ZspcCdRCAWJn8c4GcO
	GUZFH6JG2cT6koSkd5k=; b=DXZDk3t2HVhHrP62Fz2mpnK0KoYetJF0tTITcNiq
	Dqn++SYuVOs6EXt3KyDfkjWLOn4Ke8ffTzFLZzkqIev6QLmyswCCwMZR16W6DKt2
	7WmyGAZznyI06OXIJQCFSUiBm0ylmKucbSUlHej8bK4s1ag/3w5S+6C/TaTZPEVs
	H3dCKLRKaigBtUI3Tw8Vjdb60qLamdIGz3NeH8qED3Cdj9o/lnZiKiPxcRsj+kTZ
	F3fxcR9B+ArOwdkjAUUkCbVYNrj0FMp9moEfuw2jfIV0OxlEOIurueFHJOlTPGt3
	CLLb3AbdKuUevcgEozLH7YvcoTY8b5wcF5rziO8431GM/g==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id P2Ps8b-JIZjn; Tue, 22 Dec 2026 14:56:45 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jtyrY1Mcfz1XLyNK;
	Tue, 22 Dec 2026 14:56:45 +0000 (UTC)
Message-ID: <0e039555-01a5-4148-9da9-d4edce041dd4@acm.org>
Date: Tue, 22 Dec 2026 06:56:44 -0800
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
Subject: Re: [PATCH v2] block: prevent merging of zone management commands
To: Damien Le Moal <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 linux-block@vger.kernel.org
Cc: Christoph Hellwig <hch@lst.de>, Lingchen Kong <klc666@csu.edu.cn>
References: <20261222102733.261762-1-dlemoal@kernel.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261222102733.261762-1-dlemoal@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/22/26 02:27, Damien Le Moal wrote:
 > Operations that can be merged is checked using the new helper
 > op_is_mergeable().

"is checked" -> "are checked".

 > bio_mergeable() is moved from block/blk-mq-scheduler.h into 
block/blk.h to

s/blk-mq-scheduler.h/blk-mq-sched.h/

 > Reported-by: Lingchen Kong <klc666@csu.edu.cn>

Please add a Closes: tag for the bug report (checkpatch warns without
it):

Closes: 
https://lore.kernel.org/linux-block/704fba57.d5f1.1a298606d15.Coremail.klc666@csu.edu.cn/

 > Fixes: 6c1b1da58f8c ("block: add zone open, close and finish operations")

REQ_OP_ZONE_RESET (introduced in 2d253440b5af ("block: Define zoned
block device operations") and submitted as zero-length BIOs without
REQ_NOMERGE since 6a0cb1bc106f ("block: Implement support for zoned
block devices")) and REQ_OP_ZONE_RESET_ALL (e84e8f066395 ("block: add
req op to reset all zones and flag")) were also not excluded from
rq_mergeable() before 6c1b1da58f8c. Should the Fixes: tag point to
2d253440b5af (or 6a0cb1bc106f) instead?

 > + * Check if a BIO or request is mergeable based of the operation 
code. If this
 > + * helper returns true for a BIO or a request, this does not 
necessarilly imply

Two small typos: "based of" -> "based on" and "necessarilly" ->
"necessarily".

The code changes look good to me.

Thanks,

Bart.
