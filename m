Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.30.211.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195860;
	b=k9hv0iWmoThlaqYMiwdmgW4bmdAJPtzjqH+I5VxezImuJeBwGarKfRYJYUETMDQvj8J0
	 KpA1R2BmkMB39gMD6VB47i30Woh0Bby/G4YbaHG25iz+y/jfEhNsUlbTG0+yb+zLThsWP
	 nNrmDv2FPEgckh9xAi8HIZWSNuh/FHcRB1XgTye/m9iOEd1AwFCfSZNEpQxtzzOZ0Y8qK
	 47Tjs7j90vSNGDXstM5YZx7iXS2TvxaLyiWcAecCiNS6joucXHfDLj08UKq3HQgJ+vZjS
	 MbNoADXIz9lJ/chDMjgFq72CW027RaYhrlcrJM/zJj1tQGBrtTQ0Enx9lgx9SPaVzFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195860;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-HalOne-ID:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NqXMhnZ0NuY2LLhBduGmkc6X0/KhR/d6RyEzTwzki7k=;
	b=Or4eS/bHAr/mkDh1C8cL0qt1s3aWu4jmFJzOiGpZC+eWzeI0vPQ3WfBOq4LmHVwnkK/D
	 hfAEaKooYoMNzYeyUYJ7ibMP0NULfpGBlXH4Nv4Yck9hGyzgi8ba5JaQbT4NDsbky4jYo
	 +ULgVtXNc8kmbkdUqaKkAj9nmCr5xP60ujTpaO5sP2a/aNZBQusnhYcqjhQoSwjskItD3
	 vPD8eytJ3HibQ0di3Fdp/Z5wrG3NqIUGmGb6nBq2O2e6Ejp5ADf0LOW5oqpmkHb4s8bVC
	 t3PazQyynjpkl750zaKrWzlYpG0VtvijCBMcKx3ktWZWf+od4fsfEDMzlfJJCwMuaXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=konsulko.se;
	spf=none smtp.mailfrom=konsulko.se;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=HMWCaLLh;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=nGYn+knj;
	arc=none smtp.remote-ip=46.30.211.244
Received: from mailrelay-egress5.pub.mailoutpod3-cph3.one.com (mailrelay-egress5.pub.mailoutpod3-cph3.one.com [46.30.211.244])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 347DE606A325
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 07:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 347DE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=konsulko.se
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=konsulko.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=HMWCaLLh;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=nGYn+knj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796195850; x=1796800650;
	d=konsulko.se; s=rsa2;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:
	 from;
	bh=NqXMhnZ0NuY2LLhBduGmkc6X0/KhR/d6RyEzTwzki7k=;
	b=HMWCaLLhfCUJO9fSO4N9pRubJIpsBFeTc4UCCK2FZP2kbjA1yM5N29tzKG9PHPi6TvgyLoVQKBekk
	 Oue5WwXmLPRTHd80mAbidHNFFIpw/YCJePE7RclK5S1nxJtbAwZ2gnwSWS2uQ6UHgbkgIoSYGPNwup
	 pIM8WqlmHQK1qCsPorEfKhaAqffAtp5rWs8tI/z3TIKycv311NuJJQUzwWb4bMr/aHaJkl0GoEm9Rd
	 LkWbJvBSsfObFgXamcmf47tsNewYKpAyNcI/zdEcLIOoDll9ctw/Z0eSr0u5cbqnZw7An+uemNWXlm
	 sFAkUap3MBodPORDf2Y0LwR/+A0jAKQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796195850; x=1796800650;
	d=konsulko.se; s=ed2;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:
	 from;
	bh=NqXMhnZ0NuY2LLhBduGmkc6X0/KhR/d6RyEzTwzki7k=;
	b=nGYn+knjutv5KUQoyZdpZH+GzHc1sjk3ogBP7c1STyNSMxISVPZf6qb4SKymclRxDMQ0ZnVQFrQZH
	 F04CeutDw==
X-HalOne-ID: 6c01c2e8-ee20-11f1-9975-23805aedcc77
Received: from vitaly-vul-HP-EliteBook.. (m90-129-126-215.cust.tele2.se [90.129.126.215])
	by mailrelay4.pub.mailoutpod3-cph3.one.com (Halon) with ESMTPSA
	id 6c01c2e8-ee20-11f1-9975-23805aedcc77;
	Wed, 02 Dec 2026 07:17:29 +0000 (UTC)
From: Vitaly Wool <vitaly.wool@konsulko.se>
To: Jens Axboe <axboe@kernel.dk>,
	Andreas Hindborg <a.hindborg@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	linux-mm@kvack.org,
	Vitaly Wool <vitaly.wool@konsulko.se>
Subject: [PATCH v2 0/2] rust: block: add rbrd, a RAM backed block driver
Date: Wed,  2 Dec 2026 08:17:21 +0100
Message-ID: <20261202071723.120957-1-vitaly.wool@konsulko.se>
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

This series adds rbrd, a RAM backed block driver written in Rust that
works like brd, together with the Rust page abstraction it needs:

1) a `Guarded` page kind: a reference counted page whose data is only
   accessed under a bit spinlock in `page->private`. A guard gives
   access to the page data as a byte slice while the lock is held, and
   `try_get_raw()` takes a speculative reference for lock-free lookups;
2) the driver itself, configured through configfs like rnull. Its pages
   are kept in a flat array of atomic page pointers, so finding, adding
   or removing a page takes no lock.

Unlike brd, rbrd never lets a read and a write copy the same page at
the same time: each copy holds the page's bit spinlock. brd allows
this race, so a read that overlaps a write can return a torn mix of
old and new data. In Rust the race would also be undefined behaviour.

This guarantee costs very littlei now. Under parallel load rbrd matches
brd: with 16 or more threads, writes run at 98-100% of brd's rate, and
64k I/O runs at 99-103% (O_DIRECT, 1 GiB device, 24 vCPU KVM guest on
a Xeon host pinned to one NUMA node, both drivers on the same kernel,
median of 3 boots, kIOPS):

  test                   brd    rbrd   rbrd/brd
  write 4k, 16 threads  5572    5468     98%
  write 4k, 48 threads  5444    5333     98%
  randwrite 4k, 24 thr  5797    5789    100%
  randwrite 4k, 48 thr  5727    5735    100%
  read 64k, 24 threads   264     270    102%
  read 64k, 48 threads   262     266    102%
  write 64k, 24 threads  258     259    101%
  randwrite 64k, 24 thr  263     270    103%

rbrd was stress tested with data verification on 4k and 512-byte
block devices while a third device was created, used and removed in a
loop, on a normal kernel and on a KASAN, lockdep and kmemleak build:
no errors, no leaks and a clean dmesg. The Rust doctests, including
the new `alloc_guarded()` example, pass.

Changes since v1:
- Rebased onto rnull-v7.4-rc2, which provides bio segment iteration
  and request accessors.
- The per-page locking is replaced by a new `Guarded` page kind:
  a reference counted page whose data is only accessed under a bit
  spinlock in `page->private`. A `Page<Guarded>` only dereferences to
  `Page<Base>`, so safe code cannot reach its data in other ways.
  The lock guard exposes the page data as `&[u8]` / `&mut [u8]`.
- rbrd copies with the `Segment` read/write API, reads unwritten
  sectors from a zeroed page and allocates zeroed pages with
  `Page::alloc_guarded()`.

The series is based on rnull-v7.4-rc2 from Andreas' tree [1].

Igor Belousov (1):
  rust: page: add guarded pages

Vitaly Wool (1):
  rust: block: add rbrd, a RAM backed block driver

 MAINTAINERS                    |   1 +
 drivers/block/Kconfig          |   1 +
 drivers/block/Makefile         |   1 +
 drivers/block/rbrd/Kconfig     |  17 ++
 drivers/block/rbrd/Makefile    |   2 +
 drivers/block/rbrd/configfs.rs | 192 +++++++++++++
 drivers/block/rbrd/rbrd.rs     | 473 +++++++++++++++++++++++++++++++++
 rust/helpers/bit_spinlock.c    |  13 +
 rust/helpers/helpers.c         |   1 +
 rust/helpers/page.c            |   5 +
 rust/kernel/page.rs            | 235 ++++++++++++++++
 11 files changed, 941 insertions(+)
 create mode 100644 drivers/block/rbrd/Kconfig
 create mode 100644 drivers/block/rbrd/Makefile
 create mode 100644 drivers/block/rbrd/configfs.rs
 create mode 100644 drivers/block/rbrd/rbrd.rs
 create mode 100644 rust/helpers/bit_spinlock.c


base-commit: 9c0fceca4feed5f1056f55abe9c7c70731402776
--
2.39.5
[1] https://github.com/metaspace/linux

