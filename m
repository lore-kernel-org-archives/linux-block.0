Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982027;
	b=GZjk5MqO+wa5J0c22le7vckeCvRm3vfZ9xZbg0xltsjWSH7cP1J7j/1cnBwrjpmouQhb
	 9VaIx+cQv5/p5+0mgs0ZGEy0sJ5RKh+SCxP26ZqJJrPjAQ2JcMXrr+/JWfu3BMvj1HRhV
	 H/0lbcGSODgtyRmGtLJOqQsogJqUevl8Ru/+bqmwQ3TFkX+d8PDeNAlUKb9yHwe7BNWbu
	 G/0pTA9qFQMTPpJsgCBaZ6U8OXY8o+HeLm+IvHFE4DZ7QGMEJ5CUX2kQa6Smk0PStT7iV
	 5WOX+rrCP8Q8oCuMrBJbKpOAS82hk0phdvxyMJyFAaUhlt665SdHmn8ZO1MeHaT0c+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982027;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=gSruy8GMlWdhUFUniyerr2mQBkZtPe0GSCRsl4Y7Nz4=;
	b=wttWsfHzzOywoqdl8JjQB9ahO3Ik1o09/orEWCCD5S4ueR8f09dwN7fogNo+tKWmVjEX
	 T+kfUrDb1W4b7hoQ9YESHRw8RpIaL1cODNM6ngMsTbcp64dwWftJ/XoNp/UNo+FGDuVtV
	 b6SN0b77lMVjdUF60+pnd/bdf5Phh6VmgXn5ZbRKAh7aqBdPvHZZafwFz8MsZOhfEyS2y
	 VOhGK8fMygaQyMeWlZfCVpvlLztlXJ5JYO+xJ2oktlMsvQ7d0448yAb2UMrRC6OsvtI8P
	 6s6lJzewIfl2+MGEONBSajTrBKNgrhoiSQc9qKPdBr7dGhw2BuiC2S0yWINgdzGXZEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d/GxEbDG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C018B606A31D;
	Fri, 11 Dec 2026 09:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d/GxEbDG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7EF21F0092B;
	Fri, 11 Dec 2026 09:40:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796982027;
	bh=gSruy8GMlWdhUFUniyerr2mQBkZtPe0GSCRsl4Y7Nz4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=d/GxEbDGc4VsLDE5HzV30Q5ojpe0NavvBQMqQ7GmeReRJ5c+wHUPJ3SGhzzymkJbN
	 VxIDTlsU0IwX0QQWxVgEfrmHKZB2XVXrpnX7JqOFrZ3uUfErjkmg7rd7rJy9JUzq1h
	 V+bToZ7K0AvtrYOl2DWlDC4n1S95BJbMv1/mUNCzNTVqhiZhfYYpuEgrSaqnmBOtAJ
	 VOhHCoSUkwbbuM3HPic5QSO93bNYTj96EPJtRGpcUOEtO7u7D4NPS1yfQc6EX2BnCK
	 32e38zlyE4p1lQKRy03IXAxO8ownE21qUHDHGqlzgtIKiBrZLYLvv7qC2Q8E0cTJSc
	 2IUNDl8PlF3aw==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Jens Axboe <axboe@kernel.dk>, Miguel Ojeda <ojeda@kernel.org>, Boqun
 Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, =?utf-8?Q?Bj=C3=B6r?=
 =?utf-8?Q?n?= Roy Baron
 <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, Alice Ryhl
 <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, Danilo Krummrich
 <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, Tamir
 Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>,
 Onur =?utf-8?Q?=C3=96zkan?= <work@onurozkan.dev>
Cc: Bart Van Assche <bvanassche@acm.org>, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Subject: Re: [PATCH v2] block: change arg type of
 blk_mq_update_nr_hw_queues() to unsigned
In-Reply-To: <20261210-update-hw-nodes-arg-v2-1-e07646834b0c@kernel.org>
References: <20261210-update-hw-nodes-arg-v2-1-e07646834b0c@kernel.org>
Date: Fri, 11 Dec 2026 10:40:15 +0100
Message-ID: <875wx0p340.fsf@t14s.mail-host-address-is-not-set>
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

> The parameter nr_hw_queues of blk_mq_update_nr_hw_queues() is a signed
> integer, while the field nr_hw_queues of struct blk_mq_tag_set that it
> updates is unsigned. A negative number of hardware queues has no
> meaning.
>
> Change the type of the parameter to unsigned int to match the field.
> Cascade the change to the static functions
> __blk_mq_update_nr_hw_queues() and blk_mq_prealloc_tag_set_tags().
>
> This is a cleanup. It does not change behavior for any practical use
> case. The result is the same for all values up to INT_MAX, and a
> hardware queue count above that is not realistic.
>
> This change is motivated by upcoming changes additions to the Rust block
> layer API. Rust has no implicit conversion between integer types, so a Rust
> wrapper for this function that handles the queue count as u32, the type of
> the field, needs a cast or a range check when the parameter is signed. With
> an unsigned parameter, the value is passed as is.
>
> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>

This one is still relevant on axboe/for-7.5/block and applies cleanly.

Best regards,
Andreas Hindborg

