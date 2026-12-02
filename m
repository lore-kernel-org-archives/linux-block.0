Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200080;
	b=ybvzXUv+SFl2ltXu7FUv+/myGUxLewBU/tn1SvOe9sAZOq5/Ap1LOCb1iXJB6S90fEKj
	 Hj06oeFOMwhnThWlmr1o8WHRfWUoMe7ZaT0RjHar+oKLkTjgLwlTn+SVHSs/afZih/QcK
	 0e2PC7eC+MvVXf0jRqvMPjxEGPSa4YtCBwYpcsSOVPT7QQGPcdnMb34uLRLx8YxEmRi/B
	 yhW7Xp0awY7TuEM1qhNoD1NeaePTTjMATqa155USQoqsXkILOwP9gHfcYMrSRbQS3qMgh
	 gdOg4H0V4AYYF22xAeOq+PKy3NXEGDWgD1h3tCP9XrGYtUsyfj88LJCQQ2JLGSyd4dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200080;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=s26QhNuN55+HKPn40Ioa3oca6awLdI9uLlBLOy7R8L2XtrZfYTXeM9uOs7kZHmKkthet
	 MsEvEfflMY1wlsxPs1i5NavnarKzUfLcyOUHc6YjFdlXnCEKTJKVBvHZSBX826AgxpJ7/
	 9WDObusXQx7GWBz5vnXVb3oF1Mdux+RD2qh83kzbrCwL8a+N0VCNASBgToFzuvy7YfYdD
	 1sXmW9t6IbEBwS5uNHQpTPaNBfS6f+6WTREoTLgNgYu2j0BH7FGlF40mqtcX6/4cWch5M
	 CvIrAYfBwh5D+18QH6DGLYCHETtgBI7p7mfazDzSSttOP/0DcPnihb2XYSWLJm12jjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MjlHN3qR;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F45606A31A;
	Wed,  2 Dec 2026 08:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78F45606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MjlHN3qR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=MjlHN3qRBNW3B57N7T/Bg+Ss1a
	IxUcvqS8c8z4X39eHm9CgHJZw5/a/XBwZdrq1X9WGeK5rqHs4FPQR+X2DzC7r6xfRaP3sOhbWhWlq
	57o98IUToBgohWSCGcG9oO8b+VSbkmh2cahRo7H95XXQAM1puQFr6BpETYS+Vm3dF6ZqBjUyrnJWn
	6X17ult19ipku8lBi1NZ1ASEkrAwLCXsj6Y+sHwFo8X1kh9viyMzWFU7DPJvi0C58E6JAPEEsyifJ
	ThU9bDDWPMf43NQx5aNu87qhYXtbW37IL3ChLH2ccDaP0zE2mJYQtv7JbsZMeU/ugPfs0v5aWUxG1
	XaC1P9gg==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfh1-0000000Aea2-3zkH;
	Wed, 02 Dec 2026 08:27:59 +0000
Date: Wed, 2 Dec 2026 00:27:59 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Fengnan Chang <changfengnan@bytedance.com>
Cc: Jens Axboe <axboe@kernel.dk>, Eric Biggers <ebiggers@kernel.org>,
	linux-block@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] blk-crypto: clear REQ_POLLED on software-encrypted
 write bios
Message-ID: <aw_Wj6dO7JkVaaEX@infradead.org>
References: <20261202080930.1338801-1-changfengnan@bytedance.com>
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
In-Reply-To: <20261202080930.1338801-1-changfengnan@bytedance.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

