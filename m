Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400820;
	b=fIGbQ2PcDh3RdSfH+GEcvj7RbrJoYKmofDBAwh6Fqs8taPbWliYCa29Ly/Z4UuL+3h5/
	 6N+5qwfAApBUoKfFt1dYVnmxl8RwT5ZfKSBHJ8gOb0HZjr0qKia3jd1bZ0sAkXXpp7Sr8
	 VsG+07nhxEXlLa4aWhBRdnVgjK/XRMozCX2DAECYs2uuI2Y/OIYXr8/bMw5NFEANZk/g5
	 oFYmk295pX1nhRBdHiRhPQrYatsFQDu2vrX3AYpePu4afq5jPV+Rwfr81cVWb0NH+iDlM
	 P0ts3Fxxp4X2eh9WQVKXLdf/WdTTGiaaHYlE84j0hHuWdgL6WAJUMRKj7aUHj8b4VYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400820;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=xBQW66Q2La46I78idy0DH8pVBlgy9Q+nRQ775NemfnU=;
	b=39qk+ycC6Mz0nEyovO6BorcqnEzQS88xbNAivQ6RmE8SmnPT4l/J9SxwR0alieEpeTeq
	 aSTOhTYg/Fsrim6iqO8eF52GbLM9G+mxqRoGNxZSTfwqu3Ve4+5wQhsZBGySdn9T9b4Ce
	 PYS9N7kFssHnoC/9eqUBfgoGFva7c0+L5gfwW0N/2revzFMifNTqsIrPP/qTxQ1d/gL/+
	 ax7Hxmf9Hqz4kiX+5XeA7udbvir5ikBEwpDkkB91Ub6gG9kwzD1W7Dvd8R6j6yPgLrV21
	 zV7CzByg7wCqYHSHj5APVlClpe02YE+8VxunrcwMiFtHNOeDg4/wr1ojXGRNuAovjZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C79606A321
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 06:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1C79606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id AAB4468D0D; Wed, 16 Dec 2026 07:00:16 +0100 (CET)
Date: Wed, 16 Dec 2026 07:00:16 +0100
From: Christoph Hellwig <hch@lst.de>
To: Jens Axboe <axboe@kernel.dk>
Cc: Christoph Hellwig <hch@lst.de>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	linux-block@vger.kernel.org
Subject: Re: [PATCH 2/2] block: allow injecting flush errors
Message-ID: <20261216060016.GA19999@lst.de>
References: <20261215124046.686326-1-hch@lst.de> <20261215124046.686326-3-hch@lst.de> <e3a9c981-9c5b-4951-841c-8359f118963b@kernel.dk>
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
In-Reply-To: <e3a9c981-9c5b-4951-841c-8359f118963b@kernel.dk>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Tue, Dec 15, 2026 at 06:47:38AM -0700, Jens Axboe wrote:
> Who sets d->op, I can't seem to spot it.

Nothing.  I guess blktests doesn't cover the op printing :)
