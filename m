Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335359;
	b=j/gAqRJijyyoaUxdfwwYXl2FpFDykwe99BXCqWDeYVas/371y6pduhxVZUem22XqbVj/
	 AMugN1X32JaeQ4fMLZtK/hS/vqdQjP4adR3zkFT80Rt8GfL6M0f3gwdLUDvkYUgP6wwVJ
	 qdnazuEee/FlehvbksZtSSexbeNyXHHIIUF0EC3OKbObc2lon0DYjV4k/grQB8BV9UP7d
	 +SjnNSP89gmFZCLgOneQxEH4mHuxIx5OMeX+H/fPb3m0wQ5hf6v2nQ9Oc0jzDz8u/RtEG
	 VEDJHzymWtF8lWbZZR5LRuUAHwlxMkjKAFyUCe3jxjlsDwD18zmDaTLrKjWfs2gar2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335359;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mFZ9e+qEf6OhI197R7hbkxRMOYWT5HgRu1aQ4J2V9bY=;
	b=w3qHJIaxrNkzlKiwq8GYEa73IShN0MTi1O5VoYvaIyWG/JLVXSDYi0tN/FuEPAnxLE8G
	 dBD/fqsqo68XzjJNwXGeQfwtSKlGRYRedLKa57x0EquitFRrHiNW+p8HY6OJX6y/jSZ5s
	 U2na6KcSOpYisQeSRtMxiGEFf/PYnBcYYmLwJvO097Nin0Tzm4+Kw9dwKvc9hEa20LjWp
	 P3f20yyZj2mJJ7YJ4iaFI/CmaD7mwd4AS3lgwwtCaCIk8Ju7KAaIAPW8EjBDBjGfcl6AU
	 rXcb3E9WBCoEeNXZhL8ZT8NhZh/+7n0f5jBx0r9X1rjU5vtcufOAAyJfY8xeljw3evw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVQQqjjC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE3E606A31D;
	Tue, 15 Dec 2026 11:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVQQqjjC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C00A01F01569;
	Tue, 15 Dec 2026 11:49:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335358;
	bh=mFZ9e+qEf6OhI197R7hbkxRMOYWT5HgRu1aQ4J2V9bY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=IVQQqjjC6LpxP5ZhuctbvwJJbLc8MRMf3in4pvBlpNWxlfRTRkUvfaAOAGcQKwmPD
	 M74RqD3aybpIR1PThBqHsJY8qkjPD+/F/2dXFrMJShHmJqOF3mLhsgLb0jc5xIPl03
	 1pg1nSadh84I/OnHMj95E5Zn3ct9XnyPK6TUg8eSNjb2lhvRCVLRHYMbSuyhgsZI+f
	 0zBh5XrT4rueSTkZEK0SnfN8+mup1KSrcApYF+XzStw3xQbxMb5b7G656HOUT8B+W8
	 rK1HFgZD5H1wrUc2tUivDz2d5eU/e4Fqww7O6JNqCIcg8REWF2fFHCw5cFmt96MHL2
	 lpdrpw6L+7brg==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Tue, 15 Dec 2026 12:22:07 +0100
Subject: [PATCH v24 3/5] rust: implement `ForeignOwnable` for `Owned`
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
Message-Id: <20261215-unique-ref-v24-3-ceae387e3f20@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3419; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=570AaIkv0xLltdI1eM8w+L74wpkKUZ7NRdM2j5kbvKA=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrISLsWStd/smIld6M7TCMVbNkAagdLK8ma62PC
 i2ynaF7tY2JAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCayEi7AAKCRD6UCkIqsW9
 0B0gEAC5rjolI4QVeG5jCXAXRScCrktzG0SgTiFUUj6GiG1Riz52MPfxA2qB8Ng1X2VfUPqTb2R
 ddegIU01dFmHBw+g5lnZq0FsKjIex2TBpvETpLWIeMwvTdptlERZLNr67nGQYDSVqTczy0IgfiE
 LUt3PFTYsz0dkH8Q5QTwAR3mQ+nMXecWwwIY0l2GX6pRZOsagVx63I271pMEg4vH7NFraSOzg75
 CKsgMU9c0bxv8/ii0sIy9IR11ilRDJFgHYAGWq84ndHfj/gLkWmhtxQk+3HajqQEt1FQjour3cO
 MDO+pHM2evuOqbou+QxfNph8d3Mq/xGRvq7eTdp/sio+uL7IsbDuJK7fALKWFnwnoxxb+LOxKIf
 bIDTFafhGk9x4YT5NQgknzK1mDlwKh3Huecf+36iSFWRZVKDtkB5wuUKiSRKVTEb06alj3c3fpm
 E8V1xvwx4NlnUzR1k7Uvsd0x1lHmKvGL05VfQxamLAMnbFJsK2RhZnQGECBCl5oaGyOAYGpYj27
 fbQcds4cCQ/j1+5LyhDlPg/FGJuvIOIEcSSdjLymHaDyhEmt0C3+vvoY5jID8d5eCjuOnpsKFgM
 nPkDQkH6XiZLHSP0po3w2GRy0CFkqHPVximuN9XVFOz5N/1ZGOG3OnNsRkTEP2sJfAzygzmzuGp
 Rdx/YRrQRNwA2YA==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

Implement `ForeignOwnable` for `Owned<T>`. This allows use of `Owned<T>` in
places such as the `XArray`.

Note that `T` does not need to implement `ForeignOwnable` for `Owned<T>` to
implement `ForeignOwnable`.

Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 rust/kernel/owned.rs | 57 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/rust/kernel/owned.rs b/rust/kernel/owned.rs
index ce36322ee5d2..f20faeabe22d 100644
--- a/rust/kernel/owned.rs
+++ b/rust/kernel/owned.rs
@@ -15,6 +15,8 @@
     ptr::NonNull, //
 };
 
+use kernel::types::ForeignOwnable;
+
 /// Types that specify their own way of performing allocation and destruction. Typically, this trait
 /// is implemented on types from the C side.
 ///
@@ -266,3 +268,58 @@ fn drop(&mut self) {
         unsafe { T::release(self.ptr) };
     }
 }
+
+// SAFETY: We derive the pointer to `T` from a valid `T`, so the returned
+// pointer satisfies the alignment requirements of `T`.
+unsafe impl<T: Ownable> ForeignOwnable for Owned<T> {
+    const FOREIGN_ALIGN: usize = core::mem::align_of::<T>();
+
+    type Borrowed<'a>
+        = &'a T
+    where
+        Self: 'a;
+    type BorrowedMut<'a>
+        = Pin<&'a mut T>
+    where
+        Self: 'a;
+
+    #[inline]
+    fn into_foreign(self) -> *mut kernel::ffi::c_void {
+        Owned::into_raw(self).as_ptr().cast()
+    }
+
+    #[inline]
+    unsafe fn from_foreign(ptr: *mut kernel::ffi::c_void) -> Self {
+        // SAFETY: By function safety contract, `ptr` came from `into_foreign` and cannot be null.
+        let ptr = unsafe { NonNull::new_unchecked(ptr.cast()) };
+
+        // SAFETY: By the function safety contract, `ptr` was returned by `into_foreign`, which
+        // consumed an `Owned<T>` without calling `T::release`. The requirements that were upheld
+        // for that `Owned<T>` are still upheld, as the ownership it represented was only held by
+        // the foreign pointer in the meantime. We retake that ownership here.
+        unsafe { Owned::from_raw(ptr) }
+    }
+
+    #[inline]
+    unsafe fn borrow<'a>(ptr: *mut kernel::ffi::c_void) -> Self::Borrowed<'a> {
+        // SAFETY: By function safety requirements, `ptr` came from `into_foreign` and the
+        // `Owned<T>` it was created from is not reconstructed or mutably borrowed during `'a`. By
+        // the type invariants of that `Owned<T>`, `ptr` points to a valid `T` and it is sound to
+        // create a shared reference to the `T` for `'a`.
+        unsafe { &*ptr.cast() }
+    }
+
+    #[inline]
+    unsafe fn borrow_mut<'a>(ptr: *mut kernel::ffi::c_void) -> Self::BorrowedMut<'a> {
+        // SAFETY: By function safety requirements, `ptr` came from `into_foreign` and the
+        // `Owned<T>` it was created from is not reconstructed or otherwise borrowed during `'a`. By
+        // the type invariants of that `Owned<T>`, `ptr` points to a valid `T` and it is sound to
+        // create a mutable reference to the `T` for `'a`, given that we only hand it out as a
+        // `Pin<&mut T>` below.
+        let inner = unsafe { &mut *ptr.cast() };
+
+        // SAFETY: We never move out of inner, and we do not hand out mutable
+        // references when `T: !Unpin`.
+        unsafe { Pin::new_unchecked(inner) }
+    }
+}

-- 
2.54.0


