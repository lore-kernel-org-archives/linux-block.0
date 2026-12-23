Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029116;
	b=utsBCgxddgM6C+hpMHjMDLGSTDb2e7gZVEJsgLN7Sjlv2OuVteX9wCwPP8AmSwN4QqVR
	 fh8A7soJfu2pDj6XGw2FHl6t7+fdPCkAyXDFWzvkP9RqRxUoQ7vP0pDqfX2QfEOthsfgr
	 u9kei6Mui3nVZTEahAaiyYm+GaG9hSbGbWFCfKf5XKKf1c+YVUSIcipIeArrX2EHlOull
	 wbF3fRJ1jvMlzKAwYLkuLVRZsRzGuQ9HjVWYHRoU1xMJ1YRRZRmQGl6EOBLsUcbTK08cn
	 iPBLktm5fZafNRpcl0RpGbx2T8qNH0aemzn4ze1aU4ZAMrWQdT/zn32fZi8+bLa0hTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HflFCRLQrPzXKFoOZgc1x15Vt7/bxKveFSZgiuKHplQ=;
	b=Zbrt0oPRo783m3Ug0Rp5h8ve+mAGJ94U+WZuIszr+fnqgHE+z3AdSea2/W5c+GhPQS57
	 C5RW3LQF+JKY1nHBOPamU3W0v10bfrcVbPbY6Y7X2Ti942ifSUW3ZnpXpMlCrNYfTQ9ON
	 l944jzTiGX6nvEl57u2XGqf7XpkgiqZZEzri0rLZ1/Y7Ml0EzIXT7qH3Qepga+EQf56RC
	 nen8CHje+2LLw3U58xTf5DwznoIsVgmyA2u6p1BuA5yqhs4SbI9guw/FeYYAJ28dSxxpD
	 LhUioePIbWQlCPioM+hodLo5CaMDuycchrhdMohus9pxqbq9Shyh+YTLrsNL8cby+DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=AJdt1onn;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3086B606A31A
	for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 12:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3086B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=AJdt1onn
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c59a3761303so292290966b.3
        for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 04:31:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798029114; x=1798633914; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HflFCRLQrPzXKFoOZgc1x15Vt7/bxKveFSZgiuKHplQ=;
        b=AJdt1onnMB5EvWoqbY6Wm9GNjPFuO6xpkr8+IuJGcLva8QzgNr1BkPIPDLWdrzcNGE
         RVR2b8rHIFkEv1R5l4OH1LyMw1n0S5E0lqPttZnREtHs2CtXIj43ckTagih5iMn9IDwA
         2jD8hHf51VCVNR1qwfHte2f2B/E4wVj1A/z5yQNSOZ2MJBmI2aenT4QGlT6D2gpHqfwe
         Rdj+mVlN9DRpUbgetkgXJ7rgoO3csGIcbIqhs2qgzuNwFvqL9ChzCetFT79RUeQ20Ict
         DcqFEfIqtF8gmzAow5gkvXNfaoj0dha/a+2s9zviby11Gy5G6ugQQAyEV5AWYP1/nsc4
         G9aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798029114; x=1798633914;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HflFCRLQrPzXKFoOZgc1x15Vt7/bxKveFSZgiuKHplQ=;
        b=HJRHOoEh7g5qGx7bZcKmnbkodn7jEALWf+TZgM3QfZDgChKWMnPJ60AkHdUoSBnOls
         i8NN0cabFb/FXNtFmkeTpwnCIw6e0h/52UeMeFaoylu6kBGTeWSqGSXSCpFzVMumv1kK
         Bj4dU9XnrE4fkZqFfQ1GzIKJmCmAnoSpf4TQK0YULYByzsx+C3NuA184STyqrNtTW90z
         O8sMvpRx2OwA6fRAy9B8vHCjbl4sTw3mxmNqFU/uk/jRGfC9ODaDkwLpCld/5S1NeIEd
         HoLGOUVg7CkVrUFvR34Eua4ZtSHuqCK75VNYiUWnJpp7I/jGjYwUgNvx55pYOVamc0DI
         ycxA==
X-Forwarded-Encrypted: i=1; AL+hErH+AURzBF44LO++1QAgsO+lmu5zI0MBEycoyMYNX0EfXTuZVWZgJMAGnGmadF92MsMppaJVLNwoZHdlVw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGrbTt+SbW+CVgS3KHHxBSrep06QDxInQw4XSjkqEsG+704bmHP
	qTvRk982aLjmYezJB7QOBNl65AcHiKIWcZiTA718LskqZKacezmPu4MhmqQcKGsu180=
X-Gm-Gg: AZFdTZeJYE60nh/iWZIexrxPBmnA1yRM2rKqmBKgXuzl5ilx7oCzdeqxH2tNEuno5PC
	Hkz2G4lpM+cKlsiJtEB4iehlsW2gUl6/Ss4nNmiJjsiSRiFEjjM69ldfkPJGmOlmA6n14MZh7BI
	Wuv9yzGUbk2BYoYFEeBfiexjdCLhI9/LFMglakbwaQb5Q+vnwHoJjXwLBJ4LT1Xuu3P9aUiv+Yk
	4Cvq2MoBJ4uxuPIwIFELh/MpYoVBABkn886f/tL4+56nEHL0fUUbEifBgzBAWMHXl5SUzq6QfRa
	9diSH1XYZmPJmOkToQuIcwmhEsrwJvF9p/TpiD8K4zOYzEFf0dogSBp2zFf+xPXcBZX05+b46/v
	DFWwEwrEvWC+TauPd4eXaaPeS3YDPChxg3bqeBvoAZEvgP+WjUz4ACFdkP4ExqjYW2t4UxsAIQN
	hVFr3YOebAHfWBaOPEazhkygEVyEtZheFd585oDB4GnQknC7uKtBsBaTGiVeMvflQ9ZhLshtlH9
	2Lqtu1qm+gSMvWrhcLe4rtWH4/+QRGFXOr/Ib9L3OGds1Ki8LU87Tc2ZFTbVNVLT37QVQJtf/En
	WeA1Fuq/wKL30qShvo/L6poK2Y5mSKEQGcKAPDA8uGtIgklOayRDPyMCHvIRWcP00Ec0S3p6K/i
	/EOyof4usIgIxyLcDdzEi7aLEEUu3iG79/ta9QU49E6x7ch7xoMeHUcQkOH++xI/2Lq6TJEoRbb
	ewPmb21Lo=
X-Received: by 2002:a17:906:d54c:b0:c59:9709:f352 with SMTP id a640c23a62f3a-c59ea82d96fmr470881966b.46.1798029114600;
        Wed, 23 Dec 2026 04:31:54 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24625346fsm10925696b3a.27.2026.12.23.04.31.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 04:31:53 -0800 (PST)
Message-ID: <b9622b7d-aaeb-4fa3-877a-93822934124f@clyso.com>
Date: Wed, 23 Dec 2026 13:31:49 +0100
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
Subject: Re: [PATCH v3 3/3] rbd: add "full-force" unmap option
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Alex Markuze <amarkuze@redhat.com>, Ilya Dryomov <idryomov@gmail.com>,
 Jens Axboe <axboe@kernel.dk>
Cc: Dongsheng Yang <dongsheng.yang@linux.dev>,
 Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222005849.455903-1-dlzhangak@isoftstone.com>
 <1797901134.6B29CB49.002.4jtcFl1Vgwz4Dnw@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1797901134.6B29CB49.002.4jtcFl1Vgwz4Dnw@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

Thanks for v3. It applies cleanly to current testing (52117d176e39). I
tested it there with a KASAN + lockdep kernel and a vstart cluster with
1 MON and 2 OSDs, against the unpatched base.

Patch 1: with an injected failure of either allocation in
ceph_osdc_unwatch(), and a second device keeping the client alive, a 
resize of the unmapped image gives a KASAN use-after-free in 
rbd_watch_cb() on the base. With your patch the linger is gone after the 
unmap and there is no report.

Patches 2 and 3: "full-force" returned within 0.6s in all of these 
cases, with no KASAN report and a clean rmmod of rbd and libceph afterwards:
- all daemons stopped, with writes, clone reads or reads of a read-only
   mapping in flight, or with a mounted ext4 being written;
- a "force" remove, a plain remove and a header refresh that were 
already hung, all released by a second "full-force" write;
- a lock request notify, or the "osd blocklist" command, in flight;
- writes held back by the pauserd/pausewr flags.
It also waited correctly for a watch callback that was still running, 
and for lock work that had already passed the RBD_DEV_FLAG_ABORTING 
check (both with injected delays). A second device on the same client 
kept its data in a loop of 30 map / write / resize / "full-force" 
rounds. Plain "force" behaves as on the base again.

The remaining points are about the documentation and the changelog.

 > +		Because "full-force" skips network unlock and unwatch so any
 > +		aborted in-flight writes remain fenced, any held exclusive
 > +		lock and watch stay on the OSD until the watch times out,
 > +		after which the next lock owner will blocklist the client
 > +		address -- terminating any other mappings sharing the same
 > +		ceph_client unless mapped with "noshare".

1) The next lock owner can be the same host. On a healthy cluster, with 
A and B mapped through one client, I did "<A> full-force" and then 
mapped A again. krbd broke the lock of its own client and blocklisted 
itself: the map of A failed with ESHUTDOWN and writes to B failed with EIO:

   rbd: rbd0: breaking header lock owned by client4160
   rbd: rbd1: encountered watch error: -107

With "force" on the base the same sequence works, and with your patch it
works if A was mapped with "noshare" the first time. Please say in the 
ABI text that this also happens on a healthy cluster, and that mapping 
the image again on the same host fails and takes the other mappings down 
with it.

2) The lock does not stay only until the watch times out. After the 
timeout "rbd status" shows no watcher, but the lock stays until the next 
owner breaks it.

3) "aborted in-flight writes remain fenced" is too strong. I stopped the
OSDs, started a 4M write, did "full-force" (the write failed with EIO) 
and resumed the OSDs. With another device keeping the client alive, the 
data was in the image afterwards in 3 of 3 runs without exclusive-lock 
and in 3 of 3 runs with it. Nothing blocks these writes until a new lock 
owner blocklists the client, and without exclusive-lock nobody does 
that. I would say that writes which failed with EIO may still reach the 
image.

 > -	spin_lock(&rbd_dev_list_lock);
 > -	list_del_init(&rbd_dev->node);
 > -	spin_unlock(&rbd_dev_list_lock);
 >  	device_del(&rbd_dev->dev);

4) With the list_del_init() moved to the end, a second plain remove that
comes in while the first one is tearing down the image now gets 
-EINPROGRESS instead of -ENOENT. That looks fine to me, but it also 
changes removes that do not use "full-force", so please mention it in 
the changelog.

 > -	ceph_osdc_flush_notifies(&rbd_dev->rbd_client->client->osdc);
 > +	ceph_osdc_wait_notifies_ctx(rbd_dev->abort_ctx);

5) This was the last caller of ceph_osdc_flush_notifies(), so it can be
removed.

Thanks,
Xiubo
