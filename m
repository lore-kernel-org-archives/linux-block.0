Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399473;
	b=zQoIjKmjZ/fwRC2C25qzk8DobJ39DSA+mzobPO4LZfkX1pG9EljBva5jliq2APBuIUn9
	 Vwam5Xwl0udI1EiM34zcei8AUNG/wTpuFvYIlT8DREoQO1W676h2dlO1UfjTfT5l1G72J
	 0jxP9NSO7E9ykasoTeOinrwWGcoCJOmZTXOc1F4MvS1+cDr1h+7lg//MZhUmACtwyUt3g
	 BSplp9xZ1tfV1by/FO/KTZVFPJEnnNBO6DfWSNvV+TRi78q9umjYp7r+ii1+6P/sXBBXs
	 CAvZ90zI8w3PqVy4Cypf9AIy3lDK9AVNXEjRgufIrSU+sHzwOjoq9KDJGeHSk1F9SNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399473;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=HdtP1G/itzjJ5cHdS21W6MTmAX3KvsJxfuLhJR2u264=;
	b=LiaLW3mqvDGnCwuVDbvpE/u4WhXFVBliC24gV2SHp2qoH+nFmiSbbhfH1caJ6Yl5xwrL
	 v8yfwJJ7olq64tuYWfG1FgJRZnfQ/XBrt5EcfZyUZwFm65DpymIjYjoQl6rG0sMTOrw00
	 lGPxvW16hhtzRNOeJnGi8RV+zQpe3rYgRnCO0ra9SGhN/zrhpIWS+sAx7//aF+FWsU/3d
	 +AvsuQe/0LItV8x0HQdYMHw9yhyRD/LXg2OWlHY/x8TqtiJsZ1XD4Zm9SpwivSrSNEg9h
	 1hcto2Z1Rpmrtoxv70STBEsaCZJ4dvs4MvDLr1qWq+RCH0+oJEC1A1RsBYQ7ytcXYRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BBF2606A321
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 05:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BBF2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 321B068D0D; Wed, 16 Dec 2026 06:37:46 +0100 (CET)
Date: Wed, 16 Dec 2026 06:37:46 +0100
From: Christoph Hellwig <hch@lst.de>
To: Yu Kuai <yukuai@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>, Tejun Heo <tj@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>, Yu Kuai <yukuai@fygo.io>,
	linux-block@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>, Tao Cui <cui.tao@linux.dev>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	Jonathan Corbet <corbet@lwn.net>, Coly Li <colyli@fygo.io>,
	Kent Overstreet <kent.overstreet@linux.dev>,
	Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Song Liu <song@kernel.org>,
	Andreas Gruenbacher <agruenba@redhat.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>, Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>
Subject: Re: [PATCH v6 1/3] blk-cgroup: wait for old blkgs to leave queue
 before disk rebind
Message-ID: <20261216053745.GA19461@lst.de>
References: <20261216031855.937946-1-yukuai@kernel.org> <20261216031855.937946-2-yukuai@kernel.org>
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
In-Reply-To: <20261216031855.937946-2-yukuai@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

Jens, can you queue this fix up even if the last patch might need more
work?

