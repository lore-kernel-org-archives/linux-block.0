Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230387;
	b=IoNCVNVhmttyixBg2y0fe0yQFE/Ker+87WYqyOWn/QaBJjQpN9v1BQSNf1iEX2tSWH0m
	 dpHnEdhyX6nPoDG0ruCSDWsxiZcVvMPc7p3iNA87aMy2J/iL5o0CA5iBx8fsz9yftueWb
	 NbNtOQ1ATCy1s8mJrqryAvdU1n2htKEORPMQj4cHSIlehI4X3X/ibinK91jCyGEgSXhbu
	 mFr/MzKsle3RCahpNJj/e58Z6Mv7SSAe1KSZSsLXl2iRN5+WFfOR5FqsLlwa1HZIEi5uT
	 DrAXfCNhvp7tE7YCvaod3zAn6hQuJmnWVgRInHwsqXTcS8x1RBorEL/pAsFWnsDzo3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230387;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=LyNEshJ3mKtycc+2omBtDbaScgyTO747F+YPrAswZeI=;
	b=Gu4S9vKJLIhIaCxme57eHBYm/FzQf70SSLxYdq8OE3jWZqR5Jov4KQsixFRMUVkDKurf
	 Yz4+ku9da1x62R7uccWhKFkMxlrU9eu9DF2V1xZCZt3E9i5b58OdC6NKEX0xviNhRAHVQ
	 BnjrtlAwnYKQCYeIWZZfQwfMKgsgPUupmQTH7LUYzV5KvSLe9vJp7dhREvTl9W5jbM+nM
	 +M4idgn/nPNA/ZVPG3xJDL3Oz9IFjVgbV+McY7KI0PNmcUYUyGBPQy4Y/JzUdUqn6P4+F
	 hESVdCrR3cUyh1wotWVQ3K8I8oqo715OFhYC2AgncQIoueV9tCNyZl64rZk0/F73Nqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97F88606A33F;
	Mon, 14 Dec 2026 06:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97F88606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id EA6F768BEB; Mon, 14 Dec 2026 07:39:41 +0100 (CET)
Date: Mon, 14 Dec 2026 07:39:41 +0100
From: Christoph Hellwig <hch@lst.de>
To: Jens Axboe <axboe@kernel.dk>
Cc: Yehyeong Lee <yhlee@isslab.korea.ac.kr>, linux-block@vger.kernel.org,
	hch@lst.de, kbusch@kernel.org, sagi@grimberg.me,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] block: don't hold the RCU read lock across ->poll in
 iocb_bio_iopoll()
Message-ID: <20261214063941.GB7377@lst.de>
References: <20261213034847.723872-1-yhlee@isslab.korea.ac.kr> <b975a6bf-d391-43eb-bef7-c7511e3251d2@kernel.dk>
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
In-Reply-To: <b975a6bf-d391-43eb-bef7-c7511e3251d2@kernel.dk>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Sun, Dec 13, 2026 at 07:13:46AM -0700, Jens Axboe wrote:
> Have to say I hate this patch - it open codes and duplicates a bunch of
> code, but worst of all it's fixing the problem in the wrong way and adds
> overhead to the normal path. Nobody else sleeps in ->poll, so you work
> around the issue in the core rather than fix the one problematic
> nvme-tcp case. Nope.

Agreed.  I think the limitation that ->poll handlers should not sleep
is perfectly valid, although we could probably document it a bit better.


> 
> Let's fix it where the problem is at, something like the below.

No a fan of all the extra code either, but much better than the
blk-mq side.  Either way it needs very careful review from someone
familiar with the TCP code and good testing.

