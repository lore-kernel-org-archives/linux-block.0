Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936723;
	b=WC0ubZIjXqb3cpY8lQ8ny2EJo6davt8qkQGWtfzIdTGDH0mS8iNhqhFPGCxiopzXfUui
	 8cN0OhaSvxAJmD3IERx2x+rLHcti9znOaQAbTONr0Zqx/EuF/y5GbR+7Fnf8G87cXDWCC
	 T90m9XoVeqF0dUPn9MYs/0h6qxxxnaH553EIof9sV+g6uv4Uu2K+bA4YOKJGnIzQEFi0t
	 SDV4AgutvWrLUG/rS80ypDfpGSt6sUeAtHDDrKYaY5Vlw9e1aeRhlQzoxMyfmnjq/rL8l
	 CJ9IhVnbZQsBaM+ambcMwHCROb9GBIHqwhiQVARe3JOuUNMk5ItuAWK8XnmGus/ULJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936723;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Transfer-Encoding:Message-Id:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=C3z9ALj10j4TzorL0WKGZtTQH65NrToviXFF8ZhS2Ng=;
	b=F+IkMaU6Kde100wFVfxvALFcwlNDZTWblfdheYUxsxRdR49CAYBh7Wgh3rM19bY/h661
	 TyjuwRXTi4WpWWvzYgb29A6n03mRvGJtp2R8PwuL41XsLR5MbURzU+JemTYOheptWA8H0
	 szPHA462vqkcgUmJssUN1dZQUu99y1DTrwBs7Hb55/lK+4vQXRsEVH9qfeFt9QGTRp2lr
	 tKMPgPUp9Ug/Uu0qh/jqB/kAuVviDwXfHiL5JcDXdRjfj6w6cr/hELz9c6qbLIDvuDmTU
	 KGRs6277Jn4PEVE98h0i+3Un9Ino4hu7aJTnZT+w8rmq8dqCDKILjs8jrTBukEEjabg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=W0j+ncGU;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99341606A6B2;
	Thu, 10 Dec 2026 21:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99341606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=W0j+ncGU
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261210210513euoutp02ab01486bd18923ce4fcf88cad5fff033~wAGuFgVD50166201662euoutp02S;
	Thu, 10 Dec 2026 21:05:13 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261210210513euoutp02ab01486bd18923ce4fcf88cad5fff033~wAGuFgVD50166201662euoutp02S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796936713;
	bh=C3z9ALj10j4TzorL0WKGZtTQH65NrToviXFF8ZhS2Ng=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=W0j+ncGUnex63YJVYALOJ8BedmHyAyraCjf8vHAUVmgSlrbMMdg4VuV+8XrcktKbN
	 pHKh2qdGUWh4WUtFnCWXAbJ2z/9kHuSrN7XTyWrT7qLnO1RjR8ObhZFuFbh+UmejxN
	 Y8nXUWNOwvRXD0w5qKt6P3fgRcg97e3PCI4pgAYs=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261210210512eucas1p209f4f141f355899c46eef5490aae303c~wAGtZ15Yf1771217712eucas1p2Z;
	Thu, 10 Dec 2026 21:05:12 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261210210510eusmtip2eca835665dcb91d584aea8153ec009cf~wAGrj0SSW0680006800eusmtip2M;
	Thu, 10 Dec 2026 21:05:10 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Thu, 10 Dec 2026 22:04:42 +0100
Subject: [PATCH v4 18/18] MAINTAINERS: add an entry for the LZ4 compression
 library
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
Message-Id: <20261210-lz4-vendor-upstream-v4-18-3e06db958eee@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1440;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=edW1XvzWLnD1vamiKj8Gai+lonnzxRwSro+Il4aK5Xk=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWRLCz/oPrr/8WeHe/pLm/2P/Hjs/HgHG9Nf2+ZHuyoTj
	y4u8Ixa2FHKwiDGwSArpshydmO0keQ/hqflxx//gpnDygQyhIGLUwAm0l7IyDD1/Xd59RfBTFd5
	bA9WPm0QX65/SOHift5z8461fJPd5ifB8FfaQ/a9FV9n7KQX8SdcJ86ylNj1fOaN8h9h31N/60k
	LnmUGAA==
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261210210512eucas1p209f4f141f355899c46eef5490aae303c
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261210210512eucas1p209f4f141f355899c46eef5490aae303c
X-EPHeader: CA
X-CMS-RootMailID: 20261210210512eucas1p209f4f141f355899c46eef5490aae303c
References: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
	<CGME20261210210512eucas1p209f4f141f355899c46eef5490aae303c@eucas1p2.samsung.com>

lib/lz4/ has never had one: get_maintainer.pl returns only the LKML
fallback for every file in it, including include/linux/lz4.h, which eight
subsystems build against.

The entry also takes lib/decompress_unlz4.c and its header, which
decode LZ4 kernel images and initramfs through lib/lz4, the way XZ
EMBEDDED covers its own equivalents, and crypto/lz4.c and crypto/lz4hc.c,
the crypto API wrappers zswap uses, as ZSTD takes crypto/zstd.c.

This matters more once lib/lz4 is vendored upstream sources: someone
has to bump them to new upstream releases and decide what the
kernel-side glue may do. I am willing to do that, so add myself as its
maintainer.

Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 857ad039c99721cce8346611c3f4312b14b237af..3eacac286443a933ff9f1ea523ba5f3b5d562ba7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -16105,6 +16105,16 @@ S:	Supported
 F:	drivers/net/pcs/pcs-lynx.c
 F:	include/linux/pcs-lynx.h
 
+LZ4 COMPRESSION LIBRARY
+M:	Michal Wilczynski <m.wilczynski@samsung.com>
+S:	Maintained
+F:	crypto/lz4.c
+F:	crypto/lz4hc.c
+F:	include/linux/decompress/unlz4.h
+F:	include/linux/lz4.h
+F:	lib/decompress_unlz4.c
+F:	lib/lz4/
+
 M68K ARCHITECTURE
 M:	Geert Uytterhoeven <geert@linux-m68k.org>
 L:	linux-m68k@lists.linux-m68k.org

-- 
2.34.1

