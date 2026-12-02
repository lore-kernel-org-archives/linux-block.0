Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232863;
	b=PqdXzNJyXARFmArY6jJWZiObU59QIuUVKku2yYWROeiwAJRWUZ1brlNxrs+YfgF1rK5F
	 r5y+6i6XmTGohgON1/B7Y6+42/qo1z6rx5fLziy+JvQmm8gFwc/Qy5V+HIYgliJFZ9ybS
	 XFRAeOvZu+PJLcl9HdiCcAe4zhq1M4ITHnypCTxfM0bvloM24HMFgqWCRZMQts2I29qzo
	 MEoFUvtsfAqXXD/TNDng0YsmrF1DJWuR1F/fgenF2GWh5IqeDi5P4nLNr1f/vHQf13H9+
	 CwioJccozGyfm4CoF2uOR+2+lr5xbLM3ZCxF/NwyNcx1Y99Yzx8Mzyi/IYX04MaXuPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232863;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Transfer-Encoding:Message-Id:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=r+t1JmAI2hcrigdKLJyHxywE6evcwjjdrSs6Dj5/SO8=;
	b=j/15qfF4UjSJaeAs2eLf+BEYyeY1jxyfvpiWGgxDhuoy4SrC9MGZNlOs/QUpe+m/UrtY
	 kWbD+AK6NZJ0CaERbdBCL46uTM9hzyAewvIH76tBIPA9E15NwBF0eXODPl/Ewk6MFabEZ
	 cLLExPw8bvxR44sO9/NW8Yrgj3j+CN+OzRg4ztvBVymhlpYtgg4fRW1A5YQogKkLMUbmu
	 4XY1ScQ78RwZ3O7yc2mu/+IWjDoGo5rZhR0IRlLmfXDlx6HFaqx24YT/spop1JG4sGDH+
	 cxbZ07+EpWsW4IvIDgbj/NuUpYiWwCgnl7mcdlGbeEB59bRYBi/z8T4f40G9mxpJeuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=dH5Suagb;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45ADC606A6B5;
	Wed,  2 Dec 2026 17:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45ADC606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=dH5Suagb
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261202173420euoutp025239a35ab2632c00d64c786419fda5a5~tgEUadK9Q0309303093euoutp02Y;
	Wed,  2 Dec 2026 17:34:20 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261202173420euoutp025239a35ab2632c00d64c786419fda5a5~tgEUadK9Q0309303093euoutp02Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796232860;
	bh=r+t1JmAI2hcrigdKLJyHxywE6evcwjjdrSs6Dj5/SO8=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=dH5SuagbfLZWc+dFrvs4sFqoCbnkIVj9tLpX6+B2pL++W45rDahnpv5ZY2aAC0mcz
	 Z0STyWgTTU+KjesigjATWFvXLOXWePuqHZzPYCtYjxQ5jnIvEkRvMLh6CjjqAbFL2R
	 yrPKQ7pbG5LWDdlGj+Bpa7hvYQA7TUQWud94jl7k=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261202173420eucas1p2f0e4d9314ca748978e7c12fdd96a4b49~tgEUIg9DZ2481824818eucas1p2M;
	Wed,  2 Dec 2026 17:34:20 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261202173418eusmtip2a63672f237ede2bf519b4a7309abf380~tgESM69pE1324313243eusmtip25;
	Wed,  2 Dec 2026 17:34:18 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Wed, 02 Dec 2026 18:33:01 +0100
Subject: [PATCH v3 17/18] lib/lz4: take lz4 PR #2217's
 LZ4HC_PATTERN_ANALYSIS build macro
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
Message-Id: <20261202-lz4-vendor-upstream-v3-17-a53bffa82fbb@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3290;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=YJFeQyF6EfueuXhf+jM5rJ/v1IoMHa7g+JkdZjXYkbQ=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWQLhJUtV96+IKbAlK/E7sIBV0Huwz/yjSzOmKjvCbv81
	LChYuqrjlIWBjEOBlkxRZazG6ONJP8xPC0//vgXzBxWJpAhDFycAjCRq5oM/4O1krZGftn++Caj
	pMD2qVHTOWMfHW7d+Yw1uWZaZ6XndxGG//7rN/p0KFY/qF7BoV5evKpxfd/21Vd37zbq2pqje3y
	6KAsA
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261202173420eucas1p2f0e4d9314ca748978e7c12fdd96a4b49
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202173420eucas1p2f0e4d9314ca748978e7c12fdd96a4b49
X-EPHeader: CA
X-CMS-RootMailID: 20261202173420eucas1p2f0e4d9314ca748978e7c12fdd96a4b49
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
	<CGME20261202173420eucas1p2f0e4d9314ca748978e7c12fdd96a4b49@eucas1p2.samsung.com>

Pattern analysis lets lz4hc levels 9 and up jump over long runs of a
single byte instead of following the hash chain through them. It only
runs at those levels, but its code sits in the match search every
level runs.

Take the lz4hc.c change of upstream pull request #2217, "lz4hc: add
LZ4HC_PATTERN_ANALYSIS build macro", which lets a build leave it out.
The macro defaults to 1, which builds the same code as before, so this
patch on its own changes nothing.

The pull request is not merged yet. If upstream changes it, this patch
follows; once a release has it, the next re-sync replaces this patch.

Link: https://github.com/lz4/lz4/pull/2217
Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 lib/lz4/lz4_deps.h       |  8 ++++----
 lib/lz4/upstream/lz4hc.c | 17 ++++++++++++++++-
 2 files changed, 20 insertions(+), 5 deletions(-)

diff --git a/lib/lz4/lz4_deps.h b/lib/lz4/lz4_deps.h
index 65ed729be6158fba6a6974f35cb185e7a0a7adf9..2c6f5ecdccc6566e4433962149988e2b91fa9e48 100644
--- a/lib/lz4/lz4_deps.h
+++ b/lib/lz4/lz4_deps.h
@@ -5,10 +5,10 @@
  *
  * Build environment for the vendored upstream LZ4 sources.
  *
- * upstream/ is LZ4 v1.11.1, plus the lz4hc change of upstream pull
- * request #2216, not yet merged.  Replace it with a later release rather
- * than patch it further.  The three entry point files include this
- * header first.
+ * upstream/ is LZ4 v1.11.1, plus two lz4hc changes from upstream pull
+ * requests #2216 and #2217, not yet merged.  Replace it with a later
+ * release rather than patch it further.  The three entry point files
+ * include this header first.
  */
 
 #ifndef __LZ4_DEPS_H__
diff --git a/lib/lz4/upstream/lz4hc.c b/lib/lz4/upstream/lz4hc.c
index 9f8985a7b166917c629b1e5673e9a409d6fb71ac..e8557ead3eeec92ccbb66d47b7306db7891b7abd 100644
--- a/lib/lz4/upstream/lz4hc.c
+++ b/lib/lz4/upstream/lz4hc.c
@@ -54,6 +54,21 @@
 #  endif
 #endif
 
+/*! LZ4HC_PATTERN_ANALYSIS :
+ *  Select whether levels 9+ look for runs of a repeated byte, to jump over
+ *  them instead of following the chain through them (1:default).
+ *  It speeds up inputs with long runs a lot. Its code sits in the match
+ *  search of levels 3 and up though : at 0, it isn't compiled, the lower
+ *  levels compress up to 8% faster and levels 9-10 6-29% faster on
+ *  binaries and text (gcc 15 and clang 21, x86-64), while inputs with long
+ *  runs compress up to 22 times slower at levels 9-12 and up to 7% larger,
+ *  and level 12 compresses text up to 18% slower.
+ *  Levels 1-8 produce the same output either way.
+**/
+#ifndef LZ4HC_PATTERN_ANALYSIS
+#  define LZ4HC_PATTERN_ANALYSIS 1
+#endif
+
 
 /*===    Dependency    ===*/
 #define LZ4_HC_STATIC_LINKING_ONLY
@@ -1146,7 +1161,7 @@ LZ4HC_InsertAndGetWiderMatch (
         }   }
 
         {   U32 const distNextMatch = DELTANEXTU16(chainTable, matchIndex);
-            if (patternAnalysis && distNextMatch==1 && matchChainPos==0) {
+            if (LZ4HC_PATTERN_ANALYSIS && patternAnalysis && distNextMatch==1 && matchChainPos==0) {
                 U32 const matchCandidateIdx = matchIndex-1;
                 size_t forwardPatternLength, backLength;
                 /* may be a repeated pattern */

-- 
2.34.1

