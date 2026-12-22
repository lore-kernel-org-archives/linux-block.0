Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970064;
	b=SzUy1hdYHLjUfcwneoz2GMPlw6TE9anA87X2bNP8XAzhkY774wY75JZTZiwL3tqd5oV2
	 SsaiHTz+r2FooVTW4U0oSg/cVC/xbV8TCNCYcUnNQvYKfDnbRFazxneUQvj3nnYZtyoZ8
	 MMl4AAPrKmNU1LLatlMlpVWOAoA89bY/QL0qVl+BNKqD/ZmbGEci/0K3f63/I9tjXF1Mu
	 FWIGPKuqTb4L6HrAsdGBvaTSku6cyGVUBWGcZwfcqGDrXyehdpqoPv0BIvf32sGXM6tfa
	 FCKNAwpGfSZpWtXZ1XKMm7EkVwhewBxkV4Dh2Dy2O8vEuUxYWlVEMqSxFY64m49amRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970064;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=FwJeR5J6kf9WWEIH6iOKI7CkJ3RjNBvlOwsAgh0Dclo=;
	b=r669JJ3oRcx/Koqe/sbl020T317xzFwl6VYYRR8tDs/+ep5Ib8UcBRdA9NJYvqHMBNbX
	 pnC080Ezlc3J31H6zByPr1GTyoqIFmbTqOOD+fgZBkCT9p4Q7Jz28fKHTqUQorfXnHAWh
	 3i++9fzEpKzTrEwlVzbmZSPB5AK2jLO2AcC1pbvZ//XsIxQS069aT7flyx+e88YPdWc4/
	 KslmnqKJ/R/xqMuXO/3nZ1IIPZuUOzSk/UfTejQBNPMJJZBQBQcsc3tGfegdGKyWURgAK
	 3aAs/yEyCgVKZWThFimKGNDEPesonpoeCP5NUE2HYWUg7VFqgFXz2tz7GmfcHnkbrmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7uHmL8p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 242B5606A31A
	for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 20:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7uHmL8p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00B951F000D9;
	Tue, 22 Dec 2026 20:07:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797970064;
	bh=FwJeR5J6kf9WWEIH6iOKI7CkJ3RjNBvlOwsAgh0Dclo=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=O7uHmL8p0fu3j+ChXEwnPtK2xFEdN4Yi2aWDMbxT19BzTHIJelOzQpnMCHOCCMuIK
	 3UEN8pBcOB55f7a6w6oKpaN5fYpy8h1CGOc080KUGgs9XkLAguevD7i+KWUD/H9YqV
	 YXa2aOZ3Qyac+ZdIcE9z7V/6MSvd9M5ZdfSqiQ2aRsEsCh1fc7cAPU0enLz71xghFH
	 jda1wNAH1XRyfZDa7GJv6Dj08XySjUtnWFahhMUpIRQ+ZGeWED36re8d/lkCDFw9DK
	 s6Rl6O+jIQ3kWTC3/7CTz0fNKqdloluB72UBFYlCUoHGvQnpgHcsQ2QyeVD6bNg7a/
	 T/CKC0BM4eOLw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9F6D3808236;
	Tue, 22 Dec 2026 20:07:43 +0000 (UTC)
Subject: Re: [GIT PULL] block updates for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <23ca0c03-0580-49b4-9902-b24117423ba1@kernel.dk>
References: <23ca0c03-0580-49b4-9902-b24117423ba1@kernel.dk>
X-PR-Tracked-List-Id: <linux-block.vger.kernel.org>
X-PR-Tracked-Message-Id: <23ca0c03-0580-49b4-9902-b24117423ba1@kernel.dk>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/for-7.5/block-20261221
X-PR-Tracked-Commit-Id: b4157e095cd34c055d821541deaec9dab2d71209
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 3c7868085e20455dcca86628f074cae4af8d0a0a
Message-Id: <179797006254.1176171.14057880762317980902.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 20:07:42 +0000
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

The pull request you sent on Mon, 21 Dec 2026 21:21:55 -0700:

> git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/for-7.5/block-20261221

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/3c7868085e20455dcca86628f074cae4af8d0a0a

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
