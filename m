Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663496;
	b=HXeWlaMxjWFV1SGsrM7q5XHYpiVdpgAUH2T3OKgUvIxBd6mWFF5GIR+FqKgXVOkZaJYn
	 QnjUJWtSCDg7N+AkrdQC9DJC0zZgAdUB76g2waHmmte2HM3Gx1LTPW1m7bJONmgNoHPIT
	 0Ddy7nqBQqp1nKfC7Enc4CiNMax+r80WIUxUDpv4W9aF0pFiMCZeQgOvyikOUNBjbi08Y
	 QluvXnT5KSSiRFIx6CNWIgN4FTHwGdte8V8n6rbGfm353EPnZYnU5nYJ58r/LTitzJ1Qh
	 o0AmMdD/rms7l8AKzeBWTjB83qSSVLrSx3LtMlbT1kJ8yvgjh7UnJDMAUNjkyhP7dOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663496;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=Xp+qYVKFuTKAIvUEJZSeuvqmGOh8x1ibwdqRhkRAEmw=;
	b=SQWl/lVm9O/BVxz7vHKE9HbU+Kqa8G9eYwxffbukv6SOUan5LI6CUhuqEji97yFXwSOV
	 cBftdvvI1TZR+F1wUqcj8/3KX+yt3Geb3E2uqfS97QIGmFmkLI1pdOheINQzCVId59hkU
	 9qxIza4280moU2XigUfW8y5zjpuSHasRaOwlek6EHYSM2V0Dhl2f+pK8ee7dzSRjJgZFn
	 Zrf+MWG3k5f1Fvolbps863LUyVA1QV8btKe50ZqgJohi/kHHCiZTN5Aj04zTZUFG7I0Rf
	 9NDOGECYc7xVz+9R5HmefPXYSyZ/N4PSm0oRU+zRr7EzJGWay/kCaQKpMSskhCowdTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=PSDy7OvM;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF6B2606A326;
	Mon,  7 Dec 2026 17:11:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF6B2606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=PSDy7OvM
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261207171132euoutp029658dd8994a2d59799d5d54b30f2fb41~vB_1xoWM22966529665euoutp02D;
	Mon,  7 Dec 2026 17:11:32 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261207171132euoutp029658dd8994a2d59799d5d54b30f2fb41~vB_1xoWM22966529665euoutp02D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796663492;
	bh=Xp+qYVKFuTKAIvUEJZSeuvqmGOh8x1ibwdqRhkRAEmw=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=PSDy7OvMKOpWU8Hntr+sHh+tN3P4jMUgeHU0DTBzza06y4QKnZwXmbQaenu7l6YXe
	 hLK/VB21LjOAU9E18iFwxiRlRY0OesA9TW8H+6QV8r0MjtsF33rMRCjHVpIqI7+64L
	 ssEeQRETEdWKcsie8i1vXLRSzsU6cvw4SBXfz9p0=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261207171132eucas1p2540548ffe3ef7f71beca56bfd2781ed8~vB_1ekfBu3020630206eucas1p2Q;
	Mon,  7 Dec 2026 17:11:32 +0000 (GMT)
Received: from [192.168.1.44] (unknown [106.210.136.40]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261207171130eusmtip2d8ae82f6f6f97cbeaf2852f9edcc85ed~vB_zoa7jL1885318853eusmtip2j;
	Mon,  7 Dec 2026 17:11:30 +0000 (GMT)
Message-ID: <db05d3a3-1452-4dd7-9f49-1f5a144a2f80@samsung.com>
Date: Mon, 7 Dec 2026 18:11:30 +0100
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
Subject: Re: [PATCH v3 13/18] zram: lz4hc: compress levels above 9 as level
 9
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers
	<ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, Justin Stitt
	<justinstitt@google.com>, Richard Henderson <richard.henderson@linaro.org>,
	Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>,
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer
	<tsbogend@alpha.franken.de>, "James E.J. Bottomley"
	<James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, Heiko
	Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, Alexander
	Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger
	<borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, Thomas
	Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, Minchan Kim <minchan@kernel.org>, Jens
	Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev,
	linux-alpha@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org,
	linux-s390@vger.kernel.org, linux-block@vger.kernel.org, Yann Collet
	<yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang
	<xiang@kernel.org>, Chao Yu <chao@kernel.org>, Jaegeuk Kim
	<jaegeuk@kernel.org>, Eric Biggers <ebiggers@kernel.org>, Herbert Xu
	<herbert@gondor.apana.org.au>, David Laight <david.laight.linux@gmail.com>,
	Sungguk <sungguk.na@samsung.com>, Jaehoon Chung <jh80.chung@samsung.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>, linux-erofs@lists.ozlabs.org,
	linux-f2fs-devel@lists.sourceforge.net, linux-crypto@vger.kernel.org,
	linux-mm@kvack.org, linux-doc@vger.kernel.org, Jonathan Corbet
	<corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Content-Language: en-US
From: Michal Wilczynski <m.wilczynski@samsung.com>
In-Reply-To: <axYIOrW13VTnj8D3@google.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261207171132eucas1p2540548ffe3ef7f71beca56bfd2781ed8
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202173411eucas1p14d1249acc61409955248334d8cb8e96a
X-EPHeader: CA
X-CMS-RootMailID: 20261202173411eucas1p14d1249acc61409955248334d8cb8e96a
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
	<CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
	<20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
	<axDTLreo7yRoRPrp@google.com>
	<2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>
	<axYIOrW13VTnj8D3@google.com>



On 12/7/26 02:14, Sergey Senozhatsky wrote:
> Hello Michal,
> 
> On (26/12/03 15:25), Michal Wilczynski wrote:
> [..]
>> Or I can drop the patch and pass the levels through unchanged.
> 
> Let's do that?
> 

Sure, v4 will drop it

Best regards,
-- 
Michal Wilczynski <m.wilczynski@samsung.com>
