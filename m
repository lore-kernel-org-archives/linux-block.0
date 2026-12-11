Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973488;
	b=Zle1Jef9mH3jDe5BbalxgAPG1OF4LQ7GS4HtZhCHJ61puBmDuFfouam3avsuM0MkCJay
	 q60CSfWgq9zDI3zkq0N4uZQX0kcY75r1w7GmwqrheG1Az8WeZMln1jFqrxI+IydoVJ+wb
	 VdT6Gw2CmUhRoBSvnhFR+x/0UtMdSmuGb7aTu7tZRahTL8yhXc7K/97iDWil2bdshO38K
	 KsqtTbAgwVhEvHUiABVSAs1D76SvC5pLnMEjmHki7S5B6TE3TzK/nNDugTrEuwne2iSTp
	 LW0u2UTJnGMuFOIbZ4zn6tKrcMb9u6CwJXGiuRyBpxDTQsrgnj5fgGUWOt+BiFrR3jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973488;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=S2kurMw/puRUVuviO+AVXE6mrBsjfDXqJYqXcn1pkYc=;
	b=dVdETh2XKS6n418Wi7Z/yw4OV6ywhI1bLjgWbugaCkZ3x3T6X7/xTmm4iuMVyHn8Q27Y
	 ShRRMzlDDNDHZAqaY77dUUeQHwNNbpe1uNZ4P4kkveIT/Vp8IQpA1nNn/14zUCC9BEhcf
	 8DTPOyBX3LFcKZ4Ea9uXYq12AYEbA9IiybmXkEEYjcGpO9cpTzUW5qCsUMDcI3vIN69Ew
	 9a5rU+HRF/VMCfCs9KQrVwykaHmHO80XFeDHNRpZI6Y6+XoDVOvPF9Zu6c/vMIPET/ZxJ
	 5RZVyZBHWfvboX1ZEasakJjLIH45pvgg37YiDoR0USU9ZclFsVotInqH2KqPTlOoqag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="OD/oZ9y3";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C19606A31A;
	Fri, 11 Dec 2026 07:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36C19606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OD/oZ9y3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=S2kurMw/puRUVuviO+AVXE6mrBsjfDXqJYqXcn1pkYc=; b=OD/oZ9y3X6CXLOWTdBlNey+PR3
	wsJp4XImyNkXBoc9UthgHO/7NNOjYmhkINDUXayzs1fy396u6Bb/aNwNPj0PhLFcSFy0Wm/D12LQy
	X7s2AUYMAFslCaIeZef3VybGvwqY8razp8g6AIHMgGXnrkmsPzUQHAcCkBbJdDK+WjSILYtc7GSCn
	t7SEQcn5sm7BmD3h8YnGdPqUEdTmthDzlfrsU9h7vBlOyKcGLH1Rr51s7Izb4kgk8XShEXcFp9CQ+
	n9ACKSxxszcJILQcK+lO7D1e8ys3QIIU25GHHV7b9PXtAyhUE6CBwFB/GY/rENpivpzi3n62z6QTQ
	ZFG9+avw==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbutI-0000000HWB9-3WsF;
	Fri, 11 Dec 2026 07:18:04 +0000
Date: Thu, 10 Dec 2026 23:18:04 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Alberto Faria <afaria@redhat.com>
Cc: linux-block@vger.kernel.org, Jason Wang <jasowangio@gmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jens Axboe <axboe@kernel.dk>, Paolo Bonzini <pbonzini@redhat.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	virtualization@lists.linux.dev
Subject: Re: [PATCH v4 1/2] virtio_blk: add fua write support
Message-ID: <axujrDXX0Srp7jPS@infradead.org>
References: <20261211070740.318433-1-afaria@redhat.com>
 <20261211070740.318433-2-afaria@redhat.com>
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
In-Reply-To: <20261211070740.318433-2-afaria@redhat.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Fri, Dec 11, 2026 at 07:07:39AM +0000, Alberto Faria wrote:
> +	if (virtblk_has_fua(vdev) && !(lim.features & BLK_FEAT_ZONED))
> +		lim.features |= BLK_FEAT_FUA;

As mentioned last round:  please fix up the spec first to allow fua
for zoned append.  We should not support something as broken as
the current version of the spec.

