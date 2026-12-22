Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924016;
	b=3ed83+tux0H9e67t9z5cAhdoJKfarNQuCtNTQmHagmN+mfDxbfxbengEvKUboYonKcr+
	 p3j2BQX0UDR57AHgIu7VbiBJInOT06o/IY7at2zVjVJuBTnnJikh4S1BdvLUAfeoDH397
	 dvSZF3xH+xfncKxSQ6V6zInAzl4spXfP9E+yKto1HDdZP4rU8uefsM4xNfCdBzB8iTx4o
	 KHhSWRhN8XKkJNICkf1yqonnHoUXoClhmIw3gmbqQFiI8wLgc7Bf0i7dgll8ymYp5suEN
	 xCzD7/4LpWmTRZp+Mz5jY+0sOxpdS5KQxvXdVTYjNlntNVKf/fuw3pEXFNFnAlh+NKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924016;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=pdee4DvPFw02+Sga0DyVk73aIhqSrsvRbD3ty1QMg2j3H5IAfMHxNtFX0ee25Tp7Mn1d
	 Kq5Bpz7EHI6dCYb5BooNl7iTKOvnweY/ohPg/ksPrA60L6bFhDh8NRv1J+Z/r80VeTsIS
	 BhNpFLRW2TyBIdIAKTgqJnTXSbugn2lUd6leRRq24EnmCWYlkq0dYh71LtzbD6WEwAGiU
	 s7jm9ZHoQVtK3TY9eU/AjychjrFTEKHMNV5C4xFunNBhuwmhnB7NYAbHI0bHRLbJn93Hr
	 JmJZSoHdlTqVtUkok9lkpA+Eek+dCHpd0SPntXZfkYdM3sB2tWbjtKkeXRjx7XYolyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 999A4606A31A
	for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 07:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 999A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id D1A9F68D1C; Tue, 22 Dec 2026 08:20:12 +0100 (CET)
Date: Tue, 22 Dec 2026 08:20:12 +0100
From: Christoph Hellwig <hch@lst.de>
To: Keith Busch <kbusch@meta.com>
Cc: linux-block@vger.kernel.org, linux-nvme@lists.infradead.org,
	axboe@kernel.dk, hch@lst.de, mkp@kernel.org, anuj20.g@samsung.com,
	cachen@purestorage.com, joshi.k@samsung.com,
	Keith Busch <kbusch@kernel.org>
Subject: Re: [PATCH v2 08/11] block: limit user integrity size only for
 passthrough
Message-ID: <20261222072012.GG8115@lst.de>
References: <20261217162413.3308252-1-kbusch@meta.com> <20261217162413.3308252-9-kbusch@meta.com>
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
In-Reply-To: <20261217162413.3308252-9-kbusch@meta.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

