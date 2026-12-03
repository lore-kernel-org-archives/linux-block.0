Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307959;
	b=pFpa5Gam4q38PrSXlheZnAmwxu68yo9L9JKCsCVOEFaoidPr+uw6RPlydCvEQiW5l60C
	 5Z4z+jwwzgN2w+KceToLjrbmHDNezqobG1/W+aIr6oZjAyOI0mse2II3ZEvr0NCKtuIzn
	 wzyStBJQuqk/Vw1INniq42nCAVKadEgJGgzgIdgeY+pEb4JfPRRAdljDdLNIBN5MnjHfT
	 WvXbOVMaTFYBRoklVPH0D8WDY4lhcwxanAgJSWExg+c4+yLs9KUlMGOA+AfWLYziMkQhU
	 P+khrfivdtk+BeRoT0INF3e8HP2DKbgwmsifdXOCD66P/9c7G9zYc7haXx/9NfqaEKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307959;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=xpVZ11790A2UXPMOGjW0YfSLVhZmx51Em8TR4XMl9dc=;
	b=kEUF9NAyBqY+Vm2gISGwaXf+kDa7qX4QLKiZ6vBaFPlf7EaouPl8KkobVLAf3OxDNY8h
	 g7Stt1MMTMatJMln8S1ew0F7/INVXq7+3sEW0flHiZILGdH3PKoW7JXrBvwqDSikLY06b
	 6y4Fgv0ofIhtICiATnoSCDegs67M/cyCPK9oRfDHYZd0el8C04VTHAFz25b0LAXty1327
	 TfNy0xE2POM71elAvRjqTp41Yj9nn/y9o6gYf6QggrpEdVl1e7ksVTREdS+iy7qoAF4+2
	 HmAaMrMQRaILcIyKRlSe41XWzV9IP7plus88p61tZrEhBhie6E/e0RW1NZUwXmO/Hhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=o66O9JSs;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B88606A32C;
	Thu,  3 Dec 2026 14:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8B88606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=o66O9JSs
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261203142556euoutp01841db8d75f2f93d7ec0b5b9cdfdc12e6~txJGZGlUk1212212122euoutp01j;
	Thu,  3 Dec 2026 14:25:56 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261203142556euoutp01841db8d75f2f93d7ec0b5b9cdfdc12e6~txJGZGlUk1212212122euoutp01j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796307956;
	bh=xpVZ11790A2UXPMOGjW0YfSLVhZmx51Em8TR4XMl9dc=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=o66O9JSs8/pvGChhQclnOqP/j0tEZenzrvb0iKRMFHX2yIcRBJFCERXR1cJjt98jd
	 pw1pNeTgP97e2DuEMULr/WvDlmHHoqkNCKINwQBhAzwBPmGtcyu4PQYrKG9pByeI0/
	 uF1y8XxRq2wgzNvABvHlX6YwO7dKkGrv7Nd13mog=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261203142555eucas1p29fc674201e7bcd1f0d7f3b81e61637aa~txJGD4BY12761327613eucas1p2E;
	Thu,  3 Dec 2026 14:25:55 +0000 (GMT)
Received: from [192.168.1.44] (unknown [106.210.136.40]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261203142553eusmtip29d5c347e7eb1409f08b4c9cce401b1f5~txJEIx-Wb3180631806eusmtip2h;
	Thu,  3 Dec 2026 14:25:53 +0000 (GMT)
Message-ID: <2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>
Date: Thu, 3 Dec 2026 15:25:53 +0100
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
In-Reply-To: <axDTLreo7yRoRPrp@google.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261203142555eucas1p29fc674201e7bcd1f0d7f3b81e61637aa
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202173411eucas1p14d1249acc61409955248334d8cb8e96a
X-EPHeader: CA
X-CMS-RootMailID: 20261202173411eucas1p14d1249acc61409955248334d8cb8e96a
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
	<CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
	<20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
	<axDTLreo7yRoRPrp@google.com>



On 12/3/26 03:26, Sergey Senozhatsky wrote:
> On (26/12/02 18:32), Michal Wilczynski wrote:
> [..]
>> +++ b/drivers/block/zram/backend_lz4hc.c
>> @@ -36,6 +36,16 @@ static int lz4hc_setup_params(struct zcomp_params *params)
>>  		 */
>>  		pr_err("invalid compression level %d\n", params->level);
>>  		return -EINVAL;
>> +	} else if (params->level >= LZ4HC_OPT_MIN_CLEVEL) {
>> +		/*
>> +		 * These levels select LZ4's optimal parser, which on a page
>> +		 * compresses 2-5 times slower than level 9 for well under
>> +		 * 1% smaller output.  It suits data compressed once and
>> +		 * read many times, not swap.
>> +		 */
>> +		pr_info("level %d compresses as level %d\n", params->level,
>> +			LZ4HC_OPT_MIN_CLEVEL - 1);
>> +		params->level = LZ4HC_OPT_MIN_CLEVEL - 1;
>>  	}
> 
> My preference would be to just return an error.  We should not correct
> "bad" user input.
> 

Levels 10 - 12 aren't bad input today. Zram accepts them and they compress
within 0.05% of level 9. With the vendored lz4 they select the optimal
parser, which on 4K pages makes the output at most ~0.25% smaller
while compressing 2-4x slower.

The clamp is there to keep existing settings as fast as they are now.
-EINVAL would instead break them on a kernel update.

If you're fine with that, I'll return -EINVAL in v4.  Or I can drop the
patch and pass the levels through unchanged.

Best regards,
-- 
Michal Wilczynski <m.wilczynski@samsung.com>
