Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837164;
	b=gllh1/lFq0aQ7Qk377Ddm2I8pqZbexbjs0cEkpKmSepG7CeBOX65+KeJk1CB2LWZxdYo
	 PndOWVSEUBwJ4oN76iiwNI5M4cKBy98jApXtZJ5hk8fQnUJ+sD9CcWI9U75Po4xE9S8K+
	 1kZ92m3dBav4T5XxOfAhTvBoFYjGnbox0yKnj3MRvvt4+Xbzr6kQi7bP4lhSTHtoG2KYh
	 3sC1cBKL7hGdcIRTmO0xWmrAh1eltPdE4R1zoNyof6CP++1lBGJdwy0YMIIL2EV6RP8i/
	 MwnK3qXpr0tH79/PmeTDJzUCSjFCbe1OJNWwkEkG01jXDEvrGCvDx3bz6j9qrfO9Cbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=AAnvxt8+Mh+cYf/z1vT33AQjQE/hmEKEzyKt4zY8AyQ=;
	b=jtqv3+oZEWKf1Nbbdo311+Je6tlc45u/Srui4K2nxKyQ2Uq+SouEkZ57DtGQLq0yEy94
	 WLfJ3VYcncSgnuw0Xwv+MWowliVmwUqPSIbkVttPMlnqNcazJMRmNJ9LnbSci9um9ZypB
	 z3GiLTqqVlgR7LY+mxScohoBpE/ORFLF6gqeDPSUn4aX6SOj06Qu9qMJQS2BMwm9kvKNn
	 NnSRcV5l2aLKP3uP2gieKJJ5Cfwc9QGCcaDnRSPb9AiOhbLDXc1+0Y/wItRlPflK0NgaJ
	 VIhK/JbQWfmrlqlmBcLQl0XndgMj+kbchFIf+N7Y3X5TJpV6if4TbfGmvR6hMH1qXrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=XAR8mK4U;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4603606A334
	for <linux-block@vger.kernel.org>; Mon, 21 Dec 2026 07:12:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4603606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=XAR8mK4U
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso32337865e9.0
        for <linux-block@vger.kernel.org>; Sun, 20 Dec 2026 23:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797837162; x=1798441962; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AAnvxt8+Mh+cYf/z1vT33AQjQE/hmEKEzyKt4zY8AyQ=;
        b=XAR8mK4UzLcEfAhwnyXcrp2ygh9hUqilj0t9BrMWiBG66StoDpNqoaL3dfhuUPFuba
         rCTGzUfXeiEkw939IRhxtX2EClEpBFUCdEDSnWPVI3TBMlGIr3CfkCtLKBzQ6XjTjmuh
         PsgKAVYapAcQtzOfHuqe6Ymso+fTRx2fNKQNkBAmgm3vVLXMyoxVacgYHWga0U18yzUJ
         1H7l/P+9zqkJNJuvDxDk8ZmNP0tGljBSdkvMG2rfS3SVm+OwTjz6OdwC1wxGVIoUaQ7U
         JhJ0TJN21yRwdcPkmF7nqfMOsm4nDoDYWJMbn14GZUaovR3oHzYILEzuLg9NghLMrM0V
         /01w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797837162; x=1798441962;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AAnvxt8+Mh+cYf/z1vT33AQjQE/hmEKEzyKt4zY8AyQ=;
        b=DchecgQYEJIkj2+LzO+J2Gs4/R+qLyNu9BjcYG9DPdj3zrLjKwZEm3ZumrD0R88iIp
         fC5PaWag5k9crL2pYV9Y2f1z69/U5Ohcn6yQo+XN/FRWQ4FO0ntNPBzERWD+RC4F70/t
         FYHeyuTfaqC1E2/Y3ECk6d0pkJziW5mMR4Y9rMuWy3aJ9HB6+upM/gWDVICC1mns2Spi
         uKM2O/AYxD+xHDCGG682HMRBUUWUh8NcOhlnZtZEVZZLazU4rjZb37vsPscfrUcDFG3V
         Yagn1GR416T9nsre39hj6sswUnTtGJCSWkQIWURC5hAS82DGMhgdBm8vVZFb3/I2/Ff8
         Ytog==
X-Forwarded-Encrypted: i=1; AL+hErGEwJSwmhyynhzzz49P0YbfRYDsVW+q3tdeoKgGapRSZQMdW2dVKbDWwFLHmA1lTV/cI9EmwBddvzKx5w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEtAa/ctLZA597l8RnQCWPt/2COaTIeLcw9yjIzLj6oAGgQLj/Q
	SgDlENUggYnMr75IKGF5NFiu8Jb+yccItvbFEXgzuNLeibmugsOIAjVfgB1uPgmfzPQ=
X-Gm-Gg: AZFdTZfTJBHsmuAz+e8j6y235qO2aPtie7aqpFef0iIrHPOe0DJQ4NM8VGwfqozlIiR
	EN1Lvi8yqyBUGu0HcqL7HHcLA+3tgnfqua1ld3Mov4636ZOqsUtg6p012PH6GUkCbE02HidvjJn
	7orckNv+Gt5kZuSYct0hKg7rkiKrC5Aqm+1Jb67IZEhPDqKL8DbLkESYQ59PofR0UvyQZMQjOAL
	zy3asXLoghw6+Dhk6WnilzOxTC2uQgnWiGxjpnLV2/60+qvIBtQNGO0cwldPdJDD3yBwFjvZTpJ
	BlTVhBLNAU4ezVS3o749PkUKNJDNPoEIXVh0xjKM1g1Grzif+lVaM8k1V9F+d+QLbms9qMqXOKh
	ED2DbQCRy1HY1h3aTP0vdzoWVp4PKpK3jhpa/o80mJeWkB5GK2NsttKuvzWYPGxXvvulZBMZYjf
	MNjlnAwHvZ87axWGgFOYqffpibWCWfOrCa25PTDm2bgA97tW3XcNqKW5tx4KfwW/SRsQ581MvEg
	EuqwQpKHwxeGQUE8Y8apQn9mIAJ2jKbVSwhguIJpCMnIs7L1tE6aD9jlhwQMhkuqTrQ+p+YfrX6
	NlfsXUMDvhXmSFUBEkTwvBnZ02PnGppDYQCwLJdmJgDkI/7q6L29EHxsCQie9TMSWFHOHIPyJvX
	QpbKkqopihgaK2yb7OVMzDagE/pNBggv6lGj3Qlfi3AHj8XO80UjbOuWyTdAa4gDfBDHVdVmR13
	OvbZGD9To=
X-Received: by 2002:a05:600c:314a:b0:4bd:940b:dfa0 with SMTP id 5b1f17b1804b1-4bdb258b276mr111293205e9.25.1797837161983;
        Sun, 20 Dec 2026 23:12:41 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm4855675a91.17.2026.12.20.23.12.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 23:12:40 -0800 (PST)
Message-ID: <82a23f95-ee97-42d6-9d2d-6fd6f24b1b87@clyso.com>
Date: Mon, 21 Dec 2026 08:12:36 +0100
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
Subject: Re: [PATCH v2] rbd: add "full-force" unmap option
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Alex Markuze <amarkuze@redhat.com>, Ilya Dryomov <idryomov@gmail.com>,
 Jens Axboe <axboe@kernel.dk>
Cc: Dongsheng Yang <dongsheng.yang@linux.dev>,
 Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <1797616882.6B2574F1.002.4jrb7Q5zzhzc68@fangwg01>
 <1797816723.6B288190.00F.4jt12T1CB8z76J1@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1797816723.6B288190.00F.4jt12T1CB8z76J1@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

I tested v2 in a VM (KASAN + lockdep kernel, vstart cluster with 1 MON 
and 2 OSDs). The v2 patch no longer applies there: __submit_request() 
conflicts with the sparse_read_overflows() branch that is now in 
testing, so please rebase.

The abort part works. With all daemons SIGSTOPped and writes in flight,
"full-force" returned within 0.3s, while "force" on the base kernel 
hangs in blk_mq_freeze_queue_wait(). It also worked in these cases:
- a force remove already hung with I/O in flight, and a plain remove of 
an idle device holding the exclusive lock already hung, both rescued by 
a second "full-force" write;
- a krbd write waiting for the exclusive lock on a peer that does not 
answer(notify in flight);
- the "osd blocklist" mon command in flight, with the MON stopped;
- clone reads going to the parent;
- a second device on the same client with I/O in flight, which kept 
waiting and completed with the right data once the cluster came back.
No KASAN, lockdep or WARN report, and rmmod of rbd and libceph was clean
after every case. Two problems below.

 > @@ -3700,21 +3712,27 @@ static int rbd_lock(struct rbd_device *rbd_dev)
 >  static void rbd_unlock(struct rbd_device *rbd_dev)
 >  {
 >  	struct ceph_osd_client *osdc = &rbd_dev->rbd_client->client->osdc;
 > +	bool aborting = test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags);
 >  	int ret;
[...]
 > +	if (!aborting) {
 > +		ret = ceph_cls_unlock(osdc, &rbd_dev->header_oid,
[...]
 > @@ -4534,9 +4576,13 @@ static void __rbd_unregister_watch(struct 
rbd_device *rbd_dev)
[...]
 > +	if (test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags)) {
 > +		ceph_osdc_cancel_watch(osdc, rbd_dev->watch_handle);

rbd_unlock() no longer releases the header lock, and 
__rbd_unregister_watch() only cancels the watch on the client side. So 
after "full-force" the exclusive lock stays on the image, held by the 
address of the shared ceph_client, and this also happens when the 
cluster is healthy. Once the watch times out, the next client to take 
the lock treats that address as a dead owner and blocklists it. Every 
other mapping on the same client dies with it, which goes against 
"without affecting other devices sharing the same rbd_client" in the 
changelog.

Test (healthy cluster; images A and B mapped through one client; both
written; then "<A> full-force"):
- "rbd lock ls A" still shows the lock of the client and "rbd status A"
   still shows its watcher; the watcher goes away after
   osd_client_watch_timeout;
- a librbd client then takes A's exclusive lock: the kernel client's
   address shows up in "osd blocklist ls", B logs "encountered watch error:
   -107", and a direct write to B fails with EIO;
- instead of librbd, mapping A again on the same host: krbd logs 
"breaking header lock owned by client4681" (its own client), blocklists 
itself, and the map fails with ESHUTDOWN; B fails the same way;
- the same sequences with "force" on the base kernel: no lock or watcher
   left, nothing blocklisted, B keeps working, and A maps again fine.

Is this intended when the cluster is reachable? If it is, the ABI text
needs to say that "full-force" leaves the image locked and that the next
lock owner will blocklist the whole client, including the other devices
mapped through it.

 > -	if (force) {
 > -		/*
 > -		 * Prevent new IO from being queued and wait for existing
 > -		 * IO to complete/fail.
 > -		 */
 > -		unsigned int memflags = blk_mq_freeze_queue(rbd_dev->disk->queue);
[...]
 > +	if (full_force)
 > +		rbd_dev_abort(rbd_dev);
 > +
 > +	if (force)
 >  		blk_mark_disk_dead(rbd_dev->disk);
 > -		blk_mq_unfreeze_queue(rbd_dev->disk->queue, memflags);
 > -	}

This changes plain "force" as well. full-force does not need it: I put 
the freeze/unfreeze back on top of your patch and reran every full-force 
case above (cluster down with I/O, rescue of a hung force remove and of 
a hung plain remove, a second device on the same client, a healthy 
cluster, clone reads, a blocklist command in flight). All of them still 
returned within 0.3s with no KASAN or lockdep report, because 
rbd_dev_abort() runs before the freeze, so the freeze does not wait. If 
dropping the freeze for "force" is wanted, please do it in a separate 
patch with its own reason.

Minor: the patch adds the libceph abort context API and the rbd user of 
it together, and it also changes the error path of ceph_osdc_unwatch() 
(from Alex's v1 comment), which is independent of full-force. Splitting 
it into a libceph patch, the ceph_osdc_unwatch() fix and the rbd patch 
would make it easier to review.

Thanks,
- Xiubo
