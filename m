Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936687;
	b=mJHcOAtAM7ZKsm4VN72E0c9XsmeipDZucyaN+tWaQmnVvq465EgjGzDKhPmDpt3e+YZb
	 9nb7NOx6mmqWBwQLCxZcASFv973IH12MDMXZGEj1jaq1Giuf7oWxxrl93x/+2ycIPtHsh
	 NYndqN029Trd1i5YJCe4l/Mr+egNjoygxqA5//dNVK2NbvB02FJXg71ACh9AnnACL7smK
	 benKnx37g5FL7+muXIn+e02rWFCiF5je6132STCvGcNiDeR9l8UFpcC+tr9eQycOlgNws
	 pGzONbqK/nyTVMsuNifxTeJv7hcpqFZ7hGCvggioKd27rZ67WNqRqVZIrm75FiTmEGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936687;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Transfer-Encoding:Message-Id:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=zU7su/Gira4nXVpGLg7gv0LtQlNy4dNikMLeaZMKvHI=;
	b=vdI3ZgX3XfQ+e1bnpBWYXORWDcICW8KRppxxcyoq8KFxDUjaEuTvFTd1SLcqDg6/b4vI
	 EzKGxybGdpV9SJen+SIsTR2z4xoj4OZoU52l5nW2UhuI4tQ3qM7i4Lz6XgS0L7MboZORy
	 GmNnPcEJ3tXsaIaXfPbvkuNNSlf3paxabKNrCR2Ru9i8aEh8j998yAnra2vvI3IFDO/5B
	 huG09+kKRxxUfEGyIU2qgqae0sJS8tfkMlesArMSMFqOrfmwQF/y73WZWaOCqSR2xHkqT
	 xtZn9PVjSJhWqouPiIF+DARxY71c/Eay+6806lsz9pYwlVfXbBpC2iS1l1sDQm43o3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=qjNa30dy;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6AA0606A339;
	Thu, 10 Dec 2026 21:04:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6AA0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=qjNa30dy
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261210210437euoutp018496978e9f3dcd2d869494004489a527~wAGNGTZar0418804188euoutp01K;
	Thu, 10 Dec 2026 21:04:37 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261210210437euoutp018496978e9f3dcd2d869494004489a527~wAGNGTZar0418804188euoutp01K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796936677;
	bh=zU7su/Gira4nXVpGLg7gv0LtQlNy4dNikMLeaZMKvHI=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=qjNa30dy8OQUnt9Y2nB/cJt9FQshUhoqifE8n+XLS26oo9cav3+/eMgYjphOvcaMi
	 ohqNUIDvljHdyFdv62JsdJYmc1NnXdY4rGxuJeNdOmJLlu2EjczuNvNaSrX3IpZumi
	 gwJkYqM/ADYV4QCSIkkwA04e8nbSZxiwE4NWbuEc=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261210210436eucas1p1ef810af3d2b253d4d7e87220b9dd6943~wAGMBUU2O3131531315eucas1p1v;
	Thu, 10 Dec 2026 21:04:36 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261210210434eusmtip2f2d91440a3a8591cc8da63b6ac670bcb~wAGKIa-Wf2245122451eusmtip2i;
	Thu, 10 Dec 2026 21:04:34 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Thu, 10 Dec 2026 22:04:25 +0100
Subject: [PATCH v4 01/18] lib/decompress_unlz4: use LZ4_decompress_safe()
 before boot
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-lz4-vendor-upstream-v4-1-3e06db958eee@samsung.com>
In-Reply-To: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
To: Michal Wilczynski <m.wilczynski@samsung.com>,  Nathan Chancellor
	<nathan@kernel.org>,  Nick Desaulniers <ndesaulniers@google.com>,  Bill
	Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>,  Richard
	Henderson <richard.henderson@linaro.org>,  Matt Turner <mattst88@gmail.com>,
	Magnus Lindholm <linmag7@gmail.com>,  Russell King <linux@armlinux.org.uk>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,  "James E.J. Bottomley"
	<James.Bottomley@HansenPartnership.com>,  Helge Deller <deller@gmx.de>,
	Heiko Carstens <hca@linux.ibm.com>,  Vasily Gorbik <gor@linux.ibm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>,  Christian Borntraeger
	<borntraeger@linux.ibm.com>,  Sven Schnelle <svens@linux.ibm.com>, Thomas
	Gleixner <tglx@kernel.org>,  Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>,  Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Minchan Kim <minchan@kernel.org>,  Sergey
	Senozhatsky <senozhatsky@chromium.org>, Jens Axboe <axboe@kernel.dk>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, llvm@lists.linux.dev,
	linux-alpha@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org, 
	linux-s390@vger.kernel.org, linux-block@vger.kernel.org,  Yann Collet
	<yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>,  Gao Xiang
	<xiang@kernel.org>, Juhyung Park <qkrwngud825@gmail.com>,  Chao Yu
	<chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>,  Eric Biggers
	<ebiggers@kernel.org>,  Herbert Xu <herbert@gondor.apana.org.au>,  David
	Laight <david.laight.linux@gmail.com>,  Sungguk <sungguk.na@samsung.com>,
	Jaehoon Chung <jh80.chung@samsung.com>,  Marek Szyprowski
	<m.szyprowski@samsung.com>, linux-erofs@lists.ozlabs.org, 
	linux-f2fs-devel@lists.sourceforge.net, linux-crypto@vger.kernel.org, 
	linux-mm@kvack.org, linux-doc@vger.kernel.org,  Jonathan Corbet
	<corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
X-Mailer: b4 0.15-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1908;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=S2UWHcSgaAX71pb2+4hjD0+sLmUM/o2lpjf0h09YJPM=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWRLC9+XCt2+ZgNzudwWM/lPj97e/x4xdy+f14z1RaUr+
	yUnVryt7ihlYRDjYJAVU2Q5uzHaSPIfw9Py449/wcxhZQIZwsDFKQAT8Q5mZHgsfvV5W/SO7cs/
	dAvds/jlfoLD5Mh34d0t3Db35rjVuxkwMiy9I2Gorsz4VCfz1NIth3gyOvc95pt2y2nN2SCHhR+
	7pfkA
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261210210436eucas1p1ef810af3d2b253d4d7e87220b9dd6943
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261210210436eucas1p1ef810af3d2b253d4d7e87220b9dd6943
X-EPHeader: CA
X-CMS-RootMailID: 20261210210436eucas1p1ef810af3d2b253d4d7e87220b9dd6943
References: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
	<CGME20261210210436eucas1p1ef810af3d2b253d4d7e87220b9dd6943@eucas1p1.samsung.com>

The pre-boot decompressor is the only in-tree user of
LZ4_decompress_fast(), which upstream has deprecated since v1.9. It
never checks the input against the chunk length in the header.

Decode with LZ4_decompress_safe() instead, bounded by the chunk length
and by the output expected of the chunk. Count every chunk against the
size the image ends with: fail a chunk that decodes to any other size
or comes after that size is reached, and an image that ends before it.

x86 decompresses in place; the margin arch/x86/boot/header.S reserves,
(output >> 8) + 128K, is well above the safe decoder's overshoot.

Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 lib/decompress_unlz4.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/lib/decompress_unlz4.c b/lib/decompress_unlz4.c
index 86e9aaec04f6d3b7c49e5ad113a172779884149a..fa8d0615dd290b1a93ceb1f4325f38400e5c9adc 100644
--- a/lib/decompress_unlz4.c
+++ b/lib/decompress_unlz4.c
@@ -155,14 +155,16 @@ STATIC inline int INIT unlz4(u8 *input, long in_len,
 			}
 		}
 #ifdef PREBOOT
-		if (out_len >= uncomp_chunksize) {
+		if (out_len >= uncomp_chunksize)
 			dest_len = uncomp_chunksize;
-			out_len -= dest_len;
-		} else
+		else
 			dest_len = out_len;
+		out_len -= dest_len;
 
-		ret = LZ4_decompress_fast(inp, outp, dest_len);
-		chunksize = ret;
+		ret = LZ4_decompress_safe(inp, outp, chunksize, dest_len);
+		/* A chunk once the image's stated size is reached is corrupt. */
+		if (!dest_len || ret != (int)dest_len)
+			ret = -1;
 #else
 		dest_len = uncomp_chunksize;
 
@@ -197,6 +199,12 @@ STATIC inline int INIT unlz4(u8 *input, long in_len,
 
 exit_3:
 	ret = 0;
+#ifdef PREBOOT
+	if (out_len) {
+		error("data shorter than its stated size");
+		ret = -1;
+	}
+#endif
 exit_2:
 	if (!input)
 		large_free(inp_start);

-- 
2.34.1

