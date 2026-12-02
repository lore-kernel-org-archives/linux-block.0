Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192839;
	b=1aHvHK/aReyXudz6bn/VHvcJQr7C4dRpueo1WFBKGJbtQ9jm5NSRhRrqtkAcLdzCnfOo
	 cFlrf0oy7bjOCCf99oFoEyg02DukiIVPevCFiB56zMkckXTmGxaASwTcQiNRW6qzynx/X
	 czD9HbNQJB5EBdkAjgggbxZ2L0Z79fi4E7LtW1DvJBYHNWztPXjwFkMcpS1fpzk+Fatf1
	 /hi8j6lC73qeEql6gpHCwWFvf5JmvPCgEuFp7CevtPZBIFi5pRPDC8xFaJCSKZxY4rVxg
	 ZZd/+KyRpo0wxukmAuCiMVTt576PT4zhZ3ss0HP6PTMox5iAH7qHdMWzZ7GGxV+TCXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192839;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=o+clyt50HBBEd850ZfO89zF0UsMpA1JPbKxhkSV4zjE=;
	b=1gwShXBa3u+cK3j7jHp1tqqEkQScgbOPK+4GnK7ZB819rZiRt3Ndeh30Jb5of/QBD7ox
	 3o1h5pE7e8DrOoyC9S2689OqPB29MR2P+bZx2I9eRDs7IIFCpzOS/L/zv/VXbaBzW0VZd
	 sYdup4TmcQ3VSiuF59RlJ1erND0T/ZrHmNrhEBmpcO7KwK7YvLALz4LcUIcQc6gR0l6Ri
	 mm2RkPSfQh2GAlnq1OvDXtCJ8JxRlLLmmfVwRjh83UCjfjIgL/VCeSHpKoRYZqaDU8c6J
	 pGbPppYv51Z9XNFqbm2uZjDQpWyLz3tgRaff1YMPwL+DD3NMtexOwznfY8HHkZewsxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pMAV1YUm;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F395B606A322
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 06:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F395B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pMAV1YUm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=o+clyt50HBBEd850ZfO89zF0UsMpA1JPbKxhkSV4zjE=; b=pMAV1YUmXObkuSA2jeS7zkTfAp
	SeENpSL8XTyYR842CdAW8eWSSl6/bQMksF5zBtMrEyVqjrIjL1GrN3iSKztIsx+jHGuX41r2BdIVO
	eOnFEAvWDQ+Pm8fqj7tAYJIZD/5nOvNgKwXmhCsrko2eoLOBEiNuAk/Wpqyz3jmO/iL1ChX4B0zh/
	Ed4HCAowxXhUCkQ4Sq8gjz2FHn+o8InIHN/0NqlI+xbI/YGscQioVHvIkG4d+W9+N31O1FG0tjedD
	HNiwOI86QkN5arAa7S45TRgSQPvS+S7KyMjkXLP+HHZxR9o9NjZGDXFQlCEUHdKnBGA/3RgDOot6m
	mR7S8JRg==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdoC-0000000AOK9-1vWk;
	Wed, 02 Dec 2026 06:27:16 +0000
Date: Tue, 1 Dec 2026 22:27:16 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Bart Van Assche <bvanassche@acm.org>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org
Subject: Re: [PATCH v2 0/3] mtip32xx: fix surprise removal handling
Message-ID: <aw-6RN0LtEHuZtIb@infradead.org>
References: <cover.1796147092.git.bvanassche@acm.org>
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
In-Reply-To: <cover.1796147092.git.bvanassche@acm.org>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Tue, Dec 01, 2026 at 09:56:08AM -0800, Bart Van Assche wrote:
> Compile-tested only (x86_64, LLVM=1 W=1 with CONFIG_WERROR=y).

Does anyone actually still have this hardware and cares about it?
The driver is pretty bad, and times of all the LLM fixes it would
be great to kill it.  Users could still use the hardware in AHCI
mode (with a potentially big performance degradation).

