Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930148;
	b=lQW1bsm8L/aJ0jLBx95J3j/WbGJbW1WEnJTqkMlLJCJDI4vIdjZOy22nlKn7kr2MFJlm
	 KOqTaCb8Ey2MMl8LyAoidiuhQZ/vulPWNNLdI9bwPv7YwqRczeG7AVj+527KcAbBcbpsj
	 58ih9ufYTvAUqGSZw0RHYqRUT/XocAKSU15xcvDWK4IbEBM3sdV2ZphCs42jD9CW37gWW
	 nspuY+HjnTIyDf6KXBrbI0hDtKx0IOAce2N8P/8la5/a2nfOs/nRimSbOon9fIuFjDTWc
	 CsIX+uvW5lZ5vVRBfhhcjFVoLANe/l+QSLFNRVZHEc2kvcluiEIo7/sYncRVY5Sgbpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930148;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=GcVEjaSSrXC8uuva2c2pRgbXqJkAswbbZJ4tBuB3ReY=;
	b=3mv/mVx2LnAT4pkyQc8ndDtMBnw5CxJBzZ3zVxY1FXD9P6OgU3Y0yn2UsdRYQaFMh31l
	 aT+D6CJuSWBdZVWrFLNtZk5evvtQkIuiwRLTUcf44YIzLPoOA/77fkKNef1r+6gNzpaJc
	 9wKPznz6guIRjUNTjDU9Jc8kiqHvsgQpIn5EQhilSxr8SAXBZcO+/ifwlxyqhc5WDOfc3
	 ApRH7DdbhbVsVDPNYRKEBm0teWUhYE4eEcUg+IJOxD8JIvmjXiphMv5bS0XZuwUWGFKRQ
	 RU/rrmboo7mFLsho+08tTJwUbdrSIx5w+T1hekoNyQlyTuv0XMDhMGTwi38v+jBXFNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D56AC606A31A
	for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 09:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D56AC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 2E60068D7F; Tue, 22 Dec 2026 10:02:24 +0100 (CET)
Date: Tue, 22 Dec 2026 10:02:24 +0100
From: Christoph Hellwig <hch@lst.de>
To: Damien Le Moal <dlemoal@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org, Lingchen Kong <klc666@csu.edu.cn>
Subject: Re: [PATCH] block: prevent merging of zone management commands
Message-ID: <20261222090223.GA15158@lst.de>
References: <20261222075026.182352-1-dlemoal@kernel.org> <20261222082731.GA12499@lst.de> <e78b04b4-7d1b-47b9-b7dc-2c177cb9b117@kernel.org>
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
In-Reply-To: <e78b04b4-7d1b-47b9-b7dc-2c177cb9b117@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Tue, Dec 22, 2026 at 05:44:03PM +0900, Damien Le Moal wrote:
> On 12/22/26 17:27, Christoph Hellwig wrote:
> > I think the subject is a bit misleading - this prevents merging of
> > all opcodes except for a small opt-in list. 
> > 
> >>  	if (rq->cmd_flags & REQ_NOMERGE_FLAGS)
> >>  		return false;
> >>  	if (rq->rq_flags & RQF_NOMERGE_FLAGS)
> >>  		return false;
> > 
> > The checks could move into the switch below because they only make
> > sense when merging is otherwise allowed.
> > 
> > But we should probably refactor this to have a well-documented helper in
> > blk_types.h next to the operations that does the mergable decision purely
> > on the opcode that could be reused in other places as well, and then call
> > that here, and if true the flags checks.
> > 
> > And I suspect we also need to use in the horrible spread out other bio
> > based and scheduler related merge decisions, but trying to pinpoint down
> > all that logic keeps driving me crazy.
> 
> Actually, it is not that bad (I checked it). The inefficient stuff in there is
> that non-mergeable BIOs are no cought by bio_mergeable() as that one only checks
> for any of the REQ_NOMERGE_FLAGS being set (REQ_NOMERGE | REQ_PREFLUSH |
> REQ_FUA). So for non-mergeable operations we endup needing a couple of function
> calls that are useless as they fail to merge.

But what about thinks like blk_try_merge?  Which right now looks like
it could merge random things?

