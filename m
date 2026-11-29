Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795919370;
	b=fnmKn4Of1SGeQ7JBMij+G0sp87V2QLki6gL13o9HJU/1cpYqlkI8zEchsGUNpjcEUeiA
	 IA/4wxHKECJcMoTA/8+Kmzm6vBbMWdzpIzWFoV6x70m8kU04FdF+VBUgjVVHGiPr/+hnX
	 i1skexADxdgZC+DjB3s9KtS8mUqOmpeAWGEzrbAppJqAfRKyLL1Gco3o0oYl9JD64HY0g
	 Q2iwvmLhDWoHd2F9k9RfdqiiSbVFVM1R9y0bs740QSGBdlSTo9xhMcVwNxBTiid3Ztqia
	 5qTDX72egs5Uc2qYAji3MwBmjZ3VWAF+mHsW60SY8rkyuq1HmU4SImu0LfsqG1rHW9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795919370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Z3IZsX3xscg1tfS28+mF9xucOpUCyb/cXP277wZ1SqQ=;
	b=v9vRnjKNFlgqGkOvt0RnttEyDHqnLnE0iqvxQso2BbCV8a6+eth8JcHJu7/y1j/IAN73
	 Y3Bm9661KyL3vg8kfoQ8VH6/JI4h/NSBsKSNzbrlYV1tpNv7SvfIXbgTsdNQYJ60/zISD
	 UfumTJFwO0BSWmYAgXbt8yBIAFjD3FIAiEXCvmatkZyKXy2opDOjWpzVA9i0woyTZmKgp
	 Bar4sMKJiD4c+2DeeAYf5qnulXUn8O/GGWaZnBPMeKqPM/bmvflhffOuZ/NjNbXZFnM33
	 86DwGSWkuYy3NcK+vQ5fMJCXasmz/CJYLbkvWXzK9GHUlfM2NINKGx4aEv8pMqLRLpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b="Ixw/z8m3";
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFCA3606A31C
	for <linux-block@vger.kernel.org>; Sun, 29 Nov 2026 02:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFCA3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Ixw/z8m3
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jcWLq30syzlfvq7;
	Sun, 29 Nov 2026 02:29:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1795919361; x=1798511362; bh=Z3IZsX3xscg1tfS28+mF9xuc
	OpUCyb/cXP277wZ1SqQ=; b=Ixw/z8m3H7TVjgxk+uJFwXOgAvLRLKKRCYQYI/CV
	VA2wY61G1O500FHt3tS3Jy3/ckSCmhq+2dI9asb/RDMQl7auuqCaUvTYeLsg8Y8z
	MKlxH6auAD9pPzL92UZgvBMczDA4y2rwRzWbUdcgVkRkghTPqsuOd6BA8uGMSZc0
	hmlRDIhx3em4UlqXhleOOkDWJLuZACNMTdc+KqI4snVaoZc4ABdZizpTJb4GcdrO
	Ou9LvRTUub9ji2tX4nnaP4yxpo8ls4i3PwZ16pax34mY3dqtgn5lQFPIyIKCKf6u
	CdfRv7l1IBml3U0R7iyRPa6hxO9A9EDTTtkfCOL+zBLAPA==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id pZZMJKg4u2Bx; Sun, 29 Nov 2026 02:29:21 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jcWLm4qjjzlfvps;
	Sun, 29 Nov 2026 02:29:20 +0000 (UTC)
Message-ID: <38594bde-a3fa-4436-aebb-db47538268f8@acm.org>
Date: Sat, 28 Nov 2026 18:29:19 -0800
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
Subject: Re: [PATCH 1/1] loop: retry short writes
To: Ville Baillie <ville@vmb-tech.com>, "axboe@kernel.dk" <axboe@kernel.dk>
Cc: "ming.lei@redhat.com" <ming.lei@redhat.com>,
 "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>
References: <20261128152053.1898233-1-ville@vmb-tech.com>
 <20261128152053.1898233-2-ville@vmb-tech.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261128152053.1898233-2-ville@vmb-tech.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

 > From: Ville Baillie <ville@vmb-tech.com>
 >
 > The loop driver can receive short writes, but the current implementation
 > treats these as successful, potentially resulting in silent data loss.
 >
 > Handle short writes in a similar way to short reads, advancing the
 > request and retrying the remaining data.

For a single patch, please drop the 0/1 cover letter and move the
background (for example, kernfs_fop_write_iter() clamping writes to
PAGE_SIZE, which regressed for buffered I/O after f2fed441c69b switched
from per-segment writes in lo_write_simple() to whole-request
lo_rw_aio()) into the commit description so that it is preserved in git
history. Testing notes can go below the '---' separator.

Please also mention the other behavioral changes in the commit
description: failing zero-byte writes with BLK_STS_IOERR and rejecting
oversized or non-SECTOR_SIZE-aligned completions for both reads and
writes.

Please also drop the redundant in-body "From:" header.

 > Fixes: f2fed441c69b ("loop: stop using vfs_iter_{read,write} for 
buffered I/O")

f2fed441c69b introduced the buffered I/O regression, while short direct
I/O writes have been silently treated as successful since bc07c10a3603
("block: loop: support DIO & AIO"). Please add a second Fixes; tag that
refers to the latter commit.

 > diff --git a/drivers/block/loop.c b/drivers/block/loop.c
 > index a3325ceab484..3dc6965912e1 100644
 > --- a/drivers/block/loop.c
 > +++ b/drivers/block/loop.c
 > @@ -287,33 +287,49 @@ static void lo_complete_rq(struct request *rq)
 >  	struct loop_cmd *cmd = blk_mq_rq_to_pdu(rq);
 >  	blk_status_t ret = BLK_STS_OK;
 >
 > -	if (cmd->ret < 0 || cmd->ret == blk_rq_bytes(rq) ||
 > -	    req_op(rq) != REQ_OP_READ) {
 > -		if (cmd->ret < 0)
 > -			ret = errno_to_blk_status(cmd->ret);
 > +	if (cmd->ret == blk_rq_bytes(rq))
 > +		goto end_io;
 > +
 > +	if (cmd->ret < 0) {
 > +		ret = errno_to_blk_status(cmd->ret);
 >  		goto end_io;
 >  	}

Please check cmd->ret < 0 before comparing cmd->ret against
blk_rq_bytes(rq). cmd->ret is signed long while blk_rq_bytes(rq) is
unsigned int, so on 32-bit architectures checking equality first
converts a negative cmd->ret to unsigned long. Checking < 0 first also
guarantees cmd->ret >= 0 for the rest of the function.

Combining the early exit for non-read/write ops also avoids an extra
level of indentation:

	if (cmd->ret < 0) {
		ret = errno_to_blk_status(cmd->ret);
		goto end_io;
	}

	if (cmd->ret == blk_rq_bytes(rq) ||
	    (req_op(rq) != REQ_OP_READ && req_op(rq) != REQ_OP_WRITE))
		goto end_io;

 > +	if (req_op(rq) == REQ_OP_READ || req_op(rq) == REQ_OP_WRITE) {
 > +		if (cmd->ret) {
 > +			/*
 > +			 * Short read/write: reject oversized completions,
 > +			 * otherwise advance the request and retry it.
 > +			 */
 > +			if (cmd->ret > blk_rq_bytes(rq) ||
 > +			    cmd->ret % SECTOR_SIZE) {
 > +				ret = BLK_STS_IOERR;
 > +				goto end_io;
 > +			}

Please update the comment to also mention rejecting unaligned
completions and why (blk_update_request() advances rq->__sector in
SECTOR_SIZE units).

Also, prefer !IS_ALIGNED(cmd->ret, SECTOR_SIZE) over
cmd->ret % SECTOR_SIZE, and consider WARN_ON_ONCE(cmd->ret >
blk_rq_bytes(rq)) since an oversized return indicates a bug in the
backing filesystem.

Thanks,

Bart.
