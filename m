Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796770023;
	b=uy5L7/uMsR+NerO9HPhY3LfzP+eyYSSjXIDtc2AmlvbbHF93P4jl6NeKPjWK05JBB+n1
	 DFP3a0BO3F8Q5L1KCrX0vBALBbOZG4zhrpABx4dcDb8WBCKrPjMMrRpOh4dOK6EovLaSn
	 sgo1t41efJl6zI2/AlhGyTSFAPdaWSDLKyZxA3YnBrdxVssh7N+N7a93JFxqgAgRuS5H7
	 INLzpLc82VJ9ZnjZyN6ldwqeOVuIVHAT6mhSxlLIpSOFUfDTLA2Y/+U8en0CnmMoybU/4
	 Q5OpUa2TbOs7bnHSitkoqIC5vn9JYU7xQMMFbhhsQDwhkTZrBZVCUZBLMEzSueGczdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770023;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QGFTLI3OKSPSU4OE2fnxMY8u6t3XI/N0D1YY/p8zas4=;
	b=uhinI5P/bc+mUrAHxqXAq34b7RZqdihz7Ssfta+oJhHRy7tZdVYvRCgjGcVlgRSPocjo
	 4cnQM0ZDOHcumrqgOKBZapc2sjCablrN4cO0G0R9OrWwkivgPJrufLbEVdM93PIfGG4Su
	 hwlyaQnvkwh4vVqbUDnbI6/Af9GXE2e9o3Tv12ekKAbZXJQcpoLMYxvVNmTmLFjX1DWSb
	 mA5BNXMhNWuoc9Lf1aJjFF/bTA76Dv++aIIf05RpdK0MFXq5ckG0KycssVpzTujkwEhIV
	 lYHnxLxsIBPJBooulRVo05GYHfdo0zcugj846xILjfeaZcorvNg9eB3NEBE8DTYM1EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTs4gTNq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD28606A31D;
	Tue,  8 Dec 2026 22:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTs4gTNq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A0141F0092B;
	Tue,  8 Dec 2026 22:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796770022;
	bh=QGFTLI3OKSPSU4OE2fnxMY8u6t3XI/N0D1YY/p8zas4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iTs4gTNqIf7z5W+BmuAzp4BXNlrvKJiqQQhB/wZwXhfaR8uAT6oMKVkOa6W6nc6Ll
	 YO62DoxKaYNEiUJX+y4SZKvIGxXFHBSoR9xGl6oiKn6w6qZ2ZQ4hc6KZ3786JdJZQA
	 wTUCTacg9y0v7quaEjo6ZHSUPZsyCj+RB3EMceqQ0FkF74RcKQOP1t911lwiMOagfy
	 Bb4ll1wwgYhY8LpOLMXpUBtPAP5Otj2ksSwcY2DiJ5KNbXYfwfc/t0QLjoIiXWu0my
	 GichVoDmRcJ/rjq7djWxF1GV4n4qarQupepDxkwVQgGlVfWEDYzIWUPeCTP1VbS1rI
	 RDtjxOao9ICXg==
Date: Tue, 8 Dec 2026 22:47:00 +0000
From: Yosry Ahmed <yosry@kernel.org>
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Nhat Pham <nphamcs@gmail.com>, Barry Song <baohua@kernel.org>, 
	Brian Geffon <bgeffon@google.com>, Minchan Kim <minchan@kernel.org>, 
	Richard Chang <richardycc@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Nanzhe Zhao <nzzhao@126.com>, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [RFC PATCH v3 0/5] zsmalloc: replace shrinker with deferred
 compaction
Message-ID: <axiIkDkzZaxRyK8-@google.com>
References: <20261207115852.49249-1-senozhatsky@chromium.org>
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
In-Reply-To: <20261207115852.49249-1-senozhatsky@chromium.org>

On Mon, Dec 07, 2026 at 08:58:37PM +0900, Sergey Senozhatsky wrote:
> This is a follow-up to Chris's shrinker removal patch [1] and Barry's
> Pixel 6 fragmentation numbers [2].
> 
> Removing the shrinker avoids mid-swap compaction stalls, but without
> any automatic compaction we risk regressing memory footprint on systems
> that do not run a userspace compaction daemon, and on systems that do
> proactive swap-out without hitting memory pressure (no shrinker
> triggers).
> 
> Replace shrinker callbacks (now removed) with deferred threshold-based
> compaction in zsmalloc (plus a runtime-tunable zram sysfs knob to
> configure or disable it).

It's unfortunate that we don't have sysfs knobs for zsmalloc to set this
tunable there instead of doing it in zram/zswap.

Should this be the first one? :)
