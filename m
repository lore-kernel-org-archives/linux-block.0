Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798340996;
	b=wi9TliVaoLcy+1k/pGKykIzs2CijW6/JVqLCVe8DcSaJqVDmrG0Gpea/6+yBJbh7oWvl
	 57Ve/n8JMfzIRkKKxdp0CuuC27uzeuCGsTNGKHb3qw4EruKeeB1u30MJE1elLXqO4DuvN
	 GzpkWNTWLYM/lseMztZMw/hbYLK4VDuIJqE3aiR9q/yRejn5Yj2nyAf61jSsJu9kr/uAB
	 OYpk43QeY1Eqq20u0pqnpec7+Sju1cqo52q7DV9f99BsEGxtJbLQA8MGiMIM3fMHA402m
	 HMTFDMJweIRoI8F7KlZsTsGnlo7z9Tr4Aq1Ky/kq63wKOJX3qFX45+2RdX6KeP3A26w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798340996;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=QLAL3y0ojQN0777G0Lj8adhFfUgEDP4ypgou8OHDSwA=;
	b=EyrJOgXlhPsQpdlCcmUgXZMyJpcwEWld7bzfpiV2j7z4zoEbJAuO8OWmP83WYMpqkoAo
	 LBYN2JRJqYh5CjkHV7ApQ/4U0HFOQsXCfTshAn6ONOycVJ0VCGDnbTvUs7lkeFA/5lGbe
	 ft8ThBfnorsEoNvrOqJtIJav4NbWnrU2qnkuu6tPNNieHOtpC4z8QEeN2TYTrQdNDh021
	 6BEAgYOXiT8xPoy2wVeR1NXb0lJ8+8PLsg7IO3ccFxo+CGwxKfUwYHkOdtIm/DoHd+qWb
	 dBu8nUFegbSBPA/KtyGVIRQvtagK49RbYByyOivuR5HJXhnKNI34hMvzScDT+cM9TLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=xevUGmeQ;
	arc=none smtp.remote-ip=109.224.244.120
Received: from mail-244120.protonmail.ch (mail-244120.protonmail.ch [109.224.244.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 020EC606A31A
	for <linux-block@vger.kernel.org>; Sun, 27 Dec 2026 03:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 020EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=xevUGmeQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798340991; x=1798600191;
	bh=QLAL3y0ojQN0777G0Lj8adhFfUgEDP4ypgou8OHDSwA=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=xevUGmeQUI8vID9I/+8Aq1Q2XvxIZ+3Cd/jeQfX276rV8TihfXzJY1R9JojDXk99G
	 +JPCrYGRDwkVbFFL0IEbqy2U2YvgmevJiRReHx4Zsg4XB1tM30csYE80edLMXZwDj3
	 xicpJTniZLP4lj2O3Pm4wesoWEjcTPPVj3Gj9kKhfumK48H20yJ6+onk9gs26a3oYK
	 cCYz9qCsoaKE+KP/1ASKrKEFeVwSLWyMTW64q8N2Y5cxO/vk6JzXSyGYLaG17DLHJ0
	 WJkMPIZHHyJtK5eGcyTssx7BT4HDjKQeVQZ9zmu+QIGrlUsUBZQQWgRKjhZfflUuTA
	 SC4+9nSrPdEhg==
Date: Sun, 27 Dec 2026 03:09:43 +0000
To: Jens Axboe <axboe@kernel.dk>
From: Miroslav Cimerman <mc@raidlab.org>
Cc: Zizhi Wo <wozizhi@huawei.com>, Nilay Shroff <nilay@linux.ibm.com>, Damien Le Moal <dlemoal@kernel.org>, Bart Van Assche <bvanassche@acm.org>, Nilay Vaish <nilayvaish@google.com>, Yingjie Wang <x-professor@outlook.com>, Chung-Wei Lan <zwwe1f@gmail.com>, Niklas Cassel <cassel@kernel.org>, Kyungchan Koh <kkc6196@fb.com>, linux-block@vger.kernel.org
Subject: Re: [PATCH v2] null_blk: don't let overwrites bypass the write cache
Message-ID: <vwm7dJZI3mm_2oF5RJ1UDNNVX0I6PoMeswZio36wmRrsXynqXCmDlS5ixG7AQ0t0pq_SLcBliUPrQI0A0tXiCfCoRKhYo6N3bqjK_J-dGM8=@raidlab.org>
In-Reply-To: <7d250c1a-8a60-4b1a-a7b6-1672cb54d1ae@kernel.dk>
References: <20261226233709.2815886-1-mc@raidlab.org> <7d250c1a-8a60-4b1a-a7b6-1672cb54d1ae@kernel.dk>
Feedback-ID: 232820807:user:proton
X-Pm-Message-ID: 30e4f339d1bcd861da1ed74917a9abcedc78646c
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Jens Axboe <axboe@kernel.dk> wrote:

> I'm going to stop writing these and just start ignoring people
> that repost the same darn thing within hours of posting a previous
> version. Wait 24-48h for chrissakes.

I am sorry, it won't happen again. I just wanted to quickly fix the
Sashiko points.
