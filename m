Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.30.211.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380513;
	b=EC/Z1z6A9wqUWZ4OU7iyO2UGpY8+rBGwCa0/hFbxzUVVbRR2z4QUIrMLklipzo3MyDA8
	 GV55NDJNWCrK27AAIhfgYMNEgBzOWJDzhZWpOz+GDPASmp6U/wkDlTjKPwr0syjeJ3JFF
	 0zNjFUneSpYYVVhrB8A5Qkpj1JFnOSaOuv7Ai2rmlBHoCynrSbOfOafxde5uNcpoqVWsr
	 xiwOfWqnkHGLEM9u0gLUDh8DWziDmY/88rYaps4V9qsvid5xKVN4pAnsDoxWZ6fr4xLt9
	 BrpMhoQ7jOpPnp2Xc9w+RTkEb5CkZP5LzxmqmncspB7SVFpbGriadMUcuIwRhOCp/jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380513;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-HalOne-ID:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7OvuKRem5+bEuEOL3cDp2R+eYMH89gFvqKb3bzspJCE=;
	b=XqJg/RmZqObVGHPnNA+0KuhVJvQb8xn5RFJ7ibxPjf34UQ0TqYRIy+OOORVZ1DroDtXW
	 6vNp77AthMvHRHYdtcWlHzzTg2gUst0jA6jK9zJQAWG+ps+6tz0Wa/evRq0HMlmMZD1Oe
	 Gz7AY1WLpY2rSpwQrY+MgRIT4yIh9Ixlh3dbSj3jvbvqpeXFHAmG2F2DovAk0jDXTrCY1
	 IEjkKLHU1iZE+K7NJ4uBby3zs5FmHQve02+KaFR3uly1UM3zJrNjKrg0iJOYRFqTtivUW
	 esZhu8gvGtOYEvi7anAd3xYbyfPm27ubDRiD4TT38TCsoghVznJDIyjuim6J6XROimg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=konsulko.se;
	spf=none smtp.mailfrom=konsulko.se;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=tH8XRvuv;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=I5eMjY+t;
	arc=none smtp.remote-ip=46.30.211.244
Received: from mailrelay-egress5.pub.mailoutpod3-cph3.one.com (mailrelay-egress5.pub.mailoutpod3-cph3.one.com [46.30.211.244])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28280606A68E
	for <linux-block@vger.kernel.org>; Fri,  4 Dec 2026 10:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28280606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=konsulko.se
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=konsulko.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=tH8XRvuv;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=I5eMjY+t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796380510; x=1796985310;
	d=konsulko.se; s=rsa2;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:
	 from;
	bh=7OvuKRem5+bEuEOL3cDp2R+eYMH89gFvqKb3bzspJCE=;
	b=tH8XRvuvy8JjIBU+IMnbq+jHSzFB75Evk7uDjaoy+6VOc9GtA+gGO7IuHDPegDhb8Vk1lHX47GZ4u
	 m6D0DsYJJO5UreuP7UrXnK/Lr39z6v+M1fDUYHIm2kprMysJbns2FB4ldsn7uUTDTY1FQwONPhCl8R
	 27j2i4YRPp4J1vfZU4wsyOlgkkopOQLOh+mFjDuYpzgEc0qNRsAZ2lqabbOEJLpmWJHP7QGdbOMN4D
	 Ur1D2O4N87ifIfEwG4k8ty47ANRZ/4ypSrJq6LjedR76nHgdHfEKpFIEZcbYx5O7K6xKUbxo9O76xa
	 1irK3Aq6JBZfqpjWOW7cJyBTsyvT9NQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796380510; x=1796985310;
	d=konsulko.se; s=ed2;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:
	 from;
	bh=7OvuKRem5+bEuEOL3cDp2R+eYMH89gFvqKb3bzspJCE=;
	b=I5eMjY+tH5Z069jBwllgq5OxgxzWGksy5CQPpTjnG05NTZ7JMN8fkcHHsII11DIzYJmVLv9xbHHUF
	 cQ/qFnUDA==
X-HalOne-ID: 5c8a3a7c-efce-11f1-86d7-816d8bbe17ea
Received: from vitaly-vul-HP-EliteBook.. (m90-129-126-114.cust.tele2.se [90.129.126.114])
	by mailrelay6.pub.mailoutpod3-cph3.one.com (Halon) with ESMTPSA
	id 5c8a3a7c-efce-11f1-86d7-816d8bbe17ea;
	Fri, 04 Dec 2026 10:35:09 +0000 (UTC)
From: Vitaly Wool <vitaly.wool@konsulko.se>
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>,
	ens Axboe <axboe@kernel.dk>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	Bjorn Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur Ozkan <work@onurozkan.dev>,
	linux-block@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Igor Belousov <igor.b@beldev.am>,
	Vitaly Wool <vitaly.wool@konsulko.se>
Subject: [PATCH] rnull: fix bytes_to_sectors()
Date: Fri,  4 Dec 2026 11:34:51 +0100
Message-ID: <20261204103451.232899-1-vitaly.wool@konsulko.se>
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

From: Igor Belousov <igor.b@beldev.am>

bytes_to_sectors() shifts the byte count left by SECTOR_SHIFT instead of
right, so it returns bytes * 512 * 512 instead of bytes / 512. Fix that.

Signed-off-by: Igor Belousov <igor.b@beldev.am>
Signed-off-by: Vitaly Wool <vitaly.wool@konsulko.se>
---
 drivers/block/rnull/util.rs | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/block/rnull/util.rs b/drivers/block/rnull/util.rs
index 044926c8e284..c6d50e10f5e7 100644
--- a/drivers/block/rnull/util.rs
+++ b/drivers/block/rnull/util.rs
@@ -59,7 +59,7 @@ pub(crate) fn sectors_to_bytes<T>(sectors: T) -> T
 
 pub(crate) fn bytes_to_sectors<T>(bytes: T) -> T
 where
-    T: core::ops::Shl<u32, Output = T>,
+    T: core::ops::Shr<u32, Output = T>,
 {
-    bytes << kernel::block::SECTOR_SHIFT
+    bytes >> kernel::block::SECTOR_SHIFT
 }
-- 
2.39.5


