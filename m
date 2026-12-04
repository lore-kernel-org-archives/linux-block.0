Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369688;
	b=kCHd3eYQk+kglAKQkLQsYpITQFnenUz3JV+boM5sdPGcD06hQqRT/QUtMzorFmKHPDY6
	 jFViPT1eKGR3AHhZ47pLLK1m0TY0bW1X4ZCDwbHZlm8Gzk5ur1psh/9+l0PmHnEpOjnBA
	 GL5MJEs75YSIe8nsaHMQPC1Bm3rKg21jhC3AL2yVo5oFw+6vVl3COuHH72/1m6DnA6J81
	 T+35S3Pwt+FGHtsrJmgGSfMZ7WgoiS/VYcGUUZw5+du1HybfTSDa9yOqEHtKVKDwQtlNB
	 5VGeyCtms5LiwhKufPdpcxqJt8OBUWQ2C9eunjaUjHCNKF6xwkUldCCkcpWMwuqBU0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369688;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=AGpXM1sSlr5HTQ+PpDAXFmfaRSHeKuD5l9978KemDHQ=;
	b=ZGQ9jm2eSXJCqKJwpJ6krm6xe6EQgFjDYyCEc/l0IU6h/CiJrdn2KH+HL0u0xSorcsOS
	 GuQ6m0erV1/J1EEFKSnsRTZwnuTCNqpIxKgASvma4PSR8nvVp13gVzxlgx8u5lt1hLoRi
	 q0BkaOpJEtQ0XfEV43PkvGTKzF4IaBcL9vNNqZzlyHNLkWO49XjqldTtv8ZBKiXDmef4I
	 0XEovb7npn7LkD0BmL7ohSZ4Y2OCm0EW7+Z9AZyDUgHm7jvAa/W2pMav0CLVMwZ2vTpvp
	 q/rrUZF/EchoCfoT+x0fyR9qPcVQ9nrNlXNPZezacoT71/gzQB9nsTVoZPSPY5J5EYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yx6JZ7OM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9288606A322;
	Fri,  4 Dec 2026 07:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yx6JZ7OM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F7251F000C2;
	Fri,  4 Dec 2026 07:34:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796369687;
	bh=AGpXM1sSlr5HTQ+PpDAXFmfaRSHeKuD5l9978KemDHQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Yx6JZ7OMMdOJO2V88jPcbo5GhnH8abHk6PdhifWyY1ak1IcCDC/yZ4spgZf4Crhef
	 g6o9Y9f36wn1ZLPIpP5HqFt8q4QfCObcYKfo2lKUQSLnhfaJKLqKkZuWkP9VNEKxCn
	 m3QLJYNSsp26mmmfOH/CFeF70nwJEWbtGQSWy0feyRsU5lf5ttg9bvFbUl3a8tON8U
	 vV+b/pBBDpI8X7tcOFQv/kuiW7lL6R07SiMCMHOf0fl/raADduaDWC4lMTrd4XQ9Hu
	 Ap7RWUQc7qUQDUvdEdR7mx/7nNIuQymG5YBEN1Q+cmLjiOrC/zM4egnQjeFbCoCob8
	 HpzOYhANeR7Zw==
Message-ID: <85c6f1e6-ffa0-499e-9e76-d059fbff0b31@kernel.org>
Date: Fri, 4 Dec 2026 16:34:44 +0900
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
Subject: Re: [PATCH v2 0/5] blktrace: add support for tracing I/O priorities
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 "axboe@kernel.dk" <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Niklas Cassel <cassel@kernel.org>,
 Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
 Chaitanya Kulkarni <chaitanyak@nvidia.com>, Christoph Hellwig <hch@lst.de>,
 linux-btrace@vger.kernel.org, Hannes Reinecke <hare@suse.de>,
 "Martin K. Petersen" <martin.petersen@oracle.com>
References: <20261203092748.1960101-1-johannes.thumshirn@wdc.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261203092748.1960101-1-johannes.thumshirn@wdc.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 18:27, Johannes Thumshirn wrote:
> Now that we have a new format in blktrace, we finally also have a chance
> of tracing I/O priorities.
> 
> This series adds tracing of I/O priorities to both blktrace and the
> block layer's tracepoints.
> 
> Changes to v1:
> - Remove mentioning of SCSI Command Duration Limits

Look OK to me. For the series:

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
