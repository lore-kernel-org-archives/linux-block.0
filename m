Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369975;
	b=1XimTWEVwd8ikSHr5wjnKIhMrXfdlYMbUyDaIWz1ZcenBsoWQSIrFo+NeAfpXM6SzHX7
	 8/IW0VSg1Svn5IHcPVglRK0p0TN9iIL/eQ88ml7fQAi9bM3mXzyl7NDv4icrfC6zBU2Pg
	 zQ8xNvhhMNlQsCgMi/mi1hpfev6V/98v2P+Hxbtj0qBvxVh/KRMR80/BsIMyOvxVv0OXY
	 Bs8zDaZzH2P2G6ps0tZBjmGUJEncnaB4TkpP3/1tVv8SOq4MFkkHXQdvNfWFyZh9NcSuZ
	 9hu1ViWzj8PR7VV0rlCOVNW9TuIsh0HcGWeDMY6XC9f0t5GNnb6J45ASFxCVU/Soi1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369975;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+hQDxYo3nOajpQvMGk1Bu1odxRPJjaQ0mSAu85fCK1U=;
	b=cbubzWxxtWvT306KGJpNFqe6UlugmPr/Icl4HXCJ4lL8N+Ex2VOPJ9ReNUd2Cn0LXRWO
	 pSR6xrxyxbQEi/tzzE9cS9VKNO4UEOqGwsiecSzCm6FZANSCjKy9akAr+qgigGwskvMsD
	 kxTNAbUpxRbb5Eog/Vnf3PDOcfiDnqAtp8//Hz5v1YqI4gbCF1zc2/lI0qq5V2MqvX4iN
	 9KDReOsULwCI1gPQtMvLE+gvh+vocvzouydHrEpNdjgK2lBS7HxaI7rNB07/C8Qtw7rfk
	 opGq3peQFZH4OWHCap8gdxtdEBi9t+dPCAgttE+bxCNLxWH01S95C3ogrCEjuIQ3BVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3Ssw80m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A354606A32D;
	Fri,  4 Dec 2026 07:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3Ssw80m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92C981F000C2;
	Fri,  4 Dec 2026 07:39:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796369975;
	bh=+hQDxYo3nOajpQvMGk1Bu1odxRPJjaQ0mSAu85fCK1U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=P3Ssw80m4eYqdtb/ZQkktm+FgIgvLUoCPw4k7nZxEDV6zsQs+LmpvE3v/8TzH+duy
	 dEfCBkOzFxfhN9LIY7lWa8opAsu6CDK5zghkrHSJ8FcschNgZaH0V/8hYyp7GOYnU2
	 gjI8CtmBDi36EPRnpXG4UcjB0a/jrLyFNNqLu2GAnroECD8vZKPD9KnMHQDudU1jwk
	 bsCufuD+YVqcQch/8nHLOQMQFKNb9IwzEzSPHxEpzg/LJYZKiWUeCUBavb99SkoaRE
	 p/qak3TgTAVS3VwKandx0fqivpUNJ8BF3JQ62q79XktDMqLIAzLDhbddTRKZJbRn6P
	 JokQoEiL6PErg==
Message-ID: <b5fb2bfd-1ec7-45ae-9a02-8d43281eca53@kernel.org>
Date: Fri, 4 Dec 2026 16:39:32 +0900
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH blktrace 0/6] blktrace: add IO priorities
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 "axboe@kernel.dk" <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Niklas Cassel <cassel@kernel.org>,
 Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
 Chaitanya Kulkarni <chaitanyak@nvidia.com>, Christoph Hellwig <hch@lst.de>,
 linux-btrace@vger.kernel.org, Hannes Reinecke <hare@suse.de>,
 "Martin K. Petersen" <martin.petersen@oracle.com>
References: <20261124134602.153239-1-johannes.thumshirn@wdc.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261124134602.153239-1-johannes.thumshirn@wdc.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/24/26 22:45, Johannes Thumshirn wrote:
> This is the user space side of
> https://lore.kernel.org/linux-block/20261124133553.152463-1-johannes.thumshirn@wdc.com/
> 
> It requests a trace with ioprios from the kernel and blkparse parses and
> prints them.

Looks OK to me. For the series:

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
