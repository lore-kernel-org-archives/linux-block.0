Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973794;
	b=r7fs+cRS0+V1cEvTKcIAJKL6jGyljMmTZoygIFgeUT8MFGfLXh21e3jUD5Folk5ZGBrQ
	 dY+IlNbmYYqRbm80teoohFP12BN6iamZidXh3UqjkgCcpV+PHRvxgG5k6q6CadKb/mpFT
	 XjelhRX+a1Lfde3rbxfM1QZBIB3AkKuZfYNOJI3vev2PwC1QETScMwJxtfOkolgBTmwca
	 gfnwQloVpIk8Rgq4Bukq9OhGhiG2X1W/KKMRAveNlEpLauBBzHELZRcbwKxu1YwEBhTC/
	 oO2MqgmNFR1M/sctBPiKVlLdyapGdg+2hru5WueyiureAM+rFfzXZ6B/Hx7+NfPL8tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973794;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=l1g575sGwDAz3lbeLsCW9mEUxHFTutywqbCX788AIZhzObFSZKl7dg6BFNGz9dvCfFE4
	 3KXStx/1YLzKLa+qG+5pGFGI9SVgamFQEYbdQ1Kf1uGh1w4lYW5kRWk0HI8ZFwGYc9b0A
	 leQV0nRp0wdANj5c7RTWHGcHXzAX6yAyK1B50pJGyPjvEgjyb2Abp3S6YkNIc/lPUztIy
	 uy0/ijKQuErwwyqD62HBArYYM0pAQ9ZFMFDV26Mh4SpZdrEmp58dr78fhEqaPJKNA0XOe
	 ZzOrlYcPqbDAJm/rRvJhmUVODJ/A+vwk14erG6/lRoVVWKbvH0O9XzBilzzSM/Obp+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G0jxs4c8;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F50606A335
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 07:23:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3F50606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G0jxs4c8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=G0jxs4c8m1HE3yZE2Azgy2lnaX
	9BJC+m0aEJU9IoJJw0Wakn0u2pMp2btOpdBOFzMtdNdKfXWj7aN8G1xpZrlFcoqgZ+XWP+TCc2sUR
	Bj55U/Fw8B5GxKq05eAzqO9hBElCLBpSasC6kWTwC0NbdmoV8p0LVB+run3RbRR+jsK1oxt3OW4xw
	tDRlsRF9B9F9RlmY4HFZWLPUrUN/xdE04Gt7QhL6xYUJOsqbjMH/+QSbfcVQ/LELzUiw7DqBBFTAN
	Bq0XHRJt8Jb9RBAU6c+8osUKF16ZKC7g9ru/NvGz0ErsXDzTsTJBdfbcqISFAUSgPq8Tg3SuxD+lU
	Ro7eVFJg==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuyH-0000000HX70-0GUb;
	Fri, 11 Dec 2026 07:23:13 +0000
Date: Thu, 10 Dec 2026 23:23:13 -0800
From: "hch@infradead.org" <hch@infradead.org>
To: Ville Baillie <ville@vmb-tech.com>
Cc: "axboe@kernel.dk" <axboe@kernel.dk>,
	"linux-block@vger.kernel.org" <linux-block@vger.kernel.org>,
	"bvanassche@acm.org" <bvanassche@acm.org>,
	"hch@infradead.org" <hch@infradead.org>,
	"christian@brauner.io" <christian@brauner.io>
Subject: Re: [PATCH v4] loop: retry short writes
Message-ID: <axuk4aVHpnU8LB1f@infradead.org>
References: <20261209092903.806836-1-ville@vmb-tech.com>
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
In-Reply-To: <20261209092903.806836-1-ville@vmb-tech.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

