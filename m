Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951771;
	b=gJfZDat6rFUUXMm0giQJVzHi2H8x9cAourz7kejFX0IrmMMEQnUbx9kroMa9gSBkPFSH
	 qmKy6inFQw6tbNbXoLTT9UukVh7RRNXhtruwRcW8/WFJYadUtMuagGYS2/mLN6z/wm6r4
	 6hJ+nuuHdcxphTRTWdTZ3mahnT7JuLNT3vkblcWSI8B6n/jfcHxon8rEIAFWO6UwQTI3o
	 XAOHqhA5qaSnREQ0evFQSzM3XJwHY/cD/l7DNU8Pd4TdwHSk1BT0Ig7Sra/devOR4S10E
	 2TE3XfCgTzxI1sjMSiw7zwi9aIh7vA4vkKhFpHif0AcBYQcPZAKnep+54catvSEdrcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951771;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=ZIIfJOXiNfcBtAPVWU6o6nCkoq3AJwKtea/2C7F71E8=;
	b=xUMY1mCEFs3bqOD4qIVLyoDzT2hJuuzeP83RtDqvPlnrjew63wyXuwRzuYZjP9+cD3Cf
	 dNoqK1ne6hn6GEXmel5tfUWpfdTNpWpSwRepRbVojZCLsmssGsFuzojZe9dah8nF6Mz9n
	 CjePxcvcEtsPaV5JVaEiKmh0t4V1XmL5utUe86FYMvahwdmYWRyYn5Fa0xt8UGGele0zL
	 4T6TFgD8KpcP8X3B2hbbCv9B/xeGmZ4hIzmFbf4bCrmdJsEGGajXc7tsqkSkd5S9RiTCf
	 NaHMVTQ3lOj2hHo0olNrh5VIl3ED9+p++WQbGihlAJSDXzC263EfVCkmdLrK3y/Lxmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G+Gl2lWh;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F502606A31A;
	Tue, 22 Dec 2026 15:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F502606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G+Gl2lWh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=ZIIfJOXiNfcBtAPVWU6o6nCkoq3AJwKtea/2C7F71E8=; b=G+Gl2lWhqa4ZGMhcCi1724YacW
	HbOH0+o2G4cnfgMXug9Z/XXlFSWpUgYiCekfq1YyStf9vp/1YbVM0T3b1GLapbIKRc5K9EiDY/n0o
	C46Cf+bNiHq8o9wRLyEbFWyNZgMlrStktUmyvC0VQIm51KuGn9nHheyT6olzsYASFbosNPHlCFy+B
	/IDO0uY3VHMuyR3bkVgcfqsiySCq6GXMuNMIqC16o2UDJb4OJp2/4oQ7TqiqWgP3qY/70QNdBVvA2
	S03oTudKpNB2yM01VWdD4ehIb+iCAkNEGnEDqiDExURrCLYnm6lyPONoDK4iK+oUqjnqZ9gB96iSx
	vFCgl+jw==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1Nz-0000000AtbQ-2qXS;
	Tue, 22 Dec 2026 15:02:43 +0000
Date: Tue, 22 Dec 2026 07:02:43 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Jianyue Wu <wujianyue000@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>,
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>, linux-block@vger.kernel.org,
	linux-mm@kvack.org, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/2] block, mm/swap: skip non-persistent block
 devices for hibernation
Message-ID: <ayqRE0ku6lXhipsu@infradead.org>
References: <20261222121146.209419-1-wujianyue000@gmail.com>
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
In-Reply-To: <20261222121146.209419-1-wujianyue000@gmail.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

I don't think this has any business in the block layer.  Fix the
hibernation support to allow specifying a specific device instead of
picking a random one, and warn when none is specified.  After a very
long grace period we might than be able to phase out the current buggy
auto selection.

