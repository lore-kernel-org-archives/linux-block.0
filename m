Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114122;
	b=epij5kGx2jpbVGFJ27hJzaBdvqJuZCAWIihPD4a15dz/hlCjDQ8DD4zI3PwXHo/6qfo8
	 3XqU7AcCaNV95NOobW6MsTcXTBRa9NLMtvY3OiKjkozqSivyDI2rVo1qqwFnFlteM7PnX
	 JSj4/wcorfx/VCJtOSpou+cxpKDwdkfsxJ3hJRrS1Xfvx9R38qvYJZhoapS3ypXrG42xT
	 EKmD52aSURg2KUATFB+Z/bpwrezBtDAWSm7s2KRUizyF5OdD+j3kae5tmQoYAxeJYpNvb
	 ZpcdapBRZwYxlXUClEOqToSv3ef3GrZOsOy8iNx7qqFQK6YrmiJY0coSNFG7DVWPeQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114122;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=4lnz6r3IrgkO+CJ66JoNi72Ar4Z05H8i1Cy37DryE/c=;
	b=JvSAJp7IM75IAmPfoR7rxYsR1w8zpVac3Nl9Hscj1USDkS4rwYD4Je7GrlyNyc7Wm0e0
	 B2HsBr8hAuzqUZadGSVQEz1/nN1EkpXqUCoEJjO9nKlQaEAzQNwIsv8sUvRJWE8MTfxA4
	 fbCYz5PBDTLGzHOzN450fjPQ26Mr55jOxMqsBFJqk8ajgDp/iPL477XB7DEkOZUNcdywA
	 oyDMjCRXHyJ8Uv+kCkhuhJXU6CSuY+d3a9+r71O/2POs+l23IQZkXVPtCx1JB7MyNnjuU
	 dAla7nqCPMfihxzb+gTi+VBB2Hz4zC4gnTrsyWARWZfeuB+0FtSYs1tObl62izIusCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=alq6qWXx;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C3D606A33A;
	Tue,  1 Dec 2026 08:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28C3D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=alq6qWXx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=4lnz6r3IrgkO+CJ66JoNi72Ar4Z05H8i1Cy37DryE/c=; b=alq6qWXx2U9zjsdMN8zERnwGy2
	iZ3Vsvks8ThF0lxOJO6LiAG7Uv1tIVM1KPjdqH5rOKpSic98jumamgED7DP/t2G6oIsEu1O37KGV7
	rqtFV4Y46yR3QWpyd6KcSbyYgYaBOpxzw3rOonPLRo9SyhcmrTLECTO4iZZFvNz6fejXd+xH+FW/f
	uGbqyu6IbvFU/w2dBFPr2PSX1h2yAyWubVUMPlErvvSak1zf0BYsPkkwJDQhpFXZ7/3DFynHRaqYr
	B5aUlNGr1LKoDmA3ehNEXYqLBEzdDb7pvItGVFCRdupb6FLLqlsFpx1mn8hS/onJpGSgV2lo1KGJ0
	Uliaf0JA==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJJu-000000072D9-13fM;
	Tue, 01 Dec 2026 08:34:38 +0000
Date: Tue, 1 Dec 2026 00:34:38 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Huang Shijie <huangsj@hygon.cn>
Cc: viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz,
	hch@infradead.org, agruenba@redhat.com, axboe@kernel.dk,
	gnoack@google.com, paul@paul-moore.com, jmorris@namei.org,
	serge@hallyn.com, legion@kernel.org, aleksa@amutable.com,
	libaokun@linux.alibaba.com, ebiggers@kernel.org, djwong@kernel.org,
	sandeen@redhat.com, zhongyuan@hygon.cn, fangbaoshun@hygon.cn,
	yingzhiwei@hygon.cn, wujianyong@hygon.cn, shijie8@gmail.com,
	wangfengyu@hygon.cn, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-block@vger.kernel.org,
	gfs2@lists.linux.dev
Subject: Re: [PATCH v5 03/10] vfs: add for_each_inode_locked()
Message-ID: <aw6Gnic64PNwdr96@infradead.org>
References: <20261201064639.811114-1-huangsj@hygon.cn>
 <20261201064639.811114-4-huangsj@hygon.cn>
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
In-Reply-To: <20261201064639.811114-4-huangsj@hygon.cn>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

This actually complicates the callers.  What is the point?
And why mix it up with the other change just to make the review
harder because not there is a stream of patches converting to different
iterators.
