Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041153;
	b=jBlaO8qCLyfm+z5LZGX9ixUmGNh3fyyd9cIhHOiQJOpUmWSdmtiiBe2yHDMtXNSQaITm
	 W5OpADfQXiBUaFsomTPRGRgaAneKomPHvcRLBPykgvavc3DroBRmdpQ6E0R47KsoLtLi9
	 BJWGy3iE463JJFWRPqUULNpW4THhHxlAUSODJ1pFQaFkQdJaFAzNMVLkMp1tjivwWXzVI
	 l34Mv6dt+g9RurzHyya8yafUekB5+yZWTvWlUZ5pm75B13qFPufZQlidOsh1RIGXiFxXr
	 NJc0tLkuchFGu6BZB5HctrkId10qNH5WYfNHtL3eUWGoijgKjnO2U0Y5voTeWae9uZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041153;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=SJbEQNDw8OV8JYuK3zWija7kwwba4pZPcjtsQ+Zl7po=;
	b=2NN6ywKj16tbrIlB3uQtd8UEBifhNQdSkORmeGKtc7Tw0sVgwpgCaQJ1ZtiB1mSHivqT
	 QcwgIe/EmdObuqBHP9ox5TRJQe7HGcTfgA+nGqwz6ks8POpTx2LuDvok35yO0FLUVCfvp
	 lJUyR35VONbmyzl0ve827nnzuu5SuakdSzC97ZbwB96M856lnXXi4rN6ObXKNIehvbI+9
	 g5BU8t1pI5SEG3ti7yX0sT1BXm7108WFmcgQKLuY8QWdxs0W343rCywUsZizmcVJRv7Y1
	 9QCKcMGEyuBQdtC6XmQ7+Yb3jF3emoHsyCfOE4/XsK/xchBL2VFZOdudFhAeirRw9ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2I43kmD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF9D606A327;
	Mon, 30 Nov 2026 12:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2I43kmD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D25511F00897;
	Mon, 30 Nov 2026 12:19:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796041153;
	bh=SJbEQNDw8OV8JYuK3zWija7kwwba4pZPcjtsQ+Zl7po=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=A2I43kmDdja2lPvbAJIZkihENqEd6fb72Zn17HvTfm1LPePc/vUcz3v9lXAzhvEvQ
	 ny7ncvV87gRZZ0QvCT6nNSutzOyFNupktRsaeXs20zo5z0b7IJKso7bB3tFJeFGAoW
	 KAnpk92YRCMQA/czqkjXh4nXvc5rzXgySAxl52UBL/Malbt2QQE4A//p+w7vt5dVT7
	 3VreBvcwpdZl1vOfN6wbwB469XdtY5MSs8V8bLkavgm7tpR3tdnHY2WBvCKxW4XR+3
	 pEnHvdIb6WVT5j2yVEIMK0wISLeDHD1yTBU5OAcTuWobRqrF4Ar/1eCtHEqonV7yq3
	 FviwH+Qk4Vp2w==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: peder.bergan@gmail.com, Jens Axboe <axboe@kernel.dk>
Cc: Boqun Feng <boqun@kernel.org>, linux-block@vger.kernel.org,
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC v2 0/2] block: rnull: Fix hole reads and uncached
 discard coverage
In-Reply-To: <20261130-fix-rnull-memory-backed-correctness-v2-0-250755ece813@gmail.com>
References: <f_e360qdKgdE7zFpZt3Por-bXWTYnkqqVuWpKBq7tl390jTLK3PxFTEOk4T22t4ISYr53mAHhXu0KJvru7p1Ag==@protonmail.internalid>
 <20261130-fix-rnull-memory-backed-correctness-v2-0-250755ece813@gmail.com>
Date: Mon, 30 Nov 2026 13:19:04 +0100
Message-ID: <871p82tsuf.fsf@t14s.mail-host-address-is-not-set>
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

"Peder Bergan via B4 Relay" <devnull+peder.bergan.gmail.com@kernel.org>
writes:

> This RFC is based on Andreas Hindborg's rnull-v7.4-rc2 feature
> branch at 9c0fceca4feed.
>
> A read that starts in an unwritten backing page can return zeroes
> for data in the next page. Stop the zero fill at the backing-page
> boundary and look up the next page.
>
> A configfs device can retain its backing storage across a logical
> block size change. Track uncached occupancy in 512-byte sectors so
> partial discards preserve data outside the discarded range and free
> each page when its last occupied sector is discarded.

Please rate limit your re-submission to at least 24 hours.

Best regards,
Andreas Hindborg



