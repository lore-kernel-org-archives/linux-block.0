Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984233;
	b=jhF7nevcoHxPFaYCwEZNdfEwwgxhGFlwJ8VANA+eFbqNWghXWrLcpYOrbImkiNZWvTOX
	 g2raFeIixrc1JDH5VOz3RgPCco06qrzMb1E6+VcCjq9nYcw27OaiWi/Qlo1tlhIIoPb3I
	 QLdC3UhNbHwsZ/l9Aq/1ven5O9QbDb/oEeaUW0C84yYKUd/HJbvPO1lmE2Ig/v39QhPgj
	 V6LnhgJeFOJlEnqYD8cYFz4oCiCQMocpmHckqgVkRciSaXXfd88xk63elXJUVr80DMQmG
	 7UNd7Sj5k6pU1IVxf5iWDPf9VdhAyFFv7xMJ3qXhAPLJn/k+ZPzJCWGZECXlez85wmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984233;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=7ixlv9sny03TJI/1zDzTKl5QrkzCr8GibyUcFVWiEJc=;
	b=pW9jCUwxK5kLFkiP4hLvNbAE3UszrJYpylFg6u0JWBkx60MsazV7yvR9EHADlZ2eVhtU
	 vngHw708egDX/f+L9kLyhm38D7wwNdAHvqsULrmKQh9bgcmwvxiYC78e5PiHKlR5ReSZk
	 SJL/o1SfS4McBcyYnecOgSaAvbzGqk5La5qtKiqRWaLLLPFo9DgBHAQ2xsXz4YL4r8xPV
	 QgbP6vkfHylakMdGA9WtQjmZgO/SK6LZJwPsECWkWfy13jg+/2Mve55BLZz9TXM6o4M+D
	 zT0w/VzLMqrwEPwJUTR3bics0aSK5taHlifTHHlIy8QCpPtz4IN2IBnMTedhlau8vLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=nOfWNLAJ;
	arc=none smtp.remote-ip=109.224.244.28
Received: from mail-24428.protonmail.ch (mail-24428.protonmail.ch [109.224.244.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B136360A2608
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 10:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B136360A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=nOfWNLAJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796984228; x=1797243428;
	bh=7ixlv9sny03TJI/1zDzTKl5QrkzCr8GibyUcFVWiEJc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=nOfWNLAJ/XdToZgM02+O0oEavgJkD42JfU1qC4ODw9vqK3HQNO5Yno4LrPangb/l9
	 L1G/tkDWYLlL4Mtv83C42YY0eNAjx2mTxOIGtux+6Pxxg4iuYjimZSHxVPIXXNa2yo
	 OIm7a4PFonwlFPple6tmUto4OqmRUz/dAn2GE/X+0J45f8lDTWoA2N6MkgjFeI1IcN
	 0j+hwhycGcqh8KFq+HFby05QCoF0DU5j0MN8B/u8jmyKWl+ZAjKowI3yAnU+MHxF2M
	 iTyZTZKEr8BKyxTDiQCsMucNvPo7d4XJhOdDzBxPFbFHomFnBA4KTcRV5zKOxSuEXn
	 sMAgg6YYdCuaQ==
Date: Fri, 11 Dec 2026 09:47:02 +0000
To: =?utf-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Jens Axboe <axboe@kernel.dk>, Jiri Kosina <jikos@kernel.org>, xen-devel@lists.xenproject.org, linux-block@vger.kernel.org
Subject: Re: [RFC PATCH 1/2] xen-blkback: make the halted-ring wait freezable
Message-ID: <179698241464.1622666.104092949738764528@proton.me>
In-Reply-To: <axu6PdEqHoXHDX8a@Mac.lan>
References: <179697602708.1478284.7239849330416841768@proton.me> <179697602708.1478284.8174483922264450108@proton.me> <axu6PdEqHoXHDX8a@Mac.lan>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 83d31fe5825efa345fb3380edb222bb22767eaa6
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

On Fri, Dec 11, 2026 at 09:54:21AM +0100, Roger Pau Monn=C3=A9 wrote:
> I got no cover letter I'm afraid.  Regardless, I don't think we can
> take a patch without a SoB.

My mail provider keeps holding the cover letter back, sorry. Its main
point is the one you raise: I'm an anonymous reporter and can't give a
Signed-off-by, since the kernel needs a known identity. If the patches
look useful to someone, please take them over under your own name.

On bare metal with 80 idle rings, patch 2 cut wakeups per ring thread
from 9.6 to 0.02 per second, plus one 100 ms resize poll for the whole
backend. The full cover letter, with the tests and what wasn't tested,
is here:
https://github.com/faycalbaklouti/qubes-os-performance-review/blob/4dadb15b=
9baa/patches/platform-linux-xen-blkback-series-v3-0of2-cover-letter.txt

This mail was written with an AI coding assistant.

