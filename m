Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232853;
	b=M9N0ozpOvoigtHA2uhhfzRTgojxC/+/logBL/B+rku+h4CMs/kskFmx6m8XeWynOIUAm
	 Xn1D7VGODuL+WXBJw7sdhAh/kMkHvEsJluM5q3Ti3R/2D3dFTgeocOcqmkgxHcZGnAcHW
	 hGSYvNEbeJHuJbjCs4Mzjm2Hf7Qf2sgHKslgbdhAdcNlncaKKsn5zdtzTvfFd6g1BPa+A
	 47/aDnxeGUTaYt3z6nQt+vGyJzSg+kpWQOC3AprB8/7UHMpXPgf5n0QS35ZIlDoutnKPL
	 8SH6Xy5XMnidjOmmtS8TtWceD89uQDfJOFawqI1TbZd2sFifQPS6f4IZqHpvlu4cIBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232853;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Transfer-Encoding:Message-Id:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=UuyErzS94oNWxC3vcV36Mss8kX7gP59OtT8uZ96j850=;
	b=aK+ALU2R5E61uN26YbZ4reWrUFh80t9y45z3TakpHAyYsdygiTixVD9giFtZd3a5IEJx
	 46Cmg1JfwEK+biDF3uoS6l/57eo+hzm6WTvExNrbjoJTYB0Ji32YLE2OxLCrftow+T55u
	 7Fhb9SNOohCqTSAk2l7MyDBwJcC+xS+jSqKwvKcu7qh65cwlU0cuBscAfFQ17fsC2GquS
	 DPUo4mA0UMdE38iJDLV9JcOTd5+cv97nxqck3TmWVmlMgv4BYZedAhlWZ5YXmn1g2CtCV
	 k8/juNNsZ7VsK3T6GJv+MqTtlDrf7Rsg8rn/Pq/Shd4lYurDKShaEitkF+8G4Ux3U5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=rl8OcWt+;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D171860A5BD1;
	Wed,  2 Dec 2026 17:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D171860A5BD1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=rl8OcWt+
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261202173410euoutp01d528a7e70ace13487663e6c73e5ac6d0~tgEKzH9S41896318963euoutp01w;
	Wed,  2 Dec 2026 17:34:10 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261202173410euoutp01d528a7e70ace13487663e6c73e5ac6d0~tgEKzH9S41896318963euoutp01w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796232850;
	bh=UuyErzS94oNWxC3vcV36Mss8kX7gP59OtT8uZ96j850=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=rl8OcWt+dCg1WM0hi/hHxCJEMnCuLxsHp/mJVPzS5cosMCVhQ7v9/GZRaCCySfhmT
	 LtYoSQuh3cb1sCP8yoSkzfKYL9YpcIMILsqisFUHGhrynKdiiLW/pQ7JDX4cUL4gu5
	 SpgJOu+bDZinxMvv/hIRcC4QfmOLUo4EfGuo7TfY=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261202173409eucas1p1bcac49f276cdcd9a8423a3f20e49e137~tgEKTcA-N2211422114eucas1p1W;
	Wed,  2 Dec 2026 17:34:09 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261202173407eusmtip2c644a72a96ff722d58341d07bf422176~tgEIbmRkm1126211262eusmtip2O;
	Wed,  2 Dec 2026 17:34:07 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Wed, 02 Dec 2026 18:32:56 +0100
Subject: [PATCH v3 12/18] lib/lz4: replace lz4_kernel_api.h's prototypes
 with <linux/lz4.h>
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
Message-Id: <20261202-lz4-vendor-upstream-v3-12-a53bffa82fbb@samsung.com>
In-Reply-To: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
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
	<xiang@kernel.org>, Chao Yu <chao@kernel.org>,  Jaegeuk Kim
	<jaegeuk@kernel.org>, Eric Biggers <ebiggers@kernel.org>,  Herbert Xu
	<herbert@gondor.apana.org.au>,  David Laight <david.laight.linux@gmail.com>,
	Sungguk <sungguk.na@samsung.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, linux-erofs@lists.ozlabs.org, 
	linux-f2fs-devel@lists.sourceforge.net, linux-crypto@vger.kernel.org, 
	linux-mm@kvack.org, linux-doc@vger.kernel.org,  Jonathan Corbet
	<corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
X-Mailer: b4 0.15-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=8873;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=8W7wy6sE6hSKMIfqX5n1G2Vd0tIts4eNtT5f7u4FGP4=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWQLhJUF9Px9qaK2V8jl59Z1yUoyGawJ0qE2ex5/jHIRj
	Dq+eM+ejlIWBjEOBlkxRZazG6ONJP8xPC0//vgXzBxWJpAhDFycAjCRW+sYGc4c6z91+did7eqP
	Iq7Xn3N+y3hlT+Px2ZO5MoWltzSdfabAyHBe+cIeBZ6SgpWnF6icE2VikJm684HLvrVLjniHruS
	5tYkfAA==
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261202173409eucas1p1bcac49f276cdcd9a8423a3f20e49e137
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202173409eucas1p1bcac49f276cdcd9a8423a3f20e49e137
X-EPHeader: CA
X-CMS-RootMailID: 20261202173409eucas1p1bcac49f276cdcd9a8423a3f20e49e137
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
	<CGME20261202173409eucas1p1bcac49f276cdcd9a8423a3f20e49e137@eucas1p1.samsung.com>

lz4_kernel_api.h carried its own copy of the seventeen public prototypes
because it could not include <linux/lz4.h>, which defined the stream
types that upstream's headers also define.

The types are incomplete now, so it can. Two prototype lists for one
ABI is a drift hazard: the entry points were built against one and their
callers against the other, so no compiler ever saw both, and MODVERSIONS
would not catch a mismatch either, since it hashes the exporter's view
only. Now there is one list.

It also puts the public constants in scope of the entry points, so the
size assertions can name them, and the HC entry points can size states
by lz4hc_mem_compress(), the helper their callers allocate by, with
LZ4HC_MEM_COMPRESS_OPT and LZ4HC_OPT_MIN_CLEVEL static_asserted against
upstream's LZ4_STREAMHC_EXTSIZE and LZ4HC_CLEVEL_OPT_MIN.

Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 lib/lz4/lz4_compress.c   |  2 +-
 lib/lz4/lz4_decompress.c |  2 +-
 lib/lz4/lz4_kernel_api.h | 66 ++++--------------------------------------------
 lib/lz4/lz4hc_compress.c | 18 +++++--------
 4 files changed, 13 insertions(+), 75 deletions(-)

diff --git a/lib/lz4/lz4_compress.c b/lib/lz4/lz4_compress.c
index 941e32a19ac972aef543c9a03b447a8a98bf5215..3e272584ea0c905b48b6bf0b7e77acfbad131bd1 100644
--- a/lib/lz4/lz4_compress.c
+++ b/lib/lz4/lz4_compress.c
@@ -30,7 +30,7 @@
 
 /* Catch any divergence from upstream's layout at build time. */
 static_assert(sizeof(LZ4_stream_t) == LZ4_STREAM_MINSIZE);
-static_assert(LZ4_STREAM_MINSIZE == 16416); /* LZ4_MEM_COMPRESS */
+static_assert(LZ4_STREAM_MINSIZE == LZ4_MEM_COMPRESS);
 
 /* LZ4_initStream() returns NULL for a misaligned state, which
  * LZ4_compress_fast_extState() dereferences and
diff --git a/lib/lz4/lz4_decompress.c b/lib/lz4/lz4_decompress.c
index 60b57862a2e387aa89fa26f6f8e2b5485b5d9995..5d68a6f59a62ddb3701dd3531cf606c05ef4e607 100644
--- a/lib/lz4/lz4_decompress.c
+++ b/lib/lz4/lz4_decompress.c
@@ -31,7 +31,7 @@
 #endif
 
 static_assert(sizeof(LZ4_streamDecode_t) == LZ4_STREAMDECODE_MINSIZE);
-static_assert(LZ4_STREAMDECODE_MINSIZE == 32); /* LZ4_MEM_DECOMPRESS */
+static_assert(LZ4_STREAMDECODE_MINSIZE == LZ4_MEM_DECOMPRESS);
 
 int LZ4_decompress_safe(const char *source, char *dest, int compressedSize,
 			int maxDecompressedSize)
diff --git a/lib/lz4/lz4_kernel_api.h b/lib/lz4/lz4_kernel_api.h
index a36ecdcebac5fe6efc3fc1758b7e503a04814772..e748d773aa665b988ada92219a837d544beafe61 100644
--- a/lib/lz4/lz4_kernel_api.h
+++ b/lib/lz4/lz4_kernel_api.h
@@ -3,20 +3,11 @@
  * Copyright (c) 2026 Samsung Electronics Co., Ltd.
  * Author: Michal Wilczynski <m.wilczynski@samsung.com>
  *
- * lz4_kernel_api.h -- the LZ4 API this directory exports
+ * lz4_kernel_api.h -- hand the LZ4 names back to the kernel
  *
- * lz4_deps.h renames upstream's entry points to __lz4_* so that the kernel's
- * own definitions can use the real names; this header undoes that renaming,
- * the optimize() override and the #undef of current, and declares what
- * lib/lz4 exports.
- *
- * The same functions are declared to callers in <linux/lz4.h>, in terms of
- * opaque stream types.  We cannot include that header here -- it and
- * upstream's lz4.h describe the same library and collide -- so the
- * declarations are repeated, expressed in upstream's own types.  Keep the two
- * in step; <linux/lz4.h> is the one callers compile against.
- *
- * Include after upstream/lz4.c or upstream/lz4hc.c.
+ * Undo lz4_deps.h's renaming, its optimize() override and its #undef of
+ * current, and pull in <linux/lz4.h>.  Include after upstream/lz4.c or
+ * upstream/lz4hc.c.
  */
 
 #undef LZ4_compress_fast
@@ -42,51 +33,4 @@
 #undef optimize
 #pragma pop_macro("current")
 
-/*
- * The objects that do not build lz4hc.c never see this type, and it is only
- * ever used through a pointer here.  Upstream declares it the same way.
- */
-typedef union LZ4_streamHC_u LZ4_streamHC_t;
-
-/* Compression.  wrkmem is LZ4_MEM_COMPRESS bytes, supplied by the caller. */
-int LZ4_compress_default(const char *source, char *dest, int inputSize,
-			 int maxOutputSize, void *wrkmem);
-int LZ4_compress_fast(const char *source, char *dest, int inputSize,
-		      int maxOutputSize, int acceleration, void *wrkmem);
-int LZ4_compress_destSize(const char *source, char *dest, int *sourceSizePtr,
-			  int targetDestSize, void *wrkmem);
-
-/* Streaming compression. */
-void LZ4_resetStream(LZ4_stream_t *LZ4_stream);
-int LZ4_loadDict(LZ4_stream_t *streamPtr, const char *dictionary,
-		 int dictSize);
-int LZ4_saveDict(LZ4_stream_t *streamPtr, char *safeBuffer, int dictSize);
-int LZ4_compress_fast_continue(LZ4_stream_t *streamPtr, const char *src,
-			       char *dst, int srcSize, int maxDstSize,
-			       int acceleration);
-
-/* Decompression. */
-int LZ4_decompress_safe(const char *source, char *dest, int compressedSize,
-			int maxDecompressedSize);
-int LZ4_decompress_safe_partial(const char *source, char *dest,
-				int compressedSize, int targetOutputSize,
-				int maxDecompressedSize);
-int LZ4_setStreamDecode(LZ4_streamDecode_t *LZ4_streamDecode,
-			const char *dictionary, int dictSize);
-int LZ4_decompress_safe_continue(LZ4_streamDecode_t *LZ4_streamDecode,
-				 const char *source, char *dest,
-				 int compressedSize, int maxDecompressedSize);
-int LZ4_decompress_safe_usingDict(const char *source, char *dest,
-				  int compressedSize, int maxDecompressedSize,
-				  const char *dictStart, int dictSize);
-
-/* HC compression.  wrkmem is LZ4HC_MEM_COMPRESS bytes. */
-int LZ4_compress_HC(const char *src, char *dst, int srcSize, int dstCapacity,
-		    int compressionLevel, void *wrkmem);
-void LZ4_resetStreamHC(LZ4_streamHC_t *streamHCPtr, int compressionLevel);
-int LZ4_loadDictHC(LZ4_streamHC_t *streamHCPtr, const char *dictionary,
-		   int dictSize);
-int LZ4_compress_HC_continue(LZ4_streamHC_t *streamHCPtr, const char *src,
-			     char *dst, int srcSize, int maxDstSize);
-int LZ4_saveDictHC(LZ4_streamHC_t *streamHCPtr, char *safeBuffer,
-		   int maxDictSize);
+#include <linux/lz4.h>
diff --git a/lib/lz4/lz4hc_compress.c b/lib/lz4/lz4hc_compress.c
index d16b937b2129f0b4d8e1917f6f7ded4af663b44f..9165f0d7b5a745566b18072e3615274053e2ad24 100644
--- a/lib/lz4/lz4hc_compress.c
+++ b/lib/lz4/lz4hc_compress.c
@@ -10,7 +10,7 @@
  * The compressor is upstream's, in the verbatim lz4hc.c included below.
  * LZ4_compress_HC() takes the kernel's trailing wrkmem argument and forwards
  * to LZ4_compress_HC_extStateHC_fastReset(); the level-taking entry points
- * initialise the state at the size its level needs (see lz4hc_state_size()).
+ * initialise the state at the size its level needs, lz4hc_mem_compress().
  */
 
 #include "lz4_deps.h"
@@ -39,8 +39,8 @@ static int LZ4_compressBound(int isize)
 
 /* Catch any divergence from upstream's layout at build time. */
 static_assert(sizeof(LZ4_streamHC_t) == LZ4_STREAMHC_MINSIZE);
-static_assert(LZ4_STREAMHC_MINSIZE == 262200); /* LZ4HC_MEM_COMPRESS */
-static_assert(LZ4_STREAMHC_EXTSIZE == 327784); /* LZ4HC_MEM_COMPRESS_OPT */
+static_assert(LZ4_STREAMHC_MINSIZE == LZ4HC_MEM_COMPRESS);
+static_assert(LZ4_STREAMHC_EXTSIZE == LZ4HC_MEM_COMPRESS_OPT);
 
 /* Levels >= LZ4HC_CLEVEL_OPT_MIN (10) use the optimal parser, which needs
  * a ~64K workspace: too big for a kernel stack, and the heap mode lz4_deps.h
@@ -51,13 +51,7 @@ static_assert(LZ4_STREAMHC_EXTSIZE == 327784); /* LZ4HC_MEM_COMPRESS_OPT */
  * weaker than the shallow hash chain the fork used for them, and levels
  * above 12 compress as 12.
  */
-static size_t lz4hc_state_size(int compressionLevel)
-{
-	if (compressionLevel >= LZ4HC_CLEVEL_OPT_MIN)
-		return LZ4_STREAMHC_EXTSIZE;
-
-	return sizeof(LZ4_streamHC_t);
-}
+static_assert(LZ4HC_OPT_MIN_CLEVEL == LZ4HC_CLEVEL_OPT_MIN);
 
 /* LZ4_initStreamHC() returns NULL for a misaligned state, and leaves it
  * uninitialised.  Warn, and fail the call or skip the reset.
@@ -75,7 +69,7 @@ int LZ4_compress_HC(const char *src, char *dst, int srcSize, int dstCapacity,
 	if (lz4hc_state_misaligned(wrkmem))
 		return 0;
 
-	state = LZ4_initStreamHC(wrkmem, lz4hc_state_size(compressionLevel));
+	state = LZ4_initStreamHC(wrkmem, lz4hc_mem_compress(compressionLevel));
 	if (!state)
 		return 0;
 
@@ -90,7 +84,7 @@ void LZ4_resetStreamHC(LZ4_streamHC_t *streamHCPtr, int compressionLevel)
 	if (lz4hc_state_misaligned(streamHCPtr))
 		return;
 
-	if (LZ4_initStreamHC(streamHCPtr, lz4hc_state_size(compressionLevel)))
+	if (LZ4_initStreamHC(streamHCPtr, lz4hc_mem_compress(compressionLevel)))
 		LZ4_setCompressionLevel(streamHCPtr, compressionLevel);
 }
 EXPORT_SYMBOL(LZ4_resetStreamHC);

-- 
2.34.1

