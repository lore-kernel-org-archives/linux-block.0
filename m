Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521867;
	b=pxbPZvKtNpHmYgxhEE7OrpE4rfPTb0gDP4zule8NpfLnYfMhy0KArgyup344dReZHrz3
	 pJnowMu27sAbwHR6hJljUpVIc5plHvUqEK4ACkrTmP0pQ1qNtB36XU7ieiw8UE0Y9wiWE
	 eY/9lhEGmMF4H5mNpZZXWQicwfUajTMlVWl6Zv9O5qafJS6ljeBtnN4T/1UgQEpUzMnUh
	 DeP2ysG7UehL4w34AwWaPk0FT4fsWa0FeIgDd0sbISebtrg1BRf6eEzgI2ha7a20/xA/K
	 1tamNAhyGXInRqN0tvkPwTM5a7oh6mPEM6raYxLINnsi0OjFXKcPid94EzXeH4UkCDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521867;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=OTHqym3jE6aDzEcEAdjrkmbDH0gdS+wUWc7YN4/AZ9g=;
	b=2FPoiT2axWT1cf0rzzntih6ESHq63GmDxklPj4OOaSTp3F8/d3+SrjYWNq3kCd2V/HJr
	 /X6iQq7aaF1myXjnn4H5HrA3EpXjPpAtc8E690grnorcx8szusFqjWqmOp9odPq7VdiP2
	 TLCbsUNrbY2SwJoxWTPM8FM/MmmvnkCzMJ3LbOQiCUPkdcDYj3UHcybGAGXjdtFnNYUzC
	 msGTwAwTZfPTfbN9uPFAR19Iz9kCACOL4T/WXp6Xt9M4W8zbaUmhBWgUVVLWF2i0+k+5+
	 ALME5Irt74Aw+nAauYR/9C0HcZxHOeK+2Mqn8h74P5h/LYCp67OZKTHHfFtBq2A0tzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=temperror header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=AhfQlDAE;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="y/2Eychv";
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5607C606A329
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 15:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5607C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=AhfQlDAE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=y/2Eychv
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id B03A3130059B
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 10:37:41 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 10:37:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797521861;
	 x=1797525461; bh=OTHqym3jE6aDzEcEAdjrkmbDH0gdS+wUWc7YN4/AZ9g=; b=
	AhfQlDAEeg/+Se/Ii54VmELeSEZMVyrZEjxlKFNskYP+Z4OjuOGaXgZkuOqRhQhF
	AglyMtCE78lb3AAT8O0+Wh3O2sIe4y3oUZbWrEqPSpVC1ApwYT2K7D//0dKR3GZ4
	WJqXJZpbg8DqaX9ZZBjao9hLKapMi1Hne63KV4Xd4zJuPACMqEdclMAlZvTWMu+n
	Z6xWkDXkq6UgkWyjlQbKUR9oor7oPdQtAxKLgb70DqN0NLuyoXItK+Mc1F9YEVHa
	WigUDv8dnN12ZZkjZQgAhfLjqZiCRF583dDcO4o/iiYSsxDGWhZaHuVtS3xWM/YV
	y8Qptx3fAGmaPdVrMi4DaA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797521861; x=
	1797525461; bh=OTHqym3jE6aDzEcEAdjrkmbDH0gdS+wUWc7YN4/AZ9g=; b=y
	/2EychvGGj3ukyq4ZPTuMtij/SCOMO8e/e08KCuHok8WEPDK/C5hS+6XSnu2nmIL
	0ccwjIx1JjLTxtXfW4LSovZtLp7odHxLYjGhBIcBm4F5pJBHBlxui6KqpQjQ5dYq
	Hr+aaFinGq11EO9oWE8Ke1f4iP7dAOwhalUu70zzZK33/hfXCSYOwtAwvnMeDTki
	DFeT4MKQ/No5/93wWf7uY5sOM/5kZNj341ajZk+sdSnTUZoxoSWmAWMPgoODCdVY
	FJ5zEUHXeeW6kX8xaSLXf/hJ6YVHpOoaVcflYggNbXq7847tQHFqHnGmsSLcVEC8
	21C+q5UP4kbmJrRNsrPiw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797521861; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWJsb2NrQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:MO7NOMiFg5D2YrwZpqaGAUQPltP7p6mKvcAKErS3EBpi6C9
	Qz2ID23c5Bfyw5kXuT/DNERpfyvpRle4Z8Z+2KEHPLuKdnqnHENwJCziako+MvO+
	l9wHiHKAaWHAS6zzK02GrreDs+WubfAQj+XlryqrIi5ZuWD0RihKgz97ZlcxlhY6
	eMJ7C9r7UB47eZYItlkZKZNKWPeKjbZIcBwdEZ7ONSbnh+1vjADyAjtq1mPOMgDe
	LQN3420cZXiK3kCtPhKMIxqrZHrCyXfMgaYkMKyic7CPhnOfdv6wgLBPlS682YEg
	TWmRLu8xAe1/Flt2PM8TvsgVaV+0CXqdgqFd80w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:w9+3Fq/kDV7MmIqYQP95LJkmyQaNmt/IGhgT/o2ZsEk=:QkfvW8mu1llSm4r3KBDtKeCb1Tjn5DH5aDiaUHjv1P4=;
X-ME-Sender: <xms:xAEkaxfHLkJhYUaBBX4-DBN213n73dRRhopEiwhm-mBMJl_vseh9fg>
    <xme:xAEka6BCjIs-vBwmote-mCnNtpJ1fXqUvG2wwyQ43blPVXU3wpKYkmsBy_jT7U1Ld
    pgLF4NHFopaou2aZoJHpE00biarIcStQsoQnxbGTzml7acYGkKh5EOMYA>
X-ME-Proxy-Cause: dmFkZTEXEF4rVraP6r9g684268FWTNZtAeJRweAfGQ5P1pfrZ+2Tu4iY6KAOn7vkk/Lsto
    LGYiBvgCG+v1x0ZrJLIe4+/Ef2+BNBBDTCxbDOKHpSh+8ziekfYGS9gPAzc6qinAFlcQF2
    muvOhAG/nlZsnULZ7Wrw5akn94q7ZwtMNTQkSlyRyi5K4aRsS7Viv4OxRiDgnX52O+8sLV
    SgZgCEgTkHADcoTLgFx2WkFhkiqEW6yAUPPkMDRg7jJiuWpS5bTcuLw9ArGzOM4qpo1P2X
    XrrNXV03l+xnoiTwtCKh8TkcaqjL1tLjofhVACXxsBPxKsReI+5FqnGV5BGVEd/riiXGX5
    idIQvJSH/nsPWvj69/dUNL/MtYj9llCDo/Lx1ALFJR533yfr5ZyfQ78h8ubFFxXrNyEQSN
    jxojSEI4Uo9AeMvicIDqaeNd4fcA6vajapQzSIBYXfF7QI5j7JQoKqUjyXVUdv6t+R/JCz
    1tN9E4OfMDLusJUq5Fwz9YHC/fGs/2Kar8pBkReRFuKXd3PJYhI+kbC2Rm06tip8RtUcxh
    nx2vTWolb/kh3iPe65xj8KFea1DP+gXomni2B+nxLLyzdSXzxIwQeaZHQ2u8TsPyL4VP/c
    skqpIhOdRL9/VMQcufpJcs6TbKxMepQowJZFch1Pc55SG5+QWmP/jryK1MMw
X-ME-Proxy: <xmx:xAEka-xSgeQUkQVoGgJ0jk4hwJ0ACQuyJfPFHay5xAKXGBfMecp6PQ>
    <xmx:xAEka0R0CQpEXyHjpaAYYPJJS79MyfG9sdE0jB3wYPl6iA4DzUr3tA>
    <xmx:xAEka28nahOsuTtqTdCKgAYVozyu00phWRkJjwUu5wUTdFfX2MyFkA>
    <xmx:xAEkayuCrCDVgSWOItusibzK-X8EnKG11K40QeifXpufAu3vYsDwLA>
    <xmx:xQEka-xqWQePm1ro-480Vi8kshwlegE_8CZEIZNDoA0GguEZc12Uj8LX>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 3D10AB6006E; Thu, 17 Dec 2026 10:37:40 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ARInP_C4Aa67
Date: Thu, 17 Dec 2026 10:37:19 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Ming Lei" <tom.leiming@gmail.com>
Cc: shao.mingyin@zte.com.cn, axboe@kernel.dk, linux-block@vger.kernel.org,
 shuah@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <1797484374.ab37f673ca09@bacik.io>
In-Reply-To: <ayKTzIMKpln-n-dD@fedora-laptop>
References: <202612151506363504N2QOwB5zywEb4ibd879G@zte.com.cn>
 <20261215150638636_z2YqVy3AvrARk4IJItSg@zte.com.cn>
 <ayKTzIMKpln-n-dD@fedora-laptop>
Subject: Re: [PATCH 1/2] ublk: cancel commands left pending during recovery
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 16, 2026 at 02:36:12PM +0100, Ming Lei wrote:
> But they have one cause, the same as the late COMMIT fixed by
> b79225a8965f: QUIESCE_DEV scans while ublk server still owns requests.
> ublk_wait_for_idle_io() should prevent that, and it never waits:
> blk_mq_tagset_busy_iter() only walks started requests, and
> ublk_count_busy_req() only counts the ones which are not started.
>
> So I'd rather fix the wait, instead of manipulating io->flags in
> ->queue_rq() code path, which is too fragile to go.

Ming, everything after this paragraph is from my agent. I wanted to get this to you in case it changes things, I've only read through it to make sure it was coherent.

I tried it, and there are three things it doesn't cover yet.

1. FUA writes, if the device has a volatile cache but no FUA, like kublk's
loop target.  Without a scheduler the write keeps its tag after we've ended
it, and it's still started until the post-flush is done.  But that can't be
dispatched while the queue is quiesced, so QUIESCE_DEV times out.

STOP_DEV has the same problem on a recoverable device, also without your
patch, and that one hangs for good.  ublk_wait_tagset_rqs_idle() waits for
the same write, without a timeout and with ub->mutex held:

    kublk add -t loop -r 1 img
    echo none > /sys/block/ublkb0/queue/scheduler
    fio --name=w --filename=/dev/ublkb0 --rw=randwrite --bs=4k \
        --direct=1 --ioengine=io_uring --iodepth=8 --sync=dsync \
        --time_based --runtime=60 &
    kublk stop -n 0

It has to be async, because a sync write doesn't use FUA if the device
doesn't have it.  Calling blk_mq_set_request_complete() before we end the
request, and only waiting for requests that are MQ_RQ_IN_FLIGHT, fixes both
for me.

> +	if (!ret) {
> +		/* make a command stored before its request went idle visible */
> +		if (file)
> +			synchronize_rcu();
> +		ublk_cancel_dev(ub, !!file);
> +	}

2. This still cancels if the device isn't live.  If the server died and a
new one is fetching its commands for recovery, they're taken away from it.
The device still goes live, and then an I/O on one of those tags oopses in
ublk_queue_rq(), because io->cmd is NULL.  It should only cancel if there's
a file.

3. Nothing changes with UBLK_F_BATCH_IO.  If you quiesce a recoverable
device there while it's doing I/O, the I/O fails with -EIO, because
ublk_batch_cancel_queue() sets ->force_abort.

I can send patches for these on top of yours if you want.

[1] https://lore.kernel.org/all/cover.1791303049.git.josef@toxicpanda.com/

Thanks,

Josef
