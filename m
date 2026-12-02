Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232838;
	b=b4U7B7noTslVh7AlBunHo2A+YVkbVmTU46IfZFiReAh4DeHduj9tIfrEeT7yeoVVPg+e
	 j/Lb/WEkmr/O1kpDwbXNB8P87+xzPsaM4rBcGFJ33WCwa/B4n7lZcaJ2+4+zeIMOZRXWi
	 mWsOIECp04aupTUt2ZI9HBVSa48iaBqYmUTgDTU8rHuSqcAagOi3v1vCjUdVPdYNIRObP
	 qBM7n6/4Mc7y8a5qNmHq42LM4kLMyCtS5hiett8QikMKd0Oo296t1vrB2VvCw2sIA0z9N
	 /sWym+HbO4qbCwKfWBlqdWvcbAWe47eDW35XVuEGQwlECp/4hltXNgGSDS/uVIpMT2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232838;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Transfer-Encoding:Message-Id:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=SYDLz4i0yrrMY+m1Cr3os9h/p8TEbbAgLa9Dfye3acA=;
	b=R33tdBSd6OaBIm0S+kOuiSD6HEUAdAqkxbkAzh5WI68HFGKCYiH6QKlTNvYPyLhemqBd
	 FEn0JazS/N/oyC0dYehBQsb6KTUN0vkPX1qVv4W7IRwzuzdT5t9JphfI2dGtNpmoKU0sn
	 bgCNm2J4KGWERrdsykpq+wb/AbqUzFx0Lc4+6KYZebtu8nBujFy0/E0pL5JM44HJA+Gp4
	 OTjaU02GvhR1WIjygpWkowcl5Y0gKTexrU+k64QP4RLAPmEbMiclVaEYHtuAwvkOHgJOR
	 icQ86O4Yd5rNFUYTv3d8oLG0ZyPtmh+0WbhwwcJlyQihluwA6A8Yhq42a3SmukSIDGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=awlpPaui;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F4FD606A322;
	Wed,  2 Dec 2026 17:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F4FD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=awlpPaui
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261202173355euoutp01473e4bc9ea46bb5786a53646bec608d4~tgD9WK9jL1910419104euoutp01i;
	Wed,  2 Dec 2026 17:33:55 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261202173355euoutp01473e4bc9ea46bb5786a53646bec608d4~tgD9WK9jL1910419104euoutp01i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796232835;
	bh=SYDLz4i0yrrMY+m1Cr3os9h/p8TEbbAgLa9Dfye3acA=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=awlpPauiKd6Upg3B1G2TlqC8pn0KnSSmCzHCIeUqhAbm5mlFyaFkzRqgmWxJyqOxG
	 DTAbSCwo7oauGvFok+2F30JvOAvEAh9f8/HukkVJxdAQez8uAsWtBreqqWlRUTejDZ
	 QkWPt1yVi3tWF6dq2yVdmeBOkA7BVq9NkDphgO1Q=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261202173355eucas1p2bef1631e0d36c6b85386b74974d3b315~tgD8lBz8H2481824818eucas1p2F;
	Wed,  2 Dec 2026 17:33:55 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261202173353eusmtip266dbdecad6dea5b1a982ab008317e102~tgD6r8YpV1324313243eusmtip21;
	Wed,  2 Dec 2026 17:33:53 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Wed, 02 Dec 2026 18:32:49 +0100
Subject: [PATCH v3 05/18] f2fs: size the lz4hc context by the compression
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
Message-Id: <20261202-lz4-vendor-upstream-v3-5-a53bffa82fbb@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1198;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=IFuAmEp6Ta/LEQ7fbeqUqTmrVP+ZbJbsbQXAX1fJbSY=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWQLhJXKJ+TM/xXOU970/H2iS/S7JEe9rnMTnUxv/dx3/
	8HW9bWtHaUsDGIcDLJiiixnN0YbSf5jeFp+/PEvmDmsTCBDGLg4BWAiyh2MDG3vXm5awX764ZIs
	i7br1yawXjNT2vvnIA+vs8w6Sf1jcSsZ/jt7zJY45scWqS8k1FZQE97Q/iMyd/8VS16BXXxGxze
	+5QQA
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261202173355eucas1p2bef1631e0d36c6b85386b74974d3b315
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202173355eucas1p2bef1631e0d36c6b85386b74974d3b315
X-EPHeader: CA
X-CMS-RootMailID: 20261202173355eucas1p2bef1631e0d36c6b85386b74974d3b315
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
	<CGME20261202173355eucas1p2bef1631e0d36c6b85386b74974d3b315@eucas1p2.samsung.com>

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

