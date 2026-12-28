Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466433;
	b=dojG6SMLms40dHp8eTVEUzy9uzrcDlS6hUFQygfDulSGT9s6BrlcRhJrdYLHO2Sujt4Q
	 JxFcvKvFZ+y7gWxKJ1sgKptvhoASB2EKB1OeO9ICJTwslCzDFnQrMH0MWoC8v51p1u/5k
	 rtVCR46AASJ54iE5Zem5UUg2cg4Fys3NpX6d8Y+d6XiXsC4jk89Z0M+vjucTQO0p3PK3j
	 SPsVOm4is257EDl5wsnyZSYCzSivGDTj4SR6Tz5j6ksGNZKsjiKOTfF253HySWRWnk3gF
	 1ohiDByJyD8udJXcUv7ukmoPoyIKm09htQzazeyOgaYys4t4vqEDgiA8coBFh3Uw3ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466433;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9Vep2JQjPBTYFTj025nxVRdpJ42IiNIwYt8yy/6jI2I=;
	b=3WT4MFLVDQR3hQzNpdjQ5PsjOlWrYIpbCzIUqHOYaSgk66Uam5fGpQsgjxIvEAZ1kBTs
	 tlb4DfOJGO0hmhygiT+5i5sSMjvVZX11tPUojk38mrS3JFpzf2XMXS2O+DJECkmIefPAq
	 weNyqZfO31S8/lvJrV3/l0rgXIl7DMgWNZZgQ2p/7GGDjsFVPNTjrogj+apiwEWdeMA8J
	 IdYRWpwHlQGn1N/HDTAdxq8BhbntASdr4SjfjPw4NupoDDlMMHIcYEj5Ew+yhcpKKzW92
	 MNomnQZv9yWI1apqUYsgHd/arJSB4DvuAhK0BZt2nm3FEM1eamkUXVNG6yVx8TPInKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yvPKThtj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE0B606A31F;
	Mon, 28 Dec 2026 14:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yvPKThtj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E63D61F000DA;
	Mon, 28 Dec 2026 14:00:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798466433;
	bh=9Vep2JQjPBTYFTj025nxVRdpJ42IiNIwYt8yy/6jI2I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=yvPKThtjFxyDl+v96OB8meMqYH5CuPUQ53HZufQQh9oOMw/d16Ym991oiq90gHtvS
	 /a63uSajxp6Ro+TzP+6EIudLyUiTfGZOqbOYw/uTZ6ogOX9i+13BgZPe92ME67HyqX
	 niFZ/oIz5K0rS2+XTiDYCZIqJ3svR9cQ9t5OwbOk=
Date: Mon, 28 Dec 2026 15:01:07 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Ming Lei <tom.leiming@gmail.com>
Cc: stable@vger.kernel.org, Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org
Subject: Re: [PATCH 6.12.y 01/15] ublk: validate physical_bs_shift,
 io_min_shift and io_opt_shift
Message-ID: <2026122830-finished-walnut-bc04@gregkh>
References: <20261228135323.3014430-1-tom.leiming@gmail.com>
 <20261228135323.3014430-2-tom.leiming@gmail.com>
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
In-Reply-To: <20261228135323.3014430-2-tom.leiming@gmail.com>

On Mon, Dec 28, 2026 at 09:53:09PM +0800, Ming Lei wrote:
> [ Upstream commit 86f33ca9bea30cf011f2b1edad4593faea9c6e98 ]
> 
> ublk_validate_params() checks logical_bs_shift is within
> [9, PAGE_SHIFT] but has no upper bound for physical_bs_shift,
> io_min_shift, or io_opt_shift. A malicious userspace can set any
> of these to a large value (e.g., 44), causing undefined behavior
> from `1 << shift` in ublk_ctrl_start_dev() since the result is
> stored in 32-bit unsigned int.

While this is "nice" we don't protect against root doing wrong things
when it has permissions to do so, right?

So why is this needed in older kernel versions?

thanks,

greg k-h
