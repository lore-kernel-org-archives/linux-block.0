Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521698;
	b=SDUrUfHjSP61vyuE6FP55kTV9rtY+HbVyvc1cVQSMyY2GyBiIF3gi7qoRE6Xa2kP1zGx
	 jwvuwFkup9aFkOZ10YjzdgMFJdVl07Wk9/4kYL3nQ4dNwI0QZ+EF0pvLUlQ4qMFx5byN1
	 gec4mOkKsl1MpJpK2NHBHUzOmhx4pp36dn8JiQ2ZgewSqUzpUhnsWmsJ63qwvc631lqMX
	 7+cpdh8jEHRKu6WcDB+pG4VkO7nZbTiHu3E2P4hBKlg79G2uCO8xSBfDVgvWUvmKYJUV6
	 DFi66KnAbD3SBxh7GYpYk3rDi1+QJ+8zJR6SdpcNTq/kT89xeCZ/oz+wVf+agDUvOOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521698;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=G1cOCs5xs91fNsYY+LMUBH6W5DrSx2OiN0xrpSuLaGQ=;
	b=GVmzrbRqZjrKo03MR0dhReg4/Y7xHXAJpfgE/+02AhxRwq7ApsqnDOEOv/vQPAZ/NW0o
	 fbTTZ991DQyIopVFyCGAfQQW44J4/WLbInXxOBNJtU6hu+mxiKnjhhjeij77cWHT9Q2kF
	 pmgvG/z9XkwJFqPK1L69TsnmaxU8rU+IBwxm+e8brZeqAcMO8HFFUm2H1XV+DTbrL4Jm3
	 /SPkA37iZVoJ7QLETWWOJbnOE7Z48hhIfGIQ5xMfoTaPrG4pIHEH9u42lfFJk8CoGM49r
	 Gy/XOtWZNVwUOr7aSwOh6YeWk15KoyBSI6L6O/Yj/vlmJfRP+14Q7/dZlZq33Fn0SEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=N795Pg2y;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="j/XWysi2";
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36925606A32C
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 15:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36925606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=N795Pg2y;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=j/XWysi2
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 995EC130057C
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 10:34:57 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 10:34:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797521696;
	 x=1797525296; bh=G1cOCs5xs91fNsYY+LMUBH6W5DrSx2OiN0xrpSuLaGQ=; b=
	N795Pg2yTkA2siMR3IqR5xD4WBkPPxSuHrES1l8egYsy/FV4Z+ysaNcYimKhyzh8
	h0D+Fp9PPF83xgxEqXzqEmj5if2E0/FW85BKLlydh6FBefSJGS4MrEeZRLG3mPOt
	BXQ692Zn6OjzU+494VYIm+4gwYl2msrwwYD92oISznKMXOra1B0F3W1nrRSTILD0
	DBUBlxkyXI/vhU8jjSFTFgfCnemGCuCW6Hg7+8rPJgOZEBcPMqhUZr8hY7WTM9ze
	eDNmOB3kJ6u6FMscFpdvqj/fe4emyyVpjgAiYpp1vF1SqfYybuTYOn4KeWWQnHTB
	AIS1+X6w5g4a04QIdic7kg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797521696; x=
	1797525296; bh=G1cOCs5xs91fNsYY+LMUBH6W5DrSx2OiN0xrpSuLaGQ=; b=j
	/XWysi27qtuUpceGtpGexstLc0ZZrbaI/sRkd7wXSNyNtb60jo57yi37kczIU8+o
	FGMCqZBM83NhhYdp06SzJzYHALI1I3EYDdwuxJ8EUtwtzMu38cBWxQJwMAY1O41n
	zMriC2pDcLdcbPZ5GsYEf5usXRMMptjoZxig3Y1gzoiBlnw/9KdH22tQ5Wdt2rFZ
	FTVaQAES5b4LuqwjQrRmE7WVJs54hjVtLfCRM3clr4+tn3nzGkJyfgDMcBMdUefw
	TUyQqy6gRj6D+sJCEP2vd3HnhiGLAnCmsVMHct/Azx7Ip8d5Wldd7MCCTWtfOV3D
	lln/ytFQzmABVcFCMM2VQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797521696; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWJsb2NrQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:DUt+RoUUPrZ1Oav27ZBKFU4jcQsl4MhkkEYDtaEUUH1M4Xb
	cqRfpj+v85trXQknKKk2UrvxHUCFYEH8a7QysVNGWI6srFCsWGpr5U46pDBFjl7O
	YWEjJ8d9pr48kQfrYIf6XHxGSnBOp6b2iCvFwrwgUIdwo3cfjQyIm/N4gouR1O5I
	tvBLI4PM/xnm3g/vcdpfXwH0rIJAK3HyTaJqm1lrniuqRAkYbFZQ2yZ6GqRxU+MJ
	EM4WAMJkvc6bGUCrR6DbnfiLzTb1IbFXXSxO8iAKcfzGu+hNW9qKzXLy+iF1SC1Q
	PvVAwIT54oTFnm6fQkrDkgCbScstjBclnX9rEvA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:yyzUwZ1R6a1vrWbO6QtoKf2UO0fe4utJA6FMPxBql4Q=:G1cOCs5xs91fNsYY+LMUBH6W5DrSx2OiN0xrpSuLaGQ=;
X-ME-Sender: <xms:HgEka5-jey9qgcsZnzkODNOHL5p4sjffFH02z5TXL31HsfdZJKisQw>
    <xme:HgEka4hYyOBYmg5HNQjo3BQKPCBj5Wdy_D9wtciAWTXmHyRyqRkqvvZmrQ4ZxcwKv
    6Kawh0mc_scQ5k3NA4pEoCZcxkJqvj1pMlFuuzc-iGooDrE4df09a4Z>
X-ME-Proxy-Cause: dmFkZTFDI6+t0HLUPHGRtlzmtP61TONRDO/inWZWLYZ4pPsNuFxOx9VT5lw8ApmKRota/W
    CUEl9C+MqZQu3XDn65PUBihnycJFbPmr5XT6qSwdYXc/T2nwpNwCgOz8vRXS4csEzvFX1u
    OUm1DnB3xDWxnPFdjMDe8v9VKC/4CUnMHJDduXGxQyLfZmDV68EETsiinuy/mbRyQ5pTmE
    F8fNfEGwD1f0oIBrD78HdbaSmI57L4MM6DbkzrgUtcgrkf+Ae6XLInVDFx5GlVzSA312DR
    dtuPLrABUXqyLzHtUA7hTJl/KV3NhYLIz4ufrjUy/8FwzFKCBkZbMDSls+WLSXL7fqs+SJ
    fi4ad0AUBlJXqjgThdMAP5CIHImNsFAUoTzUAwwkkAIm+AnPLOatuJ3EOKX6vXb/lBX5pa
    Vd9vqN+zAmoKAOS6B5tKw7QXh3qHimA58SAVaWcEspJAebf3N5vGOvFnAGJVeygKG7hr97
    X0cu+1lrtpPCgZ36zYLKLyP/ESwOvNB06/IM6/VvEbxEQkxTP490RSTRLnW6HG2ANEKBg7
    05JTkMB/3cvox76D5EhEIuGPNd+6TQNfUNK4QODqUHH2jXNl27ePe4fZ8cmLkwxVm0FR5u
    XBuSX7Xm/VX5LmTU5bEL9jdIxpzGoNo6KFUhpS5sjIFNxHwiKkyEG47NEdkg
X-ME-Proxy: <xmx:HgEkaz8jaWL8WVVNUp1KpcP4H5JKnAprlvsTFAOokSsOHRLXsRt8Qg>
    <xmx:HwEka8SCTvQF6VlresZMFIFNME9ks0VfQrxFTIgUA2nAW5y8YSMoFg>
    <xmx:HwEka1f-P4dZz-myq8qcoFgYtdT20P3C1vccKsi5zoFof5i2QjZH9g>
    <xmx:HwEka2R2ai-9Mc-BEDTIaA3E8bFkasUpNTUKRGdd9q32NizawYxtpg>
    <xmx:IAEka1RqmmBMhE0O4ivM02oaSyJZqOeQ5-60DVm6BxJCAiEQKmHCEyml>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id D3F79B6006E; Thu, 17 Dec 2026 10:34:54 -0500 (EST)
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
X-ThreadId: A0g5GDdiuFX7
Date: Thu, 17 Dec 2026 10:34:34 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Tao Cui" <cui.tao@linux.dev>
Cc: axboe@kernel.dk, hch@lst.de, yukuai@kernel.org,
 linux-block@vger.kernel.org, nbd@other.debian.org,
 linux-kernel@vger.kernel.org, "Mike Christie" <michael.christie@oracle.com>,
 "Tao Cui" <cuitao@kylinos.cn>
Message-Id: <1797494557.c093692fe9ba@bacik.io>
In-Reply-To: <20260817141027.48423-1-cui.tao@linux.dev>
References: <20260817141027.48423-1-cui.tao@linux.dev>
Subject: Re: [PATCH] nbd: clamp the timeout before converting it to jiffies
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Aug 17, 2026 at 10:10:27PM +0800, Tao Cui wrote:
> Setting NBD_SET_TIMEOUT to 2^32 left the debugfs timeout at 0 before
> this change and at 4294967000 after it.

Acked-by: Josef Bacik <josef@bacik.io>

Thanks,

Josef
