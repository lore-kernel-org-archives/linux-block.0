Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335332;
	b=iFJ14MGBFWAvyl3zUn5IrCxi/uqHRSqCCihi83Nw206oNKIQv+VEH6A7Di5NYJotl0YH
	 LC/wI999oLogWszj+SzJOIpHCqaZR6DX1KSEPWhN1OwtRP4bmyZ593I1sq8mNCQR1/Sgy
	 R88S1kKtPp9BlLXKz8VC+IM7TfoAztZ8HBo1dvhM4QxOMoYOKdaSSVY/d1Oo8qW0gHGo6
	 wf5+sIdq2CjXdWBXSrfdgylXz83gZmLFsHiKAAWtm+UKg+19UAs4mJeAyYPOsKYbXp7n4
	 ZW0/fM3iDKryQovd1r3Fr/gL6Cefz8jMxpnWyjudVdzibb5nERvCLJh5LHyuiwGdRtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335332;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9998Op+ciK4KzNkfg/cHkmiaE6KVNwv+CiIQ7yuk35I=;
	b=qaI57p/8lrZ85Eubr5HraIDUYSh49/OIExojgRK+AIrTaR6pxuYcmQyAm4dE+FNQisPB
	 25j5+yVlJbrbBRBJVh7woyRIiqaSz40BrV1krgAT4NMY+7VvEGtUrZOXmBETxj8gy3fv7
	 S3VAwJJaKbPKucn+wP03Cqc783KgNcSU5DjV1Jilg9UVeNv99mP0VO9N1TmK0wegS4h2o
	 i5idrfBxzC86+F6U62fvPWaL55xrpkf7pK4o/8UrhCKJG60aA1VIyNsVrZRwCqBiGx0o+
	 NKLgBSeNpJrN1TPG4jek1uDr+XpkU2Ahy+xVXL+ZbQ/16Y8Y/aisUGozDyoOFi3nFhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AI7pZ1k1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E20A7606A31F;
	Tue, 15 Dec 2026 11:48:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AI7pZ1k1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9009C1F01565;
	Tue, 15 Dec 2026 11:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335331;
	bh=9998Op+ciK4KzNkfg/cHkmiaE6KVNwv+CiIQ7yuk35I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=AI7pZ1k1PCCMfFaSRi1aabbisEht445WKEbJI0Om0tekJIihKI0S8L6Z+FAm81S0u
	 j5N8rk86kevKLisLzbWqt/uNmWzfVmW55aYt6z00m1B99fWA7idtWCPTfz7dAw98Xq
	 ojui3r0zr0yDS0f/Jj9Eye4o9iQ4xMQyIFGgU2nmosQ2uDzIgL9ipUVIhjqobIHX+F
	 T6wyfIeDlNgm0PmkiqFo8+ggvW0iLZT1RspoOgywiS7N2cNbabCS+thLf+DCcqKCB5
	 w86BVxKg8AwTWVGmyGOvDXCFfaq4fC1kcdGwwsecaU98IuK4gMi6O7QuUIIoNzB69A
	 JoC8LYt6sUGkA==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Tue, 15 Dec 2026 12:22:05 +0100
Subject: [PATCH v24 1/5] rust: alloc: add `KBox::into_non_null`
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
Message-Id: <20261215-unique-ref-v24-1-ceae387e3f20@kernel.org>
References: <20261215-unique-ref-v24-0-ceae387e3f20@kernel.org>
In-Reply-To: <20261215-unique-ref-v24-0-ceae387e3f20@kernel.org>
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
Cc: Philipp Stanner <phasta@kernel.org>, 
 Oliver Mangold <oliver.mangold@pm.me>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 =?utf-8?q?Beno=C3=AEt_du_Garreau?= <benoit@dugarreau.fr>, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, driver-core@lists.linux.dev, 
 linux-block@vger.kernel.org, linux-security-module@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-fsdevel@vger.kernel.org, 
 linux-pm@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-pwm@vger.kernel.org, linux-usb@vger.kernel.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 linux-serial@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1214; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=nnq/EApvqpnDipb7ZMMGHyUc30IDlzBw/XCY2d2nR2I=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrISLq3j7pXw4olR+9J0c4zW90XlsKRcPG7Ub/c
 kgMq7sxALeJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCayEi6gAKCRD6UCkIqsW9
 0OoXD/9m8eIJw0xarg8IRxmo10fwheQpXXQKfUnTWkhBTlDhXRvL5QWGSTWNzRyJsKu4mMsWFpM
 GuPeocyF1H9YWfpInVBAnXv1RmOYaUeUbm8ti88JUoMV2UFhKrTqonat6/zLgjnsco+Jk/Z1sZd
 agg6GDl4H3PtEyUZkC0zWK2qbHeZRZeFcIvkqC/Q8QCMshGP9t/u9nDzIgtEcM4FSvo5h9fXXIZ
 /9+ZliR0DKuBPLLdZhAxyd8KkdePO61CEt/n/T2CBq1wCJTxL5CAnGVCCyuFP8k689gmkeoiOyH
 umCw/KB+1a/W5vbZqCmbRJsmyPceb6I1G2r3LpUzJWn6fEJLntuAMoMQh8C50eyn9UVoRw2ofml
 oC9JAU2eMvzGKxK3wsyRquUvZAL81N5AcJe4O2O6K1ZQyZ59mQn7lCgXkqR4RSMgzjJ1zkfALZX
 X9mkJcy5N4XNW6Gx/Ii5YXbXhanYsWh52TS4cjguOebbW5bH5L+I+wPBtSzdceOgGUYflXBuqZW
 1nusn9oqT0LNdUSATifE8YjbhKsaTH1XQmwwWDW+zqkuQFMUjlalT8rwX8nPZkfLGVkH1RZ1515
 3rX7uYaG2cEqiye00cCZ0NoHFYBksIDejGj5GU73ElYpoWM7tTqTMnHd109M6Gxo2NdQGPY02I+
 DcPFD1DZQUOVZaw==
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


