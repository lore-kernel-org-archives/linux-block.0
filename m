Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973716;
	b=oQytVJPrgEjtcNOgrLpkdk9I8EuwUTqcvIwDXum75m/xH5rObc/tlzDyZkATzeu/+GQl
	 oYblolLPCXmnHpT8rX+we/VwZVX+hEgSObzf4AYqaceWDreewCXLBtVN8OqZSby6qV5+t
	 065HeMfiftYpXJlW9/ahaQp0nCA2JUOvz4W1tH8ampYKLJrhUG0yTKMZICSykDCekjBwh
	 DBDTlaW0nAA+gVCVIZh+IiKSeO3Bnm+UgBf26Bd0TeRlu3Tp/VtGUJ2hD3xYKb3cOfwSd
	 WOSg0hHHbKGiobgErjg10piZYMkAema92OQTnU9qYOFlanJ+0OkSZjBfmf3SSCW0JCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973716;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=Rkc78bgcntZhwxiW+/oCu9XHBL1ZWQxuihRk7z/z5EY=;
	b=y0A8kKdtLCi+x+WwXjQFTNrT2xsMxw4KHVBnoMEO/fL2JU9WFgAC6Ybn4bcGcbJziCEt
	 Jrp8+jxWoJtL94uWz2pnBgjrJvYTILhrbmbBFqU5QOtobN9fO43D9iFeNM6rAzd8wjpWS
	 q4f5jysvgLHoD7HnTgcOPxS8XoqhbcFOT/UchtS+ba6tTkl4TrWOzlOvskLseGpN+e6aL
	 5MTjfmjdc8MEqEDd+u/3FIH8SWfu+W2YW+AYM7I/MWSTyL8gUfrrQ9KPmpMTyUI2bi6Zk
	 SZXw5PpB0R+atAQVs44JWpRbS9AeAdtXBfLeu321+Nw6EPMLM3djZtAxDB4NBa6+vyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RoB4gwVF;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC4BA606A31A
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 07:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC4BA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RoB4gwVF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=Rkc78bgcntZhwxiW+/oCu9XHBL1ZWQxuihRk7z/z5EY=; b=RoB4gwVF8AcmRS6OQGPEs9Ps0S
	Lg4VwPhklVr8N49HzYrwLBxB/ihbm+qi6X443Gli10ALnv04v8BiQVI6tPLTMXqaPF/NW9kfLaG9n
	Tazyw5NUkJFStzSJ2hNeJetu7biH65y/7FQP/Pbt4D31+V8hpksZQOW8aXunSfq03pz/cHhzTqqk9
	pf3NrOxQcEB0KA+P1TsI9p4cAYhmF/4tXAg2UM/vOXU3nPy0PWpjujg8EL4Jt9RsC01rFr9MnDSkq
	k517TQ2KSXCfHGz7pXzD/CN0i8w5ApPB1eMKtU5Vwep6S3VN9E61uDDcyZcniV7IX1YqQefGrzhFZ
	2IW5iPvw==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbux1-0000000HWmi-0hCr;
	Fri, 11 Dec 2026 07:21:55 +0000
Date: Thu, 10 Dec 2026 23:21:55 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Forest Huang <foresthhys@163.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org
Subject: Re: [PATCH RESEND] block: validate discard_max_bytes using modulus
Message-ID: <axukkzkEnEISef-E@infradead.org>
References: <20261209175254.845810-1-foresthhys@163.com>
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
In-Reply-To: <20261209175254.845810-1-foresthhys@163.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Can you please cut down your commit logs to something human readable?
Preferably by using your human brain a bit to describe what you
did.

Also I don't think the granularity check should exist at all in
queue_max_discard_sectors_store.  It is the job of
queue_limits_commit_update* to verifify the limits.  If that is
missing a condition, that should go there and not into one of
the callers.

