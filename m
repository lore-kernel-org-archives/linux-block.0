Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.30.211.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232279;
	b=CBo/7jYN0d5E4tCzpHwLWQ4Wj/CMV6BqkcvWHaEyyIpAOB6L8SyPevRJotCYCDaXh7Z2
	 3qn7Qf510hu6GjkFsM62ccrG4fxxFo7EnzsWo3XWacgr7XknDIYFmfT3BbSEI3X3//e9P
	 I6maAU+mr/+9WQ/QXM7g/Y3V2J56xzNtxnqpvsGu6F11VEgSk4/jxqEhrASGiCIahSgxB
	 GjMmHk6trUXyb7farjFfkNSMvSMoVN9PkvUgzXf5I/3Qg+W7O19UsZmg1N0l83nx1h0df
	 xkLL8EMU0dhmBvAeNyh8fyD6CMLmEzIVCzQGKQP1l1Me4Y3m1J7nL0uYEOhqBRExNyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232279;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-HalOne-ID:Received:From:
	 To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=raU2f7Qxu9wnN/w9iLmHiHWoQMo+Xxvkfkzx+1pYcao=;
	b=js6X/F63eDvLlSfgu1ZXZXrNJ0NjGlWb+1kEgWiOrxvOyjxVDWCwTXigZoNXpybZE3cx
	 +AoVzAW/tVIM4x1Pst8QWgyVzRlCfLhUujbaX/aaUGUmZnBmLJAOuyXn28D4A+1yDHX2M
	 qoti6T2gGefExoSxfZcSMTsM0H+PBojp3jclU9vgxnoY2BgzsD5wfqeeXmoeyG8HtRSlD
	 dZ6Og9WqLmRtd5HJ5COWvVJxQp8T3uNdvw8+wzT9Ms9rM5ncaDv9dUMzwp6Wmq83FNRbZ
	 uzAENJ451TvwTUlFp4kob0N5G8ghvlirGS1UQ8EdMJMEWMZdVm+KWrK27TNlE6m3dGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=konsulko.se;
	spf=none smtp.mailfrom=konsulko.se;
	dkim=temperror header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=yWzskG8i;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=1Vt8YY8K;
	arc=none smtp.remote-ip=46.30.211.244
Received: from mailrelay-egress5.pub.mailoutpod3-cph3.one.com (mailrelay-egress5.pub.mailoutpod3-cph3.one.com [46.30.211.244])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9563606A331
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 17:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9563606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=konsulko.se
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=konsulko.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=yWzskG8i;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=1Vt8YY8K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796232270; x=1796837070;
	d=konsulko.se; s=rsa2;
	h=content-transfer-encoding:content-type:mime-version:references:in-reply-to:
	 message-id:date:subject:cc:to:from:from;
	bh=raU2f7Qxu9wnN/w9iLmHiHWoQMo+Xxvkfkzx+1pYcao=;
	b=yWzskG8iul6ZmwyGYlzJbfgo9ztShhJHenF3ijRvRV+P96/CZ/foGQ3tXjNe4t51s3Qp0iYlIVxX0
	 uBDQPvhsOhVOS4SqCH+u5R7e4fxvE+yCUSF0Sa2PS9B14WzmBw0e0LxHwnrmW99psKsyF+uizsohin
	 B94uc0NQ5eJHhg02XSD9wvd9/ROPZPcRn9AR7cHtWgWbkPWUXuhJdOp5X1QfT0MiS/X2ZgBEBtBzIL
	 p6iqTKCN4NImA5Qkk8CBLZzNlTt5FDd8Chn6Zfb725LxQ/GWV1YS2hHINgRx0YI1qlz4EeKTELMnJI
	 dMcef5Xzq0R7r8nMOdCmx8+j2yvX4sw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796232270; x=1796837070;
	d=konsulko.se; s=ed2;
	h=content-transfer-encoding:content-type:mime-version:references:in-reply-to:
	 message-id:date:subject:cc:to:from:from;
	bh=raU2f7Qxu9wnN/w9iLmHiHWoQMo+Xxvkfkzx+1pYcao=;
	b=1Vt8YY8KcjE0aYqKFn2jT2RuMH7iX2x9BbUt/RQMxUqL+mJVNQtuSagzmTAZLgDWQBzCwGSUh4vQT
	 bYuNNvmDg==
X-HalOne-ID: 362da506-ee75-11f1-abf0-2383db88516b
Received: from localhost.localdomain (unknown [2a02:1406:24d:bb7c:2e57:60c3:5c08:1e37])
	by mailrelay1.pub.mailoutpod2-cph3.one.com (Halon) with ESMTPSA
	id 362da506-ee75-11f1-abf0-2383db88516b;
	Wed, 02 Dec 2026 17:24:28 +0000 (UTC)
From: Vitaly Wool <vitaly.wool@konsulko.se>
To: Yury Norov <yury.norov@gmail.com>
Cc: Andreas Hindborg <a.hindborg@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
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
Subject: Re: Re: [PATCH 0/2] rnull: support 64K pages
Date: Wed,  2 Dec 2026 18:24:16 +0100
Message-Id: <20261202172416.528430-1-vitaly.wool@konsulko.se>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <axAnotdYZ0ZevLEc@yury>
References: <axAnotdYZ0ZevLEc@yury>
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

> > rnull does not build with 64K pages: NullBlockPage keeps the status of
> > a page's sectors in a single u64, and a static assertion limits pages
> > to 64 sectors, while a 64K page has 128. This also affects other
> > architectures with pages larger than 32K.
> > 
> > Patch 1 adds BitmapArray, a kernel::bitmap type that stores up to a
> > compile-time number of words of bits inline, never allocates and
> > dereferences to Bitmap like BitmapVec. Patch 2 uses it for the status,
> > sized for the sectors of a page, so that a backing page still needs no
> > extra allocation. This also resolves the TODO to use the Rust bitmap.
>
> I'm #3 in the To list, but I didn't receive the 2nd patch. How that?..

Beats me. Both patches and the cover were sent with one command. ;)

Med vänliga hälsningar/Best regards,
Vitaly
