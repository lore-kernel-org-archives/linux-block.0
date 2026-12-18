Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797567999;
	b=vq7B+EgSMA+p3D7I6BvfCDZ/DHjR/AnIwAGYZ0HUaesYfaTw0w03/RejdPHqSzsryJB4
	 FNfoCAz9sH75cEgcmQvlENKbawLN1kGghW/I16eAMSj/5jsKVSDxSL6FWIZ54OitdH43g
	 npfxpNi8xSiNK2DPCsV/4IVnv6y6jAF3u9v85Qqkas76gPaChUj0tQbpNQy8jd8cpxKlJ
	 TqbIZ0i3l+P6MytC2AX403VvAzx2ZcZSy4PPSDpFHpRk1R/XyXzcdop5hqpVHoUxTqfSd
	 Bjv6p91i9YhyBANBWuv2q8lU19R+35AY5fLTybWpYfNxLO0mnLGXqEpgjoJ6SZ7331w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pu4wHXzSux6bDdz5bCNc2JR/bN7WCQbaAypNr6yWOTE=;
	b=sG2jXO4UeWGsAH2GtSoq++EVovBvW830o8NGf8qam9X5Njt97EZUJ36ncvUuEkT4Tywf
	 8hS1KXSbJJuaPyleAzGBEr5E4h9U7nIVeG5U+peFgWzEMM2w5teeebInaF8VsNdl3kRff
	 TfFpqqjCNNb3/kHHUT1bb7GXoAXdr/OhfSviCVuImJSf/xsNF9hlrhRfzhA4rdNqZC2Am
	 ESSGQCebQi2fkELVwabqymX4k4dR1TbgwwjBlgT0TK2BtMei/f+3A5PysnJXtb9Km86lO
	 E8/zFSH64FS+hRub6In9Iu/75l4Kq2H9UV5/y6HAt+U5lrhM0iaDRuqUS3DoQyE3NHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gz7QCIRM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC1F606A31D
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 04:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDC1F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gz7QCIRM
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-53dbe9b8d6eso151693b6e.1
        for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 20:26:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797567998; cv=none;
        d=google.com; s=arc-20260327;
        b=onj5CZwvbOSfl+m+1hRJ4pHfEEjxcdTGpHZaRaLfgITBBTfq0rsBBv0waPXMMa+WdV
         +sVWMSKG7tY7Eev5Yg1NjG8NF6EFQ1gMKlN0zlhlVgyFSH/TISDhUAqHZq6dH8TtAUrF
         kKKk2r6Wv3TxuFpj4nJQAghAJsLwcGPhbgy9jLII1YUmHBHIVHqBO7v311ISOanZbp11
         JwK+i2q6a+gBaYo7DUiM+h/DNDsKZrzSem1X5O9RFIiV4AGOJkBlS8yMTn59JnEsava3
         oKxB9y/n22aWpiH3a8eQc9AqDxp0tHy6BAuCAStzC8sQQoEgtNpnsgONv55a/HYHYun6
         Thlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pu4wHXzSux6bDdz5bCNc2JR/bN7WCQbaAypNr6yWOTE=;
        fh=zHqC9KXzNkctlFJURq1/zf7nEqntmdlcmDqOncKgKbE=;
        b=eCfo8FQm1Ta9B1X5gX5zgu7wWYOkE1dinodvl1pG4Eae8OuIjaKPr2WZdQjuVsX+3R
         7JV50pX28SGL6MwCHf2FNtxmXw+Qcqz8b3lekY0FdkmCcRM9bntt5Oxc7Y/Xs+LnEMQT
         ccpyp5cS2IOEafvhetiIRa4oJUkoTxBs/G2JnMWMeIwS55wEZW7DaW7Eyrw6LMe4kObi
         kk6DKuCJHE3/tLrutGE4rtpaYWT9CtIksUtzQ8noEbwiAsO5pOD7nfM5j7Af5/vmy6kg
         mV3GbkPSDuyAaJdYTfsgWaTlpz10axKje12/2r5nArrcCPfPs6OBXvB3RMn7UVF6k02d
         N2wQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797567998; x=1798172798; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pu4wHXzSux6bDdz5bCNc2JR/bN7WCQbaAypNr6yWOTE=;
        b=Gz7QCIRMIINim48oJZ+vzvlsOVO7WsYhktSqwmHKF+VV5/JBygAIwqr9u4v3YBAHU9
         0/uYUVP/UspeB7Y6S2+tcS/rpT49oE1NSDDoWz0/FED+bopSF+J9xEls/BarMgFcUbqj
         9vF1D95VxjAIS2tUyefqlHO+ZYwGIK1pE4rZyBgnh/eM2HNMOHwkD+3voW9bKTqPDlfo
         b+Xy76WJOTV+X6pqXxqqFVdmdQ8l9pnYIIYmmNiulbRZsOC2ShOfLt0NsU+4mJH4QmsP
         /+bauXEOkvgEJWdAieYmzEZqSGt5lm6kshMxBg3nWwiJPeI0/w4NNeubHee7An0RezKI
         AoZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567998; x=1798172798;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pu4wHXzSux6bDdz5bCNc2JR/bN7WCQbaAypNr6yWOTE=;
        b=PlqwwHfxw14gJ8R6egbeTofMsIzNiF5bUuqRHemjYifbfI+UwXeZjZXfQE0/m4yLYs
         J1rM93rQJlxHwZcqlJ0nYJMDxSkp/zF+jzGoNqmcSEsYKGJU63xLdbCfain5lLJVdMox
         8ktana5XbUm6xZ+7eiZubJYYG6DxoBU4tUHDIaGnPEcODPqWia79+J6Z5yIt6rqp/ZvP
         TmnvfISv5q3ziLcytuND3t9jSprk8QRalO7C7vhr247Dw5nM0lpR/5p9t6jlHTHenepT
         EAxKepISyIepi2xzj2hT+kmI/KY5j9ja3jvG5OQ6A979xlWU68I8OMvQLcpRW2jm1BrY
         r3TA==
X-Forwarded-Encrypted: i=1; AL+hErGPu0Ycys1kxpSjMc+dKMOUQOeq1miZqqmJLvxIWtcIq5C5iVtz1EVCclksj7vrdXdAkILdr9oNgqXVjQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEX0V3Ap8GtjbI0KU9A1e7c7DKaWV/1eQv+C7Z6Vkar5wMLfVQG
	ftui6VkEZ319TT3n8fLtXubep9WTYFepGKYoGvs5dj69OfKh+IouBSO01cuv7WjFrBhw7Di0+Rk
	IwajEXZdLj05N7e/wiLT6DCjOsuQA0u8=
X-Gm-Gg: AZFdTZfj+AqCCwhuZMVyCw5ZTUBcFoagJb3b2aGP9jqgtYs/34XwTAM/t8BsTqSaEl4
	A5a8VEIAIOiKAksrzt5DhpepKANlClz50NwD5L1JXmMC3D4z+2deIK6yaSO48giECUSvXPCOzPz
	k9q9HtnNvnM3Fh8KTtiWRNxfZNjKxUGLsDAPURx9vTxQrCL4Ecq9Hc6WvGwIf7m5tvj4maJMNYB
	mAA42dAJ+AlEVSKKp+Cw3+Ze7PE25ECORJLqyGa4ijVW6XdEosRR8hq3tdboGly3P3pTIJ8VnCF
	vtXSjoiUMtn7YrJz8RU2l1dDDvl+0glaDl5WjzmrtJpQXoegw2ymgTzG8zdy9Nw4ctTP01QV7jH
	VPgxQIvK+SIaz5v6lLPVAPsETk0fLxf2NerxpVp2ARo8JaynC7PrJZWS0hqqKgCXFjPhIBRTOrJ
	oNRRXDXSZ4SQ2a3Ykr1wVKaiPogr3hVlssjoEf+U/7m76kOq8R3C3UDkwbWiXfNtnbHeJHBmz2m
	3xNSOvM/erRcCxiUNnDRTxJ
X-Received: by 2002:a05:6808:bc7:b0:568:195a:3bb0 with SMTP id
 5614622812f47-582536dbb13mr3328536b6e.23.1797567997784; Thu, 17 Dec 2026
 20:26:37 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <202612151506363504N2QOwB5zywEb4ibd879G@zte.com.cn>
 <20261215150638636_z2YqVy3AvrARk4IJItSg@zte.com.cn> <ayKTzIMKpln-n-dD@fedora-laptop>
 <1797484374.ab37f673ca09@bacik.io>
In-Reply-To: <1797484374.ab37f673ca09@bacik.io>
From: Ming Lei <tom.leiming@gmail.com>
Date: Fri, 18 Dec 2026 05:26:26 +0100
X-Gm-Features: Aa3M54oVUa1Dbs8rL45ZqVYk7p_9U0smxL6TwA3dVZzFbg10U-DfXpWeejxqCuM
Message-ID: <CACVXFVP5B-ynxnjZX6D5hKWHQRJVOSH59m+FB=PJP78sYD+Q=w@mail.gmail.com>
Subject: Re: [PATCH 1/2] ublk: cancel commands left pending during recovery
To: Josef Bacik <josef@bacik.io>
Cc: shao.mingyin@zte.com.cn, axboe@kernel.dk, linux-block@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello Josef,

On Thu, Dec 17, 2026 at 5:51=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> On Wed, Dec 16, 2026 at 02:36:12PM +0100, Ming Lei wrote:
> > But they have one cause, the same as the late COMMIT fixed by
> > b79225a8965f: QUIESCE_DEV scans while ublk server still owns requests.
> > ublk_wait_for_idle_io() should prevent that, and it never waits:
> > blk_mq_tagset_busy_iter() only walks started requests, and
> > ublk_count_busy_req() only counts the ones which are not started.
> >
> > So I'd rather fix the wait, instead of manipulating io->flags in
> > ->queue_rq() code path, which is too fragile to go.
>
> Ming, everything after this paragraph is from my agent. I wanted to get t=
his to you in case it changes things, I've only read through it to make sur=
e it was coherent.
>
> I tried it, and there are three things it doesn't cover yet.
>
> 1. FUA writes, if the device has a volatile cache but no FUA, like kublk'=
s
> loop target.  Without a scheduler the write keeps its tag after we've end=
ed
> it, and it's still started until the post-flush is done.  But that can't =
be
> dispatched while the queue is quiesced, so QUIESCE_DEV times out.
>
> STOP_DEV has the same problem on a recoverable device, also without your
> patch, and that one hangs for good.

Confirmed. Your reproducer hangs STOP_DEV on master too, and
QUIESCE_DEV returns -EBUSY in most runs.

> ublk_wait_tagset_rqs_idle() waits for
> the same write, without a timeout and with ub->mutex held:
>
>     kublk add -t loop -r 1 img
>     echo none > /sys/block/ublkb0/queue/scheduler
>     fio --name=3Dw --filename=3D/dev/ublkb0 --rw=3Drandwrite --bs=3D4k \
>         --direct=3D1 --ioengine=3Dio_uring --iodepth=3D8 --sync=3Ddsync \
>         --time_based --runtime=3D60 &
>     kublk stop -n 0
>
> It has to be async, because a sync write doesn't use FUA if the device
> doesn't have it.  Calling blk_mq_set_request_complete() before we end the
> request, and only waiting for requests that are MQ_RQ_IN_FLIGHT, fixes bo=
th
> for me.

Agreed. The next version does it in two or merged one patch:

- ublk marks a request complete before ending it, as
  blk_mq_complete_request() does for other drivers. This also keeps
  the timeout handler off the parked write.

- STOP_DEV and QUIESCE_DEV wait only for MQ_RQ_IN_FLIGHT requests.

With them your reproducer passes 10/10 for both STOP_DEV and
QUIESCE_DEV. I'll add your Suggested-by and Reported-by.


>
> > +     if (!ret) {
> > +             /* make a command stored before its request went idle vis=
ible */
> > +             if (file)
> > +                     synchronize_rcu();
> > +             ublk_cancel_dev(ub, !!file);
> > +     }
>
> 2. This still cancels if the device isn't live.  If the server died and a
> new one is fetching its commands for recovery, they're taken away from it=
.
> The device still goes live, and then an I/O on one of those tags oopses i=
n
> ublk_queue_rq(), because io->cmd is NULL.  It should only cancel if there=
's
> a file.

Agreed. It is a standalone fix in the next version: pin ublk char
device under ub->mutex and cancel only with it held, as
ublk_stop_dev() does.

>
> 3. Nothing changes with UBLK_F_BATCH_IO.  If you quiesce a recoverable
> device there while it's doing I/O, the I/O fails with -EIO, because
> ublk_batch_cancel_queue() sets ->force_abort.

Right, it is an existing issue and this series doesn't touch the batch
path.

>
> I can send patches for these on top of yours if you want.

Thanks! 1 and 2 will be in the next version. A patch for 3 on top
would be welcome.


Thanks,
Ming
