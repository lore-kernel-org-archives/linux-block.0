Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951969;
	b=h8rxDaqAYnu+XdLjYnY1ocIEi68005fxJjJiIxsU/9GxXnmX5KUJWi+AOoOWywmD52Hu
	 uaN2tAXJYSXwWtNoLySr1NKhm6rsgpx2B7erLASpW9NxF0lfjLGidzM8P4AJ060ICj1a7
	 4Tlm6JkrvgpUJlfI2HH4A+oOZX4pb7BOQVtMHvlpvYpwPZLi93yVCBZamrWIWBa9iy2vZ
	 aC9A3zVZGc6hxeZuB5NWeYsBAcba+bUWAhjJ0LVN8uE5fhclA1M4pU0octPeLrIuyeMKZ
	 oQw8rwtbAZCNAmXQ71S9cgzysJytv/nnTpsBpIIKfFdtyyWMYZ2K0Xg570SKneKJSqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951969;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=QwKNmalcX9E3jjbcI6wkz5mYGebEXE+MhwVCRdIJDSGRMg4wVa1jVrVq3qTt2BW4UgZ2
	 VRib0PPmnKFtZlMSToOmjCC4VDIsP15gZ5mb2zp7a6ZRsH9/abYv0fyX0Xawka/G5A5n4
	 /FEKb4M1lwWYrD+A7KTcWuB0Nn0WajAr1KQwHBnUuqDtVSRnGFujo+LavvNM3ezPn4AX+
	 HY9z3IZkDRaxE1AyfTTtxbbLeh8P3dhoPfDrwTwbjD/7P+wCN2iorABe1r/oh4KQ9QXzQ
	 2LBcxHIvtD9SLqA233RMB2zdJW8rx4YHYlXrECWAhnvg/EGVeuwkyw7kKQ0KVzqnxBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 814AE606A687
	for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 15:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 814AE606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 5FAC968D7E; Tue, 22 Dec 2026 16:06:05 +0100 (CET)
Date: Tue, 22 Dec 2026 16:06:05 +0100
From: Christoph Hellwig <hch@lst.de>
To: Damien Le Moal <dlemoal@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org,
	Christoph Hellwig <hch@lst.de>, Lingchen Kong <klc666@csu.edu.cn>
Subject: Re: [PATCH v2] block: prevent merging of zone management commands
Message-ID: <20261222150605.GB7696@lst.de>
References: <20261222102733.261762-1-dlemoal@kernel.org>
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
In-Reply-To: <20261222102733.261762-1-dlemoal@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

