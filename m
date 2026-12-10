Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914381;
	b=Kt5ksMV91pk4saidXzSJAXxO6Wv4jKzanGRUmrAx2naQJE550DXRA6xmkQlG4qT+nKXy
	 ypYnH6RxMYn3a733SsilVra0TFVc1xFmpxC5Nn7upsaQ7uxIvs97frQWY1Z8dCt7H7MpR
	 E+zqsftarIbBH8IU4boBHdjQU6ec/wn1IDyk3U9t/Fol5HFW9B8FHL/Gwx7pY5oB1SJTF
	 qh6BvmOPISlhRzrbamZv+RXz3LpCFmub26Xr1NunGiRypLKyZBKT6UWnAaOBA0z9yOUmM
	 gFy+rWeH7iScZsu/r9aAzzoH8455s0kJ2tRTf7JnFxPaq37MM5vwmQL65D9dEPFN89Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914381;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=rKSB3i7yE1/c4ltOJwPUK3ICB+EMZGtdGJYl/qSMxpiuduBDKTrZwmYWLfLHcdkJX2+V
	 VA9tpjFObFeS5c+FN4Ar4Sz8ipU+WmqJEr5vtXIHazx2BKbzvHGy7kIpKuzWdY5mTvs4j
	 ciEmYJwXWFDWkywPkxJYb/at7Kl9G4EnVrImVkhSYRMIZZqGPxWatcDTlYpcZ4K/qIvxZ
	 GN8CpnJZw8TMM6UyEjNf+j6/t0XwlKLgwL1cY0BXFkz/AOYUSByg2rkt1p9B8fAJXh1BL
	 qXwSLm4cK/uVUj1O2k9TLJOHthQe7yQMMs5l+CI1PN8VVh4MNUBdUdJe0AA8E0c+hgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 093C9606A32E
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 14:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 093C9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 87D7568D0D; Thu, 10 Dec 2026 15:52:56 +0100 (CET)
Date: Thu, 10 Dec 2026 15:52:56 +0100
From: Christoph Hellwig <hch@lst.de>
To: Alexander Ivanov <alexander.ivanov@virtuozzo.com>
Cc: Jens Axboe <axboe@kernel.dk>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	linux-block@vger.kernel.org, dm-devel@lists.linux.dev
Subject: Re: [PATCH] block: fix segment count of a gapped discard on a
 single-range queue
Message-ID: <20261210145256.GB6672@lst.de>
References: <20261208-discard-gap-segments-v1-1-042ab4a0e874@virtuozzo.com>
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
In-Reply-To: <20261208-discard-gap-segments-v1-1-042ab4a0e874@virtuozzo.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>
