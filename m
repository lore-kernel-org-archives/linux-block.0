Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521710;
	b=p78AOjKUv751bHIldTHkPwSHgxQtURXb8OuVVRhJkuuYbSDmEvdkGjl3bojEJXxhl8eA
	 Tp4sLv0vbWqNBXn6vmTWBIS7AIbUmaCyVldakY2n8hSQ4kQOUpSztD0xzmzXATQ8YGiGR
	 GFsSe1vCx9p0K/G0y4KwP8lDU+6sDpsZ/N3z/wwOboJ9O8iNudaDJcl/Ef76ayJFzNRSf
	 wF3cV7jeDzQG6Ai9GQ6Uq/E0fVz4M2I0t5cvHyQdMYPBCqS7SuELifevL+9DYJkZeSdnK
	 oyFGwHV6OxkBXRs7t30Knm4RE3GdLlXG8wZOsrS434B13PWQba04u/Gr1WJgOHBR2Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521710;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=qkFwwO0jY5HCj8bqYUdIX52wxoPuDr7tnusIbF1i9ZQ=;
	b=Pj6BWps37sgGtVCBOKtfVdrpkFC2I1p9IjRodQd/WW0b9zZSVKFXSs1+Yv1k8wmmLYSw
	 ItCivfYt0cKFVz1yySVaap7xSy6WXjuw1ZXxws84WmnEQ3LmuMexdZByyrq7P+cFJyP/u
	 gOSs2j3N9jxrXiHmNzZCLkeK4cxTQlm6OA/u7zwEFElKjX0sOsbrWHtI8CRRW7YvcubbD
	 WFtsPQt5Y84Bxo4JkkMJ9Cb+AbN5K5kEx6l/cb8ks6iUhqhoHvXPZfd3SfR7RU8l9vf7z
	 GYjZF1tnv2n1OaDj7Pa9nxqWxr3hiuFAQNzy/h9odMa1smOcpvyGr+aLoiktpy3jnTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=J1cI79vJ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QgBflZ7x;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAFFD606A334
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 15:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAFFD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=J1cI79vJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QgBflZ7x
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 3A232130056E
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 10:35:09 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 10:35:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797521708;
	 x=1797525308; bh=qkFwwO0jY5HCj8bqYUdIX52wxoPuDr7tnusIbF1i9ZQ=; b=
	J1cI79vJRrhaz9qoqeAetepI2SIx7MCrObQHslR2i5LvcqRDcRTnPEGV5INdTS40
	2dthz7a/MpauqK5m/Bx2SUkozbHYz/C9SA6+BzbaD/oNAsLpgQDcnX8sCF4W2Hmk
	N2or8keb9VGXed8OFRJewgHjg/E84g8b+Sr6PQB2YO8OVNyidpzttwbWnDjSjgIF
	+DfSGVKt6brzAQy6fAllSx/JNpA+1NrBu5H4p8lwO/DKMIJdqruxfePFGszBnxTq
	2rgncsqKsCXMo8VRpKxJaxEaLquD81GynC3/5vsPOlpWB37n7Dg8359AYOzFb+RK
	V2L/cz9+uScPExYstKH1WA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797521708; x=
	1797525308; bh=qkFwwO0jY5HCj8bqYUdIX52wxoPuDr7tnusIbF1i9ZQ=; b=Q
	gBflZ7xY6n1wDxe7ro++f/AfscLjpPjA88KN4jEC4MboL+EkF+8P1PRThP73MYWP
	6mwKjAiqy0TrcjpdPVwycS5KUPUv7/pF4yXQiRzNH/RbOtgN+HZdY8TTlQ67dnI5
	FA+vzJuEtacZlttiQ6EXalPokabNgMzdgaLGyXVCU4gmTe80Rv2YgvNVKMGLf7hA
	XL+iErO2riioZzcryjQR65X6afSoi/W1zCKSXIWQYDjEdAju/5iniVXhoevuuICX
	Xxo4bM275CyayGwizroDgi4s5dKnbqhRZUf/j+QEEyskDfqOXXdTMzmX/kAVlyLg
	maTtaJnh+Gh5B3V4H50QQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797521708; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWJsb2NrQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:DcIc4WEkUNz68dHiiPyEph8pKLB/Ux8yRpkBE2CLpz9gW2h
	eL88fqmErRGziqtPTfjTYAa74u1zBfUQS3OTbT01+Ox7bFjg/afL7lslTekUY8HD
	uuFKFuMR+e+BETyh6LxpTrfK4cp0g9LdvMY4oyvCjZm+Dw428qQYkaalSBWMCHs4
	B40XmzbIl2ycgrIYM/4PIBR8dfTypKOw3WGd5SKtF4/tY7zES8V3FKdREo4ECNKE
	cG8fOCFWEckFLBj0ReTDMmh+lf9RclIG2qAvKRz5zeNqAVECihzbpJcoxsIlEIB5
	vYU/04IDhjNtAvQ4ZYdDkpnCygkq5kA/PMuynGw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:yb5rlZStiGDalc/vJs9EcgutyHPhePPrIMxQ6feuQtU=:qkFwwO0jY5HCj8bqYUdIX52wxoPuDr7tnusIbF1i9ZQ=;
X-ME-Sender: <xms:LAEkazrBRUwp6ZjLjDv-wHWAEcxJwKlq-v4WvBMA1pJQXfTb6EEVEQ>
    <xme:LAEka4c1VG5eaibsazpbgehcJWRAcI9s-8o3LlTQxQiTqGdhdqUAHTHnJfL_FeiPc
    9e1xHcJwnz7Sy-jKQvs2Hfn-Us65tkdDbH4WBigAPBUTQVEucnYTaFh>
X-ME-Proxy-Cause: dmFkZTFHXN2mQL6k8UCTduvdq3jGCRiTb4TIdFLH8XVam1mvcuSWlRUVGwbuNYy16XEv9q
    mVQnm5GxCAUP/nTlXvkAH4zU49T24PBtgoyaSJMH3Oqe/7Gno2PR/PG5MVc5QzzfV87kOo
    pLoIasua2SHX0K4HucwXcjl/jF0DqeoTgqtM8cGe+QYy2EsiBWNS229peHonWHYfDK7P42
    mQhVSAz3L/K4q0fx592WJfLDMJiFmDqmKw75XwAJYqRM53q+7rumece24tNmuzWwThoo23
    9BM9espCaZ+nkVXDhW+roKcYQvENnrjSGEazao6UFIvGe9PoNm8O+QAzS8mUx7sXL8RlTV
    7XejmG3ykU+8CxQ1p0xjC+pT6jDO8cg1vPxUqm714kDNl04nVBFipPopMt1N3RZwZ3GtYR
    uIoOvXPhNDacVIQ7HuuyM/v/b4QFk26uNiQp+Q74zDC8+eevEkcZMTaQZ2FZoi9AtSZhzv
    JwKD9IqTBPwqNc3AyWty4WokHK0Tn2BDO7uOLiY1/Z/vtFbkyL8gzU9YfOnxCJ8Ap3u1tT
    QfJe+3IXrVAT6nwVTNA2kdCkVaoow3v60jcti6y0coA/8hvwc2ScVJN4V/7fPoP51ikket
    4yhuopQ/8haX2JwVXPlJmhF+/lTqJe3aRpmpTb9Y3RyHLqEV7z+0wdygtqlw
X-ME-Proxy: <xmx:LAEka39shlZJ7OpqbaAOTvCElurFz_EmlB0njqubeAt2XQMc0uXoiw>
    <xmx:LAEka9tpszgo1Fdp_z_wu54jcyHOOjrjYnQv1qRVMRx604-uYkQwAQ>
    <xmx:LAEka7piof0G6OnQKVZDXmlz_f_kyS48euBnM_DRyXGg3LiKB8bUDg>
    <xmx:LAEkaxojmiwVxMGeuEaLsWFQnsKullpiSDGf8MtGTvBS7I7FNyR5aw>
    <xmx:LAEkay7ZEW_Yox9Qm9-t53AZOyIMUZPev8gh_qmvjbHPvR-UHcNXgeQ7>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 0EB70B6006E; Thu, 17 Dec 2026 10:35:08 -0500 (EST)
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
X-ThreadId: AUna5roh3h-J
Date: Thu, 17 Dec 2026 10:34:47 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Nguyen Ngoc Thang" <ngocthang2710.1999@gmail.com>
Cc: axboe@kernel.dk, "Mike Christie" <michael.christie@oracle.com>,
 linux-block@vger.kernel.org, nbd@other.debian.org,
 linux-kernel@vger.kernel.org,
 syzbot+90895f5bfaa7243c2d20@syzkaller.appspotmail.com
Message-Id: <1797494557.4fe6f02e0268@bacik.io>
In-Reply-To: <20261011033739.18434-1-ngocthang2710.1999@gmail.com>
References: <20261011033739.18434-1-ngocthang2710.1999@gmail.com>
Subject: Re: [PATCH] nbd: fail requests stuck on a dead socket when timeout is 0
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sun, Oct 11, 2026 at 10:37:39AM +0700, Nguyen Ngoc Thang wrote:
> Requeue the request when its socket is dead, as is already done when
> the socket was replaced. The submit path then waits for a reconnect up
> to dead_conn_timeout and otherwise fails the request with an I/O error.

Acked-by: Josef Bacik <josef@bacik.io>

Thanks,

Josef
