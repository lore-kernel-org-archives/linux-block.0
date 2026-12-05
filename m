Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505384;
	b=dI5TFpZHF83/WVpqocRoJJov8xQCSy6kTjTmvj+gI8u6xREQiYkLSzyagQ/KSaDtUBgJ
	 gcAmn/NtWr0j1BwWI1x7L+FJiITEvYPuXKh2kFJq2nTCKP2ClbYBJHONhh7v7Wr1yovbY
	 GcGp1bai+KwPJ1oVt8KsgJF0FvQH+qxnP/I/CtQbp6zcpmiWUZJzk1j1zLUyfCNz9Uf4P
	 TzNsVx7f8tonmNJHNBv7FYiXw+mQLGkHhiQZv23Ip4gj4abC+3IU4PEAUIPhuX4LhTazE
	 22KOxsl8rReztyPbfX3Kzv29fE96mFTwdVJ4Tzta6GbvjfjkVUy1dGS8M4ByrcskZSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505384;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=VXaHgQh6y4KuREnZc5KBXZOcDVBc9I6KOHgyYrw4GkE=;
	b=PojLkzrcX9g2sjmjHO+56bBUfwp0avVnb3C1WPS2ZonNNtmcGaO62sXVBYYPCoFyMDGi
	 7mv6GGpNQtFalqEcfkmkt/a53TPkB41wA/I4ynYtAYL6NTMsWVVEX3er8Xfg5qlSaqAyA
	 AStp4db0A5BS9aJVMIpT71ADAgKNvlts3/9CG+0DIi+ybPHMmFvCCKdQsg3Be+Md06GPu
	 G4GnoSz4sh+eLD39CSvLMyS/ZUnXD1dkhaMDSnSNd4OM2qv/hRuZxWi7GZN4YlsxI1pYl
	 l0uN1qqTS+2tnAB8wgYpFiCRTReZi2sLtRzKcyhSsILvGZexTgD5DvW5am0YZ1KoVCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgRm70Hy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8532D606A31F
	for <linux-block@vger.kernel.org>; Sat,  5 Dec 2026 21:16:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgRm70Hy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 264A91F0092B;
	Sat,  5 Dec 2026 21:16:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796505384;
	bh=VXaHgQh6y4KuREnZc5KBXZOcDVBc9I6KOHgyYrw4GkE=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=YgRm70Hy4YRaMlJyCYCZbuBWbLOUlSPZvdWzxzvq7e4u+uVsPguNvZ81mNhebBoxj
	 EFHinTp6VZ9OlMLDaWwKai/36FLWnbIz3FaIuHV5A0tszoicSCkSYagJwbz9hF2ZV3
	 UB3sXzQq9CvwdOL4+wJvgAcL2aS7Hgym3cUzwuxODpcU8bS03ar/UjTtAT7q/QaoyD
	 r0TQ5FVMOr+YFhs5S1n9JVSo88tRPLWXNsrdQhSMZHSwmvWLFO0KauwpkfacuauUua
	 GSen2XuHifF/4VkiLDLSzsfMoaXVIlD5vjRisuSZLgKa5KPoDs1NW6N3rqzElpV9yL
	 Nk3FcewEK+QUQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9C63808236;
	Sat,  5 Dec 2026 21:16:24 +0000 (UTC)
Subject: Re: [GIT PULL] block fixes for 7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <8b442a4b-48b2-4c61-ba46-1517fc7dfd1c@kernel.dk>
References: <8b442a4b-48b2-4c61-ba46-1517fc7dfd1c@kernel.dk>
X-PR-Tracked-List-Id: <linux-block.vger.kernel.org>
X-PR-Tracked-Message-Id: <8b442a4b-48b2-4c61-ba46-1517fc7dfd1c@kernel.dk>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/block-7.4-20261205
X-PR-Tracked-Commit-Id: 09dada7837ffd45e1622a56dad1b01c609a91d01
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: b95a6d4916b4ac6812a0d7b848b04d3bff185d83
Message-Id: <179650538280.2352854.11427476656941576086.pr-tracker-bot@kernel.org>
Date: Sat, 05 Dec 2026 21:16:22 +0000
To: Jens Axboe <axboe@kernel.dk>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 5 Dec 2026 11:51:46 -0700:

> git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/block-7.4-20261205

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/b95a6d4916b4ac6812a0d7b848b04d3bff185d83

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
