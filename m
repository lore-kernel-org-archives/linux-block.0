Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936695;
	b=NS0zSSMELC+/HcrWXabuT4N2sTLH/RnDcNr9WRkjQbO19OVehTnk6biTZGTfkRIWHepB
	 bP/oOKxzT2fjm2y/DlkcQq9FbnVtaW05H7beL80hPPnKkQBcLW1+6jKWEXeXHuigscDaG
	 aSlqpZKiIjcLiL6iGzduryeztD1mpURPmkhQZn2M+caEf1qwKOAAc0G6OEMV2coVpQgzy
	 OEbbzRh3omB0GEcJI8L/+rES0jly7sYHMzGRUJP61EmHX14MpjVPaECTa2fnl+W4qBWK2
	 aIpSTS3zdrHmMsEwIVLbxBfVVlSmPxhqT97+MmIwxgRPQ/iny5OvWQps18dQudmg2Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936695;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Transfer-Encoding:Message-Id:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=SYDLz4i0yrrMY+m1Cr3os9h/p8TEbbAgLa9Dfye3acA=;
	b=kFAOFEX8ruqScQefIXAs5gbDq5BWi9CcQI/7dkCaqtqd43euBsnsYne1d7PGQdTBpEZO
	 dQ50JKJ0NN82m0guJ74FZNYfH2mdSRdJWQEQuBxbAcEGvYRRUQ/243oavFskRaKCrXQqV
	 Cw62cP4YxOZIDqEwKAefLJibR9uwEYtZFiraDfMYjX6T9H39aBjtPO+iqtzatn4S8nl6B
	 Rz+j0esbElNQLTcBk1TekZ5MPxBmeYpOrmZkSEizBB/vWrlXXx5Qp7uoxefVxj06bI2g6
	 q9ZrYAa+Kw7W/TFT5ohKlaRhQoJR6YEthsS4jttqxW11maVI5t0hFMfSE9o+mme4iUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=knb2Cdr2;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C470606A31D;
	Thu, 10 Dec 2026 21:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C470606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=knb2Cdr2
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261210210445euoutp01ac42484f807855175221e31d69276396~wAGUttG162393123931euoutp018;
	Thu, 10 Dec 2026 21:04:45 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261210210445euoutp01ac42484f807855175221e31d69276396~wAGUttG162393123931euoutp018
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796936685;
	bh=SYDLz4i0yrrMY+m1Cr3os9h/p8TEbbAgLa9Dfye3acA=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=knb2Cdr2UFvvVRZlXpl2bTRTGkA7lxz9lrTMFYorwxYJ/dhS8jxWThGVMDYzKe/D4
	 IJsTcLh+iQbC2aRKvrI6sLIWB/ubOu0HbIsudI+3gUeCuXJw03WHSXMALM2waV4YUg
	 M6h8ya7gLuRf3wVcvKdEJNCMt0+nAPSWowo4ZMYE=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261210210444eucas1p28bdc376b09cb8c7a1014675cd2db6745~wAGT2RWvy1769317693eucas1p2P;
	Thu, 10 Dec 2026 21:04:44 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261210210442eusmtip274842d4aef3a6b1e823f4a5a738c47a9~wAGR88DfR0680006800eusmtip2E;
	Thu, 10 Dec 2026 21:04:42 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Thu, 10 Dec 2026 22:04:29 +0100
Subject: [PATCH v4 05/18] f2fs: size the lz4hc context by the compression
 level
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
Message-Id: <20261210-lz4-vendor-upstream-v4-5-3e06db958eee@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1198;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=IFuAmEp6Ta/LEQ7fbeqUqTmrVP+ZbJbsbQXAX1fJbSY=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWRLC9+/63Vl0Y69+qv3GPXrGO/YNGvOpbI03Ylza010A
	9Ya8J1V6yhlYRDjYJAVU2Q5uzHaSPIfw9Py449/wcxhZQIZwsDFKQATyV/LyHDhh+PCVXf8hSpT
	fjm8XjLjYZyQ6Xq7vz/PF29nELsqtLiekWH2HmOd4k9sL4MvxZY/eCgjlfV6zjeLTZL/7KdMnrQ
	ybiYfAA==
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261210210444eucas1p28bdc376b09cb8c7a1014675cd2db6745
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261210210444eucas1p28bdc376b09cb8c7a1014675cd2db6745
X-EPHeader: CA
X-CMS-RootMailID: 20261210210444eucas1p28bdc376b09cb8c7a1014675cd2db6745
References: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
	<CGME20261210210444eucas1p28bdc376b09cb8c7a1014675cd2db6745@eucas1p2.samsung.com>

lz4_init_compress_ctx() allocates LZ4HC_MEM_COMPRESS bytes for any
non-zero lz4hc level. With the vendored LZ4 library that follows in this
series, levels 10 and up need a ~64K workspace after the state, so
allocate lz4hc_mem_compress(level) instead. It is LZ4HC_MEM_COMPRESS at
every level until then.

The context is sized by the level as it is already sized by lz4 vs
lz4hc: F2FS_IOC_SET_COMPRESS_OPTION, the only thing that changes an
inode's level, refuses an inode with dirty pages or blocks.

Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 fs/f2fs/compress.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/f2fs/compress.c b/fs/f2fs/compress.c
index d0e989254ffe4b86bc20194d9e0f8137a3efb4b8..39c1bfb3619a0732306b6b30e3063121e8162b21 100644
--- a/fs/f2fs/compress.c
+++ b/fs/f2fs/compress.c
@@ -252,7 +252,7 @@ static int lz4_init_compress_ctx(struct compress_ctx *cc)
 
 #ifdef CONFIG_F2FS_FS_LZ4HC
 	if (F2FS_I(cc->inode)->i_compress_level)
-		size = LZ4HC_MEM_COMPRESS;
+		size = lz4hc_mem_compress(F2FS_I(cc->inode)->i_compress_level);
 #endif
 
 	cc->private = f2fs_vmalloc(F2FS_I_SB(cc->inode), size);

-- 
2.34.1

