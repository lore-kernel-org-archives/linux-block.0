Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248883;
	b=5M4wGfegQDrijyV/9zKzx1CRhq3g5zeF+V5nuwB5lJ73bJFMnXmoSENz/4UEgyZhITtD
	 J+7NVRyTlK3xmY6CaeEDg4wTBDiMska6umlps+qXn8SDe3FEEmqs6i25RLO2dI6hIUZsk
	 ZhfZzQyh+GvvieUb+tKh16JEiqgS//+s9F7HPRXZfwbYR6HRnrkFHuepGGgiTTFVHs/49
	 VngQwjz0Suc16IC1lnyd8k6aXkqukZInsHLWgDJaMY/PkqbapLXAKQ6RaVTEtueHgdMpU
	 NkNvwxOL/xF62zbjCr0tlao0ugvQdQMZn5Vo5KdSlezDJEQFE8IZjfjJkqCScfq1r0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248883;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=oERasN8E3sWiy5NVH4f99gp1ngWySdzS3XfbPotJMh4=;
	b=Zt+aKoIRGWJ2hutdXXRH2GomI9IOBtTvSPZBqsUVdQ7xNj0cC8Wr453/xfCYF2Qn8ku/
	 wA5Jv6QXCyMEVlvAXD4vvw1rR1XUc1eIgxHW91DG8cLbmN38HreQJZopPxU6CZ186glHd
	 8AqGij90OeX5RsvCnW16WRCtXSY131jvQO3hcTyZwU7t8hKaRG33FMjlvLMUSX9EjiWfm
	 XhcCiGj6ugg3IHj4eAAUlSRyvsakvunXb4Kl5WonVdZe68yLTEVTsbtsCCAxKsYXjFxfY
	 MVXsy6Y15WNX87x2SPQRRhb/GUEOLU+23FNy3dpQVS4AM6GUu+td2NV1lRKNWMXXo6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kh2+ch3U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC568606A31D;
	Mon, 14 Dec 2026 11:48:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kh2+ch3U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE1A51F00936;
	Mon, 14 Dec 2026 11:47:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248883;
	bh=oERasN8E3sWiy5NVH4f99gp1ngWySdzS3XfbPotJMh4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kh2+ch3UvUn0kHXT0W81CNZ3mmyx2LioC2vsjxIBBBue9wsftWLfHzshaAotbY0Q2
	 X5o8NK/A5S7dvE6LOMMDQQHEETWsLnU62SM1OLwjt42wISGBPjS9sJLQ3NHZhzfeJ5
	 1SVJuoC2KK2uQWKjyOCjcOUAupUhfaRiRwebQq3PCNrIXP/IJ8/Bel0BvvtHwbd+k0
	 Y3RltiM5GXKtC6cijA4ubhSF8kUEeR695MPsUERjR6ByeJXHjI1dE5RJdqNQsITu3G
	 PJNRNUkWFsbPQUsXaocOHpQeGg86lCqXEn7wjqgzGnUjECVQHzhTWOjZ86Is/u1l05
	 WnQEJut08cZJg==
From: Christian Brauner <brauner@kernel.org>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	Christoph Hellwig <hch@infradead.org>
Cc: Christian Brauner <brauner@kernel.org>,
	Huang Shijie <huangsj@hygon.cn>,
	viro@zeniv.linux.org.uk,
	jack@suse.cz,
	axboe@kernel.dk,
	gnoack@google.com,
	paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	legion@kernel.org,
	aleksa@amutable.com,
	libaokun@linux.alibaba.com,
	ebiggers@kernel.org,
	djwong@kernel.org,
	sandeen@redhat.com,
	zhongyuan@hygon.cn,
	fangbaoshun@hygon.cn,
	yingzhiwei@hygon.cn,
	wujianyong@hygon.cn,
	shijie8@gmail.com,
	wangfengyu@hygon.cn,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	gfs2@lists.linux.dev
Subject: Re: [PATCH v5 02/10] vfs: add for_each_inode()
Date: Mon, 14 Dec 2026 12:47:50 +0100
Message-ID: <20261214-zupft-beinbruch-arztbesuch-4483b55a9075@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAHc6FU5L5oc7gnsDZb-TwMDYhg1Ha9Oi5qUyB_0hCtSbFGz5Dg@mail.gmail.com>
References: <20261201064639.811114-1-huangsj@hygon.cn> <20261201064639.811114-3-huangsj@hygon.cn> <aw6GYtXXhsLm3Eox@infradead.org> <CAHc6FU5L5oc7gnsDZb-TwMDYhg1Ha9Oi5qUyB_0hCtSbFGz5Dg@mail.gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2236; i=brauner@kernel.org; h=from:subject:message-id; bh=XOrxF6kpHllrM8x6h6aP1z6C8/tNC+eCoOpMD//ejvg=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrH9doMHyz6t/EK2/pRTtQeO7T8qxggz9MmdUBE X68f/AcUKWJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCax/XaAAKCRCOsFbVPuyx LVM1EADN2kK99RIsz/G/JnDLfHwiyKTRNsXW87xzTKTfbLZMhv9EPE/3Ee3VIkk9ekdNx1bRNtn 63RK1Veu/Y3KtcnFUMvuvwCD2oTGyqHeVUmuK1DugNzc2W4T1cd1io+PByiWslZK/KJXGduaoRL RYjOwuFbkA01JqToYjQFdf0SHRSmFeqknmvqFfSthm7XwXHLxtplikYhJIzr0aWbhPGdEqXj2Eh alQG0L3Y9yN/Hyf2s3u/+0cnSuW1bLpO9lTvxrKHtn+6dUOTn8RaM/eTey7058r9/7YeVWGQ5B5 NwtkAvKDD63UQqEBan9RVnH1etlhbZDhW20N2EpU0XbVksaYXMvs3uWz5cDFjTjk7f1gvhVtcur uM9E96I/vsAB9AEMDiJ17APPlRLpvs9PlUmq5WQ+dl0+DkW47MM10MWWSUNyAu9dN8xfxriv4vG WAKSc5GSLeTkxOtarma5zMG5n4JdidELBPoc+HUBo9YdrpgTyzz9rCMKSYOGKdZaPmxvinN33aL 50f5D0SE6IVbgOTwuM1i4raZtWdO6UvmpfGnw3eYxkROC8kw3QuT3uUoHLBbxCKc5MUdxRpwzRd hLy+KTUlXt4M6K4t0ylfFEzu2sQoXyFi8toCpU2TRaWDsYalIDGzbVPGee227masIuRTtki6zZp IOZgL1fe9T
 wGWXg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Tue, Dec 01, 2026 at 12:36:48PM +0100, Andreas Gruenbacher wrote:
> The problem is that in some of those loops, we need a custom
> precondition checked while the inode is locked. In the
> for_each_inode() implementation from this posting, that precondition
> is macro expanded. In a writeback_iter() type approach, that
> precondition needs to go into a callback, and that is a really, really
> bad idea we should rather avoid. A "simple" writeback_iter() interface
> simply doesn't work here.

I don't think a callback is that bad here. It's also what Jan could get behind
on v1 (cf. [1]). That way drop_pagecache_sb() can keep skipping inodes without
pages without a pointless __iget()/iput() roundtrip. It isn't a callback that
does the actual work for the caller.

> On top of that, we still have evict_inodes() with a
> for_each_inode_locked() type loop with an additional precondition that
> is checked before the inode is locked, and hook_sb_delete() with a
> for_each_inode() type loop with the same kind of precondition. We
> could leave those as they are, or we could complicate the iterator
> infrastructure to make it fit those cases as well.

Leave them as they are for now. They look at i_count before they take
i_lock and Jan already said that evict_inodes() is special enough to
leave it alone.

> So what's the conclusion: that we don't really want to change things
> at all? Or that we want to change things towards a filesystem specific
> iterator construct as a first step towards eliminating the inodes
> list?

Neither. Let's go back to the plain iterator I sketched on v2 (cf. [2])
that v4 implemented but without the cleanup class and without the
flags. So it takes s_inode_list_lock, grabs a reference to the next
eligible inode, drops the lock again and hands the inode out:

	while ((inode = sb_inode_iter_next(&iter))) {
		/* inode is referenced and unlocked */
	}
	sb_inode_iter_end(&iter);

with the optional ->eligible() callback from above as the only extra.

[1]: https://lore.kernel.org/all/wrknznlm52ffratfpdoe3otqhkgyd45vgmvtjkixrvurwpplyu@sfpz3yiwhidy
[2]: https://lore.kernel.org/all/20261120-mitverantwortlich-drehbaren-kantholz-241300d20168@brauner
