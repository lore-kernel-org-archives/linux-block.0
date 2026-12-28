Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798471837;
	b=x+HIJYD+HqwAuK/i8SGyN9ZykYPRq0tHmUeMyYN8sl9RGyRzToOUqb2ERbvdsPqSOjZD
	 N1Ce3qQ9N88swtZs5U5kXBlSM5jGcZTPOnCGrRkblREeG5p+ACGxa42Aa7LomZ1AKeaNE
	 rjRxBAOXFqYdxk24XkFKudu5VNs8tbuaQzeDUWAde1+ufQKUFQ8mRqq5etbhkpMJ6PnTQ
	 vXWfbEX3VtcrxMvrSIxkaCSx3pS7aukKdGGi4oNSIDHGV9a/tUPcYn5omTDF1AkHVXHkY
	 v1vrE1RA/30I3+Yo9uMyToYZkY1aNPuhsLRm/6+qH7iqExDMjIP1P+fZfdXyljHPSxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798471837;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=pIiVDxZ0Ky9sTiFvTNJOqvNiNsgTuOfTMy0lRKkizwM=;
	b=xZqPvr5SAFP+zrm8qutuM7l1yNUiWbiEbiHLPWWGWcomBXQDb3GKUWmdBZLX4GFCpGmR
	 RMS6cTfc7og37N70RRkIqZY76N1MyDxiWBkP3FfcBv7uk7+U+7tSEv/uFrCp+QBZ/YQpA
	 barPb/DSI6iKHFhrc/MSvOe09JayjLfh929JhIC1ncm8KrU7eOH16F02+QW0yhBasaGwW
	 5nWcHCbwV+TY9wjbbdslESvFAJ6zWg63u2aG3+D0H1NWb305JhszvXs1zbVQcEzLMt3Wq
	 qFgJrvtF0xnP3nAJCOWnUvuaIJy2xLNvRlEIokKbJxuLMocRa9fkBkdXWZ9J1LIH1ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=I8H714R7;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 644A7606A335;
	Mon, 28 Dec 2026 15:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 644A7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=I8H714R7
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261228153034euoutp020017fea392b04f297d89405bc6e6de79~1dJrNB4G61428814288euoutp02w;
	Mon, 28 Dec 2026 15:30:34 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261228153034euoutp020017fea392b04f297d89405bc6e6de79~1dJrNB4G61428814288euoutp02w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1798471834;
	bh=pIiVDxZ0Ky9sTiFvTNJOqvNiNsgTuOfTMy0lRKkizwM=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=I8H714R76Rd0NjLkjQ4nyrXZKiNy/ihDkEgQM/7lEijWA4+fKzMeb3DPYQev3W2vH
	 Ba0JL/cv4MsRmYwppJRdRS5KTtRvx3UHd2slB6NBNtglLWGUlkQwsJBkMG9rRDooqV
	 4U4XVsEIvn4jnvPL2/CB+xeEDYhozFVVfzTN6JFo=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261228153033eucas1p1fb359db808c51480ad3a5ed07c8bc113~1dJqdFXBA2124921249eucas1p1Y;
	Mon, 28 Dec 2026 15:30:33 +0000 (GMT)
Received: from [192.168.1.44] (unknown [106.210.136.40]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261228153031eusmtip17721d89d6f7ffe33bef8b6e5adacc00c~1dJogy9bl2546225462eusmtip1x;
	Mon, 28 Dec 2026 15:30:31 +0000 (GMT)
Message-ID: <6cb8cee1-ab47-4b11-ab32-40cbfaa8756b@samsung.com>
Date: Mon, 28 Dec 2026 16:30:31 +0100
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 00/18] lib/lz4: stop forking upstream LZ4, vendor it
 instead
To: Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers
	<ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, Justin Stitt
	<justinstitt@google.com>, Richard Henderson <richard.henderson@linaro.org>,
	Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>,
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer
	<tsbogend@alpha.franken.de>, "James E.J. Bottomley"
	<James.Bottomley@HansenPartnership.com>, Helge Deller <deller@gmx.de>, Heiko
	Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, Alexander
	Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger
	<borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, Thomas
	Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, Minchan Kim <minchan@kernel.org>, Sergey
	Senozhatsky <senozhatsky@chromium.org>, Jens Axboe <axboe@kernel.dk>, Andrew
	Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, llvm@lists.linux.dev,
	linux-alpha@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org,
	linux-s390@vger.kernel.org, linux-block@vger.kernel.org, Yann Collet
	<yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang
	<xiang@kernel.org>, Juhyung Park <qkrwngud825@gmail.com>, Chao Yu
	<chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>, Eric Biggers
	<ebiggers@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, David
	Laight <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>,
	Jaehoon Chung <jh80.chung@samsung.com>, Marek Szyprowski
	<m.szyprowski@samsung.com>, linux-erofs@lists.ozlabs.org,
	linux-f2fs-devel@lists.sourceforge.net, linux-crypto@vger.kernel.org,
	linux-mm@kvack.org, linux-doc@vger.kernel.org, Jonathan Corbet
	<corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Content-Language: en-US
From: Michal Wilczynski <m.wilczynski@samsung.com>
In-Reply-To: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261228153033eucas1p1fb359db808c51480ad3a5ed07c8bc113
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261210210434eucas1p1e165b4d5f8128a98ec8fdf044fc54af3
X-EPHeader: CA
X-CMS-RootMailID: 20261210210434eucas1p1e165b4d5f8128a98ec8fdf044fc54af3
References: <CGME20261210210434eucas1p1e165b4d5f8128a98ec8fdf044fc54af3@eucas1p1.samsung.com>
	<20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>



On 12/10/26 22:04, Michal Wilczynski wrote:
> The in-kernel LZ4 is a fork. The decompressor was last synced with
> upstream v1.8.3 in 2018 and the compressor with v1.7.3 in 2017, both by
> hand. Upstream has made over 600 commits against lib/ since, and the gap
> is maintained one cherry-pick at a time.
> 
> That has left real bugs in place: for example, the forked
> LZ4_decompress_fast() has no bounds checks on its input, so corrupted
> input reads past its end and before the output buffer.
> 
> This series vendors the upstream sources unmodified and adapts them at
> build time, so a re-sync becomes a directory copy:
> 
>   upstream/lz4.c, upstream/lz4.h    verbatim upstream sources
>   upstream/lz4hc.c, upstream/lz4hc.h
>   lz4_deps.h                        the build environment
>   lz4_kernel_api.h                  hands the LZ4 names back
>   freestanding/                     ISO C headers -nostdinc drops
>   lz4_compress.c                    the kernel's entry points
>   lz4_decompress.c
>   lz4hc_compress.c
> 
> 
> ---
> Michal Wilczynski (17):
>       lib/decompress_unlz4: use LZ4_decompress_safe() before boot
>       lib/lz4: remove LZ4_decompress_fast() and its variants
>       lib/lz4: add lz4hc_mem_compress()
>       zram: lz4/lz4hc: size the streams by the library's constants
>       f2fs: size the lz4hc context by the compression level
>       lib/lz4: import upstream LZ4 sources verbatim
>       lib/lz4: take upstream's larger in-place decompression margin
>       lib/lz4: take upstream's rename of the local variable current
>       lib/lz4: take upstream's lz4hc pattern analysis rework
>       lib/lz4: take upstream's lz4hc hash chain search without a dictionary
>       lib/lz4: add the build environment for the vendored sources
>       arch: boot: put the LZ4 freestanding headers on the decompressor path
>       lib/lz4: switch the compressor to the vendored sources
>       lib/lz4: switch the HC compressor to the vendored sources
>       lib/lz4: switch the decompressor to the vendored sources
>       lib/lz4: replace lz4_kernel_api.h's prototypes with <linux/lz4.h>
>       MAINTAINERS: add an entry for the LZ4 compression library
> 
> S. Biplab Raut (1):
>       lib/lz4: add KUnit tests for compression and decompression
> 
>  Documentation/filesystems/f2fs.rst   |    2 +
>  MAINTAINERS                          |   10 +
>  arch/alpha/boot/compressed/Makefile  |    3 +
>  arch/arm/boot/compressed/Makefile    |    3 +
>  arch/mips/boot/compressed/Makefile   |    4 +
>  arch/parisc/boot/compressed/Makefile |    3 +
>  arch/s390/boot/Makefile              |    3 +
>  arch/x86/boot/compressed/Makefile    |    3 +
>  drivers/block/zram/backend_lz4.c     |    6 +-
>  drivers/block/zram/backend_lz4hc.c   |   13 +-
>  fs/f2fs/compress.c                   |    2 +-
>  include/linux/lz4.h                  |  261 +--
>  lib/Kconfig                          |   15 +
>  lib/decompress_unlz4.c               |   22 +-
>  lib/lz4/.kunitconfig                 |    5 +
>  lib/lz4/Makefile                     |   17 +-
>  lib/lz4/freestanding/limits.h        |   14 +
>  lib/lz4/freestanding/stddef.h        |   15 +
>  lib/lz4/freestanding/stdint.h        |   14 +
>  lib/lz4/freestanding/string.h        |   14 +
>  lib/lz4/lz4_compress.c               |  946 +----------
>  lib/lz4/lz4_decompress.c             |  724 +--------
>  lib/lz4/lz4_deps.h                   |  119 ++
>  lib/lz4/lz4_kernel_api.h             |   34 +
>  lib/lz4/lz4defs.h                    |  247 ---
>  lib/lz4/lz4hc_compress.c             |  799 +--------
>  lib/lz4/tests/Makefile               |    2 +
>  lib/lz4/tests/lz4_kunit.c            |  912 +++++++++++
>  lib/lz4/upstream/lz4.c               | 2955 ++++++++++++++++++++++++++++++++++
>  lib/lz4/upstream/lz4.h               |  873 ++++++++++
>  lib/lz4/upstream/lz4hc.c             | 2348 +++++++++++++++++++++++++++
>  lib/lz4/upstream/lz4hc.h             |  402 +++++
>  32 files changed, 8038 insertions(+), 2752 deletions(-)
> ---
> base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
> change-id: 20260904-lz4-vendor-upstream-4bc2202d0ffc
> 
> Best regards,

Hi,

Upstream LZ4 has released v1.12.0, which contains the four upstream
commits patches 7-10 carry. When I'm back on 7 January I'll send v5,
rebased on v7.5-rc1 and importing v1.12.0 directly, so those four
patches go away.

Best regards,
-- 
Michal Wilczynski <m.wilczynski@samsung.com>
