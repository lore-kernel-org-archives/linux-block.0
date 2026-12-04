Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393081;
	b=nZToqiP0h+KdGBGqGMda2v4N0AkiFSWBUSIwKCSUnKRXlw8FSGUboKf2mt+Yqvy6IDO1
	 /eZ2RTFGdT/6ukhEDP7KqJ8w6ifdn9hIBXsvRFkP9euryX5p9DIKlsQhdIr4SwBvF5dmd
	 Wpse8DYuac8gFX4skpanFc6dtXjRRoozN96zmThlTySAHg4f7LRzY1BA2CUGV5keDQmlx
	 onLSOApMyyL9YrvXMa9FEb76OB0hlUjP/DSxNcj+Axor/sBEYpxFL0knOPWrZBHCvZDHg
	 lOKSqonZffpZPybMCw3JUH/ceqd93KoUemeXZnjgwAoE0ZETtqPkUDfVihu4MFotfvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393081;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=GMqGhPCM4EhBgT2+FcvdlyKuxjyNO2ZcFc3+yYHFrgU=;
	b=BZcO0JJQoqhRtmOCc93qiROosmPpCMHdFXTlbINenNNzHrmuOXwAOH5iFriGYvmPa6AB
	 YuVyHUP+7kKJ3lMHrlRB+PEmMNtn8QOxrsYgMgK1ruKdYVujC52nuLAToSCQKrgrnJ4Pk
	 4rtoXY3CnW9rcIiNIWpLVHX36DgKvCxFPOfClIgpEu2pg3zt56oMS0iXe9185XdQTmVUl
	 pN9ufGwKWSie7N4CxEOpPJ1ln8bSZYijSRVrHG73WqDOAMT/I0g954GHq+7UEuuWkZNjp
	 dxEask2oOfZLyW0B8PFG/cbpfJAv4oPMZOM1UOucmOz3reVcVn/erQukdrOMamIhCdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLhkR9GH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB90F606A334;
	Fri,  4 Dec 2026 14:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLhkR9GH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B7DF1F000CE;
	Fri,  4 Dec 2026 14:04:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796393080;
	bh=GMqGhPCM4EhBgT2+FcvdlyKuxjyNO2ZcFc3+yYHFrgU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=jLhkR9GH8LvPZYySy2h1cIJCA/KW28iCdM6+ydNLdHz2bPSGwOa+w8WOAsSZQBH5L
	 O2KHk4NCiti5flLQFkWSwQ2hPdf9nQICGKkQ0znPJxJ2feevUBgZzmTeJKDRKTzq3t
	 ocxTH4GZHuSHgAG04QZXd+BtL7yS2jz/jnzfGw4H+35SQAQ2AhBOD0ZoVm2JXhcStI
	 n9AxAXZbMehiNf1nY5/xnhTyOFi+cBKy3vuffBFCNUQU/9zMWDHhywsXu74Ssxe6Xy
	 cz4PLgliBslA6w6PlIsuCkJBpBeTe9B2vwPh75MzfoXGYJU1WuvPba3QH8FXLws6sm
	 6IPclcyrKbOww==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Vitaly Wool <vitaly.wool@konsulko.se>
Cc: Boqun Feng <boqun@kernel.org>, Jens Axboe <axboe@kernel.dk>, Miguel
 Ojeda <ojeda@kernel.org>, Gary Guo <gary@garyguo.net>, Bjorn Roy Baron
 <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, Alice
 Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, Danilo
 Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, Onur Ozkan <work@onurozkan.dev>,
 linux-block@vger.kernel.org, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org, Vitaly
 Wool <vitaly.wool@konsulko.se>
Subject: Re: [PATCH] rnull: do not zero past the backing page
In-Reply-To: <20261204104434.234417-1-vitaly.wool@konsulko.se>
References: <sGTKQRb-QRAf07fuubXVdjrXgGYXvjpZnRp_7FPf0yGHtvNVjQR5zRxsJkKgLpwjzrtjENdsZdZHzylAZl2YBQ==@protonmail.internalid>
 <20261204104434.234417-1-vitaly.wool@konsulko.se>
Date: Fri, 04 Dec 2026 15:04:31 +0100
Message-ID: <87o6b15ehc.fsf@t14s.mail-host-address-is-not-set>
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

"Vitaly Wool" <vitaly.wool@konsulko.se> writes:

> When a read hits a backing page that was never written, rnull fills the
> segment with zeroes up to the end of the segment's current page, which
> is a page of the bio, not of the backing store. If the read does not
> start at the beginning of the backing page, the zeroes run on into the
> next backing page, which may hold data, and the read returns zeroes for
> it. For instance, with 512 byte blocks, a direct read of 4K at sector 7
> into a page aligned buffer, where only sector 8 was written, returns
> zeroes for sector 8. Fix this.
>
> Signed-off-by: Vitaly Wool <vitaly.wool@konsulko.se>
> Assisted-By: Claude Opus 5.5 <noreply@anthropic.com>

This patch is targeting a downstream tree.

It does not bother me that you send these to list, but it might be
confusing to others.

Best regards,
Andreas Hindborg


