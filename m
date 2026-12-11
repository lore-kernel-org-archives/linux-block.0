Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003223;
	b=ewwcZrnBhlYXSlvSykz675Hwrxvd88xDAsPimKysEedmfQ0Q2ZmvoOsavQeUptUt6Xhr
	 bWonYccOSL3S+xANIlR9QPiCvYA1ZjNR4nm86lypbbnYUeOe06fytS91pla9W6lLY0Y1D
	 Sfpqv1HPjwE44xeFi4/ddnM3Dsj9PefKeAPtlhzIGeR7rkS/xriwItFkBmzM5YYhXjdio
	 swgwZM+eVkKCxZzta3iPsU+EZhC7B0rz+0nHvfThG3btZ8exRX0VV837ZACvwishUESWj
	 1DZ2xfs/Y30MoTzVrg6oVGXLIV2rvDxqml4JW69WbjDPUOxXPB+/9SnWn6nCwMeOwYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003223;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=8bkv74smeNXHuJEpk48Ba4uuUH584iPw3ROw81uGKv8=;
	b=W5Wth/ytdRJ3hD3qfo5/8XevaMTM1AHNTi3YXb9Nnw4In4+MWngD1gz7w896492Ib5Np
	 pekj095BpF2eENlwDHN3sXcN+mPtaUjEVBcb269olc/GjcQrLrE4D/hh+T909B30AAZRx
	 F7Ppmb4yqnec0hNeYX8ou87Zvsf1d3WurYmtmi+cd9NogCOLzsIJ+jyA4LHu0OlrcVwrg
	 pzwIhs+MTwS5OaP67Z4biIJHWdQTK4ozw0DSBgNwXcUsDXSf1nDvv5rOls7QAsjlcLdsS
	 WLNtapuZdOTjCkSY27lRw3xZ0MYibPhmFmCGoz2/V2ieGm2YPg/+dG0r90OjeMgjGTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OXDFNpkF;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B413606A336;
	Fri, 11 Dec 2026 15:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B413606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OXDFNpkF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=8bkv74smeNXHuJEpk48Ba4uuUH584iPw3ROw81uGKv8=; b=OXDFNpkFyOOVI4u7HbphKeEyT2
	C9BTTI3G0FPZup3+jSU+arCTfw9T7kOOZ8g/tco2G9D/3ra+38532rwdx1kHNdD+BXbB9hKgIuQIw
	v7E7DOimU9XXfcqsE+qBCSH2cqPXksiE340vnnfdBjc10bd84GAnlQVegWZ2enhKuH4LLntXphQ8X
	rW4E2mxw9pgOcmPpE1AR8lIJo3vMYX0D/2MtzhmhiK9P10uOxRVeZGT33yZ4RTeZJToq+vAfXmQSC
	/qcYcCQC5q9l22+Ngfdc6gYztWdNrc06ZDZyPPQ9SYA2aibET2rHriqDXZ6V01PQqhbMf41Nvt/Kz
	95uPTzZQ==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2cv-00000001AqA-2tnS;
	Fri, 11 Dec 2026 15:33:41 +0000
Date: Fri, 11 Dec 2026 07:33:41 -0800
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
Message-ID: <axwX1dvKab1x1_z7@infradead.org>
References: <20261211070740.318433-1-afaria@redhat.com>
 <20261211070740.318433-2-afaria@redhat.com>
 <axujrDXX0Srp7jPS@infradead.org>
 <axvSqxORcep7KnD5@redhat.com>
 <axv4JbaYqR7zVOT3@infradead.org>
 <axwMrN-zyFmT3WfU@redhat.com>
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
In-Reply-To: <axwMrN-zyFmT3WfU@redhat.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Fri, Dec 11, 2026 at 03:46:04PM +0100, Kevin Wolf wrote:
> In the process of the standardisation, that's only fair. You could have
> made that point when the spec change was under discussion. The RFC
> patches before spec finalisation have been sitting on the mailing list
> for long enough. That period is over and the spec change is done, so
> you're a bit late now.

Then let's wait for an improved v2 spec for Linux support.  This
version of the spec is simply broken and mismatches what all three
major specs with FUA support (SCSI, ATA, NVMe) do.

