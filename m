Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930853;
	b=3Qnz/bl6Lrw5MyWgf9xlSnkeNorv3E9e2N1lWeCG9iQSw/lbqo9qrP3oglaBqDkD0Tky
	 3WIOEnlTPwe96DeQ1Npn43SqlEaEBq6KLMLo4eKv/o67oJ53PbJvAiWu3/AI+AEb8vG6+
	 eoGKBb9gPf3UC0cJRAOybIpYHLwhG/IY11RmFnpXbkRXaBf461Sj+Pfa3v3MW90O73IK9
	 m/S/g0iRsezMORZXX7Xsm8si0m0OHbl1oJmBbwCNXj+bQ0fKIEzMRaCmYbsASHSiatfaK
	 +P0ou7a58yg5BFtHJEJXnD+jNeJilfhJyadnEpgPy6vdES26GKI63RudY48GPTLjwZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930853;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=1KR7aChYUIK6cwdEMXDzh6Tz6RMSbi3SNERnI03n96g=;
	b=xproj1gD0X1Wh7+Atw+/Dim7xnPJtKwT0edbj2/eW7WLqWE96zeyzods0ONLKlS6+ZF3
	 4JRHLsxp0CWPrtLLd8JGXAJ00rSYN481DhUvVRom6oyzrQzMAAPHOl4plwj5lcI2VHtk1
	 0CW+uaVBsuAYJS80r+CRUM+BwBhorJbKo/Kms+ThYmANqVfc2VJ5RUXOBumAK87PMX2eG
	 niiFDq2BZpyIRxY6mv8VUVeiKQH5L3+VdDn5KrP5If/kZDgmx0lnz3K8jzID0L0xNAgTV
	 5o01YR3RY9trIrAzfqEnFi+lKcWQwC7iG0hIOzFEPV6AGnhih8qRbjEl1dtuerjWEqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38742606A31A
	for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 09:14:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38742606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 6E95568D7F; Tue, 22 Dec 2026 10:14:09 +0100 (CET)
Date: Tue, 22 Dec 2026 10:14:09 +0100
From: Christoph Hellwig <hch@lst.de>
To: Damien Le Moal <dlemoal@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org, Lingchen Kong <klc666@csu.edu.cn>
Subject: Re: [PATCH] block: prevent merging of zone management commands
Message-ID: <20261222091409.GA15981@lst.de>
References: <20261222075026.182352-1-dlemoal@kernel.org> <20261222082731.GA12499@lst.de> <e78b04b4-7d1b-47b9-b7dc-2c177cb9b117@kernel.org> <20261222090223.GA15158@lst.de> <cec66c0c-8496-48b7-a430-20129608bb28@kernel.org>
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
In-Reply-To: <cec66c0c-8496-48b7-a430-20129608bb28@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Tue, Dec 22, 2026 at 06:12:10PM +0900, Damien Le Moal wrote:
> That hunk should take care of all the first attempts to merge BIOs like the
> elevator using blk_try_merge().

Yeah.  At some point it might be worth looking into reordering some
of this, but for now that should do it.

