Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795921207;
	b=VmrPgs57SIrNpm2RDjqqWq5I6Ge73Ivm6SU4NnAvff81q/kJdQCMOGu4YPZuyGwKo3xp
	 LLbOYhbujym5FbFhFnZvYHGQj0m1eXNHFjxmPoYcnOHU1JrUwNS0Ulfmfzf3uBAwCrB4E
	 cnpy8hqcQ5FC3DaGvp3xpIm/uv4pRuzuZINJfj5huTLHLb2sxJZOZJ83NYQc+d52G0UxM
	 i88UqJ0g5AZbpbse+RoVtUaePcJ4BSecNqRfgLaltV3wdN9qBNI8gubg/Rzip93ay8ays
	 dQNaf9XTWGD/9XjlfH1pj8z5AKfuW/Ti7xMDUP9rZhMeyCOSzYn/Opm+Xw6NPhYHyKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795921207;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=k3Vo0l+cFqtWg/58hNlmXmLhNTleFIXZO8K2GFfr/4A=;
	b=NuEWK8PYbxyAvHXjgzn/+yNRmzmgBVMcDLk3RHaq7zxW5v4W96BN9s2EIhIq3R/6/01g
	 wd/DJndug6RSgU5jXYtizn7eCetExef3LaI58/ddVuoEDraUfqNZZA9yRokhBimznnLFk
	 LhjEWcAYar4bCf9ujLr7eVbYq8d85QvBVCWwasD6Jr0yGs4vXsgywwvbSwvaq0fOB7jvA
	 U19gy1hbYYPBYXNaEDNi2ofHVsOkObetrd3c8zp5bMh8oR/0iU8h4VsBoau4wIWOp4XAm
	 k2RC2PEtZgvm0M/7dAATq7h6vyESPp1htrq6F+qfo1gTDTZrkJ/hg2qk7A+x6dzTY7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgHdfdec;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEAAE606A324
	for <linux-block@vger.kernel.org>; Sun, 29 Nov 2026 03:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgHdfdec
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CBC21F00897;
	Sun, 29 Nov 2026 03:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795921207;
	bh=k3Vo0l+cFqtWg/58hNlmXmLhNTleFIXZO8K2GFfr/4A=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=NgHdfdecGxYZfAm4RrCFOHVFjk7eLKEAgviQf+qGhriPpu8uFjttcEp8kX4QIpvOo
	 u+qI5a/sb4qermfm5cIUpV1OkudVi9BZGwTF/PuG5bfQJyWgC0J3EHvZpWA2IbTPR4
	 8ACUd0qoTTQ+i+3kPkzBnoqWAT8JuIKPwAeblQMqWfwdNw3Kb0j1QvVeSJuwWIyeEE
	 g8x93/p3mYL+fBhiTmeHzDwB+R/iXX3HhhY9fAnPO3ADDZlm2r2anz74sE7VjV1GIE
	 RqP+6t1ZWV/DEl0jO8TZaKFkXJSw29G0Jb9/m3i52I4cId4QpaEqR9SubUGh6Xk2rw
	 elXikwykjvHKw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 349E2392B1D8;
	Sun, 29 Nov 2026 03:00:07 +0000 (UTC)
Subject: Re: [GIT PULL] block fixes for 7.4-rc5
From: pr-tracker-bot@kernel.org
In-Reply-To: <5a6a58ee-f07e-40ae-8601-0f4aa9a6f4fe@kernel.dk>
References: <5a6a58ee-f07e-40ae-8601-0f4aa9a6f4fe@kernel.dk>
X-PR-Tracked-List-Id: <linux-block.vger.kernel.org>
X-PR-Tracked-Message-Id: <5a6a58ee-f07e-40ae-8601-0f4aa9a6f4fe@kernel.dk>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/block-7.4-20261127
X-PR-Tracked-Commit-Id: 348d25516523c3edfec477d56abde2b2491dbf9d
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 3dbdc13bd4b313b3d94c0f719378a4641a39db46
Message-Id: <179592120576.2140518.5524884384645463962.pr-tracker-bot@kernel.org>
Date: Sun, 29 Nov 2026 03:00:05 +0000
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

The pull request you sent on Sat, 28 Nov 2026 16:26:40 -0700:

> git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/block-7.4-20261127

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/3dbdc13bd4b313b3d94c0f719378a4641a39db46

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
