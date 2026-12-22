Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928056;
	b=daamhVNBj2TJYQaQ9q4SzGX+jj5eNtgnfZSTl9HshoHvmCYF0eBf+i7b/D+bqs7Qi/C5
	 /85FyTgfU6JcadJGJDDRhuvbZ90nYPbdeyt9Y6HJJ/mJIpxfxuHxsoMaZtdyzEZeI2n4i
	 aRkGqJykPI5oN4a/pK5yaU0PGKaOjj6nmu8JyfIWJSe/Fv3ChJeweiMxaaNxCjLjBi2Pw
	 wF9CmzjTV139xwkMoA6UW+ZC3MeRehTNhtaLbvtpXavb2pmL0CsnpIzAsUuZZgHOUex5D
	 8ehmQ8+JNmTf8eUOt0+yj6Fj/xtOUO/saD/OCZsHjP7FvhfaJRraRUjb4vjOMjVIpfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928056;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=BFM+0vfTvkFO0AFYBpv4rHziqAvWM3zduGyiLO3mOwU=;
	b=is06rG7yajOoYFaSHASCq9+ls2EwApvqWr+s7407bJ9zgKbsifXrREG4iARMMM6DpIys
	 ClWtrEPjz1N+2gmaGF37fPH9cJO8gQBv92bSCCLxlAG9LD88aEoYiTKSli/Jk+epjjpK8
	 NkCJSA/4KsAVQj7ol76JV2fepJsxcTMLSes8AeQu0lHdOnrPFIFFr5irhCCzFV/bfCMXw
	 DLRFMvA9hbLsd92q4X9Qo1cRlvBMifUawzIRBNDm9KDmiiwgu1QxL0Nw/kTxuF4KlFb0y
	 nfw8Fb+WpB+ONfcBOxVazVlyq1zAFONws9QkJQYbUUDpP30h7vDJYiz7D9uZFr42ltw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC37606A31A
	for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 08:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CC37606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 0540B68D4E; Tue, 22 Dec 2026 09:27:32 +0100 (CET)
Date: Tue, 22 Dec 2026 09:27:31 +0100
From: Christoph Hellwig <hch@lst.de>
To: Damien Le Moal <dlemoal@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org,
	Christoph Hellwig <hch@lst.de>, Lingchen Kong <klc666@csu.edu.cn>
Subject: Re: [PATCH] block: prevent merging of zone management commands
Message-ID: <20261222082731.GA12499@lst.de>
References: <20261222075026.182352-1-dlemoal@kernel.org>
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
In-Reply-To: <20261222075026.182352-1-dlemoal@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

I think the subject is a bit misleading - this prevents merging of
all opcodes except for a small opt-in list. 

>  	if (rq->cmd_flags & REQ_NOMERGE_FLAGS)
>  		return false;
>  	if (rq->rq_flags & RQF_NOMERGE_FLAGS)
>  		return false;

The checks could move into the switch below because they only make
sense when merging is otherwise allowed.

But we should probably refactor this to have a well-documented helper in
blk_types.h next to the operations that does the mergable decision purely
on the opcode that could be reused in other places as well, and then call
that here, and if true the flags checks.

And I suspect we also need to use in the horrible spread out other bio
based and scheduler related merge decisions, but trying to pinpoint down
all that logic keeps driving me crazy.
