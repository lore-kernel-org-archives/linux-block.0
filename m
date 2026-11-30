Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040929;
	b=sNINNru777iXlAIDq2o3asVW4I7hXNyNTZzMoIumu37UcpQdGTovOECOlq6WExTmfzFZ
	 AoOoeMFPLYpzFOQisbsEcLMMiCyFPcJRSVw73cU8HI+sxfoxRuWJCc3NMMvDRvq7I2HVd
	 7gQWzpeCp9CdDq3Hq9Psq3hfQecqcynjDhDdjsuyDtJ4OR+mv2Sawoxd5b3tMq1b4lHGB
	 f30QHGUkJj3Q5bZtmYCFPZrAMafenldzjATPQZMSdMynQLxuSxumqBAMsfnipwtKKRIG/
	 edf//QFhnhtdKeiN9M5dMmNhmzaFm6OMNwAcPD9vmdhMG+qGLClw5KeGmggRQmQmpWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040929;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=Dtt5uSPE85AGra6EFvQz0NmdDv1hN3tDAn+8k/nRSHo=;
	b=J1A7afVe0G+CXAn42+5JatUwz75WvAwQOkj2HbGVkseWwlWvW1DerGvTrCwVypvGEf0X
	 jwmTw0LvCP28TY2EBlErE6crshF5y5XnxL0NpoL0JQX3boPUB42KXW1jtci5qC8gxG9Ki
	 jJNPfFlfeJJNMXpRLVrS+tk0djr4xldHfLywWLl0SAG3TgcZ6SByaJ8cFXgQHJWjDnwxt
	 m0+xgLBuSien2FbBAwgH/f1tn0vDLvvNsE+kSFeFmgnWS6IiWuKoRGPfussTYU7ddgOMY
	 ptjdL0lMyn1BLaZt3XFvULzqs9mDJT7jtRQMsfOonjRq9xKvEhTsFT4F4WJiSqzb3mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7rXWZn1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BDF9606A330;
	Mon, 30 Nov 2026 12:15:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7rXWZn1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 562B31F00931;
	Mon, 30 Nov 2026 12:15:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796040929;
	bh=Dtt5uSPE85AGra6EFvQz0NmdDv1hN3tDAn+8k/nRSHo=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=E7rXWZn195RYrSainkc/yc9Nl0wVRS0j8qiu1nmmhMAefxrYTjwQ4GLn16HTK5HDn
	 HYK+paEnhdhtMkuB5WDw1CeJuA21aftGk9QyeW6FTjakqQzDoyxq44r8n8mLy0DCJB
	 KIX5DcljKFKwBLCPCBPUl7lBpIEQErNg4hdyrTOmMdRLwZzd5/exPsqB2suBe7plce
	 rTmYbmfavLolvAWmdYUzLHlBFSEgWVqBMMET0S5cIeodx1nmor8IfhmTqUi+KN4AKu
	 9zainN9jBwEGDB7Yb83BuSc4eIuqHNEv2uvz/Mgg6wBLXsyyxd9FiteaLOdOMVF5tI
	 g/7lVK02Bd/8g==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: peder.bergan@gmail.com, Jens Axboe <axboe@kernel.dk>
Cc: Boqun Feng <boqun@kernel.org>, linux-block@vger.kernel.org,
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
 vitaly.wool@konsulko.se
Subject: Re: [PATCH RFC 1/2] block: rnull: stop zero-filling at the backing
 page boundary
In-Reply-To: <20261130-fix-rnull-memory-backed-correctness-v1-1-ff16977610c0@gmail.com>
References: <20261130-fix-rnull-memory-backed-correctness-v1-0-ff16977610c0@gmail.com>
 <xJ5JLevP2pJJVa36Cv1XYUrbhoz6gZgq1C4xMpQSnND8szzV7xNAwby-GFAHC1HlbUTxVv0U5EtFl1jEA1f8Bw==@protonmail.internalid>
 <20261130-fix-rnull-memory-backed-correctness-v1-1-ff16977610c0@gmail.com>
Date: Mon, 30 Nov 2026 12:22:30 +0100
Message-ID: <877bhutvgp.fsf@t14s.mail-host-address-is-not-set>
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

Hi Peder,

"Peder Bergan via B4 Relay" <devnull+peder.bergan.gmail.com@kernel.org>
writes:

> From: Peder Bergan <peder.bergan@gmail.com>
>
> A sector-aligned read can start in an unwritten backing page and
> continue into a resident page within the same bio segment. Filling
> the segment page with zeroes can overwrite the part of the read
> that should have come from the resident page.
>
> Limit zero-filling to the current backing page, then look up the
> next page. Advance the storage position by the sectors copied.

Thanks for the report! This actually identical bug reported (in private)
by Vitaly Wool last week.

I plan to fix this by adding a max length to `Segment::zero_page`. I
think I will also rename the method to `zero_range` or something like
that.

We did extensive testing on bs == PAGE_SIZE and with a fully populated
device. We should add some test vectors for bs != PAGE_SIZE and sparse
populated device.

Best regards,
Andreas Hindborg


