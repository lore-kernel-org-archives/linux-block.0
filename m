Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011340;
	b=cWK9FzCvLwxNa1VGskfxAYKnNqzMgondvvVDoAeQTqGwvfNLkspl9xhh7nQQScCk9SnP
	 m/mW+lgEusofBgAdl9lRzdMZqWkz6mTS7Rta2cEsxbeBXLFkHLsTHpH5VD79b36qF3uhH
	 eqgsZD4vu834VQtuj0pN6EBBDAICCw02S9QH0e+hRbmT+7DADfL/5mpT6QZ6Q2J37+Naz
	 F9jQnAN6SlBaPYOPR5M6YZSjzNFl7HKVbOn/N5ps4eWiIcm/xu/F3ik2z9e04NfJDWpXB
	 QNVXNtOWh8KFNjmp143SqG9CT1CZZJEAVwjFLmdOXNWxfJAVoyNEysxyow2hY5iDdHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011340;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=K7ZO+eCOxU6uwnbIssNJLEjYsnFp/bw9VbZy/m5lkSM=;
	b=A/uP+5ZM6ah/B8EWsKgKwXFUNEcaoK+TdbZ8kEcrBNw9v6yPEoBMcG3cxNivuRBOafgx
	 pqXw9BI6Q/ZeOTlRtdjMwJrOsTAs3VxqqB8OQLMcS8jdiO/iQLbpraWT8BjWhrj/EzfSM
	 S08dfXFndpSB9sQr9JGoNMvfBbTyGdQkZnnRhX1n92J4sBOvYfOywKr1bmuwOAUmwwbbL
	 qAMznFRsBxfuIWFOtbgURHUlQ3rylV52kQ7J5Augmrue5e95SeMPcf/WH6HZABczG34fx
	 sukKioLfKkOKTIXd/dKR9af/EDupj58FXgqoA9I564OGIPq9aJ/Q5aorvy2BWy5eGMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WnPLGcHN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD14A606A682
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 17:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WnPLGcHN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63BD91F01564;
	Fri, 11 Dec 2026 17:49:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011340;
	bh=K7ZO+eCOxU6uwnbIssNJLEjYsnFp/bw9VbZy/m5lkSM=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=WnPLGcHNnexnLZUelDY//XaJChF+G7EHTQjr+6PJH7Yv3ZzKbhh9cjlcZXS73SCUC
	 gI2UmzCG7XPq6LCfckhW08XyDRJQsUrCt79WS2srzrA8gE8Ams+Tu78BFeq+GNPSi7
	 LtC7T7344QxKgW4CUuKfo0girXnO/VvxXGCHEF4o6od5+NxEGtB7EftgoVkFPbBSkY
	 RhAkFvhsyzZE1EOrRjxKALUnh2JAF60epdsAj/IRdLFTDhT3q41civAvPaTkrOTtwO
	 0O1xLhlv6d0eU20oq1UrF0U3hIDU9s8tAcNad9SYVFokOYL2if4IXN/vteXjMEkC0r
	 hU8pU6oupBPmA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 2229A391B073;
	Fri, 11 Dec 2026 17:49:00 +0000 (UTC)
Subject: Re: [GIT PULL] Block fixes for 7.4-rc7
From: pr-tracker-bot@kernel.org
In-Reply-To: <1c6927c6-9b95-4d48-a5d7-c994bbad4cd6@kernel.dk>
References: <1c6927c6-9b95-4d48-a5d7-c994bbad4cd6@kernel.dk>
X-PR-Tracked-List-Id: <linux-block.vger.kernel.org>
X-PR-Tracked-Message-Id: <1c6927c6-9b95-4d48-a5d7-c994bbad4cd6@kernel.dk>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/block-7.4-20261210
X-PR-Tracked-Commit-Id: dd8500db342b66cad6ff2becfef4325b0459d635
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 03b7d7c0643bfc79f56f3b94ba170b808d483b79
Message-Id: <179701133871.843299.16407856716827353074.pr-tracker-bot@kernel.org>
Date: Fri, 11 Dec 2026 17:48:58 +0000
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

The pull request you sent on Fri, 11 Dec 2026 09:51:03 -0700:

> git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/block-7.4-20261210

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/03b7d7c0643bfc79f56f3b94ba170b808d483b79

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
