Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026032;
	b=gkzJpC1RMpMlmzB803JsdAqtUfSg7+yEdB1tSsxWHHOGR4i3ut+lNzPlAvuWVjErDZC8
	 8/tLRwaHLIZ9cmFZTC/Pc62Dfc4Nm/qxhyfT9p5h0mAc8AqX+sCvbnLYFbbw1N8djanSo
	 KFkMblAOQZzJ3xzHnTmCINSkyqSZK1tRZ1nGcs5e2VwHqU68/UbsQrIWBglof8wSxrZpR
	 hD1CVGUCPrhNOUs7wYyAd1Nhl3/AD9FLMn473fKe8MFT61jCebdJ9yS6gI9U/kdVPMkaT
	 mySCFUBadbD2AQHlWKZqqGV31Qsa0RQ+bL1qrovOByI85n+FT3ddvuie69g1uzJCreA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026032;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=d9btf1hq/ERfZ7UNihZxnr/MbrmVVZPiGxJ07fsvAcI=;
	b=xTzLm4GK3BGGzXELhjuQmrKLA1OY6QSUvin7V3ETJznDrXhaZRksHksFcKBaURtHaI/b
	 CU+VkZ76WP8TDUlXjmb/U8896Zi5Qj4YydxsTX7azJYYw83fSt+y1h0J12tz73qp+1Xbp
	 HlB/bL+WShiMp8CtQtFr88Z8VsQk407MRIHtSkFrvFnzMIT/Wcm0hYN6Su8QvJqQmcISy
	 5ZGmtXP7zM2hDjrv/gjeEccQ0dUlDB58kxUeS9cB6t476jdng74Tnmi+Ulyk1n4mytNyK
	 wYZPfMPRaldHiucI7jzkUyyB9bk6iXFKOa4HqbiwUMi3qH1piagzbQpou2CyEOXFZFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54521606A31C;
	Mon, 30 Nov 2026 08:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54521606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id E6C0F68BEB; Mon, 30 Nov 2026 09:06:59 +0100 (CET)
Date: Mon, 30 Nov 2026 09:06:59 +0100
From: Christoph Hellwig <hch@lst.de>
To: Jens Axboe <axboe@kernel.dk>
Cc: Christoph Hellwig <hch@lst.de>, Haris Iqbal <haris.iqbal@linux.dev>,
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org,
	Keith Busch <kbusch@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	linux-doc@vger.kernel.org
Subject: Re: [v4 0/3] block: delay support for error injection
Message-ID: <20261130080659.GA8222@lst.de>
References: <20261111215838.103356-1-haris.iqbal@linux.dev> <179501806989.17649.3138860274842922761.b4-ty@b4> <20261120164416.GA32719@lst.de> <edb8249a-7bc3-430e-bbb7-243e1881a0b8@linux.dev> <1cf30693-44c6-4761-9900-e36259082e4e@kernel.dk> <20261126083421.GA7403@lst.de> <970946a8-855e-4d65-97d9-71c7cb2ceb20@kernel.dk>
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
In-Reply-To: <970946a8-855e-4d65-97d9-71c7cb2ceb20@kernel.dk>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Thu, Nov 26, 2026 at 08:29:46AM -0700, Jens Axboe wrote:
> Gah, yes that is certainly a mistake, in my mind I had it staged for 7.5
> of course. But looks like that ship sailed, as it's now in Linus's tree
> as well as part of updates from last week. How broken is this right now,
> in terms of what fix(es) we need? We can always just disable it. For
> 7.5, we can just pull in the block-7.4 branch and resolve the conflicts
> that way, fairly straight forward and usual approach.

The sashiko report is here:

https://sashiko.dev/#/patchset/20261111215838.103356-1-haris.iqbal%40linux.dev

The main issue is bios outliving the gendisks.  Which feels like it
could be hit relatively easily, and might even happen for typical
test case uses.  Of course none of this matters if you don't use
the new feature, but I think sending a revert to Linus and then
reapplying it in 7.5 is probably the best.

