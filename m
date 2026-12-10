Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936699;
	b=0+3jNjbCthjRitXvwaF6JJNVfX+ljIFFM5OcZF9hbKxlRdYy6NaZ0OQVOCR96BCoqFGA
	 Oozepf4rk+IPVF9PPtB5uMW1MUOS1iaSwiNfRWKwaaCAkZ98dkrCW2IkqhMMAKvWIRPmB
	 IU3h7nFPlGMjAK+3HDp7R25duljGH8VobucMBREq09X9IMXQknqfRR857F7FScoVXbqwr
	 XuURDsJP3b/PLUeprnRRxd/1fVXLLpwNxMa2hZvnpTh25dI5pYxVsoMWJaCQvO+qwLOZx
	 HtuC1TwRHC4uSEPnQasurf7g0jorBKK6rBLZg6cdnGavnTkKCE1bcOxrR/1cCjr0TDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936699;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Transfer-Encoding:Message-Id:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=OvbwtH45qc1XVjHOaq4EjlWXAoabrtBWG7rNfRyGSiA=;
	b=rwqxK7n/VYtgejDBlms1cq3OMmWnjpC9WkRcc4Y2ZIFn/75tNXXbGU05v8Ywx94Q2/o2
	 aRa2gv2SQQ2haGjelItce6Cfo7OzNpbKecENBFMBP4jNKmjVeVLgrs3CtSf5UpXve/JCP
	 U7TWaWaf6+VzaKU41MCYxk5/+OAY7lUtWcQP/hI/wtl8/1ipX/RxApvn53ppa5RgTPHYw
	 wtJwj3p9cEcTHxeu74dNBtHC+jN1ihRK6k0CnCJHoC4h3ARPeWgCpscXzEexP4giDcTiI
	 d+isd9AjzspkiB/90PzNYopPaVBm6BKho61bpuoGvDyinoFmJCqqANPP8YgrTdyF1iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=ORkDRQie;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E84606A6BE;
	Thu, 10 Dec 2026 21:04:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79E84606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=ORkDRQie
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261210210453euoutp012bee9014dcdeda7ec8779e6eac8d9fed~wAGcNc-pv0172801728euoutp01Y;
	Thu, 10 Dec 2026 21:04:53 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261210210453euoutp012bee9014dcdeda7ec8779e6eac8d9fed~wAGcNc-pv0172801728euoutp01Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796936693;
	bh=OvbwtH45qc1XVjHOaq4EjlWXAoabrtBWG7rNfRyGSiA=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=ORkDRQieGHRnPV6g5SWGN5lIypEIzW56ZmWls+fYKDntcpuWGGrf/5OOqoLhmVzws
	 20jxn2IZpZ2Obn6g2zrsGyKpPJ2gTljUgaLQ7TvH5r+aOYRRRYPSR77TwpDoCAoUbx
	 DjDL54g+BkasEPmfMIUGguR3jkPTp6om83lTCWik=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261210210453eucas1p250347dcb5f1bb8533c3c52943251537d~wAGb8gu-b1766817668eucas1p2V;
	Thu, 10 Dec 2026 21:04:53 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261210210451eusmtip28c93b64e9386c3b603033709474972ba~wAGaEg9a-2762327623eusmtip2V;
	Thu, 10 Dec 2026 21:04:51 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Thu, 10 Dec 2026 22:04:33 +0100
Subject: [PATCH v4 09/18] lib/lz4: take upstream's lz4hc pattern analysis
 rework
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
Message-Id: <20261210-lz4-vendor-upstream-v4-9-3e06db958eee@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=11910;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=e3rHxThLCJGxcqwnV/9hn/c7/fd27Hrgq+03nh4UCU0=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWRLC99X/vD739G/i1I8p4nFGIfWTvJnMjCcIVayPfRFY
	V7wzsPuHaUsDGIcDLJiiixnN0YbSf5jeFp+/PEvmDmsTCBDGLg4BWAi2r8YGaZcXmqRNlXnRS5/
	gszbo9tq4/4Ful3asUzBvmiagOTEl8GMDM0CX4xaNafrHGd+2evPp6RoZ385sCDRl/PfqoNHq1d
	85AYA
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261210210453eucas1p250347dcb5f1bb8533c3c52943251537d
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261210210453eucas1p250347dcb5f1bb8533c3c52943251537d
X-EPHeader: CA
X-CMS-RootMailID: 20261210210453eucas1p250347dcb5f1bb8533c3c52943251537d
References: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
	<CGME20261210210453eucas1p250347dcb5f1bb8533c3c52943251537d@eucas1p2.samsung.com>

lz4hc levels 3 to 9 spend most of their time in the hash chain search
of LZ4HC_InsertAndGetWiderMatch(). In v1.11.1, levels 3-8 carry the
code of the level 9+ pattern analysis in that loop, selected at run
time, and at level 9 pattern analysis runs on every short run of a
repeated byte, such as the zero high bytes of integers in program
memory. On the 4K pages zram compresses, v1.11.1's lz4hc is 2-7%
slower than the fork at levels 3 and 6, and with a dictionary about a
third slower at level 9.

Take upstream commit e04b4e2a86fa ("lz4hc: pattern analysis compiled
out of levels 3-8, and only for long runs at levels 9-10"), lz4 PR
#2230 by Yann Collet, on upstream's dev branch after v1.11.1, applied
to upstream/lz4hc.c unmodified; its NEWS entry is left out. Levels 3-8
get a search without pattern analysis, and at levels 9 and 10 it
starts only on runs of at least 24 bytes. Output is unchanged except at
levels 9 and 10, where it grows by up to 0.2% on 4K pages. Nothing
builds upstream/ yet. The next re-sync to a release that has the
change replaces this patch.

Link: https://github.com/lz4/lz4/pull/2230
Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 lib/lz4/upstream/lz4hc.c | 57 +++++++++++++++++++++++++++++++++---------------
 1 file changed, 39 insertions(+), 18 deletions(-)

diff --git a/lib/lz4/upstream/lz4hc.c b/lib/lz4/upstream/lz4hc.c
index b394c3961d35d80a8e89a4b0838ff8eea42adfe6..647fa752cbf8ecf838c0808759f7c08e8bdf2b61 100644
--- a/lib/lz4/upstream/lz4hc.c
+++ b/lib/lz4/upstream/lz4hc.c
@@ -978,6 +978,15 @@ static int LZ4HC_protectDictEnd(U32 const dictLimit, U32 const matchIndex)
 
 typedef enum { rep_untested, rep_not, rep_confirmed } repeat_state_e;
 
+/* Pattern analysis : a run of a repeated byte (or 2 alternating bytes) is measured,
+ * so the search jumps over it instead of following the chain through it, one position at a time.
+ * pa_longRuns : only when the run at ip is at least LZ4HC_PA_RUN_MIN bytes long :
+ * runs of a few bytes are common (ex: zero high bytes of integers), and on them,
+ * following the chain costs less than measuring segments.
+ * Levels without it compile it out : its code slows down the search loop. */
+typedef enum { pa_off, pa_longRuns, pa_all } patternAnalysis_e;
+#define LZ4HC_PA_RUN_MIN 24
+
 /* LZ4HC_sparsestChain() :
  * A longer match must also match at every position of the current one (at @matchIndex, @longest bytes).
  * Finds, among these positions, the chain jumping farthest back (sampled, with acceleration).
@@ -1053,7 +1062,7 @@ LZ4HC_InsertAndGetWiderMatch (
         const BYTE* const iLowLimit, const BYTE* const iHighLimit,
         int longest,
         const int maxNbAttempts,
-        const int patternAnalysis, const int chainSwap,
+        const patternAnalysis_e patternAnalysis, const int chainSwap,
         const dictCtx_directive dict,
         const HCfavor_e favorDecSpeed)
 {
@@ -1140,7 +1149,7 @@ LZ4HC_InsertAndGetWiderMatch (
         }   }
 
         {   U32 const distNextMatch = DELTANEXTU16(chainTable, matchIndex);
-            if (patternAnalysis && distNextMatch==1 && matchChainPos==0) {
+            if ((patternAnalysis != pa_off) && distNextMatch==1 && matchChainPos==0) {
                 U32 const matchCandidateIdx = matchIndex-1;
                 size_t forwardPatternLength, backLength;
                 /* may be a repeated pattern */
@@ -1148,8 +1157,8 @@ LZ4HC_InsertAndGetWiderMatch (
                     if ( ((pattern & 0xFFFF) == (pattern >> 16))
                       &  ((pattern & 0xFF)   == (pattern >> 24)) ) {
                         DEBUGLOG(7, "Repeat pattern detected, char %02X", pattern >> 24);
-                        repeat = rep_confirmed;
                         srcPatternLength = LZ4HC_countPattern(ip+sizeof(pattern), iHighLimit, pattern) + sizeof(pattern);
+                        repeat = ((patternAnalysis == pa_longRuns) && (srcPatternLength < LZ4HC_PA_RUN_MIN)) ? rep_not : rep_confirmed;
                     } else {
                         repeat = rep_not;
                 }   }
@@ -1242,7 +1251,7 @@ LZ4_FORCE_INLINE LZ4HC_match_t
 LZ4HC_InsertAndFindBestMatch(LZ4HC_CCtx_internal* const hc4,   /* Index table will be updated */
                        const BYTE* const ip, const BYTE* const iLimit,
                        const int maxNbAttempts,
-                       const int patternAnalysis,
+                       const patternAnalysis_e patternAnalysis,
                        const dictCtx_directive dict)
 {
     DEBUGLOG(7, "LZ4HC_InsertAndFindBestMatch");
@@ -1267,11 +1276,11 @@ LZ4_FORCE_INLINE int LZ4HC_compress_hashChain (
     int const maxOutputSize,
     int maxNbAttempts,
     const limitedOutput_directive limit,
-    const dictCtx_directive dict
+    const dictCtx_directive dict,
+    const patternAnalysis_e patternAnalysis
     )
 {
     const int inputSize = *srcSizePtr;
-    const int patternAnalysis = (maxNbAttempts > 128);   /* levels 9+ */
 
     const BYTE* ip = (const BYTE*)src;
     const BYTE* anchor = ip;
@@ -1446,7 +1455,8 @@ static int LZ4HC_compress_optimal( LZ4HC_CCtx_internal* ctx,
     int const nbSearches, int const nbSearchesSeq, int const targetLength,
     const limitedOutput_directive limit,
     const dictCtx_directive dict,
-    const HCfavor_e favorDecSpeed);
+    const HCfavor_e favorDecSpeed,
+    const patternAnalysis_e patternAnalysis);
 
 static int
 LZ4HC_compress_generic_internal (
@@ -1481,15 +1491,23 @@ LZ4HC_compress_generic_internal (
                                 src, dst, srcSizePtr, dstCapacity,
                                 limit, dict);
         } else if (cParam.strat == lz4hc) {
-            result = LZ4HC_compress_hashChain(ctx,
+            /* 2 instances : levels 3-8 without pattern analysis, level 9 with it */
+            if (cParam.nbSearches > 128)
+                result = LZ4HC_compress_hashChain(ctx,
+                                src, dst, srcSizePtr, dstCapacity,
+                                cParam.nbSearches, limit, dict, pa_longRuns);
+            else
+                result = LZ4HC_compress_hashChain(ctx,
                                 src, dst, srcSizePtr, dstCapacity,
-                                cParam.nbSearches, limit, dict);
+                                cParam.nbSearches, limit, dict, pa_off);
         } else {
             assert(cParam.strat == lz4opt);
+            /* level 10 : pattern analysis only for long runs, like level 9 ;
+             * levels 11-12 : their longer searches need it on short runs too */
             result = LZ4HC_compress_optimal(ctx,
                                 src, dst, srcSizePtr, dstCapacity,
                                 cParam.nbSearches, cParam.nbSearchesSeq, (int)cParam.targetLength, limit,
-                                dict, favor);
+                                dict, favor, (cLevel <= LZ4HC_CLEVEL_OPT_MIN) ? pa_longRuns : pa_all);
         }
         if ((limit == fillOutput) && (result > 0) && (*srcSizePtr < srcSize)) {
             /* fillOutput : compression stopped before the end of input.
@@ -1946,12 +1964,13 @@ LZ4HC_FindLongestMatch(LZ4HC_CCtx_internal* const ctx,
                        const BYTE* ip, const BYTE* const iHighLimit,
                        int nbSearches,
                        const dictCtx_directive dict,
-                       const HCfavor_e favorDecSpeed)
+                       const HCfavor_e favorDecSpeed,
+                       const patternAnalysis_e patternAnalysis)
 {
     LZ4HC_match_t const match0 = { 0 , 0, 0 };
     /* note : LZ4HC_InsertAndGetWiderMatch() can extend a match backward (md.back < 0),
      * but not here, since iLowLimit == ip */
-    LZ4HC_match_t md = LZ4HC_InsertAndGetWiderMatch(ctx, ip, ip, iHighLimit, MINMATCH-1, nbSearches, 1 /*patternAnalysis*/, 1 /*chainSwap*/, dict, favorDecSpeed);
+    LZ4HC_match_t md = LZ4HC_InsertAndGetWiderMatch(ctx, ip, ip, iHighLimit, MINMATCH-1, nbSearches, patternAnalysis, 1 /*chainSwap*/, dict, favorDecSpeed);
     assert(md.back == 0);
     if (md.len < MINMATCH) return match0;
     if (favorDecSpeed) {
@@ -2041,6 +2060,7 @@ LZ4HC_compress_optimal_internal(LZ4HC_CCtx_internal* ctx,
                                 const limitedOutput_directive limit,
                                 const dictCtx_directive dict,
                                 const HCfavor_e favorDecSpeed,
+                                const patternAnalysis_e patternAnalysis,
                                 LZ4HC_optimal_t* const opt)
 {
     const BYTE* ip = (const BYTE*) source;
@@ -2076,7 +2096,7 @@ LZ4HC_compress_optimal_internal(LZ4HC_CCtx_internal* ctx,
         int lastSeqPos;         /* position of the last sequence to encode */
         LZ4HC_match_t lastSeq;
 
-        LZ4HC_match_t const firstMatch = LZ4HC_FindLongestMatch(ctx, ip, matchlimit, nbSearches, dict, favorDecSpeed);
+        LZ4HC_match_t const firstMatch = LZ4HC_FindLongestMatch(ctx, ip, matchlimit, nbSearches, dict, favorDecSpeed, patternAnalysis);
         if (firstMatch.len==0) { ip++; continue; }
 
         if (firstMatch.len > sufficientLen) {
@@ -2111,7 +2131,7 @@ LZ4HC_compress_optimal_internal(LZ4HC_CCtx_internal* ctx,
                 nbS = nbSearchesSeq;
             }
 
-            newMatch = LZ4HC_FindLongestMatch(ctx, curPtr, matchlimit, nbS, dict, favorDecSpeed);
+            newMatch = LZ4HC_FindLongestMatch(ctx, curPtr, matchlimit, nbS, dict, favorDecSpeed, patternAnalysis);
             if (!newMatch.len) continue;
 
             if ( (newMatch.len > sufficientLen)
@@ -2188,13 +2208,14 @@ static int LZ4HC_compress_optimal ( LZ4HC_CCtx_internal* ctx,
                                     int const targetLength,
                                     const limitedOutput_directive limit,
                                     const dictCtx_directive dict,
-                                    const HCfavor_e favorDecSpeed)
+                                    const HCfavor_e favorDecSpeed,
+                                    const patternAnalysis_e patternAnalysis)
 {
     LZ4_STATIC_ASSERT(LZ4_STREAMHC_EXTSIZE == sizeof(LZ4_streamHC_t) + sizeof(LZ4HC_optimal_t) * (LZ4_OPT_NUM + TRAILING_LITERALS));
     if (ctx->hasWorkspace) {   /* extended state : the buffer follows it */
         LZ4HC_optimal_t* const opt = (LZ4HC_optimal_t*)(void*)((BYTE*)ctx + sizeof(LZ4_streamHC_t));
         return LZ4HC_compress_optimal_internal(ctx, source, dst, srcSizePtr, dstCapacity,
-                    nbSearches, nbSearchesSeq, targetLength, limit, dict, favorDecSpeed, opt);
+                    nbSearches, nbSearchesSeq, targetLength, limit, dict, favorDecSpeed, patternAnalysis, opt);
     }
   { /* plain state */
 #if defined(LZ4HC_HEAPMODE) && LZ4HC_HEAPMODE==1
@@ -2202,13 +2223,13 @@ static int LZ4HC_compress_optimal ( LZ4HC_CCtx_internal* ctx,
     int result;
     if (opt == NULL) return 0;
     result = LZ4HC_compress_optimal_internal(ctx, source, dst, srcSizePtr, dstCapacity,
-                    nbSearches, nbSearchesSeq, targetLength, limit, dict, favorDecSpeed, opt);
+                    nbSearches, nbSearchesSeq, targetLength, limit, dict, favorDecSpeed, patternAnalysis, opt);
     FREEMEM(opt);
     return result;
 #else
     LZ4HC_optimal_t opt[LZ4_OPT_NUM + TRAILING_LITERALS];   /* ~64 KB, which can be a bit large for some stacks... */
     return LZ4HC_compress_optimal_internal(ctx, source, dst, srcSizePtr, dstCapacity,
-                    nbSearches, nbSearchesSeq, targetLength, limit, dict, favorDecSpeed, opt);
+                    nbSearches, nbSearchesSeq, targetLength, limit, dict, favorDecSpeed, patternAnalysis, opt);
 #endif
   }
 }

-- 
2.34.1

