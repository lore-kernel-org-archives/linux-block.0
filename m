Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523879;
	b=sZjRaZUQMidKTs3/MQcuzWbkJR0ZhIytsAbXbEU0wLZ+uEDhm+n4An1424vEdcfkLWBO
	 3SW25P0O++2qRQYUsX03Sv8n3zWFIVAHDANTnw4d8JAr+Sj8T/zVz29f2dOrJhTv8Ves0
	 3EE5KTYJXXGPmOyn5brQ2Cj8pB5cZjm/023UCwiKWWjCiiejnvcqBBwu9v5aAAdtBchAR
	 BCZxrzeHeVyQd6nHjbDlE42w7sDPIq/CybgWSGDsx6Q8O7Mw07ztlV6hEHOz5jOc6N1n4
	 QMzNqnv5Xwb9wAW1MlcIjTrRjuLTeeGDIyL1vDkgzfaNu32oYkJDjjD+7RmZ60n0Y4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523879;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=/kKppRNJdcUc0hol3xCUYlrPCeZNb0iHe5t9drRAeX8=;
	b=lwf/AGqIKniwmXQ3rriYLS/gB46oCc1LlJ4FVQ0JP6lvgR0OTedXoKao01H+7qYpxShD
	 3ca69L4lFKiQRWt9o/dkMIeNf1ybQGFb+DO0pVQuyJoaJAEvUKyvkGOz5GDPVn0Wddx0N
	 nniFPBfM9aU9TtE8WW0cjMKk9+RtxTPpJhK6MHBfiu2t4TdYSe9cEq4Euvbp5kla7thpG
	 yvg9+gubuXTAe3BW/TZm3ICjLqKxczqjAyQs935jMMPTw3APvkkYlCAozPJlMugQ1Zw9y
	 7si8gMrui/erVnPk2vTndD/dnaqb31kwpQKp9lIQmQ8s5l4rpOUpuPhTH4cryaTrbZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=WZwEijDa;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=EiLuRO03;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7523F606A323
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 16:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7523F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=WZwEijDa;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=EiLuRO03
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailflow.stl.internal (Postfix) with ESMTP id DA68B1300266
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 11:11:18 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Thu, 17 Dec 2026 11:11:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797523878; x=1797527478; bh=/kKppRNJdc
	Uc0hol3xCUYlrPCeZNb0iHe5t9drRAeX8=; b=WZwEijDabr2vAmMv2aA/WYxiVT
	9pk7JyjFk8GSUMNnxCkaNdorRHhxw/297nzxRhCETJWJKWH+pn2jn65nybElvbfg
	DdsbAnhkv7e02MBkqkhDYMG87fZxfM5F3qCPq3eCxlqavBOo7qfXeL51ueKVxjDY
	KqN8UzwtHFTRD3OyWUn2xuFyH8tszR6aLXvleILAizNOx10H19ChCxr4DMNGAWKv
	QaMrB/6f8MENPFRXS99SUyHBZLkUWC/Jk3C66dMcDuRkNdL3kdm35Su749hev64P
	KcWEnsZtk+Kw2p9Y2q+MBn7rP85GjeHaEbCJMVUQgIimSNGzsX+g20nytFhg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797523878; x=1797527478; bh=/kKppRNJdcUc0hol3xCUYlrPCeZNb0iHe5t
	9drRAeX8=; b=EiLuRO03zyJ5jHzBwck0HyYplA8NYOyNawJtRiN3Tjq3M4suwPO
	xYYbBtrXQ3LvIj+37YWGiCUalT0Zf95apCxguxpAkxsK60HB6rb7ad+lLp+/WoAq
	aYMwEl2t3gjKQLbmQ8vUiQPEpOXfvQhRv8cYaWiDXbDeGv6Pld8mgK+POrzskoDZ
	CgaAI2yYSC8t8aHF4rF2DfU/M0s4QJpgyn5O5L/KRHlU+tsyCGwJtGNZQHAldVp6
	zXHqcEIxj+TupdYFiTmBo1kTxhTgJheAo75b7GqcxjUr8WBgMjfQGAXAsu2TF8O+
	boKHNuJxqXJF++Y+rlIo0rmXjWKPz93I5uQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797523878; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWJsb2NrQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:YCXRbFT0/ezcgEILz1D+49Pi+1LE5n4EqBv7CyQWS0zpLhk
	/6DgHB9oMXusYCWNVVOBSpRV7CGQ0lt4fpEFgoR/1gSrpXBLpzDHBoEObF8Tbgq+
	QcQeCLtcoQ01zdTeicG2P4KbrnXEvuDWuauj8wCaPwkOfZtkPzlogB4kYTb5MfYL
	ru7Q9IX6HiOKbiuZmeHfPHNnVEOoCbzRQr2U3eshXN+YvEtqvhpL42cY8RLY4wkk
	CrVXSihX0NnsACe9eH+ssTVhK1DV+svxoe3aSHMQ3azSflFooQOl+2kR/5vCwtf7
	3LK6OkZ0fbem5FDaH4lJA+Alpq8yR0BA7XJu5/A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:y/ARxqmInthxPuXQxTsn8O1yJ19nyX4By1H45+x90DQ=:eiMiCJxTY9nM7vdpoohSfSpiU58wr4TH40pKdsx3myk=;
X-ME-Sender: <xms:pQkkawEc56ZDih_j4cKD-B8fUZYaA8WFaMwLQGjElPpvA-WguiYF8Q>
    <xme:pQkka2ePkZf_SUNrA1Xsu_3aPd2ok5SETCNEFJBB440uM8O_hHukQ8A3RLXxAsFgZ
    rTeou8Uacw3LeEv8w3MZCsCNV_oCsNFDL06vmIXyybgx3ojsB1ESR4>
X-ME-Received: <xmr:pQkka5LywNhIUzRsn8iWUeMXBjo7YmqU9yrEWsU-_E5LgC2_NP4bJBfNgTAgViVu3INYopTi>
X-ME-Proxy-Cause: dmFkZTEPD3aS6LAcDuEGS/fMNnvFIORXe6TFSlEuHiyA1hcaAwdRnsHYfZGVhi4coO4PFw
    +77KfqZwHHgSpJvvoEZ64+wsUSnu6bV/PH6jM0fsIHHqXQamWngutFIqpzvc7XV/cOE+cB
    8No3VVX3R5TP8rv5LgDhYPSdky3ZzYSPytoD3x7xc6VxmsLcuj6K8h7QlORdy1Rk29ILBS
    BA+Q/308Emr7jvd4pD06WOzn6laJctV7Ee4yCc+QF+HmJOK1QS7NSe75owmxk4KijcN/Rr
    XxahWO7E773zLQT3o4rJEFZvwIs8P4E7TumOWMkwBQR0+3XrB590LuA5B3PUYMpndDcfen
    8eoQvsXLjX52Lo3QuVUye+NfV8Bxx74qvMk7DdbavwjNlxYZB8+AaoQG5lKiDzUK7ZtNQw
    4L5ge7MnvHaEFzG1rOS752PIxGNTTQcKWfjaAwWeD5H0VHyjPkjl5dPOLNaK+Cyjsl5z/1
    x3nxewWsLlT+xjIJmk2pqU2H7kulWO7Y/vFtML/2zau709AcP9kKcLOQHNCrnXCFlDknpf
    OxVRgVCq5eIgpoIx9UZPJnGjtFQAHshR250Z0+L3xTvY4xagjZtBEe4kDQGXHT65Up+6Uv
    UnKmk6eF3oKaBkp/MeZurhNSe4GaGQoDdcaVEIclFsCLhtpj6B/zrL7eDyHA
X-ME-Proxy: <xmx:pQkkazG85zSObmk7j_RBRkV378djvF-rHoaROcqn9yw0Ew3qc6g17Q>
    <xmx:pQkka0BoXKyIRKMend0i4bWm9wnPVcz2d9z0AGKhm1H-Am3CHcJdHg>
    <xmx:pQkka-89xUwkLv3pPPijcS4kgPaxm_ZGFlvdamblUmqr-kq-5qWzQw>
    <xmx:pQkka4CI4SOTUpDxyXZVSCxuzJ7M3ugeWw8p99_xgIvahgeU2mXKJw>
    <xmx:pgkka7ndRMvwq9yUhorAUToE-ShVRvpAm1bChnFIAd8lBS-a0S0jJNtS>
Feedback-ID: i236e4a9b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 11:11:16 -0500 (EST)
Date: Thu, 17 Dec 2026 11:11:16 -0500
From: Josef Bacik <josef@bacik.io>
To: Bart Van Assche <bvanassche@acm.org>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	Eric Dumazet <eric.dumazet@gmail.com>, Aibing Chen <chenaibing@cmss.chinamobile.com>
Subject: Re: [PATCH 0/8] nbd: Defer request transmission to a workqueue
Message-ID: <1797494506.0dfd8ce16162@bacik.io>
References: <cover.1794865298.git.bvanassche@acm.org>
 <3868f992-20ee-4b04-9416-40a5a333cc27@kernel.dk>
 <8de875b7-e7e7-47b8-8cf9-6d07c791a53c@acm.org>
 <cfbce18c-2a13-48ca-b2ac-938ad40ae892@kernel.dk>
 <87756f6e-4104-4b31-804f-aab3b376cd7a@acm.org>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87756f6e-4104-4b31-804f-aab3b376cd7a@acm.org>

On Tue, Nov 17, 2026 at 03:29:45PM -0800, Bart Van Assche wrote:
> I hadn't measured QD=1 performance yet. What I see on my test setup is
> about 13 K write IOPS for a single connection and QD=1 without this
> patch series and about 11 K IOPS with this patch series applied. That's
> about 18% less.

I want to go with this series, it's better than the lock_set_class()
that I asked Brahmajit for.  But I'd like three things changed first.

1. It doesn't build anymore.  553d28925fde ("nbd: Reclassify sockets in
   the reconnect path") added another call of nbd_reclassify_socket()
   that has to go too.

2. With WQ_PERCPU instead of WQ_UNBOUND the QD=1 loss goes away.  For 4k
   direct writes over loopback I get 22.6K IOPS before, 17.9K with your
   series, and 22.6K with that.

3. Reads now wait behind all the writes that are queued.  Before, every
   reader sent its own request, so it only had to wait for the one that
   was being sent.  If somebody does buffered writes at the same time, a
   4k read takes

                                1 Gbit/s    10 Gbit/s
    before                         35 ms       0.8 ms
    your series                   930 ms        28 ms
    your series + my patch         35 ms     9-11 ms

My patch adds a second list for writes, which the worker only looks at
when there's nothing else to send.  Everything else is just a header, so
that doesn't slow the writes down.  It also has WQ_PERCPU, and passes
MSG_MORE while there's more on the lists, which gets QD=32 from 156K to
206K for writes, and from 152K to 174K for reads.  At 10 Gbit/s reads
are still slower than before, I haven't looked into why yet.

This is all with 7.4-rc7 in a VM with 48 CPUs, one connection, and a
server that answers from memory.  The slow links are a veth pair with
tbf.

I can send you the patch if you want.  Thanks,

Josef
