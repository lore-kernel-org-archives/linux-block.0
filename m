Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.30.211.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378710;
	b=Qs12/bA4QNYrOkeexcu45AI5jOleQm6ss5xKp2gtCzwhfRhXEonqvSzK3OwluiiNd/+x
	 Vc2PpXW3jBMN/fClOyNoM2/Ynkq928PHLqD2fAxFwNCiVYFF16zAzYXGMUQQQsrglNMq1
	 2JMYvgpww6VyD9V3jRecsbjv2MStn4aS5flkPh67Uj6TPW/m8Q7kvBfrirNAAv8dOuknD
	 Lzh+MNzgv467Mbrj9jL/59Z7b8MJ4CYwXryfTk5SydCVGuS5UbaKQvqDSB04zxBJzbfJW
	 aU4e55eSFQUEqBCzxsd1PxZ724gAnv6QdOFdNAeuY/F7I3aDN4W7yhkJ0kzHyF58GfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378710;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-HalOne-ID:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3njv2UmxERKfKGccFdATqVFLyp6GUWWw6yTxJ9UIYQ8=;
	b=KxGmJui8U/IK2pk6tBwUqXWIs98NlM+cNFllEoi0KJ3jAFD8bjEPEu8s/Suz7sT5Ahmd
	 W61GIEAhWeq6YZPO9Oo75aPdyjAsxYSjdVvdURYb9aCH9ETm56qOaq63tYWeMMcPPiqdy
	 m7JJHkI5aknVGrrMKZMxnXWdsixxByqT97IowSeC9RMtpolJ8jlKXAVGTTevqWEQo7GSw
	 qIMyWTDMOZF7/nOZ5DX+EGtUfxL+IG/mJnjezkPmPnKmeW0RDyTm7IePXFJuNR0KwFYCQ
	 vb6vM9zLwVUdxgTp8IpBUSeg5beAD5jGHPkzwk796/+vMM5E5yukM90udoyfDJ0ZEjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=konsulko.se;
	spf=none smtp.mailfrom=konsulko.se;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b="Fw/95NEc";
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=YH3PxHTZ;
	arc=none smtp.remote-ip=46.30.211.244
Received: from mailrelay-egress5.pub.mailoutpod3-cph3.one.com (mailrelay-egress5.pub.mailoutpod3-cph3.one.com [46.30.211.244])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11382606A32D
	for <linux-block@vger.kernel.org>; Fri,  4 Dec 2026 10:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11382606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=konsulko.se
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=konsulko.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=Fw/95NEc;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=YH3PxHTZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796378700; x=1796983500;
	d=konsulko.se; s=rsa2;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:
	 from;
	bh=3njv2UmxERKfKGccFdATqVFLyp6GUWWw6yTxJ9UIYQ8=;
	b=Fw/95NEcC2URzTe5HDkvLsP7sW4LU1RLWlKoGXQ/Hd7fSxmSBefcs562B+HKnxKmR40hmjPQFJPlN
	 HW0uOPemZQeGWO9+k9qfWOSiLUlv60W+vIHH5W/qZC7pLMkhEcM3R7DvT5sFq0pcnxryWM8lU6O4ky
	 VLGurbgPhDPmCL4QfJnhrXgvAqmPtmU7k4gC34NGad5y2v/3ZoAdfWDdg6oE3qhSRoFdCbsRDhe4CU
	 r5r6JoZ+a35CtK2uxfH0ni7W8Sy1d9SU3B/8S3NmkiaHcyRlfzMm3eiBMVl59XxHExmzzm/J+1E38U
	 ZnmD3WTFrxDvGjNlOOF2Ul3jgRGSkZQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796378700; x=1796983500;
	d=konsulko.se; s=ed2;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:
	 from;
	bh=3njv2UmxERKfKGccFdATqVFLyp6GUWWw6yTxJ9UIYQ8=;
	b=YH3PxHTZLh/UJTG+9cLhrax6gSBOqBkOZbNcEdjABan+enDPpjiexzXFxEJWnbRtVwIPkGvZF76vp
	 1s0eD1MCg==
X-HalOne-ID: 2490591c-efca-11f1-8cbe-bf243b326965
Received: from vitaly-vul-HP-EliteBook.. (m90-129-126-114.cust.tele2.se [90.129.126.114])
	by mailrelay2.pub.mailoutpod3-cph3.one.com (Halon) with ESMTPSA
	id 2490591c-efca-11f1-8cbe-bf243b326965;
	Fri, 04 Dec 2026 10:04:59 +0000 (UTC)
From: Vitaly Wool <vitaly.wool@konsulko.se>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Yury Norov <yury.norov@gmail.com>
Cc: Burak Emir <burak.emir@gmail.com>,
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
	linux-kernel@vger.kernel.org,
	Vitaly Wool <vitaly.wool@konsulko.se>
Subject: [PATCH v2 0/2] rnull: support 64K pages
Date: Fri,  4 Dec 2026 11:04:27 +0100
Message-ID: <20261204100429.228456-1-vitaly.wool@konsulko.se>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

rnull does not build with 64K pages: NullBlockPage keeps the status of
a page's sectors in a single u64, and a static assertion limits pages
to 64 sectors, while a 64K page has 128. This also affects other
architectures with pages larger than 32K.

Patch 1 adds BitArray, a kernel::bitmap type that stores its bits
inline, never allocates and dereferences to Bitmap like BitmapVec. Like
DECLARE_BITMAP() in C, it is declared by its number of bits, with
bit_array!(nbits). Patch 2 uses it for the status, one bit per sector
of a page, so that a backing page still needs no extra allocation. This
also resolves the TODO to use the Rust bitmap.

Changes in v2:
- BitmapArray is renamed to BitArray, and is declared in bits rather
  than words, so users no longer depend on the size of usize.
  bit_array!(nbits) gives the type, and bits_to_longs() is the
  equivalent of BITS_TO_LONGS(). The number of words is still a second
  const parameter, as computing it from the number of bits needs
  generic_const_exprs; new() checks at compile time that the two match.
  The length is now the declared number of bits, so new() takes no
  argument and cannot fail.
- The v1 doc example assumed 64-bit words and failed on 32-bit; the
  examples now behave the same on 32-bit and 64-bit.

Each patch builds without warnings on x86_64. On arm64 with
CONFIG_ARM64_64K_PAGES the series builds without warnings; with patch 1
alone, rnull still fails its existing 64-sector static assertion, which
patch 2 removes. 

The series is based on rnull-v7.4-rc2 from Andreas' tree [1].

Vitaly Wool (2):
  rust: bitmap: add BitArray
  rnull: size the sector status bitmap for any page size

 drivers/block/rnull/disk_storage/page.rs |  44 ++++----
 rust/kernel/bitmap.rs                    | 129 +++++++++++++++++++++++
 2 files changed, 153 insertions(+), 20 deletions(-)


base-commit: 9c0fceca4feed5f1056f55abe9c7c70731402776
-- 
2.39.5

[1] https://github.com/metaspace/linux
