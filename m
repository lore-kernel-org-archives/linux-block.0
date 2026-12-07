Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667748;
	b=l87bi+SUECr6ZwEufhNaGXEuJzkoGq66eVM6XdQZY0bk5zZHfKQLz5YGy+YLxYTMk30d
	 SdgTN3HX1TzOCXSDHLZOVAqu9uNvok86P4U3jUG5w9WhrsKjjJAB+Dx/82dHcsqGpacyj
	 SY1TEDD+eH5gVFfs5fs5nSDQ81q9TOkq1GHVqteHNZn/N9FYlLKNdcz9m7jIxYQ5e4b0Z
	 AyoA6W+UZhuH2PJwpb2AvvhvaA8tMIigp+yaghZIBKT9dEOiUB7xRwxWnuD4gsGvETFsG
	 Cthe45T211NrNkTi4edOfJcbLPNnsaFlhxQp9y3SJVx5vK/H3OEJE5ieXDZMDTc/Mjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667748;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=0wm+2SeVF9k80PQm3mNhUWa6z1tmGrcYwzMe3ArRAgc=;
	b=RionHaNfFqiErRkm/Fw3TqTTwhrVyKPOvW7LkrbBr+W6Ku3iFz5Bd6nWJzHwrjAB5E4U
	 4it2+ljjZd7rJrGPGMaz5cD7YtRzchIgap1CxtS0SbrItKxPk5q/iFkKp5pK/ke52DF+u
	 dd1C9wYzOhTVq2X77IdcfT2lrFUS4+iZwNMNF4dT744vSka7HQyl03u68bwkp9bKCxppx
	 dDrdpH+j40D+9FATcwS1+8BiMSjx6uj2DOxW6fUGs8rOrQqBMgoeNVGU3wPqrC70N9axt
	 /XBiJFZz+XAdv6sq/SiTKnZPKnXMvVMlcrlof1qmz+QMxsF7epp/VEgQ9f8LNOVDAqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=h0Rk6ln1;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE0E8606A32D;
	Mon,  7 Dec 2026 18:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE0E8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=h0Rk6ln1
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261207182224euoutp02ab7b9c6106456e6b49917dcc2072d5cb~vC8tabt7X0684006840euoutp027;
	Mon,  7 Dec 2026 18:22:24 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261207182224euoutp02ab7b9c6106456e6b49917dcc2072d5cb~vC8tabt7X0684006840euoutp027
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796667744;
	bh=0wm+2SeVF9k80PQm3mNhUWa6z1tmGrcYwzMe3ArRAgc=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=h0Rk6ln19s80kwcezpd3wl6zDMTTNYa7eb4kfnzNfkb5qWadcZuKHKWangcMcksbH
	 VH39eXJuwp68O/lt7OZR2D6d1On56TjsoLv+oyJBTvInAHdjkp83vI1JKCxa1mAfZ3
	 mj9ln/9YlfKpK+OZkoOwAbhuw69o3AO+A03ANLWs=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261207182224eucas1p1b7586d4bf92053aee53ef12b4d9d223c~vC8tKtd_z1164611646eucas1p1G;
	Mon,  7 Dec 2026 18:22:24 +0000 (GMT)
Received: from [192.168.1.44] (unknown [106.210.136.40]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261207182222eusmtip15a8acf0127ba68b74a827892d5bd1447~vC8rOi5Mm2962829628eusmtip1a;
	Mon,  7 Dec 2026 18:22:21 +0000 (GMT)
Message-ID: <b4d2a4cb-50c0-45ec-9228-5cda23e21fae@samsung.com>
Date: Mon, 7 Dec 2026 19:22:21 +0100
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
Subject: Re: [PATCH v3 16/18] lib/lz4: take lz4 PR #2216's lz4hc hash chain
 search speedup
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
In-Reply-To: <axYg7RGyOhgTTheN@google.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261207182224eucas1p1b7586d4bf92053aee53ef12b4d9d223c
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747
X-EPHeader: CA
X-CMS-RootMailID: 20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
	<CGME20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747@eucas1p2.samsung.com>
	<20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>
	<axYgcgKnVdGxkv2M@google.com> <axYg7RGyOhgTTheN@google.com>



On 12/7/26 04:01, Sergey Senozhatsky wrote:
> On (26/12/07 11:58), Sergey Senozhatsky wrote:
>> On (26/12/02 18:33), Michal Wilczynski wrote:
>>> lz4hc levels 3 to 9 spend most of their time in the hash chain loop of
>>> LZ4HC_InsertAndGetWiderMatch(). In v1.11.1 that loop reads more values
>>> than x86_64 has general-purpose registers, and tests for an external
>>> dictionary on every candidate, even when none is loaded. On the 4K
>>> pages zram compresses, v1.11.1's lz4hc is slower than the fork it
>>> replaces.
>>>
>>> Take the lz4hc.c change of upstream pull request #2216, "lz4hc: speed
>>> up the hash chain search without a dictionary": input without a
>>> dictionary gets its own copy of the search, without the external
>>> dictionary branch, which checks the maximum match length on pointers
>>> it already holds. Output is unchanged.
>>>
>>> The pull request is not merged yet. If upstream changes it, this patch
>>> follows; once a release has it, the next re-sync replaces this patch.
>>> Note the change in lz4_deps.h's description of upstream/.
>>>
>>> Link: https://protect2.fireeye.com/v1/url?k=5b5d5526-3ad64061-5b5cde69-000babff99aa-cc3caba8e94f1042&q=1&e=6caaac6b-409b-47c1-97e5-17a95b024f96&u=https%3A%2F%2Fgithub.com%2Flz4%2Flz4%2Fpull%2F2216
>>
>> Worth noting that this and next PRs are not merged upstream yet,
>> as far as I can tell.  Do we want to wait until they are merged?
> 
> Ah, #2217 was closed in favor of #2230.  It probably makes sense
> to not take any un-merged PRs (now and in the future).
> 

Agreed, the intention is to carry only merged changes, ideally released
ones (#2230 is merged already, just not released yet).

I carried those patches in v3 so as not to regress zram, as explained in
the cover letter. v4 will drop 16-18 and take only what upstream has
merged.

Best regards,
-- 
Michal Wilczynski <m.wilczynski@samsung.com>
