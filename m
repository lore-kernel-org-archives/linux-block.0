Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638304;
	b=PTESd1HpwSy069npj5H2tcvJ1pozLfBNnh/5FYQDIY88hoMBQumFHqA27L5Tl5JHrV62
	 6SgNnS0Klo/LtSq6XJLBD4/rOik5iiDR/3NeIsaSU4yjE4v+66ZPa+yyYpauR7SLG06Kx
	 3CIc2ClyEl5McL+ybo20idbL8dqVNTPGyqe48y4rZXJoFTeV7p34izEAGaFLITlzZgsND
	 20Y+4mMv0PmlKC89LbNn7XilhPaFsUw/XhTwLlBGCvQXTTE0M/kLQEy5wRnEVFvNIdeYH
	 AY/6I0RXz+juPKKGB82rgz8ZMRbQt/oSHXbNklyDWbpTKBdkk6r71W7/CkZnu2NSqPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638304;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=GI0qfV9Ld6HmLeEica6V3ADkzInI4K9/3Mwd1A5Q274=;
	b=CKSP8Rg0i03478Irkvv/9DLKbsVyPSuN8G06ToI8XSCZuukivqFQX1pPnDKG/ipQ/e8l
	 R/GsN9ibY9hWJw9Z8LLygcltFQ92iILVuXz6CUR590RIXdzz9BHqKVU7LpNxd4JUFMRp9
	 lOOPj0PhtDbC6grp100CnHK790u4hRQu847hwFa99wzaIhHCivXcMhlRzMjwSYhtNY7tC
	 nLGWD3NQykjNcLnvgsG8beKAR5aTlpe7CfnjL72bc/u2hwQBi3izJoo93Vcgn9aiNWrsU
	 GjDUcRjGRZKb248/hE0MP+grriDbjC9ra5FOxWhvAqBLD0A999r98h9KTBUvfKfU2Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+SWB4Lc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB8D606A321;
	Mon,  7 Dec 2026 10:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+SWB4Lc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 787671F00936;
	Mon,  7 Dec 2026 10:11:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796638304;
	bh=GI0qfV9Ld6HmLeEica6V3ADkzInI4K9/3Mwd1A5Q274=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V+SWB4LcodFi53b0zkERZq2k3bqMGoeT/X8DkbZIIXBN1jDHYM58tB7xtI1O6IRVY
	 mayUWmdS5Ahagkr/Q0bdJVVxCABSxI8vgBY8FEfvojQ5qGb6TKLVMoT5TQWsz79CYu
	 9Hd5NwDbEhjpU7LCqocSoQChwBEZlNEDDrApI9SiAcUAXPfzi+u22IKV1r6GYZx13w
	 DCgb4lrga7iHcCd5lApNwyogKz0DQbmk6BpfapvYdNW3b4XDt9qWc0fM3ZUbL7nVYP
	 RO46ask1FjkITw8SACQX/aRl1bYKWNvbBa9D5x3QVxHT4kTOUeTuR4dQM7cpbFI90a
	 D4vH83WsBKvxw==
Date: Mon, 7 Dec 2026 11:11:25 +0100
From: Gao Xiang <xiang@kernel.org>
To: Juhyung Park <qkrwngud825@gmail.com>,
	Yann Collet <yann.collet.73@gmail.com>
Cc: Michal Wilczynski <m.wilczynski@samsung.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Richard Henderson <richard.henderson@linaro.org>,
	Matt Turner <mattst88@gmail.com>,
	Magnus Lindholm <linmag7@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Jens Axboe <axboe@kernel.dk>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-doc@vger.kernel.org, llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	Sungguk <sungguk.na@samsung.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	linux-s390@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Jonathan Corbet <corbet@lwn.net>,
	David Laight <david.laight.linux@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Yann Collet <yann.collet.73@gmail.com>,
	Gao Xiang <xiang@kernel.org>,
	"S. Biplab Raut" <Biplab.Raut@amd.com>, linux-block@vger.kernel.org,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Nick Terrell <terrelln@meta.com>, linux-parisc@vger.kernel.org,
	linux-mips@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
	linux-crypto@vger.kernel.org, linux-alpha@vger.kernel.org,
	linux-erofs@lists.ozlabs.org
Subject: Re: [f2fs-dev] [PATCH v3 00/18] lib/lz4: stop forking upstream LZ4,
 vendor it instead
Message-ID: <axaGTVRNNjuguDOB@XiangdeMacBook-Pro.local>
Mail-Followup-To: Juhyung Park <qkrwngud825@gmail.com>,
	Yann Collet <yann.collet.73@gmail.com>,
	Michal Wilczynski <m.wilczynski@samsung.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Richard Henderson <richard.henderson@linaro.org>,
	Matt Turner <mattst88@gmail.com>,
	Magnus Lindholm <linmag7@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Jens Axboe <axboe@kernel.dk>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-doc@vger.kernel.org, llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	Sungguk <sungguk.na@samsung.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	linux-s390@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Jonathan Corbet <corbet@lwn.net>,
	David Laight <david.laight.linux@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>, Gao Xiang <xiang@kernel.org>,
	"S. Biplab Raut" <Biplab.Raut@amd.com>, linux-block@vger.kernel.org,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Nick Terrell <terrelln@meta.com>, linux-parisc@vger.kernel.org,
	linux-mips@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
	linux-crypto@vger.kernel.org, linux-alpha@vger.kernel.org,
	linux-erofs@lists.ozlabs.org
References: <CGME20261202173344eucas1p2391f624bfb2029b6da47212f5be17c65@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <9bb70578-26aa-4c94-a3a4-c4d4cbfa2d1c@gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <9bb70578-26aa-4c94-a3a4-c4d4cbfa2d1c@gmail.com>

Hi Juhyung,

On Mon, Dec 07, 2026 at 04:16:50PM +0900, Juhyung Park wrote:
> FYI,
> 
> 1. The 'current' macro rename is merged upstream:
> https://github.com/lz4/lz4/pull/2112
> 
> 2. Latest LZ4 tag causes EROFS decompression corruption.
> I've been personally running latest LZ4 and encountered this recently while
> working on Android.
> 
> This was fixed upstream via https://github.com/lz4/lz4/pull/2102
> but not released as a tag yet.
> 
> Once other merge concerns are resolved, might wanna ask Yann to drop a
> stable release. I'm sure he'll cooperate if it's for kernel merge.

Yes, thanks for catching this.

LZ4 v1.11.1 codebase is now broken, it should be fixed before
this series lands into the kernel:
  either this patchset merges the inplace LZ4 fix or
  wait for another new LZ4 release tag.

Thanks,
Gao Xiang

> 
> Thanks,
