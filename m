Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523728;
	b=h/HZhkhXhRbPQxtKjDf+s7lleOyfXR5mIZUm4FF6jtxY4fl8wK8saBPQNiSxzr+AMH1O
	 5I7tdbqTKGMmwGmmGlTYTCVm5vUYxN3uZk67i4HEeM5uF2+uUtrM9gnjAB/4iWyJJwHKN
	 uBG7dAqnC9G/0k39C7ktNwFzRqm4094wGkwaWwUgKA6AGsg0RCswPybyAg9ITinhWG5OX
	 yh/uFm3vqV9BgQcN0ofOPZXiEipQQpBcZO2PO62AfmJuFti0y6LmJF8pL99Pm4Nft07h8
	 4m47xOVJFjz3sqLL1Vh5nU31ccU4ezQB5ptMhcp5OgHWAz2Y7yvlnTumaf1ezN744zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523728;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=OOR17qYb5OKwa9GpzafBvuEtxNZn85ERtGzF7X97aG4=;
	b=ZZB/RzGgILeNrIY2qDPutpcUQdR4niL1+p3dAZY2D70/bfXZCF/CgWwAojAENeoy6+8N
	 zv1OodlCyj0fv/540Gv0VqnHN8Y9fB7ayGYYnPAvpFuiNBkxt9aAQIeLrLgLIvsJ4NAjN
	 YjSirmQ/AWuDZ9GZdD1fJ7i5ccx5xgaqnTuHazYZLq8iuw3NfWF3s7SMzY8PCXHVWS9nL
	 gUcR+D6PITBO7ng2dJ7jO4j50UGaXgs93Oq2gYngmTBdjwH4JZ2SKQdy91kxJRsi8yvCD
	 SzjOuyFz3ki9NmGSsKFDFpWC6uDSVUz00lBPXI5X4uhI5W23VISbabEmmeHoE/fB7eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=XyGnQPOn;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=G9z8AtG4;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7394D606A323
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 16:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7394D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=XyGnQPOn;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=G9z8AtG4
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id BF4A3130024A
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 11:08:46 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 11:08:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797523725;
	 x=1797527325; bh=OOR17qYb5OKwa9GpzafBvuEtxNZn85ERtGzF7X97aG4=; b=
	XyGnQPOnP3/u3OV464sndUgK6DeW5aoBdNN3Xq0RpjU3xdZoXeNoNzIXhBcKc8zk
	rMvZbQSdA0+SSioQibld/K0gVWpMmSX8VU2z3geEDJc7xGuDXP5wPtw+vY8YOnE/
	36RQP9p1AKoN70zC3KWgU4NyzDT1UyVgyHuvPcUGOpygj6R1mfGB8hIY1yXX2KT+
	UwLquy4aQyXQnk1qqD0bfIAHk29dU115f+p7lAaCTCVOgbMYGza5ZbJoKE0Kx/ig
	BlxpXDILXA/9q9L8tCq95AIOYFGvjl+LtLX1ivwN2YYEd1RvyfL60sVUQFOiVynD
	ZRUKYYps1YgwlHxXMFUtIA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797523725; x=
	1797527325; bh=OOR17qYb5OKwa9GpzafBvuEtxNZn85ERtGzF7X97aG4=; b=G
	9z8AtG4tzQkE2b6bqXGw8iO5ArFqr1O2sU3k6tvZuZWaldeAvtwesFFsFZan/OL4
	WZQzRBSrt/L1VaZr90kQUhHu7dGDw1onacgVf4FE/vQ8rzrh7kt/b143cYI20xA+
	hKKU4CCX0ws7qmxU7CZPV5ok+Gp48iqjc5ni7jlOQmd9rbAokq2On6q29zRM+3vg
	iJq8uiXRS57aXZdRhEkJvMzUcPiO30rW+bC/s8VaT1Q3jer5Z21s637kQqUeEPZJ
	BOn+lelyZonYbThxVGGnJYGEf714KeGXn8ZDckCFkamPs48BW5GdktIzB1EM46d8
	PX0AL2CZ0LGfucqaj+Hlg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797523725; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWJsb2NrQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:PKnTtfSsFtvOpA7J5KJ4Mgdobsp2qjnwqe817b1i1bxJLZq
	epr4mOvHkimAR5Jp1lX3h9WowFmqgepWROo3OIi5IymtT5ppr8goTG4hqn2/+rXG
	ZmFiq+Akn78lnFLrWrqcdfzqXD6VMSuDlED+X45MG5pcyfoBcB+TyQMptuyVjiy9
	ehpwSG0pl4yAr9SiMNjryGmRIL94eX6vN8RQuDz9Rh/NuOGxseZqoU/HUu8nV8lw
	HMhBNFN7hu5d5sHQuzXENMqQeGkJe6M1QeSA/mvtaGI2GarIXrw6J7mtHbWXCze4
	lamrK57iC5eCMRvw8DOLtnc9oGR679s+N709FFg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:cqQaw/fPqN5VM6hOM4GJJee4ZsiFFYdojP/3tq3iLvE=:RFkGT8y+ELjEGBJ9H7ft6QXV2hW2g+djb6GD09x4A94=;
X-ME-Sender: <xms:DQkka6xIYiq7PXPC5G9CnmVkla0nvNi7e-5hdP-QvFNYnZI7DZx5uA>
    <xme:DQkkaxFNQlu66JzVc-eVD22jv_Dy9NEk6nuQrSTB8uohJc2VP4GyeukHCZPZd0Lws
    tilrBFkifiB7VZOSsriwbs-LK3-UVSHmqn4kDlyi9o4PsaC75tzpXUT>
X-ME-Proxy-Cause: dmFkZTEGwDwpHbBcCJ76iK/dIYskuMV4akk1qIAgYC6BPlk6xON2Bm2fQpKNkGwEpkE8OM
    dEo82B6/flv17GSVG8VFcoeiINrhXjXzTIUaJeMhEegPLwshrO5h3uEIPyqJFtRCOL2LUS
    LR2Km3Txml8Mw/ctIoQBOWB2YK8whkIQzuSbsYbHLLRMdvl2lquyGEeN4hcMJ0bhwJjQdp
    Q8zsIJtRMkaBuDKgMb5pziIUAS/GIaDjHE3qlp+rVvyVCFFYS3fyOep/Fo0DxdOGLQtUxv
    5XYERWoMI+r2WAxkGEBanwHNyqpJGNieUU2sC2eKagJUH1QdXZYha45m2ZL4FHnIal6rKL
    62pwpK8loIwyJdGr9nPxDzzGCDVI6hTP+13MlVNhI/40XChjbsyC6W0HP//hrerC2bfOFr
    jKaQcm5Wq0xEk/ncGHjtLyozVY3uxp+44wmEa6oNX7+BS3GG0yZdZaGcoGhUwooFgAtulf
    4eyepJhDYcz6XrrRE8wpgequkY8owWPesZvUe6+Xrd51sgGGVwP9jsdqhJNIU1IA63f9wP
    4g0S9iHaSS7KIu4tDmrzjyHcfq3dClJ6dZEBcwYt439m60FwoCZk3/VPwDM+KXZCYk20PI
    3PPRZJZWC9Q4fHt9h31JlXrYnjBY+t12BxnXlgpxk43k5plIsyH4h9Ci9BQg
X-ME-Proxy: <xmx:DQkka5IQKHPwiuU3FxeAALw_2ZX8fOGDw4olzojIGGKmF1dnJ47wBQ>
    <xmx:DQkka6rQFDDAPlIXqTWkMRJZwtLSF_PPegYWFDswpXQlDm69PNNqhg>
    <xmx:DQkkawxmDCCrCxBIBKh-1CUEELEckgKzDRplNHWNxPJ6hmfOUOwmlg>
    <xmx:DQkka-tInw0MLDSGN9OAuflXaUOl-aOZOBZIEDuDSM9TO8CgRfPClQ>
    <xmx:DQkka34yIhGJR6Et71W5BdLa6Hu-Y4BbOT-GSxKtWQMPq-40JdtqHgsb>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 1EFA8B6006F; Thu, 17 Dec 2026 11:08:45 -0500 (EST)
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
X-ThreadId: A_MR-yNkAS_-
Date: Thu, 17 Dec 2026 11:08:24 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Daan De Meyer" <daan@amutable.com>
Cc: "Jens Axboe" <axboe@kernel.dk>, "Christian Brauner" <brauner@kernel.org>,
 "Daan De Meyer" <daan.j.demeyer@gmail.com>, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org, nbd@other.debian.org,
 "Christoph Hellwig" <hch@infradead.org>,
 "Bart Van Assche" <bvanassche@acm.org>,
 "Shin'ichiro Kawasaki" <shinichiro.kawasaki@wdc.com>, stable@vger.kernel.org
Message-Id: <1797494506.d721b5d09781@bacik.io>
In-Reply-To: 
 <20261023-b4-loop-nbd-stale-partitions-v4-2-2baf05e4b2cb@amutable.com>
References: 
 <20261023-b4-loop-nbd-stale-partitions-v4-0-2baf05e4b2cb@amutable.com>
 <20261023-b4-loop-nbd-stale-partitions-v4-2-2baf05e4b2cb@amutable.com>
Subject: Re: [PATCH v4 2/2] nbd: drop stale partitions on NBD_CLEAR_SOCK
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Oct 23, 2026 at 09:47:21AM +0200, Daan De Meyer wrote:
> With the default max_part=16 they linger until the next
> connect sets GD_NEED_PART_SCAN again. With max_part=0 nothing ever sets
> it, so they are never removed at all, even though nbd does not set
> GENHD_FL_NO_PART and partitions can therefore still be added with BLKPG.

I only get this with max_part=0, otherwise nbd_open()
sets GD_NEED_PART_SCAN and they're gone after the next open.  With
max_part=0 your patch fixes it for me, so can you just change the message?

The loop patch doesn't apply anymore, because d4fabede1da0 ("loop: remove
support for swapping loop fds") in linux-next took LOOP_CHANGE_FD out.  Can
you resend this one alone?

Acked-by: Josef Bacik <josef@bacik.io>

Thanks,

Josef
