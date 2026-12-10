Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942783;
	b=puHuK/r8NU8b6/V1Q6eQRRyk9vVk7ruD8LsJJ/RfFoSdQx7qCEXckj/XMZRe83hAVhFT
	 qT8xjzHUw62Uwc0sBuw8GksaQC9DucM+2qsF0GlqMfhUYMplmh5PIUaG5PdD2cSoMVU6a
	 ts3EDgAu8QZDukuZW01aMpnEEqg9qtZW7ylL+RxnzIg+XeezPQq60q7XsUKeSaOTvn/8T
	 zHzulMk74oB/NGuGwp3cq+JAX5Hj1emvRf3pHSrP1RY+J7wX/EXvibG9DXHMJ0UfyYAlq
	 HfPBKmf3487MLLZ7sYLw2/cOvI0t+uLwIvaPQmGoDDIv0Tw171H7l1y0Leuw1lSKJxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+ac6sOdF630JFv3wWJ0arEoBRzfIBINroTh0x8NWvis=;
	b=YE8dnNhxtp7+5FGPK9RqpMyox32acDLVzfcD0lNlOb2HypL+9voWefodiZbhpKLFYzZ6
	 XjS5QypPuDs770YdgPSLo29AXStKVQdS5YHxfJfHK7P5yc02hdcnk8rw2jGIQ1jrJzY06
	 4v/IhR0x1+PeBK0xlPG+soSDLf5UxSycHhQiXQ51sqIidby46zjxS3Ivohjkxv4FwJ21X
	 WR8IPcYjJ4zAgAVe1Ll2fvqMe4UY1EVZalRZurYWByZVSgxj5Fj7Qb8TlMAeaOEst2FBt
	 mSfD9e2EI6PnW7NGUQRV8W9ip/pQVQBciUNyTvd5riGAjT+uCAAQIFJqhgaqo0OG2VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=q7hmEsLw;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE44606A31A;
	Thu, 10 Dec 2026 22:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BE44606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=q7hmEsLw
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jlnqx6flFz1XMfrq;
	Thu, 10 Dec 2026 22:46:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796942777; x=1799534778; bh=+ac6sOdF630JFv3wWJ0arEoB
	RzfIBINroTh0x8NWvis=; b=q7hmEsLw98L5z3UIHtu81C/fOsaF0+m4q88ol8IP
	3or9uFme7ccu+4w8nM+MVMiWKzQaKbAuOuqFDnwavKdz1PAWKOrYD069eYClcHLX
	9kEDOC1PT9HMe1yYh/eGEycnXS7dxZ5KTjkuyc1c74rfv+3qMtFjniTWYuidCl+C
	HIEcZULz8VS1yck+pd+kCyczyMM5AYranvx4TcT9arjYJsHy5esq3MVNaaNR2FAc
	DZtZHhzf+2jZb+nu9H06ncHp01YMcBbxlh244ZpGrlB1upNmX/oRPEG/+43a371+
	y4GplPM/Xk26vJbe3OYEtBcA0nyF53B+OO3qATm6aL9gxA==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id wZq_UQkXYvnV; Thu, 10 Dec 2026 22:46:17 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jlnqs15jGz1XMG49;
	Thu, 10 Dec 2026 22:46:17 +0000 (UTC)
Message-ID: <1f56fb2e-345f-4cc6-beaa-c78eeebfbb93@acm.org>
Date: Thu, 10 Dec 2026 14:46:16 -0800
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
Subject: Re: [PATCH] block: release freeze lockdep maps before the freeze
 state can change
To: Brahmajit Das <listout@listout.xyz>, axboe@kernel.dk
Cc: ming.lei@redhat.com, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 syzbot+0c1cc7a4dd90af186bc8@syzkaller.appspotmail.com,
 Brahmajit Das <bdas@suse.de>
References: <6b09fccc.15291bde.1a1328.0230.GAE@google.com>
 <20261209011211.670741-1-listout@listout.xyz>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261209011211.670741-1-listout@listout.xyz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Wed, Dec 09, 2026 at 06:42:11AM +0530, Brahmajit Das wrote:
 > Reported-by: syzbot+0c1cc7a4dd90af186bc8@syzkaller.appspotmail.com
 > Closes: https://syzkaller.appspot.com/bug?extid=0c1cc7a4dd90af186bc8
 > Fixes: f6661b1d0525 ("block: track queue dying state automatically 
for modeling queue freeze lockdep")

Please tell your AI coding assistant to run checkpatch before publishing
a patch. The Signed-off-by: tag is missing and checkpatch can detect
this.

Please consider adding:

Fixes: 6f491a8d4b92 ("block: track disk DEAD state automatically for 
modeling queue freeze lockdep")

since, as the commit message notes, the race for mq_freeze_disk_dead
started there before f6661b1d0525.

 > -bool __blk_mq_unfreeze_queue(struct request_queue *q, bool force_atomic)
 > +static bool blk_mq_do_unfreeze_queue(struct request_queue *q,
 > +				     bool force_atomic, bool release_lock)
 >  {
 >  	bool unfreeze;
 >
 > @@ -222,15 +223,27 @@ bool __blk_mq_unfreeze_queue(struct 
request_queue *q, bool force_atomic)
 >  		wake_up_all(&q->mq_freeze_wq);
 >  	}
 >  	unfreeze = blk_unfreeze_check_owner(q);
 > +	/*
 > +	 * Release the lockdep maps before dropping mq_freeze_lock. Once the
 > +	 * lock is dropped, the freeze depth may already be zero and a new
 > +	 * freezer can overwrite ->mq_freeze_disk_dead and
 > +	 * ->mq_freeze_queue_dying, which decide what has to be released.
 > +	 */
 > +	if (unfreeze && release_lock)
 > +		blk_unfreeze_release_lock(q);
 >  	mutex_unlock(&q->mq_freeze_lock);
 >
 >  	return unfreeze;
 >  }
 >
 > +bool __blk_mq_unfreeze_queue(struct request_queue *q, bool force_atomic)
 > +{
 > +	return blk_mq_do_unfreeze_queue(q, force_atomic, false);
 > +}
 > +

Neither blk_mq_unfreeze_queue_nomemrestore() nor any caller of
__blk_mq_unfreeze_queue() (blk_mq_unfreeze_queue_non_owner() and
__del_gendisk()) uses the bool return value anymore. Both
blk_mq_do_unfreeze_queue() and __blk_mq_unfreeze_queue() (plus its
declaration in block/blk.h) can return void now.

 > diff --git a/block/genhd.c b/block/genhd.c
 > index 69204d44adae..51fbc3bfbd7e 100644
 > --- a/block/genhd.c
 > +++ b/block/genhd.c
 > @@ -772,13 +772,22 @@ static void __del_gendisk(struct gendisk *disk)
 >  	 * If the disk does not own the queue, allow using passthrough requests
 >  	 * again.  Else leave the queue frozen to fail all I/O.
 >  	 */
 > -	if (!test_bit(GD_OWNS_QUEUE, &disk->state))
 > +	if (!test_bit(GD_OWNS_QUEUE, &disk->state)) {
 > +		/*
 > +		 * Release before unfreezing: once the queue is unfrozen, a new
 > +		 * freezer may overwrite the state blk_unfreeze_release_lock()
 > +		 * depends on.
 > +		 */
 > +		if (start_drain)
 > +			blk_unfreeze_release_lock(q);
 >  		__blk_mq_unfreeze_queue(q, true);
 > -	else if (queue_is_mq(q))
 > -		blk_mq_exit_queue(q);
 > -
 > -	if (start_drain)
 > -		blk_unfreeze_release_lock(q);
 > +	} else {
 > +		if (queue_is_mq(q))
 > +			blk_mq_exit_queue(q);
 > +		/* The queue stays frozen, so the freeze state can't change. */
 > +		if (start_drain)
 > +			blk_unfreeze_release_lock(q);
 > +	}
 >  }

Since blk_mq_exit_queue() does not depend on q->q_lockdep_map or
q->io_lockdep_map (and with GD_OWNS_QUEUE set both mq_freeze_disk_dead
and mq_freeze_queue_dying are true anyway), you can avoid duplicating
the release check by placing `if (start_drain) 
blk_unfreeze_release_lock(q);`
once right before `if (!test_bit(GD_OWNS_QUEUE, &disk->state))`.

Otherwise this patch looks good to me.

Thanks,

Bart.
