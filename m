Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821100;
	b=ZJmyYPdQu6rz8rOuL6LgIAZO+ktt4xMaOLvH9rfiXlmmpg2TeyKXVAlXaxxPtcC3Qgq2
	 21REdcG0I3vCwnwVeHvUNeBRcdwKIljIed8W83MNsilB34Ihizo/iJrWIsvffn6ABIOaC
	 qgOCUPTX2rEU7SDDkUnE8557hCB6JDPS8sIYLpslK3mFThw9WYa23Jp3c8RmnqaZxHsGx
	 AX2ZKh1wmFUrM0O24w/mWzF1yRSBNf2s6amN1jPlR0Fps+6STYdyQGO9nOKtpWq3QbD/N
	 0xIMBoxCSLJfiJyoZuD/1MocIW4TQ+QGCWGgNxMdYDGJhy/dOrAnYXccYLTjf7RZ6GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821100;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=dc8sb/xOElCtT08S3MyVDgIkDwRReJQGGKhnO2wDfI8=;
	b=BQRkPCN7ESlyA9c3alqAJBB7kIlARs3monq/hyF6xXbYpTbWme9GpwOwE5Vday6aMFoh
	 1RhZoYy1mdBKE5/vLiDNhaAGtfUR61flOCOLO8d4A2bRDClNz0aEaVoG1UCJkUKL4brXV
	 gub68LXd6D3r32EhEp0X1U+CprWFMHD3QazD3y6BdPuPRaU55c0HPJG39nJsaW+DJA0mh
	 ydVsMP3/WBpVjNcZNXItuMkYYFUy1+WDZU18urr6caNrR/zrlUsYDZ6k9ARiUG0eixUjU
	 Qbbs0ItfWBXleFfBOi4eM+j2AODI/q5WIKeqx8GokgF9C8/pj0PypE8WH8ZAw2cfX+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kjw573Sq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36AEE606A31D;
	Wed,  9 Dec 2026 12:58:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kjw573Sq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E27A1F00936;
	Wed,  9 Dec 2026 12:58:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796821099;
	bh=dc8sb/xOElCtT08S3MyVDgIkDwRReJQGGKhnO2wDfI8=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Kjw573SqKpdibNQbYMVzPj6Bl6gfdVIPuoBUZxVZNLwI0QBugFkH3iUvNJClCHN57
	 6wIze547hghVBLVawz1AtkeEHdd0cSNPia96DPi5p8vV3UCibcH8GVY6me+cnFdiez
	 KmcUlIqvT75ghvTBF4o+KWoAhLfJ4ncB0t2+ETiGnplRCb1lcY8i5PjA3KXjqPCpis
	 0f9Bykgf4ObvnXSFsGkUw/f1tzQazMc48JfjRCeILKe3A5h2f2IIPVaZiTUzzCpGfH
	 ph3lNnJmLIIARDCp9fta5XVOeP09mGpf570gbLbZh0WlvkyjZzxZjW6dhHNcFfCEKW
	 GYaqn61wK2Jkg==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Akari Tsuyukusa <akkun11.open@gmail.com>, Boqun Feng <boqun@kernel.org>,
 Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, rust-for-linux@vger.kernel.org, Akari
 Tsuyukusa <akkun11.open@gmail.com>
Subject: Re: [PATCH] rnull: Add license header to Makefile
In-Reply-To: <20261209122150.62736-1-akkun11.open@gmail.com>
References: <QtOr9dFcJTLI6JmzWArD6d5oTm7Le8W06g2Et-U6wiVjHV8ZFB4kqxUrdE3Hsxm1DbHeMwi35JtgVZU2tWt3eQ==@protonmail.internalid>
 <20261209122150.62736-1-akkun11.open@gmail.com>
Date: Wed, 09 Dec 2026 13:58:10 +0100
Message-ID: <87wlpi4nml.fsf@t14s.mail-host-address-is-not-set>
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

"Akari Tsuyukusa" <akkun11.open@gmail.com> writes:

> Commit edd8650691c3 ("rnull: move driver to separate directory") split
> the rnull driver into its own directory, but the license header in the
> Makefile was forgotten, leaving an empty first line.
>
> Add the GPL-2.0 license header inherited from drivers/block/Makefile.
>
> Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>

Looks good to me.

Acked-by: Andreas Hindborg <a.hindborg@kernel.org>

@Jens can you pick this up at some point?

Best regards,
Andreas Hindborg

