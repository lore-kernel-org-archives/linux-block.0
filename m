Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285377;
	b=B32qlSqUoPD6AS0VZu2NLoyj9RikUc2NN/g3WwDMgTcY8GA1tR6mtSRsq4fIdrSLp/cL
	 T33chxzVvlN7vXGlvWThn/antA3x3AF3tHdYICNPBp89/O8SCUxefMO1TSuhk1jcu5Tin
	 anVbfN22cE4pGyyugSz3lDUWNmEbeamna8uesaeVtZqT4RDi0Cq5EToOg/Exj/X8rILFF
	 gI2CHensrI2Gx/K0Nb42ONUilZDfmrCE4jGJKPyoct0VEDixtKmVCjmvVTruiVme8W4TT
	 hVdXdxO3lxRBzkvoq/TUMxDkfimZdXVMDxIQxiK+MbfivteIQb7SkFFqVp+rT1Qyevg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285377;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=VLHxXCdQTizdiTYsNne8pzx2zEmkgV4jNIYiid5Z5tI1JMbELVCtZues0N5m3nDsTrK+
	 7twVS2UbqOnLkthr5TV1NWGhqXf45q+Lf+Qi3QN8kEr+Jzd5I7pqc6gJF614gZew4hxN1
	 4KqyHTBAMHPNbXHtkSQe3yn/oHMhAFiv6sf4liQTguKNN0d3gUBhvGMvEpxf8wsKAU2jk
	 rGaqu4/NOZUF4OJOPhaMYt3E9ZNzfYadrWIfgpc3blF/+ebyPBvDcGFmkyeIzd6oSe5y9
	 M4u/dgCC38en7OA+Ug8kXuYKd7Q6aA59btM5VjjNz/r7wfQx+WhzqrREhPJWvyPgSJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F26D606A337;
	Thu,  3 Dec 2026 08:09:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F26D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 99E7368BFE; Thu,  3 Dec 2026 09:09:33 +0100 (CET)
Date: Thu, 3 Dec 2026 09:09:33 +0100
From: Christoph Hellwig <hch@lst.de>
To: Zhenwen Liang <zhenwenliang@google.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org,
	Hou Tao <houtao@huaweicloud.com>,
	Peter Zijlstra <peterz@infradead.org>,
	"Paul E . McKenney" <paulmck@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] block: order the bi_status load after the waiter check
 in __blkdev_direct_IO()
Message-ID: <20261203080933.GA29763@lst.de>
References: <20261202162405.2044419-1-zhenwenliang@google.com>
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
In-Reply-To: <20261202162405.2044419-1-zhenwenliang@google.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>
