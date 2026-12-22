Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923667;
	b=pT4unqGqa/1OdoBbMMzoeqMzYj4X05d4q4HmRORCair6iD9BGelFUPpJ9pVGBYf98GHd
	 GIx9BckfUUuZEh+IFczDdoCReCbW3TTVj6O9LM6Gj5hkPRtdrUubulVeTBZraw/jWPtmc
	 Vono7UjRDJ6QhBS/xtkBF8NbSfL5ArXYnDFguhqmqoUdg/j9BqFc4Ycx93wlwYEnoUgTV
	 WcvDxf9RR4xM/oBqSmeiriX/SaY2fFn6DdmsUmnChhpJ8leyT8P0NMLMvxKmEH/jsOfZj
	 JfV2j27FlzfSe5NAUuxnbashAIFtzjT0K/UvtzyORpRu7eJw4kUzSxvnf5nNCG5qMEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923667;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=v+UX4eRscyCQIysAytMfJDdfido8PPcmk7n2n6V6537aUbXJm5C9Rs8+ndNOTl7iv2Q+
	 vlIRuABuNafvCxLw9IRjrZbJA7Sgf9jQgszBDv17C4vKw0w8EWbIrOAhC6DcA7UK/qQWN
	 /38Gnc5XjY4r8GzG2sOT2Upy4ptPREyg/1ip2VkYvTrpArLzjjBrLFzApzI5WbijxzAcm
	 23bxc+R8kzUmplG8sNY+BqS5ZGhx7X/3YYFUVA7M5xGn25udUmnZs9c+K3K50Zk9YdxTc
	 Ps1ZM40YJXXkCHjhKBiahkh1EGMAnQ/AAupf+JnFhZToJy04Y5jWaihkuqHAWnhhMwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B1E606A685;
	Tue, 22 Dec 2026 07:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1B1E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id E1FE168D7F; Tue, 22 Dec 2026 08:14:22 +0100 (CET)
Date: Tue, 22 Dec 2026 08:14:22 +0100
From: Christoph Hellwig <hch@lst.de>
To: Keith Busch <kbusch@meta.com>
Cc: linux-block@vger.kernel.org, linux-nvme@lists.infradead.org,
	axboe@kernel.dk, hch@lst.de, mkp@kernel.org, anuj20.g@samsung.com,
	cachen@purestorage.com, joshi.k@samsung.com,
	Keith Busch <kbusch@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH v2 03/11] nvme-pci: fall back to the DMA iterator for a
 multi-vector MPTR payload
Message-ID: <20261222071422.GC8115@lst.de>
References: <20261217162413.3308252-1-kbusch@meta.com> <20261217162413.3308252-4-kbusch@meta.com>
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
In-Reply-To: <20261217162413.3308252-4-kbusch@meta.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>
