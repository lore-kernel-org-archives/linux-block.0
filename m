Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624071;
	b=5S64THbwIbnNP0Ogn6clREOJ+HIjQzMyCp6rDgi/JC37qm1ZTUkZARmDRQXtLwSlNFu+
	 yCoAET2Yj0fU8/5tIsEfYw1AsvZOhR/m3MA5nqI30sYAc3DPd79aVwpXNecRIjyP7Xh04
	 eFhlSx8GjRkKxqfkGLyKyc+8tnbQMpvjcZ5nB3RjJiOIrFAbMU+zCo9t22RHb4t9++g0z
	 ZytOdRefyoHTR1BoZggJ4pzdZome0usi1pin7Usx5mG8/kmZ+4X5OGEgGDTwkhnvphHXp
	 cfaGjFi8ACVfFGD41Cd7rK2Z0KvNaKMX52WHwmRQ79bTqUZShCM60UoCkC+pc99ZaRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624071;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kMBYksRuV6EfAJ6dRo/vU3SL+OIV5JVsVy24JqY+OZo=;
	b=5lJ1KL1Z2rNQz0ifHTirKuz5OPr+I9gFc68zgoaLDOdxf7//h67xRD9Cnd7m9+RcM8XW
	 3g1UpCwAX0qk09TRjeybq2Pd6e9vzzXwbWl98a0wULNsOTCxyQKKLxYBkO58ySp8nIL78
	 nv0Rf3LckYfh1ooba0xF7L5O1h+vdU2xMp0TBz60gmDAOPBHMLCo9Dyc8+t9Du2pYPICE
	 fWZkKSV8Q5SF+tDefYUq3WprKYaCwk7nW8Z0/Nsle1p6qBdKv/Cg+7Bshe6vhDUW1PJ+t
	 qR2vdsMOrGZFMJYsaOjZHWmRRpMeV9mfbYgdhNpqOnksmtBY98Xsax/bm4LSRHC6Kjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbw2Muc6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E291606A32E;
	Fri, 18 Dec 2026 20:01:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbw2Muc6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5D961F000D9;
	Fri, 18 Dec 2026 20:01:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624070;
	bh=kMBYksRuV6EfAJ6dRo/vU3SL+OIV5JVsVy24JqY+OZo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gbw2Muc6vD6QUSS5Jxr28YWQCF4nrCtLoaslvo9Q2RsK7pcYVmoJf/QV0/L/sQgkL
	 PfSCrxWn7NVZXFCJCt5dmkn9ALmjO19N4+2fwLv3h8+efOlxrWz01nkMEocNXdk0+q
	 RBd3+50XR7ZISGIx2Arkoqq9x28RMMl5YREFrRVyfzVj5GJR3ye6CzPc+Ndl4l6J2P
	 gz1cKu2IssfNzwK6yP1MJzOoBECd0uojHTZo1j2m/W4fkLHIxLkNq+fj7WziSMJgoT
	 oKaC1mD5+ULzowN/XI6CkBmCU6xrVp3kxNLOiyN8Hk30LCx7ecmxhLGrp5bcQGA93H
	 5m8sC6FEikKyw==
Date: Fri, 18 Dec 2026 12:01:10 -0800
From: Kees Cook <kees@kernel.org>
To: Chuck Lever <cel@kernel.org>
Cc: Al Viro <viro@zeniv.linux.org.uk>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-hardening@vger.kernel.org, linux-block@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, netdev@vger.kernel.org,
	Chuck Lever <chuck.lever@oracle.com>
Subject: Re: [PATCH v2 0/2] Bypass usercopy hardening for kernel-only
 iterators
Message-ID: <1797489676.21b6b308f34d9265@kernel.org>
References: <20260330-bypass-user-copy-v2-0-f236179e7fd6@oracle.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260330-bypass-user-copy-v2-0-f236179e7fd6@oracle.com>

On Mon, Mar 30, 2026 at 10:36:29AM -0400, Chuck Lever wrote:
> Changes since v1:
> - Updated commit message for clarity and completeness
> - Rename the check_copy_size() function (Kees)

Sorry I missed this for so long! The new name says what's left of the check,
thanks. And everything that crosses the user boundary still goes through
the full one, so I'm fine with this. I expect to use compiler-assisted
checks for kernel-to-kernel buffer checks (i.e. counted_by, etc), so
I don't see a problem splitting this logic: it make it actually do what
it set out to do for checking the user/kernel boundary.

Al, unless you want to take this, I'll carry it via the hardening tree.

Thanks!

-Kees

-- 
Kees Cook
