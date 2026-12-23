Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001965;
	b=rjFR0vaQTxC+8juNF2A+2r9n9hK+E9kQYL0FBcMMsGueXIdmyNm1N64MqcCglYY8SLRJ
	 vQpfsoyz/XvuzQcglTT6+iyWvPDDzRyGx53VpHRROuyePmT8w5Xmy/Jrag1bflA+7VLus
	 aKqL4rfIEDAgnmw4Ib9Jsr4zEbKXVSliCjbekqRUtYs4nMZSJOAz+ekZzfvs4xyK9fEfg
	 4j738HVA/pKd++QmbnLN0RLPmEeWY4F2iv7QGOhrGdWVxdVrS5xwXC4iUnEEdj5bTZgly
	 DS/ihu4EPmv9pmah2/ezO3nKmd5XFENC2P5P1JdVz+dEqgusD/5scLsPeUhoQdaTH7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001965;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9KTjtf35DBQZTv2sdbScyLb9q0bvunswgbaw0H/jC9g=;
	b=OOdj9GlWXl8ekoxY/oiMdZhE4jkkGNd1FEvKLZEdqggzdeFiXi4rlM47Tuzd9p9MS3sd
	 XEXZcS1fxpv98wq5rMRgMC1ts9BB7ZxQIsX7VirSNUVOPthGRdy5OH4cf2FmvhYfFeCYF
	 IMs5lo0uAmVogBdFz6Pc6LT/pIpSzialj5rdI669Ohz5Svu4smA1lUl+LXQLlyUHB7Nq7
	 MhBvM6IEWzbAy2BsEcvzxuScxLRK5PnYikfeNKv8x7XWn0igE1IeJeKryU5u5uoWeSfgZ
	 QcB0jnDZ9qu/o+89hSBR2cv/51dYLtp4r/TxrJ5K1uyrgeLSre2nSRZCk7BCX0ePCXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EF9AyU/j";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E6A606A339;
	Wed, 23 Dec 2026 04:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EF9AyU/j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0249B1F000DC;
	Wed, 23 Dec 2026 04:59:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001965;
	bh=9KTjtf35DBQZTv2sdbScyLb9q0bvunswgbaw0H/jC9g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EF9AyU/jVxXbmlGfMIYLIOUPeYltA009XJBjbOYJBmpgcPxWdDeRAPmHHeon9NDoX
	 b5+65CSMaUcCjtbyJecQ8DoueOD/0zi49y9iYezevEhyXqzphj9MhGq8W7w3pHVIAM
	 TBEeWZ8fnaI3bGHW5j58TLjiovXndqA/OaXdJmZVFrAcGbtmkImPeVEGgXmuVY9GP8
	 orgRbzSBN9dwbJh9URbzTECxuLflPE99R0HJj82pcjLJqz4qzZ9mw3FF9cjpVkcufG
	 RFwUl0GzdIN7Nu9nxmqyBUS4Kzx/+WXbwUotadk3AT3e0t4d6Cot180yTgJQKJ+yLG
	 Aqq/xpnrTFLug==
Date: Tue, 22 Dec 2026 20:59:23 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Laveesh Bansal <laveeshb@laveeshbansal.com>
Cc: linux-crypto@vger.kernel.org, linux-block@vger.kernel.org
Subject: Re: blk-crypto-fallback: use the AES-XTS library
Message-ID: <20261223045923.GD5662@sol>
References: <20261215150315.17138-1-laveeshb@laveeshbansal.com>
 <20261215191736.GA3183571@google.com>
 <20261223043956.50558-1-laveeshb@laveeshbansal.com>
 <20261223044721.GC5662@sol>
 <20261223045136.50969-1-laveeshb@laveeshbansal.com>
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
In-Reply-To: <20261223045136.50969-1-laveeshb@laveeshbansal.com>

On Tue, Dec 22, 2026 at 08:51:36PM -0800, Laveesh Bansal wrote:
> On Tue, Dec 22, 2026 at 08:47:21PM -0800, Eric Biggers wrote:
> > I'm already working on it.  Also it doesn't really make sense to do
> > arm64 AES-XTS by itself.
> 
> Thanks for the quick response, Eric. I have been looking for areas to work
> on in crypto. I was wondering if you can point me to some things you may
> be tracking in the backlog that I can pick up.

Well, for one it's probably time to delete the obsolete block ciphers
under CRYPTO_USER_API_ENABLE_OBSOLETE (Anubis, Khazad, SEED, TEA, XTEA,
XETA).  Maybe you'd like to send patches that do that.

You would need to do a last search for anyone who might still be using
them.  But I doubt you'd find anyone.  None of the major distros even
enable CRYPTO_USER_API_ENABLE_OBSOLETE, as far as I can see.

As always you could also help review patches.

- Eric
