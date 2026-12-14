Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258543;
	b=4mXAfftqNth59YtwNIudAe+3L+aZfSsheAuocmigCTwmVkmPS0/Jwe1OJR8foyUSJFsZ
	 14nGLoNcthHGA092BulEv+IoxNFzwT7ibXK1z5g3ja/32uZJPd1PPRebILHn0G0PNbCTL
	 hRdfFzXfWGiigQjcFqRzJQNkZ9KUAfyeKebmCB7pdaCsur0MuC2zNOd9Wm7eBN2ZQjTJX
	 dFEMZzby9jgXaGfDQITtKMPi/pCU1FwcWAA6WpE5XqFm2nn0Q3DhqvykF3sfzJLzu2wFf
	 2u03W/xnlJ2gE+6UdnThHFIi6Uoa8hEN4kKMKJZERL2KBZ7CU3xvw6lJumM8Eq2URPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258543;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Dr73e+60MZOEhOzzXbX+fAr1/5RHpjSaQvawx4epJnE=;
	b=pH22MG45ggSRGvBTCydd4NmADEvJCy+oTUTUvCAtOIDqbLGS8TM0PfB1ZkPtHlKkBirW
	 HNzDk0L1Xfr7/g5syT/xDWCgC0Te3YZZWDy8ak3MiEgr6ldO/O8JQc3akZqe6vpxJx/eU
	 RUPsGpRO9TA3UhNk2GJjvjKsVW6rXkzy35l8744exeAHjF0s22KTXt8+EQaffJOAwirUV
	 n4p2ZE/CMu7ni/fJSPrj6M11+0j4Sd47j1qItjZX5njd3fRYbduU6mAvOaSITpjt8kYUu
	 rtqiALpKt7gDiDyeRzaS29yuwRY3sivM+/7/TcJ/g5zPVllvyJza3wbGv1S2qHv7rUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LSi31LIY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E353606A31D;
	Mon, 14 Dec 2026 14:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LSi31LIY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 895F71F01565;
	Mon, 14 Dec 2026 14:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258542;
	bh=Dr73e+60MZOEhOzzXbX+fAr1/5RHpjSaQvawx4epJnE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=LSi31LIYlVorxe7ExEx8fiNmETEn3OGgePUcBBFiruO1dvkwDIpTelNbeFYcxA+Au
	 j24w1CsLSMFaCEFoB2pIso6S69JVj1hHaQDdSj26j+Vx2su5Eil5lxbBB6bfp32fvT
	 Anat3166gitcicxnZoYlAQCpQyqDctYpvpIRFoEmW7prop8/y0E/Q6CPN02M0sh0G0
	 e2cwrOweTg4Kl81ODLSao2Q6Q3btqyYTwc0d0z9/RhhYD1lFoj67q5ow+jSY1v3s+T
	 UUCzFHxT/OMrAJS+OZNSpmkzZ7R0xW7u8HRtG5QYnd9K4dv67AMjRfBjXBUQg5Sxhm
	 7YXLuS0ZmvR9w==
From: Christian Brauner <brauner@kernel.org>
To: hch@lst.de, david@kernel.org, axboe@kernel.dk, 
 akpm@linux-foundation.org, viro@zeniv.linux.org.uk, 
 Naman Jain <namjain@linux.microsoft.com>
Cc: osalvador@suse.de, logang@deltatee.com, leon@kernel.org, 
 kbusch@kernel.org, ssengar@linux.microsoft.com, linux-block@vger.kernel.org, 
 linux-mm@kvack.org, linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261203084315.3776182-1-namjain@linux.microsoft.com>
References: <20261203084315.3776182-1-namjain@linux.microsoft.com>
Subject: Re: [PATCH v2] iov_iter: Allow DMA-compatible device pages in bvec
 extraction
Message-Id: <20261214-altglas-stock-erzfeind-2ceb222d4c2e@brauner>
Date: Mon, 14 Dec 2026 15:28:57 +0100
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-79e7b

On Thu, 03 Dec 2026 08:43:15 +0000, Naman Jain wrote:
> Commit 38446014648c ("block: don't merge different kinds of P2P transfers
> in a single bio") made bio_add_page() reject pages from different
> dev_pagemaps. This was needed for PCI P2PDMA, but also rejected pages
> with compatible DMA mapping requirements.
> 
> Commit 41c665aae2b5 ("block: relax pgmap check in bio_add_page for
> compatible zone device pages") allows these pages in separate bvecs.
> Commit 13920e4b7b784 ("block: add pgmap check to biovec_phys_mergeable")
> prevents physically contiguous bvecs from different pgmaps from being
> merged into one segment.
> 
> [...]

Applied to the vfs-7.5.misc branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.misc branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.misc

[1/1] iov_iter: Allow DMA-compatible device pages in bvec extraction
      https://git.kernel.org/vfs/vfs/c/f66bc2d09e4f

