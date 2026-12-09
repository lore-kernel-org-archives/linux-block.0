Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830254;
	b=ISQKdxdG36r75pAyudkjlaGZIK5cik1JDY03QeGfkAZeejD484ZDk3FDzfdl4IOw4sDP
	 V8QSDC4PtKR828CYCg9SnURH8Fm3IbWXP+Mx666dOK1Z1jz6xhlyY60Ldivd0EIGGTH5G
	 sIqvdYp7O5keaJWZDYfliM5O1SX3JRYJQIWItm9L0e1uS1KR1bWSrh+61xTYZAK4GLyM7
	 D1g6ZC6a+5eLrpHqUsUiDv1E1YLyBUuie62Xm7H1+vw7uLRFEWx94bopeq3iA1nOstIJm
	 /WuOaPqUJQVNKd07+i7JoGHru3eOQhjF5NEvfBrUYb+VUTPUds71zsyVv/xkYsjn/sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830254;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9998Op+ciK4KzNkfg/cHkmiaE6KVNwv+CiIQ7yuk35I=;
	b=iPNXNBwLLVKDQ7rfwUtrABWaNZF6NHcflC9bxaPqGLaCcp6JaDUQgqTI9TMbwDNxJMcr
	 zTZUfKJkk3/TQVK0n+41Zh2nGB7q/fxAJljT0mgujNr3Bh/GlfedU4fCGTS9eOq5hlxmG
	 5aaZlcgrnU6DqCsFMdzMGN2wUoThdIFezLw7JlT5bp2CfF8DUwUrQ3ZYrVEJHzy/tDOOh
	 f+ORb9gVl1GdKx0n13NzqD/zgWDSgYA81yCObVxLEd7wbpqnX7pIPBxiCsubSZlwSTnZe
	 /ZIEopYHVM8ENgCY+R/YSDU5Z1h1lYk4VucDFxQJjckA2dhs/TbLdYgrHEz2TTabJBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPtE5iBy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5683E606A330;
	Wed,  9 Dec 2026 15:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPtE5iBy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F4EB1F0092B;
	Wed,  9 Dec 2026 15:30:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830253;
	bh=9998Op+ciK4KzNkfg/cHkmiaE6KVNwv+CiIQ7yuk35I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hPtE5iBy4lNiNiNlAdaUlcA/0KT6hpUTwD+uXhWsncxXBuBQzzkY4QDxGm7qSWA6A
	 0fjw8A3Z8JP3MitkF2TZ/5naRySmNyHMWZvwlQgrk4gzO6pKxx7Nsm1RrSQc/SAZ+4
	 gHNxqc/Mul4QbgmrWFeppL7iwITLc78OCuhFh5/F+6Sz3c7tQPsJqmVL+jobzXVLrq
	 eC5TU/dNV1lICZ2LU+CgLWyyODxZjoyULmZWG2SxORJLpVF7NpfKfx7TJe2ltrGwZ4
	 2kWMCaHnTgVzHpsq6NZV4OgETNzO/LkeBfcR+nhQz1gerLhxRhWB0j0OjP5sZZW3u/
	 7/qXfJYirJXCw==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Wed, 09 Dec 2026 16:29:57 +0100
Subject: [PATCH v23 1/5] rust: alloc: add `KBox::into_non_null`
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-unique-ref-v23-1-e0aaf7edc1b5@kernel.org>
References: <20261209-unique-ref-v23-0-e0aaf7edc1b5@kernel.org>
In-Reply-To: <20261209-unique-ref-v23-0-e0aaf7edc1b5@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Uladzislau Rezki <urezki@gmail.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Lyude Paul <lyude@redhat.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Christian Brauner <brauner@kernel.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Dave Ertman <david.m.ertman@intel.com>, Leon Romanovsky <leon@kernel.org>, 
 Paul Moore <paul@paul-moore.com>, Serge Hallyn <sergeh@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Igor Korotin <igor.korotin@linux.dev>, Viresh Kumar <vireshk@kernel.org>, 
 Nishanth Menon <nm@ti.com>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, Ira Weiny <iweiny@kernel.org>, 
 Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Johan Hovold <johan@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Dave Jiang <dave.jiang@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Saeed Mahameed <saeedm@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 Jonathan Cameron <jic23@kernel.org>, 
 Markus Probst <markus.probst@posteo.de>, Ira Weiny <iweiny@kernel.org>
Cc: Philipp Stanner <phasta@kernel.org>, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 driver-core@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-security-module@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-fsdevel@vger.kernel.org, linux-pm@vger.kernel.org, 
 linux-pci@vger.kernel.org, linux-pwm@vger.kernel.org, 
 linux-usb@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, linux-serial@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1214; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=nnq/EApvqpnDipb7ZMMGHyUc30IDlzBw/XCY2d2nR2I=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrGXQSH3DVk1WUoaG9kGP+6bEsz5V7tNvchXKhR
 OR2+J+pv4iJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxl0EgAKCRD6UCkIqsW9
 0BwED/9vv5x+JsZHaOPPET2lwnkXor5spuAYTcZqSLVXfZa7/JWBAef7Z8HgIysNXS/7miPOUsb
 EuEICeyoKKlRtYQJhbvdimTdD43yCleCOIN8EVjQsMTnLRXc8vDjrhD3ALySb9WLvUKCDc6Bwkd
 K9Yymx4z1eKSjBrkqtB57SFwKq09tdeFpruV9lAzocmJry5WNRj1a3sCQsUjm/lSdPJ/UHz/Q0t
 agegNd7MAraUz7S9uzFlZydWQRNs4qr56BEKmSnsyy5rUuQe1sSr7bt/G0Vz/rt2ILCgjpl5Fpe
 kC1fzD+KTAGrEnx2WuDGMBKjuaK6c6ZVtyTvgTLjQ2cttuRr/wW4jSK/jBIZUiWsGOUCuxOxasg
 O5xCk5PpIEYqdVM41R7YmGqeTv6eYUgufYRHTetZLR8oNVQMz8rhTF95VCSU+NzcE/1izD/cPPM
 apjK7AJWFQ+b9urCHX1ZrvBv7yGWKUtEb8dx+Sllh//TQtqyjIgRtRdmRsIppwnzeRW0pzcPZTh
 FePLtqbOol6ioIbOJx93ZpbcOGICxiFVWvUNHjcsSTZgr/9H+G/bD//cpPgIHDO6Aj5WKVZozNc
 s+WKv+ZtnVD/se3TqeY50P5g/7LYLQVTyAE9PVD8+LDZ/AObx+3QHmTpFHAI41lI0uT3ijiEdlS
 yPeyHVUS4sm8pyQ==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

Add a method to consume a `Box<T, A>` and return a `NonNull<T>`. This
is a convenience wrapper around `Self::into_raw` for callers that need
a `NonNull` pointer rather than a raw pointer.

Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Reviewed-by: Gary Guo <gary@garyguo.net>
Acked-by: Danilo Krummrich <dakr@kernel.org>
---
 rust/kernel/alloc/kbox.rs | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/rust/kernel/alloc/kbox.rs b/rust/kernel/alloc/kbox.rs
index 2c929eb1c3d6..7e8ce3b36673 100644
--- a/rust/kernel/alloc/kbox.rs
+++ b/rust/kernel/alloc/kbox.rs
@@ -211,6 +211,15 @@ pub fn leak<'a>(b: Self) -> &'a mut T {
         // which points to an initialized instance of `T`.
         unsafe { &mut *Box::into_raw(b) }
     }
+
+    /// Consumes the `Box<T, A>` and returns a `NonNull<T>`.
+    ///
+    /// Like [`Self::into_raw`], but returns a `NonNull`.
+    #[inline]
+    pub fn into_non_null(b: Self) -> NonNull<T> {
+        // SAFETY: `Box::into_raw` returns a valid pointer.
+        unsafe { NonNull::new_unchecked(Self::into_raw(b)) }
+    }
 }
 
 impl<T, A> Box<MaybeUninit<T>, A>

-- 
2.54.0


