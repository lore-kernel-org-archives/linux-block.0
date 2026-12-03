Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291561;
	b=lTq6CGIifhXZVdtZnIbd221iRtHLg8BYLm3vAffUhP0wB0NCmojXh7JnLuRaZPKcCvOk
	 dOSqK4cg0OWjZPJjskQyvVonOhsS5rbwMTGvpk7yDQpZ7vHzFqr+zR0kcz3REkmJ3asmj
	 xzRr+33gapXgXLS9JADp8g0k2MdcbUxSN/yCadCNaIqX5/LTqTLp5Qniivd88PNw/kWXH
	 XWbnTgJu5LmFZx+aBSJQXDtaf5qsOro4GyE05QyLxeLTe2Znqui7A0uB473k5t67NXqw+
	 1C8rHXu8Jcr4QtaaExZZMbi99XSf333Z+W5ad6ukjS/IG4382ibSSN4DsgVqhBclFow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291561;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=YEc1WFPCGasQkjgd74fTIIrU9kkZm8UxsRRlPOp1j3A=;
	b=Mg9UobfdrTPblJr8La1EEYwu8sfjmOQDidytDegJCEgvKPOGU8w9bGYda0mPBvUTRepw
	 rsdiD2JpqJKpLbZYndDipQMOep6b9DUc+iTaM3XG/zk9ivVVQ4LF45mcREob4i84RoVBT
	 cWuZvmvhY/nL682DquRcIhKMWHQFukIuqGTEJJLtBbbaB1OU+bR/pBYHvsEQrgRLgtas5
	 PNWdqyoa9Bz4oQuB4bgpj0YqWTThjBrOnk6TGF4x4kJsR+JDWk6wZ0F7Ei8XqFtPHo07g
	 Gnoqew3itNPB5aCgNv8A7/ndRpZTCi7vR3AT26P573Yr7JFIc6qoTxz0D7gzACvQTgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF2E4606A337;
	Thu,  3 Dec 2026 09:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF2E4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 9603468BFE; Thu,  3 Dec 2026 10:52:29 +0100 (CET)
Date: Thu, 3 Dec 2026 10:52:29 +0100
From: "hch@lst.de" <hch@lst.de>
To: Keoseong Park <keosung.park@samsung.com>
Cc: "axboe@kernel.dk" <axboe@kernel.dk>, "hch@lst.de" <hch@lst.de>,
	"kbusch@kernel.org" <kbusch@kernel.org>,
	"hare@suse.de" <hare@suse.de>, Kanchan Joshi <joshi.k@samsung.com>,
	Nitesh Shetty <nj.shetty@samsung.com>,
	Jinyoung Choi <j-young.choi@samsung.com>,
	Jeuk Kim <jeuk20.kim@samsung.com>,
	Yunjae Jo <yunjae00.jo@samsung.com>,
	"linux-block@vger.kernel.org" <linux-block@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	SSDR Gost Dev <gost.dev@samsung.com>
Subject: Re: [PATCH 0/2] block: write streams on partitions
Message-ID: <20261203095228.GA5091@lst.de>
References: <CGME20261203083228epcms2p2bd8ded692377baa9f3116da00b2d085d@epcms2p2> <20261203083228epcms2p2bd8ded692377baa9f3116da00b2d085d@epcms2p2>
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
In-Reply-To: <20261203083228epcms2p2bd8ded692377baa9f3116da00b2d085d@epcms2p2>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Thu, Dec 03, 2026 at 05:32:28PM +0900, Keoseong Park wrote:
> Hi,
> 
> Gentle ping on this series.
> 
> Some context on why I'd like to get this moving: commit e6c8140bd06d
> ("f2fs: map data writes to FDP streams"), merged in v7.2, makes f2fs
> tag its data writes with write streams. But bdev_max_write_streams()
> returns 0 for partitions, so this never takes effect when f2fs is
> mounted on a partition of an FDP-enabled NVMe namespace.

Please revert that broken f2fs patch now.  The proper API to implement
streams is still beeing discussed, and the above commit is very
broken.

