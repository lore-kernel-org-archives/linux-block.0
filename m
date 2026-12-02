Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.30.211.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234858;
	b=lZ0t26saq9M0+KTEAx5HZgKwrd/zOozLyfFPhV9VTWxrUkHoSk38ICg4vm2jvEbMTEni
	 TYegot7rJ8F6IK+PHVIOKKd2RTbdrMMNK0pzyclquA13Nw6uO27G91TkUNnocUeOidamQ
	 boKHkjAHbjZ57JjWLjdOpqk+bjtFmgl4vb5W3HiPipo9EfZuntXuMB9HJYHac5Ct5YvAB
	 7fZNBatqacIyL7vQfBQkkzqgrp45QnSyJkPnXTnN5xAB/7lzCDpToCZm85sqlP+L2JB09
	 J812nnUssfTXRdzfZmPfBSNSwZJ3ipj1AJjrmWeXJivnvm2P/iWM6FaJrTsi7y+nlrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234858;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-HalOne-ID:Received:From:
	 To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=s6JdsReaKDLp7Z3PQFFAjhDDwEcmmu0H7ORkpWtC8z8=;
	b=y5S0kOgY+a533qYmwIg9FFnk+gW8zKXmRSYkO77zscYD/BQK+kA1yW0S44bqHylkPN80
	 5YyqsEleAUx3xThh9OEb9RTbjcq5O6yXGKLfxMkr+8Ic7tv3lJGpXx9nm9mpB/HwDAxCB
	 JOWezdFYhKi70lweXKAja9MT3grOFZJdnkp/jAE+QESYwSiHdx7Zz6uHrI9HM3/O7VQs+
	 CnVj3H2XCNgMzrqDgDlkPbuNXBHyt9ZUK8loPNbKdNChhOEzDh8ZLhqhgUMmt4PxBYFA5
	 2ZPnqtUufuRmhGFps+34jEuvFgn/QBAAejdSl1nSmHtFDMJHP/x1qMfUeVZcckT7LbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=konsulko.se;
	spf=none smtp.mailfrom=konsulko.se;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=W5i5mLks;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=iWCBr7Ei;
	arc=none smtp.remote-ip=46.30.211.244
Received: from mailrelay-egress5.pub.mailoutpod3-cph3.one.com (mailrelay-egress5.pub.mailoutpod3-cph3.one.com [46.30.211.244])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 183E3606A68F
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 18:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 183E3606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=konsulko.se
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=konsulko.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=W5i5mLks;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=iWCBr7Ei
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796234854; x=1796839654;
	d=konsulko.se; s=rsa2;
	h=content-transfer-encoding:content-type:mime-version:references:in-reply-to:
	 message-id:date:subject:cc:to:from:from;
	bh=s6JdsReaKDLp7Z3PQFFAjhDDwEcmmu0H7ORkpWtC8z8=;
	b=W5i5mLksR/8fQcqyEUFgo4Nqv8UQ0nejrkhI787Xrvv2kTfTgqygpwX98Z6lHdGSFRYhrc/v0oTfH
	 hWZtAscGrhQQEKydqmnXceio49NGF9k8FTmeycYzXOGvg52U/yTgJlO2gqvuo0v5kv/kwdKVENlyeH
	 oO2mI0Uu5OdipSpKjLMja+RdFrrWo6GOOwet4T+0t4UtCZKMrBDgh8ssUGz0b4MvC2aAJUmLbpnd+Y
	 Hky8/K29ASejSieuBeXNnbSQOprLfd6iv5KnNL9jhy1BYBFEn1TklCT8lwmvkADf4vApTtPvMonjan
	 wp4OabCNNDo4JreghBQrZZ2e0/TbPEA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796234854; x=1796839654;
	d=konsulko.se; s=ed2;
	h=content-transfer-encoding:content-type:mime-version:references:in-reply-to:
	 message-id:date:subject:cc:to:from:from;
	bh=s6JdsReaKDLp7Z3PQFFAjhDDwEcmmu0H7ORkpWtC8z8=;
	b=iWCBr7Eiif/k48BUO8l3JNmQVRliWD13p2cmOQ7L8hwICXc3LBZ+aN8itzRMRf4FW3CLkAoMJ1saI
	 V20vM3iAA==
X-HalOne-ID: 3e000450-ee7b-11f1-b0a1-2383db88516b
Received: from localhost.localdomain (c-5eea5fec-74736162.cust.telenor.se [94.234.95.236])
	by mailrelay1.pub.mailoutpod2-cph3.one.com (Halon) with ESMTPSA
	id 3e000450-ee7b-11f1-b0a1-2383db88516b;
	Wed, 02 Dec 2026 18:07:33 +0000 (UTC)
From: Vitaly Wool <vitaly.wool@konsulko.se>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Yury Norov <yury.norov@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>,
	Burak Emir <burak.emir@gmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	linux-block@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: Re: [PATCH 1/2] rnull: support 64K pages
Date: Wed,  2 Dec 2026 19:05:30 +0100
Message-Id: <20261202180530.825141-1-vitaly.wool@konsulko.se>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <axAy76kn7CqAU8vQ@yury>
References: <axAy76kn7CqAU8vQ@yury>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<snip>
> > A `BitmapVec` keeps up to `usize::BITS` bits inline and allocates its
> > storage with `bitmap_zalloc()` beyond that. A bitmap embedded in a
> > structure that is allocated anyway, with a maximum length known at
> > compile time, then needs a second allocation and a pointer to follow,
> > or `unsafe` code that wraps an array with `Bitmap::from_raw()`.
> > 
> > Add `BitmapArray<WORDS>`, an owned bitmap of up to `WORDS` words of
> > bits stored inline, which never allocates and dereferences to `Bitmap`
> > like `BitmapVec`.

> BitmapArray is a tautology. Bitmap is already an "array of bits". So
> unless you're talking about 2d bitmaps, the name is wrong

Well, this is a theological thing in some sense. One may argue that a
bitmap is a _vector_ of bits, so BitmapVec is also a tautology. I would
prefer we didn't go into that rabbit hole.

> > +/// ```
> > +/// use kernel::bitmap::BitmapArray;
> > +///
> > +/// let mut b = BitmapArray::<2>::new(100)?;
> > 
> This is simply wrong. On my 32-bit box this wouldn't work, for sure.
> Check how DECLARE_BITMAP() works in C. It doesn't take the number of
> words. The same holds for every other bitmap function. That's on
> purpose, because one of the main goals of the API is to decouple the
> data structure from machine specifics.

This is a good point indeed, we'll rework this patch to be rid of
machine specifics. With that said, this patch came as a preparation for
the fix to rnull, and as far as I know, rnull doesn't even build for
32-bit ARM.

(We may want to fix that, right @Andreas?)

Med vänliga hälsningar/Best regards,
Vitaly
