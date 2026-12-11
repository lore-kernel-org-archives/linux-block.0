Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995112;
	b=Vxi5EjBxlJos3iJqAiLRU0SUYpLGil57R2ZyygrJGWfQtgQfIyVqM/PcoCpeREVWjBHd
	 hzlJGpwL7XbSsPZq/CqsSCzzvIJ4zQC9u9v5aRB7SVqw8ZM3DDnK3lyRqU/DyvnJ8mQpT
	 wNrTbeOBKDQU2IHNkH/zFpukUnq3TzR3f2kH0HvFoyKXDtiMMd7rNopf4EHnZTdx/ABCb
	 EvHF/U5aVzqfYddPmXXZBq4tAJ557p4L4GhaJnIYodyUI3SBX9n4x+wW1CSAi2vYycAPS
	 9naxxfPDq9pGp/aulwJncuTH7sOWPWnPwXPlo/2ZH9r9p9XoHuFMYvHtw6GgVW3ikyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995112;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=R/ULYqE2afUwxjI9Izo2okhonPfeF/EKLVV6DtAL8I4=;
	b=W97K1j4Jd46joovCxDazUFUzR37dlbLVjLXje0SQrGM+LX4GAbvYywaS3oYhnNh+TVu7
	 0BmWCn/M/6egNiiKKqIGgHF/cIh8p8yJxiWwwYDSwUUgpYAtc55EHUGHFjKQs0yEqM4rO
	 aAeBxa/jQSUmTkD9qsrBbYfQIHy8x5rsJ/2x7FYJzxtZs9q/CwtuWVSz01Yk+rOGjL1n/
	 nVFaIl6BoAPev9WsKVBuU5dLYYWAeYkd5bCzK2glLABm5ii2EV8h/nILS4DL7D5ayqn7f
	 I+AmST+MTStl3faX3Yxoy16XHeL8Gm1GnoG4a8YiRH6xVPJbcTLi7f+ZEEe37TN1kWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hQFfsgVJ;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18575606A31D;
	Fri, 11 Dec 2026 13:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18575606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hQFfsgVJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=R/ULYqE2afUwxjI9Izo2okhonPfeF/EKLVV6DtAL8I4=; b=hQFfsgVJcO3pXrfsyxqjcAanPO
	+2hpGrF4akrKidUYTyf5xVDA2iSwDAemtmFwjyaRor/AYvziP9ungYthzc7ZW/SlKQeRjz3MhN+XN
	QtvO5sQq9Yq9uK1PuFkqcVnZgo+2+NH9RxK0guYfh/JH3OoefR4fl+W8r3TYYpf4aQWg38R1Fritq
	/jyfqRibJdOKUE78eZLNVU6rlu4GIopQNlEKBZ7l714zM2WEkZnMtdlQj9KneoSsd/TriAr2Tl6wE
	XKeT1ls4hJhtdsaKFMzn+72LE05ANdZSn7GtJw+HwHDfZbzUKBOsGsn6KEKlKCnyF0Bjt2moOasc4
	z8wn5vlw==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0W5-00000000mqn-477n;
	Fri, 11 Dec 2026 13:18:29 +0000
Date: Fri, 11 Dec 2026 05:18:29 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Kevin Wolf <kwolf@redhat.com>
Cc: Christoph Hellwig <hch@infradead.org>,
	Alberto Faria <afaria@redhat.com>, linux-block@vger.kernel.org,
	Jason Wang <jasowangio@gmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jens Axboe <axboe@kernel.dk>, Paolo Bonzini <pbonzini@redhat.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	virtualization@lists.linux.dev
Subject: Re: [PATCH v4 1/2] virtio_blk: add fua write support
Message-ID: <axv4JbaYqR7zVOT3@infradead.org>
References: <20261211070740.318433-1-afaria@redhat.com>
 <20261211070740.318433-2-afaria@redhat.com>
 <axujrDXX0Srp7jPS@infradead.org>
 <axvSqxORcep7KnD5@redhat.com>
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
In-Reply-To: <axvSqxORcep7KnD5@redhat.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Fri, Dec 11, 2026 at 11:38:35AM +0100, Kevin Wolf wrote:
> Am 11.12.2026 um 08:18 hat Christoph Hellwig geschrieben:
> > On Fri, Dec 11, 2026 at 07:07:39AM +0000, Alberto Faria wrote:
> > > +	if (virtblk_has_fua(vdev) && !(lim.features & BLK_FEAT_ZONED))
> > > +		lim.features |= BLK_FEAT_FUA;
> > 
> > As mentioned last round:  please fix up the spec first to allow fua
> > for zoned append.  We should not support something as broken as
> > the current version of the spec.
> 
> Is that how you approach other hardware, too?

This is how I approach hardware standards yes.  And I mean that
literally based on my work in storage standardization.

