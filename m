Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192709;
	b=1XcafkIImVtZhugFinkk5fPbXW7VgVPWNS0KLuL8njP0+1i/HuIp+mVTMLAwa0iloqhG
	 gUDzerusE6T01eGGVp+MPxzrfeUtgfNUnFn7xR4KZ/VEYrOUB8CiUlgM4wFWOsL3dwBVl
	 Ugsi4j7AdWbo3pwrg+i33bGeLEVNOtns7sUKRXAcwEgoXr9L4ZQxIQDQwe+5Svzs8kDaU
	 yQQI62Zivi6DGSJFALYhTE8g4E3rbX6/QXpV62DjQ0oAPYW/1Q4QbNwXf7n8A1XwXVw+n
	 9pfMtbIzSs47pdtLU6rxeyTe/8c+MLVyvDiG6HFQOcsDGCXfZ35/hhjDko7LG6Nxjxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192709;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=3fQ2F9leUUzYysWnU24zqcleKq9IySmfVlIXInJigseb5CCI0WvDr2xRjls457AFCneX
	 wOc8wt63iHnAdqKIrIlaoiYAoHYZkF/0tuHfBEnq8awD/1B0rP+5B2Fd0dzywThNPa+ta
	 v2opUI/8W4XKAE8bN9rKnKYLvuzgQ8jiPIi3RTZglN8dv/3wGLp1xsFQ9oi7UxiDsMrNh
	 2Nw5bpMAN4t62PSD2r3b5eFleYYlu0Aq6SXMGpPuE9zO9+5tvRAjGPHvUg92IVpoMzdSj
	 OUcvREhZCBqTzR/fdMFT3f1LMn8ZF16zn9ohnhESeRfnacF8VScn+TgJ4drAEeVm8Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K8RH2wMJ;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70AA2606A31A
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 06:25:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70AA2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K8RH2wMJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=K8RH2wMJnF+MWSLGA0yK5P2P/o
	c075AuI4MgGVf+5ctgjxEnYGjaD29+ENTCho4kgeJNsDXrj1zbmsBxU3/7T6m4oA7GF2p+dJIaKJz
	4HRXDSpjHbo8aCVpQvEiEoA3q8cpFJ9KrO8gwIUyfFqIg+wGKzxM4hEintb0vLlJF2uoegqq9tPH/
	Xryt67aWN8PkNZrHLIv+BfdAQe3yVAOh8Pczf6ERBc1OlvwwfrXlBebB5ef81wsCRVfAfxrxdLkLZ
	GXgXfR31ZC7fWxuvLHKZW90udaLZBxUlw+pgS6K8B09ZcCDDdQL2T+CG+raIG944muqbejtMBxcyn
	jFt026NQ==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdm7-0000000ANqf-2YN7;
	Wed, 02 Dec 2026 06:25:07 +0000
Date: Tue, 1 Dec 2026 22:25:07 -0800
From: "hch@infradead.org" <hch@infradead.org>
To: Ville Baillie <ville@vmb-tech.com>
Cc: "axboe@kernel.dk" <axboe@kernel.dk>,
	"linux-block@vger.kernel.org" <linux-block@vger.kernel.org>,
	"bvanassche@acm.org" <bvanassche@acm.org>,
	"hch@infradead.org" <hch@infradead.org>,
	"christian@brauner.io" <christian@brauner.io>
Subject: Re: [PATCH v3] loop: retry short writes
Message-ID: <aw-5w7_YrMabMxb9@infradead.org>
References: <20261201204920.2835539-1-ville@vmb-tech.com>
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
In-Reply-To: <20261201204920.2835539-1-ville@vmb-tech.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

