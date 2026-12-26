Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798258310;
	b=sXfTqkLeGWNNPUpq42f1V9sehMaadX2pSgWtzQcvkrLOKN5Wf7t6BlCPpA5TiGeCc6o2
	 Rz/TM3XMz5CszZD7CL0Ikecb3nHRObc2h2oUjrbCdJp6ymi6/5FDMSVWl2lyxg3tMkj4j
	 duZ3J7x5/e0loKbGWQ8BUlhhDQ3uB3e3YhfF3LOuXlQ4OWkScyyMfUMh95upARf6X9gaE
	 t5g/p9W3GfzBguxo8aK2n4b1auCk34f0XC2ZJKiqu567eQin6bLXW5IM09HMpUSqvrwzN
	 lLyk3YdusmXltRCMWAqrvtENsgGU3y/EfhVhapSByV6bUPIO1vLDrXhgekj9d2cVNNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798258310;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Y5+NRbKXYTmR90uoWW38320OfADevHuf6teqvajQlM8=;
	b=nP/qE3RABRiG0tqUzpX8tNqhOubCvJLZMV0kBdwHn3TbG55DWVb6g/givMReJiTTaNPg
	 t94AE8G/wsuqAF8fnyJ93tEdZTg1pF+Ossl85DZbqIZydNYSs+Qb40h+8+0tnm7PTIuiE
	 uA7BSNfWvnqKJXoG34cmnXRHORplBpztbIrbGjlJUASnZxaPLmDcKenO140BRzXdr5LfF
	 4/TeOFASAEyWESBaaGalkJVOYV3jkkdssFkZGeECQL9Yxm17vbhvYwTC518VXROkqebiu
	 Tqtsukd8ZwzEi+IhGx+ex4uGKjI9TNkSToWWeJfLSIpl2+mBnvNOoqtzSTQnjbpW+jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWh2vtAf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93618606A31A;
	Sat, 26 Dec 2026 04:11:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWh2vtAf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 672211F000D9;
	Sat, 26 Dec 2026 04:11:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798258310;
	bh=Y5+NRbKXYTmR90uoWW38320OfADevHuf6teqvajQlM8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=KWh2vtAfgdABXwJWrU+cT6ugNHyZa8tcPsRyXMqe+PAVEXtVwymhnCO2KFCz2NNpX
	 IT1VeuFzNXGJsKDf8Hp54kMnT+3Xf2429U7APPZuZKUDeDUoiGWHBs2lec1rZIjKXr
	 DPxelWAr4vnXUMg9lUFJZCUnWs3kld69WrkrrMUuyDmytC5BarLYyY+S7vvdytZ5p9
	 rgpjWCx3WM4iB7cPQ1YMDVhT/GmSfQmujMhLh2jc9RDElE2tXK+kucR4FBlMyh5pqv
	 mgFlYfXsKzuZPzuNl4KXriEwJ8Rd6dLlURv1U21422tg0MVF1Hp5yfdIJuQ6EX2Sik
	 hQwKm+mNLGN4Q==
Message-ID: <0f84a6d6-8c64-4e62-a332-562cf1d74b39@kernel.org>
Date: Sat, 26 Dec 2026 13:11:46 +0900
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
Subject: Re: [PATCH v6 1/3] block: fix the zone capacity helper for a smaller
 last zone
To: Miroslav Cimerman <mc@raidlab.org>, Jens Axboe <axboe@kernel.dk>
Cc: Naohiro Aota <naohiro.aota@wdc.com>,
 Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 Chaitanya Kulkarni <kch@nvidia.com>, David Sterba <dsterba@suse.com>,
 "Martin K. Petersen" <mkp@kernel.org>, Hannes Reinecke <hare@suse.de>,
 Bart Van Assche <bvanassche@acm.org>, Christoph Hellwig <hch@lst.de>,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261224130101.599720-1-mc@raidlab.org>
 <20261224130101.599720-2-mc@raidlab.org>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261224130101.599720-2-mc@raidlab.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/24/26 22:00, Miroslav Cimerman wrote:
> The condition in disk_zone_capacity() for checking if a sector is in the
> last zone does not work in case the last zone is smaller than the rest.
> 
>   if (sector + zone_sectors >= get_capacity(disk))
>           return disk->last_zone_capacity;
>   return disk->zone_capacity;
> 
> Example:
> 
>   A         B (last)
>   |-16 MiB-||-8 MiB-|
> 
> With an offset of 15 MiB into A, it returns B's capacity: 15 + 16 >= 24.
> 
> Currently, the only caller is btrfs, which calls it only with the start
> of a zone. Therefore this issue had no effect.
> 
> Distinguish the zones by their zone number.
> 
> Fixes: c1a79b1a5836 ("block: introduce zone capacity helper")
> Signed-off-by: Miroslav Cimerman <mc@raidlab.org>

Nice catch.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
