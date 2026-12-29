Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798508070;
	b=ctogbMVp0/mQwgAkVLDinsBBPjEQqLSTkqYFgv4NWD01yWXijx8JEgSVqbMNMHltN/nP
	 fzOGPErm/LUI2Tym6iopRLXP0AuBzl24C7Q8kc6NLzEtR5S7vHFfGFh0IPhXD46XAddoh
	 XSLdXXy6XvVjfYpie3kZdYqDtuJ3aaW+Q//eHYQ7g7lGwfMz4Mh1B5qP/NaeQ2XUsVKCW
	 vHmzL4At1eroq0VogKxKZqrbcmu+O8dkYdw23Xfr8/TMQHU+rIMmCxoFNelXJyZFYyNJV
	 ywo3xhmjXl3LOVtjrHJgBM6fyj9HcH6xarmbGPzPmXbfNmZTf9tWs/Q8PLx6XFpBttA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798508070;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=kjDYF04Xe6jonJM4H/bsdQuSMciRnpTXCKJ+5m30nfA=;
	b=nmn/ir4TqFxY+HlkNOsYJwlbcx0TEECEj/sGEQAYsN+OFwtyonJ6DL5pG0TU/N1Uz63N
	 e/MttkhrYF9RXrKTbzqG6f2LaGMkVXMX3OKaoI+EMnp83AKWmDNoaWok8QbTHK80P5ZN5
	 LgjPb0+8WYbRq9gtmGPqvvNGJN9lMUzbniLNX3QypEZc2NJXfDDCAtZ16yc3PHF8QzyG9
	 /oxwFzQkvEJI37UHzBIynBzUTF4Izp1C6UtC6xSOfif8YnJAaZafqxOdeJl/IKE+xiTrl
	 X3brEU8WEPf70eZYmjxW8RHZR6L3BIOX8ZuNVr/F5fE/SnF/8lHVY+STYhiF5Ok2vdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekzzqvJ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA5F4606A31F
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 01:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekzzqvJ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 146E01F000D9;
	Tue, 29 Dec 2026 01:34:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798508070;
	bh=kjDYF04Xe6jonJM4H/bsdQuSMciRnpTXCKJ+5m30nfA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ekzzqvJ5Gckzryv/SRpKiD8kWBSM/RkXrJqHoPU1nWUwn9+s6R9YVpYJzVQLktkwG
	 56EQgsfORqMx9q/rs0i7yLKrqwqe71SDBz2n7d0N5s8l1S6Hth4crxltaT58e/hCys
	 apW0qY70jsx6cZBv5pZ+nLkki37b7OH5LnqY4K7CE43taS9dSLblJRPOgs4+01n8aV
	 vuD2nFj7hMuGeC8/7B+WTlN+ZDS0hQCUf7vfT1tJp0GHnK7LbBNO8ASkRIMN4umGUm
	 ODC+bCQP7w7/6D71h2ee6h0JEs0ZJkFHlZCmxEPbb1tCFya6mnsC6wElZYmAp8YGt+
	 lFovAmn8DDMEg==
Message-ID: <41d9a600-9872-4210-bbe8-48e987517cbd@kernel.org>
Date: Tue, 29 Dec 2026 10:34:28 +0900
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
Subject: Re: [PATCH 1/4] zloop: fix the emulation of a volatile write cache
To: Naman Singh <namsingh419@gmail.com>
Cc: hch@lst.de, axboe@kernel.dk, linux-block@vger.kernel.org
References: <20261228105350.45173-1-namsingh419@gmail.com>
 <20261228105350.45173-2-namsingh419@gmail.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261228105350.45173-2-namsingh419@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/28/26 19:53, Naman Singh wrote:
> With the discard_write_cache option, zloop truncates the zone files to the
> size of the last flush when a device is removed. The write pointers at the
> time of the last flush are stored in extended attributes of the zone
> files. This does not work in several cases:
> 
> 1) A zone that was never flushed does not have the attribute, and its write
>    pointer is taken as 0. As the write pointer is absolute, the new file
>    size is negative for all zones but the first one, the truncate fails
>    with -EINVAL, and the error is ignored. The data that was not flushed is
>    kept.
> 
> 2) If the missing attribute is for the first zone, the file is truncated to
>    0, even if the data was already there when the device was added.
> 
> 3) Only active zones are handled, so a zone that was written until it was
>    full is never truncated.
> 
> 4) The attribute is not updated by a zone reset, and it is still there when
>    the device is added again. So an old value can be used for new data.
> 
> 5) After a failed write, the write pointer is too high until the next
>    operation on the zone corrects it. A flush in between records the wrong
>    value, and data written later without a flush can be kept.
> 
> Store the file size at the last flush in struct zloop_zone instead. Set it
> to the current file size when the device is added, update it for all
> sequential zones on a flush, and set it to 0 on a zone reset. Attributes
> left on existing zone files are ignored. This also means that the file
> system with the zone files does not need to support extended attributes.
> 
> A zone finish that was not followed by a flush is now undone too, as for
> writes that were not flushed.

That is odd. Zone finish is the same as zone reset on a real drive: there is no
media access so write caching is irrelevant and the zone state persisted
immediately. So finish should not be undone.
> 
> The bug was found, and the fix written and tested, with the help of an AI
> coding assistant (Claude Code).

You own the change, so it is irrelevant how you found the issues. Not sure if
Jens likes mentions like this, but I don't and so suggest you drop this.

> Fixes: 829def1e35ca ("zloop: forget write cache on force removal")
> Signed-off-by: Naman Singh <namsingh419@gmail.com>

-- 
Damien Le Moal
Western Digital Research
