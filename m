Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796692961;
	b=GGXCUxsWIZkJZSil4Pk92elV4Ge6Vm0L01O6XceT8OqzzmiA2hPjSuyLenKFX0ESu99p
	 4Vp9CenJdP1KcAdid/kOQSxv8p3T33fTTZP0D8E7gWNU+WXdjLmGE4e+sxPvVmTXVQgJa
	 NRlpIaLCuVNqOW/Btkd6kkRpwvngjRQPUZI+F0ChV5i8hcjCD+gqldx5CoHKVCgYK/ezH
	 hZBpEw9UjhIUOaVnUMTB6f5FVG80rC4qnKPr5OZPtRr/RbyV+F+yrMMTNEMGqqAFDT6kr
	 GveQvsiyVtbDcSjJ2W5J163d40CcDItAySIWBZesm2movnTz25l7eA0B7m5lsYB2seA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C80jqhv5ZU8O4+EK9nxfxNh3WuDLKaJbmJtMWkPnsGI=;
	b=mdTp9dHveN2NRH2sua65z+SxA+Zz4Sf6odSNyj8+RveWaq9K/BCyFdnr0cIW9uFuKFK3
	 qEcQDRt/4dvctHOd6iFdW+QA6L1B2QcVU1wDi1+wwxvvHQR+S9/JuCR24fiFfNdzuAzxd
	 hXvmb9DP5S4kmrI4RMQ4nCI5u+saRjqZjRVBvBL+zcHGeLX4qEEJedDliWwH/gJ4YDmGH
	 zMYN3lskHU+GQspbtM+ygAgULODPF9JHVKTB/KB8Y1BmWapo8knurrtpVI/dVCgcshB0h
	 npLxGuiaagn4JE1ufbZ70S5mtDGJZcEcvcjPhYCFUjy10PAp5qrpKhwlnpt7S85NyvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3ZvxuRK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B494E606A32F
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 01:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B494E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3ZvxuRK
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-4f14642adb4so2376058b6e.1
        for <linux-block@vger.kernel.org>; Mon, 07 Dec 2026 17:22:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796692960; cv=none;
        d=google.com; s=arc-20260327;
        b=dOI2ezA85uQ2NmrbnLUghglmTYxWcZJSVHSiSvklww4K6zwHQTuHNEAK1NBUaDGdo6
         pIqYwl+pyq7mQJNoLpqyGgkYcIC/LVx71NdTMFDK0FHwQAheP4OfE9cXM8S56VrAXExR
         NCs6ZhWutxqYj9bC6YEaMF2EccAnl53PX+BVJ1T2d79AbHumXZcmFPYd8UTKhndMY5WS
         WM+dW4nMSa7bSVxXRJ/K1SqJnq4uLuEpx5ze2fvkI45JAw484fDu5yERL1TZCHCw06Zo
         PTCgMasHW1FMj8UqSF3o7o15fAHejZz3wQeVFZbAQJ2Jz1+7QJblm/VJklx0uBEGnOsX
         6yog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C80jqhv5ZU8O4+EK9nxfxNh3WuDLKaJbmJtMWkPnsGI=;
        fh=o2x3hMXT6LE1lULERqi+z/Hb1bIyS4KS3lf4S34KVLs=;
        b=G1bacTUKTTBJ2SNbx6VcKGNYDvR3mdZGiBM96L4KxTkp532dzw0Rrq0TWJLLmgM7IE
         lNTkrKpmPkFbUhCnGuOWVcn0DkBqyHfwIP6zbgjjq/KtC6/xIhMyOIF5f/ZELayMq2ny
         AWvAhI1RNXabv5uYw1DSCXhdarN2aepfJ94ypBizQRSLXSKZ1ru5xM3Xffm38IBeHZpF
         PGQe4srehYo6A+9uWHhvQFK9Ni62u+iBXheEwf5SU54KkXCHBgrrexU9zAENQzlKuPSI
         LjKZYcAg1B4Vte8A7e6VhSPZ5BmtPwwZGRhwe5IuX4WKb0QVdE8qhfZwc2jfeFeTQGrM
         E63g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796692960; x=1797297760; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C80jqhv5ZU8O4+EK9nxfxNh3WuDLKaJbmJtMWkPnsGI=;
        b=f3ZvxuRK4xtfTOolcYLFSMkhA7rYIxychODzgqQyA7jUWaD13R9Heu2feXMsN2a+Q0
         NpS4H+nt0YBT5Vix7KHY1nLB/HNrXOzVYe/Hza1Ylm7Em5iexUUBSxLrdv4T+wNcOKCp
         jwtO/WbjPySZqJAt8u1mmow49SFAavTNbz6d7/M7hdF5xN2fTd+Wqy2CE4TIpYJccsJC
         bUtRIP1KcP5P2Dhma+CV7ansV5etGsPYODcVFsp6fGDa0wyzZ+LmSZyfECDGSPoQSKGI
         wP+XEBtECM7mTT6WuoCeS1RMDLUpvRbdSQhlL8ywpehqceB1jUX0azS5lvDKwKMmlhLE
         Gn/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796692960; x=1797297760;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C80jqhv5ZU8O4+EK9nxfxNh3WuDLKaJbmJtMWkPnsGI=;
        b=uDpF9j0THduSxy7Xg1xT8o5IqKEx9REeu1wTI5gkb/yZ9g/nkRzex+mhcQhkYKUOCE
         YbtinW/icx6xDHCxJELU4l0bivR/YlJH2ZL6GclAgLnfI0vlehnWqs9lfOvL5Z4pw8sz
         6P1WsWb5UR3vPGX22oj8TUAOzPxuuG3piXs+EdChq96TACnpxTSLE/SVwV2ukpIVhSrC
         2bDQXvPxWcHFJpVFZLJnteoxvVmgqsEKPJ/YmY1tnqEXI8liJ385JN3bxPICp9ufjxNd
         KEH3o4b+nnxVOjXFfUAvX02Wxw7YWsSmPPgThnXKonTEZhKWMopG1sDI9EjRXgodehNe
         NqEA==
X-Forwarded-Encrypted: i=1; AL+hErEWFxG+iaCfK6xoPtJQT4wyeSzGNJdTXeprfva0ZcZbccw6uORQ4D/4Ko5ImZQFAS+Y6EaqYpiIAq7VLg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8tIEHxuV82alp1DVLU+n5kTOiPCWijfAvRgr5QEmk0t/3c1Y2v
	GRFp2RKQnO5nFtG2QRmaKgosDp5UhsVlcLheu6EFqlGkrFH/vUwGfeMNlP7kCRkfczYymsOJfL/
	QCUFQK7mBcs7qiNQ8TPGwlJ7OpQsjcS0=
X-Gm-Gg: AZFdTZdr3LJ+/IQWtK+vJwknSVyWtwtZP9LYaTWJAtgywtzDgJGsCPjnGKsiFnsjfTi
	udP7kEIGH23Ovux3WKlPXJIDC6feN27JFL2hmXSbue11Zb4Q3BT3PeTFap1QoXKmu6Bfn6AYObr
	P0v+kUgY95LyFEceK//5dqOxx93B2Sq9+fa5oJTxX4gfX7J2ZntEUP9Hq2+fdhAjtXQYnPPmk1s
	xdt35t7y/nkg10UzrtWoQSi3dRNDn01gnFTqo6DQUMjOktH4BULCFdQthcLttoO+UCxq08JJElU
	kwQjo5rWTvqmLkT1sK2+mQnFRrRTyXGHAKcxvgnvasji3Lksb6CqPmh7WgAZvDtP5xsyvvCdYac
	38JCIuerepNB6DAh1J3/OEc49Mnbn5wkSUysIQgR2+PzYMxATtv/jjIPpvIUDQ7fzwaqBLWRCbB
	4YKA7FTm+KS1fjUQZE2/oPvsLdiZBSCM9BGBRIADyX03j4sIeMwMsl+vAzzKFK
X-Received: by 2002:a05:6808:13c9:b0:55c:127b:b769 with SMTP id
 5614622812f47-57f20716336mr12231301b6e.32.1796692959657; Mon, 07 Dec 2026
 17:22:39 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207223647.472703-1-dhavale@google.com>
In-Reply-To: <20261207223647.472703-1-dhavale@google.com>
From: Ming Lei <tom.leiming@gmail.com>
Date: Tue, 8 Dec 2026 02:22:27 +0100
X-Gm-Features: Aa3M54pZ-le9qWGqO81_Sqc35afF23QWjUF-9TgZhlV5_UZb1MMFTJ-WN-Cxe28
Message-ID: <CACVXFVPv0+=zJHc5dMiJB6keBErfa2uuafAKPt80Jz1V7-yTBw@mail.gmail.com>
Subject: Re: [PATCH] ublk: set BLK_MQ_F_STACKING on tag_set
To: Sandeep Dhavale <dhavale@google.com>
Cc: Jens Axboe <axboe@kernel.dk>, kernel-team@android.com, stable@vger.kernel.org, 
	Ming Lei <ming.lei@redhat.com>, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:36=E2=80=AFPM Sandeep Dhavale <dhavale@google.com=
> wrote:
>
> ublk_add_tag_set() currently omits BLK_MQ_F_STACKING from tag_set.flags,
> so blk-mq registers every ublk hardware queue on CPUHP_AP_BLK_MQ_ONLINE.
> When the last online CPU mapped to a hctx goes offline while requests
> are still in flight on that hctx, blk-mq waits for all in-flight
> requests to complete before allowing the CPU to go offline.
>
> Because ublk requests are completed by a userspace daemon rather than
> hardware interrupts, the daemon may be unable to make progress while a
> CPU is being taken offline. For example, on Android systems where
> snapuserd uses multi-queue ublk to serve virtual A/B OTA snapshots,
> system suspend freezes userspace (including snapuserd) before
> freeze_secondary_cpus() takes non-boot CPUs offline. If an asynchronous
> read (such as readahead) remains in flight on a non-boot hctx when
> userspace is frozen, taking the last CPU of that hctx offline stalls
> waiting for the frozen daemon to complete the request until a wakeup
> event occurs or a hardware watchdog resets the device.
>
> Like loop and dm-rq, ublk is a virtual driver whose userspace server
> commonly stacks I/O on top of underlying blk-mq storage devices, has no
> managed IRQs or per-CPU hardware resources that must be quiesced before
> CPU hotplug, and can complete in-flight I/O from any online CPU once
> thawed or rescheduled. Set BLK_MQ_F_STACKING on ub->tag_set.flags so
> blk-mq skips the CPUHP_AP_BLK_MQ_ONLINE drain callback and lets CPU
> offline proceed without deadlocking.

Good catch, and ublk is similar with dm-rq & loop wrt. BLK_MQ_F_STACKING.

Reviewed-by: Ming Lei <tom.leiming@gmail.com>

Thanks,
