Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934623;
	b=aCWwS/ksnP4zjvEpAKVO2tC5TeVTorBl12sb/p+zSJ9jSxZAU4Z0Vtg0AsdxbuesRfkS
	 p4QoYuGiu3SC+ILr0FNmnjuHkdBsrtPlaKIz6YJb2/yLFeuW7eLkAn0Y65kHyeNSya/dO
	 lcTcHjqcyJ1W5eRIy9Mk2ZEvY6NEMxhtdbZgTLJ+Q87d+shUZzl0A7KH+LxE3wBzp/W/z
	 TQx0p+L5/F+51bY6eRUUcr6XGnyslhP4vzUNJypqOzduWu20AHZcoHmcQx+XDFgdiCC1K
	 q75az9V+kQ3+t3jxSq5EE6eCTKKbhE/55NDPxlPj5Y88clASz7YafQtbTlODEEbnZSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934623;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=+6Jf0EJBDeOKU20zuTS06+PB4mGf6xWhQ43QYkRjVAw=;
	b=GOV6bC3QOzj1TOZB6ILlRa4/Ep+NlTgp+40GRuDSPv6rx/ZLbGXrJ+5kep7Dj8Q3OFe/
	 VdZKlg0FkCJSYKEqsIAmV+5VmKFOq/pvHg1+1yjQ+bGVfVEXzjc4eoIJL/jUWZ9O/r4eh
	 wFL90pOYjetVy4m2/lPMmfmvmuM4wL9Bx0xjOk1gqtKqUBRgJZdM8lvltx5hpyQOQwNvM
	 O3pBpODLJrm9X0v9fRlg44/RB8Bdux3APbjfZNmAn9MhnF6RMDvPx+skh5v/N5alAt2tl
	 2L41CTyx2ux6u9/I2IEf7R4i5IM122l3E7nIlOZZn4A+fWF8Dzo+NHNyAUZZe7lgFYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LG0H16zT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F8F606A327
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 20:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LG0H16zT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A99B1F00936;
	Thu, 10 Dec 2026 20:30:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934623;
	bh=+6Jf0EJBDeOKU20zuTS06+PB4mGf6xWhQ43QYkRjVAw=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=LG0H16zTyDP9tZa2zLpREP308zU8DdMn80q5Crua9rGtps2ZQrrDv5DyfpYXNd3wp
	 J+OeOj9JccVB41t1lt2na1zLpr0XjxgommdFjbu+CJbaoYsEp90vhwmLDzDlQBvLap
	 4Bl+LNu0noR6NdfE3shnFkbrUMtFSpCIY0yAbPHjfvuy9LNGMqFxLKJkBoMCU6LQlN
	 x3/Xw1Mp9UEm/MA5liKzLfd9x66Nb2rF4OSP4DYNgj5vTxq/6rljSuFzaUYTBNEBZy
	 Nq/rIc/hOUO9VrhMiJYTLwVGG+oG+Z4lAP1aN1JUwylGp/NvzoK28jMtBIsgEW/Hem
	 r8IbN1LDJdWiw==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Jens Axboe <axboe@kernel.dk>, Kyungchan Koh <kkc6196@fb.com>, Shaohua Li
 <shli@fb.com>
Cc: linux-block@vger.kernel.org
Subject: Re: [PATCH] null_blk: do not warn when flushing the cache fails
In-Reply-To: <20261210-null_blk-cache-flush-warn-v1-1-db091f3ed799@kernel.org>
References: <20261210-null_blk-cache-flush-warn-v1-1-db091f3ed799@kernel.org>
Date: Thu, 10 Dec 2026 21:01:04 +0100
Message-ID: <87ik10q51b.fsf@t14s.mail-host-address-is-not-set>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Andreas Hindborg <a.hindborg@kernel.org> writes:

> null_handle_flush() flushes the write cache until it is empty, and then
> warns if the cache still holds pages. It also stops flushing when
> null_make_cache_space() fails because a page in the data store cannot
> be allocated. The cache is not empty in that case, so the warning
> triggers.
>
> A failed memory allocation is not a kernel bug, and the flush request
> already fails with an error. The warning only adds a splat to the log,
> and it makes a system with panic_on_warn set panic.
>
> Only warn about a cache that is not empty when flushing succeeded.
>
> Fixes: deb78b419dfd ("nullb: emulate cache")
> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>

This was rendered moot by he recent xarray conversion. Sorry for the
noise.

Best regards,
Andreas Hindborg



