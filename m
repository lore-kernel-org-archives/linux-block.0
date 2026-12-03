Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291604;
	b=c81tfs06HZij9h5Fg+ebYjjon/bGLglnC9oseK9NFSXG094D0A52RkIMw4xZQaX6vkTi
	 ZJP4ZM8fdjEVC0+5VZX3xfBkZBu/dYTkip98y35wvKZOIUWD1IwQ/O47W51J874VPgWGV
	 AciGFXIGxaajjfyyv0Uu57uHcIfVSR7hhRltIYFYEqcn9wC7xhEdAYLCF3iSAuz4piSSG
	 n+jdtgACwh3peRn/ALBibIJlXS07Y0NUrDUCjyJTklGNrto1CbfyRGH/OieP5ED9HLIBn
	 hWHYYFkSwbiduySI4CwRneGDP4TBg5UgQerYegJ8i6xVsenon3ZsEZjO0K8S1ZJgZ1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291604;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=INSxw6AeA+IWOOOBs+e5HKBxjAPXgzkg3fWRLW69hiDEAKYeEPR/0buoEJWbLz5oIWyc
	 +ApfbXwPpOlGX6BjB6MCrtBJeqw4KD6L7tg4n4KqK0hFLd88KBjqgy96nahCsvARZ6XfV
	 s4wes4C0E0vOYXRbS9EcIgt1Qc6qkPbYCHYySd9j56mhGvD93JCC8IQnFH5f8nJp7mLmm
	 Ev8R5JtQIUyrpzvQvlxuO9v2qhf6KtV6y8Wbn8h8q63qt5SW5qBBWNwxb/BQij+quiKxN
	 CK37J6wyAiYqpMI+2g/5lWfNc4beAqWspm4h5Xl5gU58tX/fTL50mVlupbyUIwXZpJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB08606A336;
	Thu,  3 Dec 2026 09:53:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BB08606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id B391B68C7B; Thu,  3 Dec 2026 10:53:19 +0100 (CET)
Date: Thu, 3 Dec 2026 10:53:19 +0100
From: Christoph Hellwig <hch@lst.de>
To: Naman Jain <namjain@linux.microsoft.com>
Cc: david@kernel.org, axboe@kernel.dk, akpm@linux-foundation.org,
	viro@zeniv.linux.org.uk, osalvador@suse.de, logang@deltatee.com,
	leon@kernel.org, kbusch@kernel.org, ssengar@linux.microsoft.com,
	linux-block@vger.kernel.org, linux-mm@kvack.org,
	linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] iov_iter: Allow DMA-compatible device pages in bvec
 extraction
Message-ID: <20261203095319.GB5091@lst.de>
References: <20261203084315.3776182-1-namjain@linux.microsoft.com>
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
In-Reply-To: <20261203084315.3776182-1-namjain@linux.microsoft.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

