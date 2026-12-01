Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120171;
	b=cAaveysBKT3IzX+B3cN61gLnqy6nQpP4cQxsZZGhQkn/Jvzf3Gkv7R3NPyU/XSYTjw5i
	 U6HW37ewp9BRnDydvbLaPJhlqM5UMliVRPKGYZlpPs8gdyj5a3UWbjbJKYSzgHkMpI1Q9
	 ebmPHRuvM1Rt4pCHAmDWqGU5zW7tRKJI9/OfP7GrVoC2SYE3//SlVFka0tLg74iRsdf6q
	 ZPwfUAQgXikw3JInoxfusDj1/kuNE6ZZGiM4uZtvAgCu8Izp7y36q3xRsngvImAsoaq4k
	 Cl7jbr2usH02iyEQoQFNQzAqNZHhsXuJrOND2nJUVvjKlHjXtRTnf/DQ73d/9j0PYTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120171;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IuqBrfyqBq+51KK9N+CteiQf+5HRbt65VqsDi9J9RCQ=;
	b=rjzC2DX7+oCXqGf3i6qI34vhHmXyIfYKn35b2aH6XI9n6naEtVG/HK3GRK2vD3gEE0yY
	 +qwTwoS91Ze+SiKMtFP3Tj57NLiGo3637MAywG7Sh2HngC6Z/+iss2DPJoExG9g4SebgD
	 3YHHYkPtnMic/XYmg12fie2QbMDmV4ROUSts6bS05+DYENk8MLQavszmR9FyvObVILiyL
	 Hc6xjR4+qCNyIZR05OJEZae2PzosPR9xBnsdXRRP5iNW3eMJaFl5ebPQhExcXOdYaeVA7
	 s6f7XuJ48nLKog+ScUIrjLpIqLUS4YEjwOi4n6fe6IOYrXGgrPjAAJzA3dZCq9AgUBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9425gVn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8689B606A325;
	Tue,  1 Dec 2026 10:16:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9425gVn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A94931F000C1;
	Tue,  1 Dec 2026 10:16:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796120170;
	bh=IuqBrfyqBq+51KK9N+CteiQf+5HRbt65VqsDi9J9RCQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j9425gVnVgY6v/1hesPc4vDsIC88F5sAEQtkszwAKvLICxh+d83ltnMWv127EwsQd
	 0up512dDJ6dMzLF8kNK2F6wUHy3LfblrXiJuqTWTW6K3Kxr4HXo0kw9S+FMI+AWWiF
	 qd7DGvhfRcRIidZ8HZcpR2uJ2gDdMtD8tRQMzDdwDuFqHGDOssOEMQImv1EwrdImGw
	 r4JWAeN0JlOOhDCmcxEIfzDceFX3vtYtPKxeu1Y9lTSWP03FUkxMSyyRUhRYePlfeN
	 2wvgjaunFWGmAjCLgj4CVrAiKWXCR8rmMF8vhhNzf8nv8cU6dGTnEtRd9EvnzBds/9
	 EDeQR6BsL+qmQ==
Date: Tue, 1 Dec 2026 11:16:05 +0100
From: Christian Brauner <brauner@kernel.org>
To: Ville Baillie <ville@vmb-tech.com>
Cc: Christoph Hellwig <hch@infradead.org>, 
	"axboe@kernel.dk" <axboe@kernel.dk>, "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>, 
	"bvanassche@acm.org" <bvanassche@acm.org>, Christian Brauner <christian@brauner.io>, 
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH v2] loop: retry short writes
Message-ID: <20261201-kolossal-riskant-gezupft-5d44e4377faf@brauner>
References: <20261129111351.2240027-1-ville@vmb-tech.com>
 <aw01dLsDzqvY8wkp@infradead.org>
 <icpqxm3hk2jp5n56epejnpzerjmnecaqobkurbfsor54b4r63s@vxpak6td5tnc>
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
In-Reply-To: <icpqxm3hk2jp5n56epejnpzerjmnecaqobkurbfsor54b4r63s@vxpak6td5tnc>

On Mon, Nov 30, 2026 at 05:20:38PM +0000, Ville Baillie wrote:
> On Mon, Nov 30, 2026 at 12:36:04AM -0800, Christoph Hellwig wrote:
> > Receive short writes sound like the come from above.  Please reword
> > this sentence to state the problem more clearly.
> 
> Will do in v3.
> 
> > Christian has an outstanding series to prohibit use of the loop driver
> > on pseudo file systems.  Adding him so that you can explain this use
> > case to him.
> 
> The use case is transparent encryption of non-volatile storage. The
> storage driver exposes the device through a sysfs binary attribute,
> which is used as the backing file for a loop device with dm-crypt on
> top. Applications then access it as an encrypted block device.
> 
> I understand the security reasons for the prohibition you mention, but
> the same problem could occur with another backing file that returns
> short writes.

We're not going to add in exemptions for specific sysfs files to be used
as backing storage if we can at all avoid it. This is insanity and
inherently insecure and there's no way to tell generically that it is
safe so we would have to allow-list specific sysfs files. This is
madness. Let's just add something dedicated and see Christoph's later
question.

sysfs as full of black magic and I'm really not interested in drowning
in LLM security issues just because this is a nice shortcut. The
existence of this whole bug class is a travesty.
