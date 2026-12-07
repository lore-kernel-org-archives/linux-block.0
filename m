Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668647;
	b=mcLRkPeoavNIYB6RtnFw1R/k9884l7zaQZq+6Hz/DVpm7yXQEpJ0lqubnYs2YMI/8HtO
	 MlEVM4Zr8nm2bGN9W17P0aT0ZuAGeZGImA/1vdLy8ap3aR+n9tJYM5JEdoDD8e0xOt/NU
	 Y6CQrOND3apaijD+r5CSvFRU6m883y01pyZADWnirn67i/tiTzk1NpzIncZoF39a+38Jp
	 2JZPlMu8G5ouGlCWqEQTIBkozkgBsy9tFHqx+NsUpyG7ZSAgNORyOdiRwKUJVZthgiQvq
	 fmfW2/HAgznbKTyvZjaOPkt15yjXAJPssbfyjoegD69S9g21Vs+o1iA5JtKIwUGGb7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=X3R99Okgaf3HA9K0ktnpTP9Udh5cuP4Ed4O61z8O1JE=;
	b=Qk+re6o5U1RxoZBaQFPIiHo8aW09mJpxOEB19+k86S/uk6denOP2+K8/e1vYbXyH/FUQ
	 vuI1/ZlEVOGenUvzePix3BEMH238g8WLTN5cXxayZzrh2Q5I3AL9H9SXONvWmAynjRKJS
	 +4rKn4AOm3GqfosObgoftR3vwjGtKP4RhTnKM3B7o7JAK4Xa0O17AlfFtGm84x5f1IdpY
	 MA5lioKTh4LzKC9txh7jFZaJbpnJ2nVrE85YvP25UcgIZk/dLjCtlhPB+zN/ue5Iy0WX6
	 aC0n7JticUFKF/ybLUe4Qsv3v/8chAEWYVl+3ZiuO8HxzY7k7wRV6flkSxhGH43kkRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=P80izpKl;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 768E3606A31D;
	Mon,  7 Dec 2026 18:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 768E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=P80izpKl
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jjrS65gPYz1XM6JG;
	Mon,  7 Dec 2026 18:37:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796668641; x=1799260642; bh=X3R99Okgaf3HA9K0ktnpTP9U
	dh5cuP4Ed4O61z8O1JE=; b=P80izpKlzjNWLLiWmKUXhMo8brSX1auWstV0j/DW
	P7bM9Lgcl2WJwzC14iiB0EPR9sg53F38CbkhZUgVfF/SU+0z5WX893HIq/gYSiOr
	YSE3ObVSWwnYiZQKm8Ic4Ec46o9p/dogceawuUN4HjRjGxlzVmP6cTipy+RI7It1
	xNC0VZBAEoXJ+tejdYyNnS02A2XUJYIZNUcSnhjL+/ZGPYhu4k83obagnC3SaKUg
	b2j1ONJpWwAQkFvfzPWa71KwI2cCT1LoQSV2xLUsEU9g2eZeu48BsR5VGG9smdqC
	bhKHSDoz4mxbfw0mDjj84PJ+VU8zyeSCy2UJtiFxomE4Yw==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id IFJjLAkVQzOv; Mon,  7 Dec 2026 18:37:21 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jjrS157K8z1XM30h;
	Mon,  7 Dec 2026 18:37:21 +0000 (UTC)
Message-ID: <01066314-66f7-4f78-a611-bea97eacde77@acm.org>
Date: Mon, 7 Dec 2026 10:37:21 -0800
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
Subject: Re: [PATCH v11 1/2] loop: defer the queue limits clear to a workqueue
To: Tao Cui <cui.tao@linux.dev>, axboe@kernel.dk
Cc: hch@lst.de, Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>,
 cuitao@kylinos.cn, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
References: <20261126054223.176824-1-cui.tao@linux.dev>
 <20261207095341.479013-1-cui.tao@linux.dev>
 <20261207095341.479013-2-cui.tao@linux.dev>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261207095341.479013-2-cui.tao@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 1:53 AM, Tao Cui wrote:
 > +struct loop_clear_limits_work {
 > +	struct work_struct	clear_limits_work;
 > +	struct loop_device	*lo;
 > +	struct request_queue	*q;
 > +	struct device		*disk_dev;
 > +	struct file		*lo_backing_file;
 > +	int			mode;
 > +};

disk_release() is what calls both blk_put_queue(disk->queue) and
lo_free_disk(disk), and neither lo->lo_disk nor lo->lo_queue changes
after loop_add(). Holding a reference on lo->lo_disk via
get_device(disk_to_dev(lo->lo_disk)) and releasing it with
put_disk(lo->lo_disk) already keeps lo, lo->lo_disk, and lo->lo_queue
alive, so w->q (with blk_get_queue()/blk_put_queue()) and w->disk_dev
are redundant.

 > +	/* Fast skip without holding lo_mutex across the freeze below. */
 > +	if (data_race(READ_ONCE(lo->lo_state)) != Lo_bound ||	/* unlocked */
 > +	    data_race(READ_ONCE(lo->lo_backing_file)) != w->lo_backing_file)
 > +		goto out;
[...]
 > +	memflags = blk_mq_freeze_queue(w->q);
 > +
 > +	/*
 > +	 * Re-validate after the freeze: the device may have been unbound
 > +	 * or rebound while the drain was running.  The pinned reference
 > +	 * keeps the comparison stable.
 > +	 */
 > +	if (data_race(READ_ONCE(lo->lo_state)) != Lo_bound ||	/* unlocked */
 > +	    data_race(READ_ONCE(lo->lo_backing_file)) != w->lo_backing_file) {

There are two issues with skipping lo->lo_mutex here:

- lo->lo_backing_file is read lockless with READ_ONCE(), while
   loop_assign_backing_file() and __loop_clr_fd() write it without
   WRITE_ONCE().
- Because re-validation happens after blk_mq_freeze_queue(), an unbind
   followed by a rebind or LOOP_CTL_REMOVE between the fast check and
   queue_limits_start_update() causes this work item to freeze a newly
   rebound queue or a dying/removed queue (__loop_clr_fd() leaves
   max_write_zeroes_sectors and max_hw_discard_sectors non-zero), only to
   cancel the update afterward.

Why not acquire lo->lo_mutex around the update and release it before
put_disk() and fput()? loop_set_dio() and loop_set_block_size() already
use the same lo_mutex -> limits_lock -> blk_mq_freeze_queue() lock
order. Holding lo->lo_mutex prevents concurrent unbind, rebind, and
removal, removes the data_race(READ_ONCE(...)) checks and double
validation, and lets the freeze/commit/unfreeze sequence collapse to
queue_limits_commit_update_frozen().

 > + * Hence defer the queue limits update to a work item.  The work 
item pins
 > + * the backing file and the request queue so that both stay alive if the
 > + * device is unbound or removed while the work item is pending, and
 > + * lo_free_disk() drains the clear workqueue before freeing the
 > + * loop_device.

This comment is stale after switching to the shared loop_clear_wq:
lo_free_disk() no longer drains a clear workqueue; the disk device
reference is what keeps loop_device alive.

 > +	/* Works on lo->workqueue can queue more clear work. */
 >  	if (lo->workqueue)
 >  		destroy_workqueue(lo->workqueue);

This comment is also a leftover from v10 when lo_free_disk() destroyed
lo->clear_wq. Please drop this hunk.

 > +	destroy_workqueue(loop_clear_wq);
 >  	unregister_blkdev(LOOP_MAJOR, "loop");
 >  	misc_deregister(&loop_misc);

Since loop_init() allocates loop_clear_wq first, please move
destroy_workqueue(loop_clear_wq) to the end of loop_exit() (after
idr_destroy()) to keep teardown in reverse order of initialization.

Thanks,

Bart.
