Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595198;
	b=wdSLb6N2mpum58ronPyKQMoRZebzDf63q7Ktxk+46+CrMQaNudlxfm9uxb5P+MFWLtVJ
	 gMuS86bhcMl/vZ6NB34CbiGfejQXeeLkHv2rB2X1Fj4Rn/Ezw0qywcSpv7Pp68wGyFMGA
	 YyR1qI5eq+RLHC2AGeM3ix6LJQRglrK8Ul3c2nvXMj0TIE2Gmr+ogvjD9U/CYevOHSI0X
	 9KslILy3eHLnh8hPBqwHLKdkTBdN363DExXBwXMKGhkgIynFbQrklP2hfDG65FHWeG5LZ
	 EhK7BLk7zuLhBqgW3oMf5mPNVuYIy7cU2CGenBqbhKx4+oYhDPQcbWvWBhAq85WVlkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yzO3lNezJ/leudL5/SiCyEOxtRmZA77CElIESsqY4Ls=;
	b=A7DsfXqn9Cpe6G2N+3bApOztGh7MCHAlV/I0+xsxD8hIYCBhy859G0a+GC0YK+gYFRuQ
	 +TZ0YAcR6otPrEHPziaBZ9x5133CisME6T8tEGVsVmPgQ6jWKifVn/CLGTQLZPT1XLELc
	 +1p0Vqa+fvxITnUuTLaV9EjRjIX+drCRZio9fq0ohB0RzkYskn+c2xsG5caDdF7d93mXM
	 Z6ZPwHNPDzA5VSuYpT6S21U1TWbVoIh3cNn8nZjfpJm3szn3KqbkbQay/8osNFlLbRXzA
	 jDCprDP1s1f7v8Nmj1p9ZHb06iGvIObhZ4L5X9Gt2zRopDLqnFOF71TRMe0QU98MkUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=isslab.korea.ac.kr;
	spf=none smtp.mailfrom=isslab.korea.ac.kr;
	dkim=pass header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sfjosozn;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7B0606A32E
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 11:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C7B0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sfjosozn
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso894321b3a.3
        for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 03:59:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1797595197; x=1798199997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yzO3lNezJ/leudL5/SiCyEOxtRmZA77CElIESsqY4Ls=;
        b=sfjosoznKFFrf9/TuDpHHdeCQ1LcmQe31358WUy9KtvOeRmvvJVX+5smf7KKMsa3EN
         bnDUL3o2mETB6B0S6hSiSH/SgWFuFcU8aclpZpb9lK6Jbe2dNzNdTYzyaobAscVFLbY6
         wDXIc+DmfebqL7QidMr408IS/vZr/w6ry3VSiTNpx3sky/V392gSQVyLlrbVzxloCj8T
         P3+qt5jIXXJxIedNAFLq4UU6yktNQPhK/1qDh5eW+cwgafsuV3y3khcZbMsaHsvZ2e2J
         zuUKfh55l46dYcNZioxZZ6Yvvbok428Etm3qp7kjjMFym8qVVXosl7y26tXLa+uFfTB6
         QzAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595197; x=1798199997;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yzO3lNezJ/leudL5/SiCyEOxtRmZA77CElIESsqY4Ls=;
        b=tf+EHfIMa1HaClx6+7HOXq3lUTYVqS1Nbs2tVwMeih2Bos1f7ney1MO4VFC6K3S6r2
         kvkHlUfFyHxmS6cP2JLtYGFeMpLzsCB7CFe3N8pJbDoIxGpmOXjtfhhkiffTZYDcmSb1
         xp6pkuAmfzP+K1CJrdP0U083Z+hbM9++mfBCGISoM9QkzngaAlsl9kuRWr7Z/j/Oy46s
         g02UsELAvWepX1UYA6BSaF8lqNV4TQaKTwUNNXTa0wBElRui0dZIIOBIBERthE9Uw/RF
         GnuT62Hxjc0rhujSF/XCCA4CUYw2kFOCsqGqxOJJizdf7ogaLVxda/sBKUfd/2cfS3Ky
         9xGQ==
X-Forwarded-Encrypted: i=1; AL+hErEkW0lDoyrTAswho78z0uE8maW12w5k2u39ouQnG7xdrlQYiFVNMRV1ImDg2MaH5W05pTq/h6g7LPtudA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGrQ9TGZQ4p8fBU0139pw6KYc4oALUqICCELoG02PqG9VWSoqwE
	qbaTGfzg50NesSusC1cLXGncQI84z5eX1TIwU9AEozgASuE+6PNy9eazgULRKThans8=
X-Gm-Gg: AZFdTZdPjSoaXJXvffIGzjGmo/Pp1S2ytPcv7WfNMLhWMrxiBcg1cgwr6HG3pis0hmP
	D02GbUHEBZbpO1jTmxi6EPx9xLrNWVng+w7w76HBuV9p1E69pt3H5Mc2raY2JW0z6mO0S8yInM/
	Qds+mP7+SveFmdmbl7TQ9f4jdLox1rptfrOIFL7rngCbO8mb2E2JREavidb2+Q4aMG/HbRunPkG
	XagbWyCo91NF0zdLj7Ie95agLvIF0fSnYsHbT8L4Rq3keM3CKbM74Seu5ygoJDiAIBLxw5opadZ
	TQztaapizKgEBxepnutzIHISLTEmwmv5mbitucpi0AS7+xXJNlbBGv4WTzVFEDuzP6PdVpI3y17
	gnsf3+BKKVcfTbvb2hFuaTcQcoAOix+y7YE4JqisuaLQGcqt4TAhg07kLjZsk3DBqWRqvOcYLH1
	12TNZ6IHl+CWedmkNg8fnHMS45meotPDeWmHqCwgaYVSGaD4B2Jyx06bRt/skokRnCoJPgcpBII
	/oPpoSBhuxrOrD0VRB/A3qAPdg9qxv5iDpCUyOB0crjK9coGBMAZoJvT4YY8I4rlirD6INNXNd9
	+/DNFW66hrzRDvlsdPFQ732CBfImST3G7Xis2jW/vqHnIPNOfupQk1Kjs+klsCaVWUT60vx5ntz
	lekaQOLIOErQyzs5sdYCV4NRR0ubdyLFKmr8q8qEtgJIgZsJaMwIfM+M2Y9A=
X-Received: by 2002:a05:6a00:ae06:b0:8f2:25de:785c with SMTP id d2e1a72fcca58-8f225de7c36mr2174828b3a.36.1797595196673;
        Fri, 18 Dec 2026 03:59:56 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:1cfb:def1:920c:6c9e])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a6a27acsm11054123b3a.54.2026.12.18.03.59.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:59:56 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: axboe@kernel.dk
Cc: hch@lst.de,
	kbusch@kernel.org,
	sagi@grimberg.me,
	linux-block@vger.kernel.org,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] block: don't hold the RCU read lock across ->poll in iocb_bio_iopoll()
Date: Fri, 18 Dec 2026 20:59:51 +0900
Message-ID: <20261218115951.1417776-1-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214063941.GB7377@lst.de>
References: <20261213034847.723872-1-yhlee@isslab.korea.ac.kr> <b975a6bf-d391-43eb-bef7-c7511e3251d2@kernel.dk> <20261214063941.GB7377@lst.de>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, 14 Dec 2026 07:39:41 +0100, Christoph Hellwig wrote:
> On Sun, Dec 13, 2026 at 07:13:46AM -0700, Jens Axboe wrote:
>> Let's fix it where the problem is at, something like the below.
>
> No a fan of all the extra code either, but much better than the
> blk-mq side.  Either way it needs very careful review from someone
> familiar with the TCP code and good testing.

I tested Jens' diff unmodified on linux-next b9e6e52465c9 with
PROVE_LOCKING, PROVE_RCU, DEBUG_ATOMIC_SLEEP and KASAN, against an
nvmet-tcp target over loopback, nr_poll_queues=1, io_uring IOPOLL
reads, 20 s per run, base and patched runs alternated.  Runs with any
splat (sleeping in atomic, RCU, lockdep, KASAN, hung task):

  PREEMPT_RCU=y               base 5/5   patched 0/5
  PREEMPT_RCU=n               base 5/5   patched 0/5
  dm-linear over nvme-tcp     base 3/3   patched 0/3
  target removed, reconnect   base 1/1   patched 0/3

With PREEMPT_RCU=n three base runs hit a refcount_t underflow and a
panic, and the other two KASAN reports in the scheduler.

On the poll queue nvme_tcp_poll_recv() completed 55.7% of the
requests and io_work the rest.  The sock_owned_by_user() check skipped
20% of the poll calls, and no I/O stalled.  strparser queues its work
when the socket is owned (strparser.c:360), while this returns 0; is
that intended here?

Not covered: TLS (no tlshd here), and busy polling, since a loopback
socket has no NAPI id and sk_busy_loop() returns at once.

->poll was first called under rcu_read_lock() by 3e08773c3841
("block: switch polling to be bio based"), so I think this wants that
Fixes tag and Cc: stable.

Jens, do you want to post this yourself (Reported-by from me, and the
Tested-by below), or should I send it as a patch with Suggested-by:
Jens Axboe, plus a separate one documenting that ->poll must not
sleep?

Tested-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
