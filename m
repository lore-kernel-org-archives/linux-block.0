Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392637;
	b=q2uDUVqIccTH1ZuFnTGF58oe6LoRSd6jrGmYUfbCMF/Sr0tDcb3xlOwkh52meIF1zLQ4
	 RH6OEns0ZrmpjhAPht2Sflube9A/hHnFy3lHyYoM61nWM8DzGMKVy720WnoviwF0T7eTi
	 WtWF/17MPhMSQC7HWmvjTK2gJ12TLo+Y7LTsnU6mQwY/ihx844SyTbmmaxzvuikW11G3N
	 saQU06iEHhhxw9VlHzpD+/gKZfTkyBC7CneTfhKUwJNRohF/3tDWGso9+JSK5utfLDPtb
	 H4gLkGtf19vw56gGA614+wcB6ckyY5/gm8FbnbXCc6fl29XopxgvOI/zrhUoFm9T4dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392637;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=Hjz0bHc9Jo6nADWbfZ4WJTL9wuxTdDPZwe0zsxKJUgE=;
	b=UA7tH5zdpw3hHYBAdg247Iy1HS2BMmnfO7/QbL1K4tluxZEIHlQdREwzoF4MhVRvJ43G
	 NP6AM8xz1qoa0Wk+9knqnLVURNoHiDL8TH+f9Kx+s0gv1uVm1SoWZKJV+PMUWYXUMj2ZG
	 vaXhJYWjU2HzwGQ9TZvbGpeQ/d3gbjB+pDIqVb9UTqX5C6012lzzdny5KiNkKScVgmeYr
	 mQH2JnQMAsJQIR27MCCUQTciUmwQRtkBD8iZY68EcgjO5Z4GQyJ/21Ru4iVgtUkSXq+lT
	 gaGaB5KpfMY6Ku0+80bkdJwIXuOpDTihofR08xXrlW3f7ukz2AMv/1qrHmIpcVWFaJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6gyxcjU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 561E5606A330;
	Fri,  4 Dec 2026 13:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6gyxcjU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B225E1F000CE;
	Fri,  4 Dec 2026 13:57:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796392637;
	bh=Hjz0bHc9Jo6nADWbfZ4WJTL9wuxTdDPZwe0zsxKJUgE=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=M6gyxcjUd3mdv6ziiTfUe0qEC9hqwBVqu6ClRbEy9y0m5yL61JH+H86b+psFG3BgD
	 piVJ6Mu06ZxKjsqFG2PB1DumsbO+3ris4k45R3lAlVn4RiLnwta1qzmhbLwNHbaqRi
	 j9fcnVpR9Y4Cfy4MTyQ2lST6OCvYhcJxNaV6TDhxS0E0DdRi/jz3kppqlxnMYHWoha
	 enQaEClXeWesleQOGlesdDgDc4uCNvlGBVWC6IFf1GO7IpaRxVCxAy46zikeIg/UQ/
	 sWcD/Y7CHExykR6EPYi9PrY74cc1rVVEMppqY4r2Dn8+d+sUkIuH3O6Wkm1XC/rc/n
	 ztxiYczxyH54g==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Vitaly Wool <vitaly.wool@konsulko.se>, Jens Axboe <axboe@kernel.dk>
Cc: Boqun Feng <boqun@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, Gary Guo
 <gary@garyguo.net>, =?utf-8?Q?Bj=C3=B6rn?= Roy Baron
 <bjorn3_gh@protonmail.com>, Benno
 Lossin <lossin@kernel.org>, Alice
 Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, Danilo
 Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, Onur =?utf-8?Q?=C3=96zkan?= <work@onurozkan.dev>,
 Lorenzo Stoakes
 <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 linux-block@vger.kernel.org, rust-for-linux@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, Igor Belousov
 <igor.b@beldev.am>, Vitaly
 Wool <vitaly.wool@konsulko.se>
Subject: Re: [PATCH v3 2/3] block: rust: add `discard_granularity` option to
 `GenDiskBuilder`
In-Reply-To: <20261204114322.243697-1-vitaly.wool@konsulko.se>
References: <FHA1L3XkvQpys1jd3WBYnIx90PNsNAh2SZg5MiiQpj31c5Agu7964PMowq_wrj8ztMcjmpv5E2VYjsx_RK-XVA==@protonmail.internalid>
 <20261204114322.243697-1-vitaly.wool@konsulko.se>
Date: Fri, 04 Dec 2026 14:57:07 +0100
Message-ID: <87tskt5eto.fsf@t14s.mail-host-address-is-not-set>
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

> From: Igor Belousov <igor.b@beldev.am>
>
> Allow Rust block drivers to set the discard granularity of their disks.
> It defaults to the physical block size, which is too small for drivers
> that can only deallocate larger units: the block layer splits discards
> larger than the maximum discard size at multiples of the granularity,
> so with a granularity smaller than the driver's unit, a split can fall
> in the middle of a unit that neither part then covers in full.
>
> Signed-off-by: Igor Belousov <igor.b@beldev.am>
> Signed-off-by: Vitaly Wool <vitaly.wool@konsulko.se>

Seems I got it anyway, it is just missing the In-reply-to header or something.

