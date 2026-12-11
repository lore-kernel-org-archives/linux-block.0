Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006207;
	b=KvbwdgkAY+D+dPJ28i2BfUUXw1z7Ug8BD0+sj1rLW0D7Gue7okOQXbG+fGMJF1DZLC7s
	 ztpE5v8qOLpK6eCrmF6opYQrkIryMCKiiAfb5Ml6j19lFL4NZA1WXGQaxVmT90j2lw3Q4
	 9HC71jhCM77DcTmQZ2wq1j/NtG+AbnY9NgiC3UZcnomVjqZV9c7+LvcJeGcf16AFr26LG
	 Ek4GSGnHsgEpeUmJsq+0fFuuPjldQKOTHO6q0NKpZ3PAdm7fAl01cIbbQ9KKW1IinMDc6
	 6AvszsFBOIhxQ7djtgtuv0aEmRCV3s0CT+raqzRQC+4K3KEZ5HXSqbSUUr3Mti4YP2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006207;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=fwi3hi1PW85JJAruiuJoDqN1CXMxCQkdUBiF/cVS3a4=;
	b=0QXp4pffSjorint70JHmCZH796DSJ8FY8uAkl+SEAZt7VvgABdDRcntdN2YmiSqWWvzA
	 B8RLw19DWZg5euTGaJWHr1haPv+ZzxyPA291Rteje/2e7gDxIuCBc0eZw1tYg21rlHAMf
	 BGJvmAQOq3Pi3dlKwY3eziPik0+NNO2cOeb+JF92aM74Rfmpa0yciCi+w7LR0K+L3awVl
	 tFoQm1Ye8EWKTjzEK3piZTv9pQpIZaPV3/QBnhYEvrsNrbxtXKMWkTwHkrgIU1oQuvxW5
	 HKTmycaiwUsUACdd4T1k/VvjKbTg/XSaq9+sAu1FMBQhYztSGpWBiFfbxS6F4YGEYfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ZjBxTKIX;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DK28Qr5I;
	arc=none smtp.remote-ip=202.12.124.140
Received: from flow-b5-smtp.messagingengine.com (flow-b5-smtp.messagingengine.com [202.12.124.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EBCB606A31A
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 16:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EBCB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ZjBxTKIX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DK28Qr5I
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id BF67C13019BB
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 11:23:26 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 11 Dec 2026 11:23:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797006206;
	 x=1797009806; bh=fwi3hi1PW85JJAruiuJoDqN1CXMxCQkdUBiF/cVS3a4=; b=
	ZjBxTKIXm8qQXyDdSaeHO/iY3aNnKRWE6970hudMuXnLSzVFCcc5KJEy9L8a6tLZ
	yBeycIhryWKdo2uGyOYo0BTPLfzQ//k1PVV3JwhqWznxtJvekrxa3hBESsnWedRW
	n+695vTc1AAaBnc8cxkyvFEfVK4sVR/Xy99RDjLfTx0G0URq6gaiUq9RoFJTBRc4
	O3atmDtDI1i7mlJUovEHoF9fJIiqyNqCCjVUp2t5OZ4nsQisE4xXE5jMnYLzoH/u
	fCOLrmNKf+zZgi+T6qLxE7hz6ZHF11ZlD9NqHOeL+R1VqxYzESdsrRCSvEIDWCQo
	iy9xII98i2gzOUxROEcZ+g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797006206; x=
	1797009806; bh=fwi3hi1PW85JJAruiuJoDqN1CXMxCQkdUBiF/cVS3a4=; b=D
	K28Qr5IOkin59a98m5sCEKmZAB/+KxWhbKrm3njmSRYFD4t5o9G0zqlntU5a6aNx
	v5rct48IXrsS5rj/7DGhr8Satw5G3uIAPozBpvRaM1IM1yLUoCIA8K+nJxNBVAyU
	fX09oXlh1ScQXCQBsNmLBz+IAiZzgyBXK1xB8A1H8aKHFwWdtzoIncflew9sxiPu
	EkeLCQuLpsvk0HJqyxulq1jpCCYiXKsIrzsMUra/1w9TaY/GWe1jualNJAZYNOWO
	iq5n08m2KwldyZEX4Jj/rC3MK0hOyt0SUO7fu3kVkQ2dC+Kq7TpGIUqzFv0OovbV
	FvUjNcfkRIIg4zn7T8rTw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797006206; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWJsb2NrQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:i3KeySAVxuCxhJ79Kd9E7gH7dZWiaHuMvdL5HGfUd28vq85
	v4ahnwoFF20EjlgIn6cbxl3FCDDsRbi8LBoV/kYN275POUkv2O/KCEs6shBpWa5o
	HLAue87h7yL+KQcXgRG+9VjbP9/jPollpQ0FXhaJYaSylm4BrA205bHcZMpLiPLp
	A2aejf8Pm93NUVuqWymiobxZu/EPmPHn/wQ3Bl+KI+xgqmo68DSu+t0Iv/tHhaj9
	1IodZMO1Kfk4nO3qdR4kdx0OkG5+K9C3SgxaxsPK7SkLwTan0ivBe27DN0UmO9ib
	0zJEIT81b2L8VirMK9UNVZpSDWGFfevftYyhCXQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:9PnyGgjwGftm0NeNxT33l8C+p+7imvXk7lUjgM3EN8Q=:K9biPXc1hTmL7jKDmJFD5DwN6BVkZvEyPfJEu/p65Vc=;
X-ME-Sender: <xms:fSMca0MsXkM9Ay596PcgMv3wX4HQEa0Vl8X3q_YxZKVKUDGUV24p6w>
    <xme:fSMca1zeLw4EJkSF_nU-M4dBdk86NO16_eqijxxgPb-HL3neOsyAiG1QXXEhMlhNW
    F02QS9snuZ826Ig6Yf35gwZnjgzH2_gQv2x4aYB5dtURRN7-3EVzyVS>
X-ME-Proxy-Cause: dmFkZTFuAwdgVpaKTU38PP559x2QoAQeBE8fbMZC984H4qOidRbc/ipk9CIGRD63ESx4j9
    Z7qEbYDNaDVO9qnwJyjXYdaCljbRIFT0fGqWuuIimIsj4P5FI/u8gkG9uQnndOfWJ7J126
    W4kHBKOrtPudR7dLB8OG8dqyvI1Wke7u6rUVdehLE+GZs1f2pcY2FfcZXdZG7p1qbdJI2s
    PqVlEqfmfTQmqkGtUy13m8buB7awNQmNeYB0ZMgfw4fOwJh14zbcUHXna7e83UX9mVMGYm
    9l8DkKRlvK8sO+Lrdat0SvKB9ZJKGB42u7cOPkQIb7vU8z04xD6X8Zg+ezU3ExCStBoNjO
    VeMQjpNbqkCYTwoJ70ksbah3ndbTD/PmALAYFTIECgG9ateMLxAPtQ0n5pP8DYSLQl1zxN
    kIBJurz8pgG8iPqN2NEyjBfw4t0hmMiT20/ryPKv0JpE6xn3e3PCNJTNNQwJml9QLvtEQW
    GEDp6RNPOesfIn+u0CHNTuavLkeRJr3KmUakY9D/HgJkZuXLVN/4VKDw2ffJh+pYo7VBbX
    4OLy47RODPGTokR7dHA/x970F4BjAzUQJI8NDVOwcyOdh3q1Gs5Pue4P8OIqx+Vzu5Qxzl
    xYqhE8m5QYDTz5z8K62sQkbNz9vvV63eAVZjAmk85XQMYQCDK8skHFgY1MYA
X-ME-Proxy: <xmx:fSMca9ye4wpTFEgdAbfjO-Hdl-IvUOeaS1YvBWWpaZkKaGrt1suipw>
    <xmx:fSMca_hPQl25uVxSEVyG6v72ydvRBV9jla74r5ZFqsLh5Wu9EqgvQw>
    <xmx:fSMca5m4-PwCLw3hyCLdKPs8u6Jqwq_flP4nutLiy--uj59yr5cRDQ>
    <xmx:fSMca1h9e5XvDFhIMeBqs3YS2imIz-Y5Y9RQZilXx-Oy5FhYXxU60A>
    <xmx:fSMca5lSDLl5RHljyM_7p-k1WDk-D99qmA1vzAOzi3984p5Ilr0IOQi3>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id CEFFDB6006E; Fri, 11 Dec 2026 11:23:25 -0500 (EST)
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
X-ThreadId: A6NM61NuJPDN
Date: Fri, 11 Dec 2026 11:23:05 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Bin Luo" <luob87709@gmail.com>
Cc: "Jens Axboe" <axboe@kernel.dk>, "Ming Lei" <ming.lei@redhat.com>,
 linux-block@vger.kernel.org, nbd@other.debian.org,
 linux-kernel@vger.kernel.org
Message-Id: <179695501233.2414.7350918264471905386@bacik.io>
In-Reply-To: <20261210074922.526-1-luob87709@gmail.com>
References: <20261210074922.526-1-luob87709@gmail.com>
Subject: Re: [PATCH] nbd: serialize nbd_start_device() across config_lock unlock
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 10, 2026 at 03:49:22PM +0800, Bin Luo via B4 Relay wrote:
> +	if (num_connections > 1 &&
> +	    !(config->flags & NBD_FLAG_CAN_MULTI_CONN)) {
> +		dev_err(disk_to_dev(nbd->disk),
> +			"server does not support multiple connections per device.\n");
> +		return -EINVAL;
>  	}

You don't need this second check.  NBD_SET_FLAGS works on a running device
too, so it can clear the flag right after the start and we're in the same
spot.  Drop it, and leave the first dev_err() the way it was.

The rest looks good to me.  Thanks,

Josef
