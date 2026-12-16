Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452268;
	b=MCIzHcGsyMcYm5gww0AR9EeZEe4DrwPMDw23e/co1/EqDi2DG6Q1UxJCQm8KsHOKUiVB
	 5mZwpVsOS61o0n0kzgzdIXYIlEYkya/ev0sQZiAUHsKtEaZkSIujz+fJflq61cpSAE8pT
	 w582NE9kBUvvrU9t1ZHM6C8vxhsxnIyNXTv3W1/ttsQnNcu/TfWuo9zy3sGtQli3iOC3L
	 bnOep3ym3Za6kU+iQEWO4nNl7KDEWlke8JUPgjhcKPGtW4Dg0JFmWf2TvElYz2AmHmZhw
	 u1cUUJIT8n8lngOwSPG8kUdDfyvK6HXLv5S0pbxBHmw14fW2OPU0u7/bxgRU9i5npcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452268;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=lQ406t84cmA1X4WmfJoDeO20jVkud1NmvA5nYA8yMHc=;
	b=t29H/BQ4ViAfYguYnyRik3keU4RXIdxo7UJcLa0rhXTz0Cr2RyWmGrLkgkcP04/AQT/n
	 09Ai9AhJTfNXwYTKDHM+FMb6TonIiVqhUGRY8tQ7uhqcyIEsEHSNwI82Uc4LUR7dItj7X
	 G9n9Ymh2SY6gYZeco7RA6MmzESaQefwgnO3vxZLxGtRSAwOdXgOqi7q+B93M4V8XF1i98
	 nRUwvT1yyEZH7jQL5RKMi4r4+f269OxybduLnhfGq8db1m0cUr83vXn/B08qU6WnGaNei
	 26ihjMHAmfCMIjoRauaXVWycKwoyDfRv+1iL60vmTJGVEj4bslQQd95Z80+DQwVnB6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=LGzFIAwM;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="P2mB+ov/";
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40AB8606A33E
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 20:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40AB8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=LGzFIAwM;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=P2mB+ov/
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id C5AA91300189
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 15:17:47 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:17:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797452265;
	 x=1797455865; bh=lQ406t84cmA1X4WmfJoDeO20jVkud1NmvA5nYA8yMHc=; b=
	LGzFIAwM6K/jAbiixotxXykUzSitNhfgLhS+0w7Y16WEg+OGW6YTl8FbJNunlIv2
	sV+qDJPo04XN+CzZkfF2feL+qpYv00zrq81zFhrRjP2MXHe+ZqROt1rKIrdtLLoO
	SJuliLXu20tFEOg6b7s8PnzmU8UTU/w0Fq6pp4uy/K4YxAkPaLk/iduO19e32n/V
	NjNtKoyX4c7W9ct6+wVl8Q+iqa4yiRDusV9b58X6dmGPTF1GourjLVogBtBuaz2b
	elvGmDQtlTd2qbCNeusPjCQ8FUr5LBMiVJMXlXKkiD8/Z9JEeVnurcTwngkrRPXx
	SEs6q4Y+HZ17eQ9q69oZqw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797452265; x=
	1797455865; bh=lQ406t84cmA1X4WmfJoDeO20jVkud1NmvA5nYA8yMHc=; b=P
	2mB+ov/LXFYC0sXZqjG9eBQ0sszTG3QnFoBeGXedWYtFQDvl0iMoJAvvPblgLmJD
	XjHym8j62doQa7VbMXxO1ECsLQY9KDUt8rByC+sGR+fQMhCOP179VzYHkv+VxtXI
	48PZ8nJRm10XI6f0rx6/no774pqspIOzmmKyHExfg5tWyJBK2n3Md+5ReWRIT9r8
	RD0dgpxerZ0VARWxwcSYzYCPSy2JzAaLyPkjIOcuE3bXQ6cDVVk3p3e0KSB826ua
	SZI4MsLPhmwlI6YrDwzTjFkQYg8LGN0YsNnCHE9imyAdtU0nQC2VHudGw9mJj2Lz
	x5Zkz10qnqtpnAT76bxmg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452265; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWJsb2NrQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:ml9RRvJAgE/E8J5pyOiI4QLctDkrWNJGsME4/T4WdiXwC6C
	potIYWiRlGQslbEIIFXhjQ8Y/PrDMfw905bFN2VA4amOwyFDyvp2w7XTFSGP028J
	GU/d5Aht7S4am5RgTsqhugrN7PMi25MXY+UZqQWTdrL+ue8H//Ju9866eXl2PreM
	Yd0nJTewJwrgLh0aKCkb2ZhxsNk9TWhbicoc/JAToBuEZB5Jgh3nl+p9idcvMnR9
	agqh27krSgg7V4uKFXx+bJCI/ztnYpNv+P9JxALqmbvaz9JUMJTSDKXFHG638mWx
	2d5pju+gsfIDf6AF7L1f11NfASBolelDMXqa8Ng==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:+B1n6py57AT/D2r4FFarrUztI2Oojkq/S+yT++l6elM=:ZWZIAH01DOVqdPbkl9IvSXwktwPuRGYnck1HjPC7E7g=;
X-ME-Sender: <xms:6PEia-juEJxiajRGEEEvyztpR8fHrPGijPOT_9O2cv17Szi0udADCA>
    <xme:6PEia538SPPJHlVyuc3fpeObYUP0Tx920XbpWkuWHzU_gfFMt9t6vlPbEBVX98Nnh
    HahBjDqZX8QvV-8lRJg5ffZPcmy59Wvin2ToyPnPzc990zL8c1XvW9P>
X-ME-Proxy-Cause: dmFkZTGLeD7rwT4ulgbDRsDFwPLcL8AzIhWBxLyZDbyXmrOBwOgtz3fl3lyHxo026o4eZR
    TInj4CviyNQjn7tiJ5zDOFgCOkgtietjwjCm44IU7+GAsn2l59VuKn5jCScb0KYrA/6hcN
    SZpg+Dz45AdVSzEI1PZHFdKFVElNG3gNZ5w3jo8IYrM3UqIttEz/MqTUtc4q0RyPZcGSIW
    aJd3X0fsEI6HySH/p8noBqth5a6/9SYFTVZAD00eQ+AjJyqUknAxqeuzNowciFuPIy6bef
    zX/4ZFs8UMlR83JKUoXw4Lw87+2zi482yGN/f9ktuxQU3YIGME2mznnxLfefGPi8vHopBp
    BTVNBIzdnOm8+cJe2LVzvbnw7yGN02uSUiLOaQn8JwOWKIc4LYCCkAMbQuh+Z94YXgM6qn
    yu0UHv9BSlqTebkho1L2Ea5mvhW1UWmtllc0juimZEtUd9SRHNFTmyy8JOQPDU69Iliek6
    ZpQHbPRI1q3l0pPP6UMBpnlmdcakMPWX3HOTnkJng+cnCxeXvOyeFB0mF+2E+5uOeNhpdF
    SDmugyqseEfYoQIuFdKCcMKaVvBYLnHWF/MX8VJQ2KWb3SB4vVpXL4RWww3KMpEmqNS+Tf
    cASpkubvTY8vaUq0ME2ttXP/7I6XTt4Ccg7ci4BAdBXl5bkqTdhP4bDMBQQQ
X-ME-Proxy: <xmx:6PEia-S5n2opbvxvrxr5BKh5Tb1QypEXwMQvOyPJlxQKpV89OkTu4w>
    <xmx:6PEia47ykxdaMx7SRu-NBDHb0O1LeMh5-GJEeDLWUrtrKE9puPyPyQ>
    <xmx:6PEia-yxozEkjch0b-0EJ_AfOY8j3i5j7_vknKZEIiMv2P4uWUWwAw>
    <xmx:6PEiawASaRV-R5vxIFhA4WwU4B0VigwAYXHGtDPGyLD_qf7Rz9P0Yw>
    <xmx:6PEia4o-RnDQ6JAtHqg20NJ-he0cRsF1EeS8CCcz1nV5LJdDf6RE8y_2>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 788E1B6006E; Wed, 16 Dec 2026 15:17:44 -0500 (EST)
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
X-ThreadId: AQXcXJPpgadc
Date: Wed, 16 Dec 2026 15:17:24 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: syzbot+31ecad7f62245b251cc1@syzkaller.appspotmail.com,
 "Brahmajit Das" <bdas@suse.de>, "Jens Axboe" <axboe@kernel.dk>,
 akpm@linux-foundation.org, david@kernel.org, edumazet@google.com,
 jannh@google.com, kartikey406@gmail.com, liam@infradead.org,
 pfalcato@suse.de, shakeel.butt@linux.dev, surenb@google.com,
 vbabka@kernel.org, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, nbd@other.debian.org, syzkaller-bugs@googlegroups.com
Message-Id: <1797350932.b611530326074063@bacik.io>
In-Reply-To: <ayFielH3MWeSmOK1@gremlin>
References: <6b2160e3.7c4039fe.7e963.0177.GAE@google.com>
 <ayFielH3MWeSmOK1@gremlin>
Subject: Re: [syzbot] [nbd?] possible deadlock in hugetlb_vma_lock_read (3)
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Tue, Dec 15, 2026 at 03:55:30PM +0000, Lorenzo Stoakes (ARM) wrote:
> But it says spurious - 'they share a class because reclassification was
> skipped. The class name has no -NBD suffix, so nbd_reclassify_socket() bailed
> out on !sock_allow_reclassification(), i.e. the user-supplied fd was busy at
> that instant.'

Yup, that's NBD, sorry about that.  It's the same thing as syzbot's other
report, and Brahmajit is already fixing it

https://lore.kernel.org/all/20261214084930.204893-1-listout@listout.xyz/

#syz dup: possible deadlock in btrfs_search_slot (4)

Thanks,

Josef
