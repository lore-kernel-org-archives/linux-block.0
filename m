Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923966;
	b=2MphCEFAc92l1oVBIVAHQOcuVidQkxGLq4ielE9TVMw8LAw1nsL38IWt+hHiTqos39HU
	 TkO4rgJHEyvdJWRvDrAixNzSahDSG/BPvEqFfuYtTO3pWc7oYqCMOr/3XDw86ipLPv3zB
	 TkOy5fUWwiKmP13pNCSPCE5+fbgW2u9c/Ed/nSSxKHV0d9VEMbs2eBB7sURtOkqkfeM2X
	 RMvdPoHRmSIWvAICoej4O1nRyaFVRg7SnZf5pWsjWwaqcwazTS5IpNxGrByWIudECu6So
	 5k+I/m9FS/wRJBOVMp1Ta3aisdhhbhFiiypJPXMX9570JJEkneqAdbc+BYS3CHeBXYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923966;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=utsGHk9NiyM+OfKKbXvkvze9aEA/smEI6exURNEqfIk=;
	b=BqFLz9VlM/warPvdM4SM/GmOCMLN8TDEsGimAUVPYTTwF8Zl2ba2BEqe+O1n/Dj4rokE
	 9rInxeHnkLegsuhEC1s7wUZ6O8e/KmYJJNP8QfsGoHy/iAJHVQAOSiXuA17SvWRf43fDa
	 In28eBX5rentqfBW9hB6vpeUidcbfzZmjua4U3PDjDskUEUDuSNbtaea82FtDh92Mm/UV
	 LYbYJfzNCCtjv7k7gYs+TFDkuJ6yxgJ4zj2lkiWvp7SCYkXKOhjxz6cd0Tr2zM4uiaCJD
	 jyU6vXbkN5L2tiZ4rPmnq7p3EKgzZzmHxapSJ6VjflXiUnnmX53f1y5yY81tUtWNSEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C625F606A333
	for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 07:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C625F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 8B3EE68D1C; Tue, 22 Dec 2026 08:19:22 +0100 (CET)
Date: Tue, 22 Dec 2026 08:19:22 +0100
From: Christoph Hellwig <hch@lst.de>
To: Keith Busch <kbusch@meta.com>
Cc: linux-block@vger.kernel.org, linux-nvme@lists.infradead.org,
	axboe@kernel.dk, hch@lst.de, mkp@kernel.org, anuj20.g@samsung.com,
	cachen@purestorage.com, joshi.k@samsung.com,
	Keith Busch <kbusch@kernel.org>
Subject: Re: [PATCH v2 07/11] block: don't bounce user integrity that can
 be split
Message-ID: <20261222071922.GF8115@lst.de>
References: <20261217162413.3308252-1-kbusch@meta.com> <20261217162413.3308252-8-kbusch@meta.com>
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
In-Reply-To: <20261217162413.3308252-8-kbusch@meta.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Thu, Dec 17, 2026 at 08:24:09AM -0800, Keith Busch wrote:
> From: Keith Busch <kbusch@kernel.org>
> 
> User integrity spanning more than max_integrity_segments is copied into
> a single bounce buffer. Bio splitting now handles that limit, so map the
> user pages directly, unless the request is passthrough or a metadata
> element straddles a vector boundary.

I really do like proper limits handling.  But I suspect bounce buffering
might actually be useful for a lot of workloads that have a larger number
of super tiny segments.  This might be worth benchmarking and having a
tunable for the override that the user could override from a sensible
default.

