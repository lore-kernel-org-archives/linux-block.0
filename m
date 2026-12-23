Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001243;
	b=ewbolece1izYeMIlKEwbnNH408W8nRMvPy65GL3J5Ogaq3r67hdC73ZEDnqIn2eyZlv9
	 uYDheNINKRrUtjcq4itiznaIZ96BTkywR/qGBCWjy94+mmcoIQvHeX4B65na3CMQ3+Bd+
	 evbHkQwLyIglkHE//9pRhK+AHYmi3QsLOQfBxIkwnLIQyFyneXFRoO+SGxLpOIFzXrBv3
	 BGABlb0y7aGREI+Kf3WGCNp3mkvqKWqgcLWueebNzkboAwhwOWlkZf9G6PFrNBtQe84j0
	 /sXkHLq3j+AMfmB6BMZxHRlTpd1cKq91cHep4xXb23xh9PIFUxAfyQOvw1s7wLcz+tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001243;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vg1UXsCZZJsO2OGhc7FVPrsjZiz1jbSt5D77espXAKg=;
	b=Gt1YHQEjPVkG1BabFTOZRGd+PxwVVJ+ybRkqR0ugdjhlbsgLZoYHlqvZ2+FDvH5n3ESP
	 IXYDt/7n0I/Mg5B8vKcPqJpGP6mOnm9YiNFsMcre7Eju7W+sHzw1/ejK/6Bw5E91osGN6
	 szvzG/qNikfabn7izRyiN3xuffM5iKAw6lITqLr56n/adsPQaN1GYRCAsNSIE20r1RPhJ
	 WhtszlaJhiwLnervr/qmvIWTv0ra/rU5LcTbr3zjjn5FfSYRQVC7zpVlCLEdEozrQ0KfS
	 /Qckzu0vtKCcVtsbQvqHXv7TDujutXV+q/v5B1Z2A9emIzyIDWit7Ct6Qnj+GZehXyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m38Kpu9x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F99606A31A;
	Wed, 23 Dec 2026 04:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m38Kpu9x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D6191F000DA;
	Wed, 23 Dec 2026 04:47:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001243;
	bh=vg1UXsCZZJsO2OGhc7FVPrsjZiz1jbSt5D77espXAKg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=m38Kpu9xTwcQntN8A5RBvFVDtFQNYC+JAxusoj7xnD9rbd1KoX/QxJpyhMVw4Lf11
	 0IJ8kTesENkOVU+a12//bSfHqRDoXf7E2al19J8orqELpGgL2u9FyiZecHKEYsGCqO
	 P2YIVYgsH/QhPV+mcY1orYFF86TC9GmZoI4msNb+n7TxwMxeQ2GUWFziRHrAIH+mHQ
	 mcENCLDFXcF8xSFFkQoIAitlhzV1sh42PxFLk9yNvRyzHcDN7VfHDTa/ZHYO3QZ1AZ
	 HTT0x20r6GQDtxyaQSeKtbMlgkqQz/hct0T3xvoB/uvn4YPcmi75wZYs2smURM3KLN
	 3hMYLwPmYBcxA==
Date: Tue, 22 Dec 2026 20:47:21 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Laveesh Bansal <laveeshb@laveeshbansal.com>
Cc: linux-crypto@vger.kernel.org, linux-block@vger.kernel.org
Subject: Re: blk-crypto-fallback: use the AES-XTS library
Message-ID: <20261223044721.GC5662@sol>
References: <20261215150315.17138-1-laveeshb@laveeshbansal.com>
 <20261215191736.GA3183571@google.com>
 <20261223043956.50558-1-laveeshb@laveeshbansal.com>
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
In-Reply-To: <20261223043956.50558-1-laveeshb@laveeshbansal.com>

On Tue, Dec 22, 2026 at 08:39:56PM -0800, Laveesh Bansal wrote:
> On Tue, Dec 15, 2026 at 07:17:36PM +0000, Eric Biggers wrote:
> > It has to wait until the rest of the architecture-optimized AES-XTS code is
> > migrated into the library.
> 
> Hi Eric
> 
> I can take on migrating the arm64 AES-XTS code into the library if you
> haven't already started on it.
> 
> Thanks
> Laveesh

I'm already working on it.  Also it doesn't really make sense to do
arm64 AES-XTS by itself.

- Eric
