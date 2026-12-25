Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218292;
	b=xiBlr2qrcMgdt3KPYjVEnYJGrmLQNAzPVz5NU1tdVPIq17ptyR5ijsAP2m+tNSqWgMPd
	 CuaO9Xi3QU+3V2/X+WD0H1TlVinZF6qkL3ch9LaFTAWcTndklpcBfqXa5Pb/Uydgq7XAh
	 TdOANC6xx5myTKRiz862n1+7MW9mLrQ1MCq+d/IojCVRZHYD/vDHMQjWf9+pMJ7+/jjXk
	 /HOfG32kn6yHZ5vMoMO5f81o+WSW2s/YbXUzd1aKeHRcBo6pbKFYzjjSGfOJ2BNj9wTsw
	 JbQvSGutRs1DPJf4YtS506nZGUEF0WpVOXiOoLYzAlNccvLGFC0UUUY+s4sm7oklJfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8CxyS6FcjYdnHeFJjnvXwBCgHB9CaFs41bG4PlG6RVc=;
	b=qHmhdkb8bLVfGQrLa4X+bnSAPmuGgw/Edut3eGUHSsMhlYWeIYVno276RsGl0cZgyO5U
	 usQRdo76DXI4aQRvwFUC9SNAyB0Z3F3e05UfkN3PVHd4Rl/axQAJiZGKPHz29yED3z287
	 r6emPZDV0bMB1ovnjBnAWjtl1DD9v11yvLspKHKeQqr9PMosY28QMpAsUfOFf00RJ5O2t
	 2lV8eOZ+oSxh1s/axkQjenjJOlHO0GLr71yyEC12CTB4Ud5xy4SF8qiYC3pT4sGhVAPq6
	 /Uj7OgnDytgCTy+kzOoW7mL4n8YDsoNNaZhhO0H2jKJ+BqyPHGnhcG3pt3QAFrrCZfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZGW5TDAt;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AECA606A31F
	for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 17:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AECA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZGW5TDAt
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so1655626a91.0
        for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 09:04:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218290; x=1798823090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8CxyS6FcjYdnHeFJjnvXwBCgHB9CaFs41bG4PlG6RVc=;
        b=ZGW5TDAtVBRP8l/S0V5oqn2CgV+0+Njq710OG7pIV60hUqsJUs1LRhjcUQq2zLdPFt
         DYo5YRovVYNyezdCPyTl8sjFS6xJUsuZv78kMlktZCRvmtjggf0AETCo0fOqQs5OFt1l
         1Cyn2+5hGR3Kz86FCT3lvFrHmp4WtQjPLKzrie3tcxpcpuu/5i1D/MB4UYhJsu1IUoK+
         8lQQ9W3l8VI02Phu1InPnqbLrHrPvL2OVy0C4fdnrMChZx+5mw2uTdkGHCy6AMtPH8AU
         86xcE+8WvpChX/9HbG+Tm1nahvK5ZbOEmNyxYedJPdo5fp0Bw2t3SxQfmrSmisEzMDZC
         YL8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218290; x=1798823090;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8CxyS6FcjYdnHeFJjnvXwBCgHB9CaFs41bG4PlG6RVc=;
        b=S48C4IDLbRb+GHLSxxRBSRuUZNijxKv82kZ8drSBmCyn7tmdqg+fAIngJGHOcuA0b+
         cUxoF7TZzC+iTTQrFcH2EBhR6flgTiPd/LNSAC9LtqK/DAHEoG/qjbTaobBx5n8zIVXy
         aYadAxM43svBj2AQ//nJTFYmr99i+7z6vTWNQ5ZfRc39uv0LIyvI9ASqda1/nsXCBdxZ
         WVrycAI7AtXj4DLxIytmdhaTkk2Zgi8zYXnAm16KsK+GVbBoMx6IeFB99t9PqVJPsxXf
         sVLGl2JvhtxRxljlU0k5AC8igEP/o6+Z+ot+VzmD9qcs2+Hp7yz5xQzX3w3j+al9rNKs
         Ibyg==
X-Forwarded-Encrypted: i=1; AL+hErFAlK0lTJKNF9aK9UlaRaEkk+0BxU0X+tIzOrDbQcgquQx1RBle2+d53xt9nJb2bpG4TE2Z3NVzzoxAqQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFWS7Davpd7i2JxDAiPBKm0MVDbQ7OZJas8BFQsAb4cRI4WViTO
	WmibZgnx4pc6Bc40hIaNxgKDH644aqYdEEuF9LnXnk58+nreT2qH6DKv
X-Gm-Gg: AZFdTZdz1Gzmq1Yg+/B2nhP6Wd50Ra49DZfCKOc/H/xFWVI+CyNJDIF4u+FkSEbfQhb
	fYr5fUg9JVJkf4Vw8RranybK0yhAjEyWSlU0jA7GkzdiIJUGglfBQ5OAbc6pGzLtyDpXIFVOxth
	bhaRnRmRBCsmw0Ive8F+eyGBWdHb1S3war8wyJMTA/zMF2yupxW7kzj8R8qdOf2qF57yZgsN9JA
	B4rEsnIjWo3YeAVDGegDAPrjYpQMr56HtspClZFzpyQDSuAjqDfFD3X9+CXhpgqlt9OmYp9z0ki
	FYHcv/vz0/3bKogq4zocigT/4FHtFTv/pfPXdnQM1DoRBaq+v74ShNyVHNPeSNCeMiGHTm0wP1w
	3HzfDR/VzbZ+7ClMkOSumMhWKo77afR7VVYI22ioBhN+egcLIihAXvv4/GlzKwkfQLB29krJVES
	7++26c6S/ssy8tBmXCTbYU4XJtsVIyFiZ1q3xVSBb22dWE6vQclDF4bsBE4ct1obuNqkXG2NBgx
	2g3OIXyERRVPlyErP/3a7uswq231T1sQB+D8IW0aBFlKG8WyYldHiAYG3A5uun6pLcFhKjq7z6o
	B04iFBWlSE473nwF7X5d5hKhen73pVJ253yRTsO6bO8vVq/13hVY7Yh5z13nYwuemSGVDGC7MDU
	Jf5RK
X-Received: by 2002:a17:90b:4c92:b0:3bb:ad97:4c25 with SMTP id 98e67ed59e1d1-3bbbbbd0e86mr10148435a91.67.1798218290591;
        Fri, 25 Dec 2026 09:04:50 -0800 (PST)
Received: from [127.0.1.1] ([2400:9fc0:2:2a2:1510:9536:41fd:7da6])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cbb5sm15394068b3a.38.2026.12.25.09.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:04:50 -0800 (PST)
From: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>
Cc: rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	lyude.paul@maintainer.cc,
	gregkh@linuxfoundation.org,
	abdiel.janulgue@gmail.com,
	christian.koenig@amd.com,
	igor.korotin@linux.dev,
	johan@kernel.org,
	liam@infradead.org,
	phasta@kernel.org,
	rafael@kernel.org,
	robin.murphy@arm.com,
	sumits@kernel.org,
	dri-devel@lists.freedesktop.org,
	driver-core@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-block@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-mm@kvack.org,
	Mubashir Ahmed <mubashirrindbaloch@gmail.com>
Subject: [PATCH v2 1/2] rust: docs: remove consecutive empty rustdoc lines
Date: Fri, 25 Dec 2026 22:04:24 +0500
Message-ID: <20261225170425.89314-1-mubashirrindbaloch@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Remove duplicate empty `///` lines in Rust kernel documentation.

Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.com/Rust-for-Linux/linux/issues/1109
Signed-off-by: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
---
 rust/kernel/block/mq/request.rs  | 1 -
 rust/kernel/debugfs.rs           | 1 -
 rust/kernel/dma.rs               | 1 -
 rust/kernel/dma_buf/dma_fence.rs | 1 -
 rust/kernel/rbtree.rs            | 1 -
 5 files changed, 5 deletions(-)

diff --git a/rust/kernel/block/mq/request.rs b/rust/kernel/block/mq/request.rs
index 6115f9a..3d5c528 100644
--- a/rust/kernel/block/mq/request.rs
+++ b/rust/kernel/block/mq/request.rs
@@ -37,7 +37,6 @@ use core::{
 /// 4. Request is owned by driver with more than one [`ARef`] in existence
 ///    (refcount > 2).
 ///
-///
 /// We need to track 1 and 2 to ensure we fail tag to request conversions for
 /// requests that are not owned by the driver.
 ///
diff --git a/rust/kernel/debugfs.rs b/rust/kernel/debugfs.rs
index 2beb55d..8cf4833 100644
--- a/rust/kernel/debugfs.rs
+++ b/rust/kernel/debugfs.rs
@@ -568,7 +568,6 @@ impl<'data, 'dir> ScopedDir<'data, 'dir> {
     ///
     /// The file contents are generated by calling `f` with `data`.
     ///
-    ///
     /// `f` must be a function item or a non-capturing closure.
     /// This is statically asserted and not a safety requirement.
     ///
diff --git a/rust/kernel/dma.rs b/rust/kernel/dma.rs
index 580e1c3..3cd8982 100644
--- a/rust/kernel/dma.rs
+++ b/rust/kernel/dma.rs
@@ -398,7 +398,6 @@ impl From<DataDirection> for bindings::dma_data_direction {
 ///
 /// `CoherentBox<[T]>`:
 ///
-///
 /// ```
 /// # use kernel::device::{
 /// #     Bound,
diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dma_buf/dma_fence.rs
index 40be89d..d396355 100644
--- a/rust/kernel/dma_buf/dma_fence.rs
+++ b/rust/kernel/dma_buf/dma_fence.rs
@@ -683,7 +683,6 @@ struct DriverFenceData<'a, T: Send + Sync + FenceContextOps> {
 ///
 /// let fctx_data = FenceContextData::new();
 ///
-///
 /// let mut fctx = KBox::pin_init(
 ///     FenceContext::new(0, c"dummy_driver", c"dummy_timeline", fctx_data),
 ///     GFP_KERNEL
diff --git a/rust/kernel/rbtree.rs b/rust/kernel/rbtree.rs
index 938c1ae..75f1fc5 100644
--- a/rust/kernel/rbtree.rs
+++ b/rust/kernel/rbtree.rs
@@ -1176,7 +1176,6 @@ impl<K, V> Iterator for IterRaw<K, V> {
 
 /// A memory reservation for a red-black tree node.
 ///
-///
 /// It contains the memory needed to hold a node that can be inserted into a red-black tree. One
 /// can be obtained by directly allocating it ([`RBTreeNodeReservation::new`]).
 pub struct RBTreeNodeReservation<K, V> {
-- 
2.98.0

