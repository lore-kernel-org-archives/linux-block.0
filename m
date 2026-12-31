Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798740768;
	b=ABwqMVgKltJ/JcULVncaJ5OjolVH6myiVENALbxu1ujTpgUlt1iUDJRCsqPkAB3zZn8I
	 W6Mwn+y5gOSDDAgvYE0oeWucybhX1FgZsvWaF07+vjnER5PMgR7o/sR2RjVFbKQTPCiXl
	 xktTnOwSaL7pB6Mt5C3VrdNOyAncfjdZlDpaab8FXIu6KcW4unxQYiR+bZ7rP8y8dvWYW
	 h6vx3GG8T+j1zd6+C5ELKhjIw4CVWZnwRhI2E+T0U4lkVYQxj7z9UpvG+NYU5g4+xkf1J
	 LZ3/BzudmhbVdzru+DipjKSflth9TPF3UQRxqBNdxnV41ekESLinOB+XC88VL/lBO0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798740768;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=fb12tmcfg+LEzZ3hbpFjzWffzPgJCpxxGv3Wfzy4Ljw=;
	b=HeosNwpC0UiTzg730WW6SiEsDb+TEjOsfKsJpE2VupxuQxfjZagyNBr8pcId5mAcrO9f
	 +DAFgJEF5VcA+yFOMBQUgm1B/y76jjeh3d3fYoC+A2h2LD0wM3NQJksGKbT/ckynLpPxU
	 qw03KMB4RTBkhZt3jvXwCAIWZkn0tHX1amf+gi7w2vQ9uA9zTx+TRvqU7qxnrTPbt1oBQ
	 HO+keVgcJIEG54+li9ALL8fDz3udlCMJ53i08mCGHqmA8J9R0impTQ4oRHW82NSKM3Oht
	 rutN1J5yNPBRBOOOMp1ohAtyHQr8r3p4A14Nplbmv9Dc6d4FGY6X99znHmBbmReH5KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ObnE52yX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E83606A31F
	for <linux-block@vger.kernel.org>; Thu, 31 Dec 2026 18:12:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ObnE52yX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 043741F000C4;
	Thu, 31 Dec 2026 18:12:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798740768;
	bh=fb12tmcfg+LEzZ3hbpFjzWffzPgJCpxxGv3Wfzy4Ljw=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=ObnE52yXkAagLJ0JTMeBvUYMx8sI0x3A25R7eGvxuO4p/ofY5J5IyWRF5rF3O5EFj
	 BEkOamyhEDf2hLCLMwqLB2H4xqMGwgub6FXBW0lJcT6sKLm4Wdbwsb9EHIJYQOeD3N
	 hg7fja6SpBn1rT34zkVMvogveyC8eAQjegX+2+OaWhDWYjgMJQ6rL+YKpDB5ESFHV6
	 DxxcLWxnrAwYnK2lG4cDl1TgR65QnWp1f9KDvHR1UodWoEs3j5e/q2HxYzbmqH9V31
	 Zk6/hLw1n1BEhglln6RK04sKDD2FVjIhLCSisYlTmr6lIYSxdF+psnXLQldWOGKKUI
	 nkhX/HucNS9ZA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3D68380820F;
	Thu, 31 Dec 2026 18:12:47 +0000 (UTC)
Subject: Re: [GIT PULL] block fixes for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <c7f38b3f-4d81-45ce-a41f-232a8b173019@kernel.dk>
References: <c7f38b3f-4d81-45ce-a41f-232a8b173019@kernel.dk>
X-PR-Tracked-List-Id: <linux-block.vger.kernel.org>
X-PR-Tracked-Message-Id: <c7f38b3f-4d81-45ce-a41f-232a8b173019@kernel.dk>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/block-7.5-20261230
X-PR-Tracked-Commit-Id: 062843af5ed098ee4487524c0646c9d0257354f6
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 0e1a803eed319e3801cd22378ba9c4f88aa80a83
Message-Id: <179874076662.4127815.7981990919342989308.pr-tracker-bot@kernel.org>
Date: Thu, 31 Dec 2026 18:12:46 +0000
To: Jens Axboe <axboe@kernel.dk>
Cc: torvalds@linux-foundation.org, linux-block@vger.kernel.org
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Wed, 30 Dec 2026 19:14:53 -0700:

> git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/block-7.5-20261230

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/0e1a803eed319e3801cd22378ba9c4f88aa80a83

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
