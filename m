Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028433;
	b=EGlM0Ewt6Tz23Wo5RyGtHBq8vBvqArvROsyLL+vwRS9GwtXMolpbtK9Y+OXYHLj1opS3
	 CN8GxsLDObOsikOgEtw3PeEugPpWrOsPfGQVoFwfM6y7KN5HRgbZs27ZriXZ2jLAQcKNA
	 QtvZfm95tcM+fIweg1lVzc36TTXZYoz3CR/cFmeEuEUuw+ChXBHT2gRooI4w5yVluqh2C
	 LPmgXJiC4qg0o8u+E3AynmTELgOWPs73/TlUCeD7iZlT7xmjZ7uuW/6C9YCVrskFlxksd
	 8qY+ONMcpQE1PWtuYjTWkf23U6QacYd/eyY/paYdS6bOESuMJLBXUKJ9LFkXbggHEIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028433;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/uWJxm1fQTmGiKFdFeKsukkcsrzNgvDyymKlW/yM8Ag=;
	b=CeBN+XanIe8au86BwjnQ9Iq4geAnKiQ1s8le73rRQ2p/QmJOZnkQ93G/rJhdUynX16lh
	 I/qTEKS/TAapfBUhxVYxUzFQBrnln4K7ojoMFZ+Ti9KkcUGU3dcaEn7kS/g6xjfdpLV7v
	 1IzmiC1ZmOPmKrNgCQ45qLyS69huu5NFotRj2W11FuiEqLGSYBxTCkzNNlTpZZceo8+fw
	 9UOpbBChHVHgo5KeMkkTeSMJ7UYMLQAUJ7Hyg7eflsVULGxOAcToGx3lA5Cw/r8fBDsg3
	 VmViH6w3SAq0IP16tpMRGmXfuxVWFLDW5cl4yVq0fM5fhAH4c6E/0GFa7lBMtTfUDkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J83H0+VZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05ABB606A31A;
	Wed, 23 Dec 2026 12:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J83H0+VZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA9741F000DA;
	Wed, 23 Dec 2026 12:20:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028432;
	bh=/uWJxm1fQTmGiKFdFeKsukkcsrzNgvDyymKlW/yM8Ag=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=J83H0+VZyQMN3yWIJcMMAB1gYzCKN3+swwP/0nDbAg389T39T4zoRA2b2j4vA731A
	 v2he8Kl6c5J3IjJSARsiroAaAVKXXJ5pbDJkeY+a3yvRyOR6Y5potTU5gYGN4sIOwo
	 GVS7jp6KdWy4ofKj/Hu2Cy2/h6wbckwBLSEHE2VjKyN3NJ8ZYSpOg5Bpbgp7OSvV1y
	 XtoUGMZ94LvkjBgREuT9ZXd4V4e4Nr3pZ9jAkmuyNMIoBVQzTchYUi4zsPV85x55Xh
	 4tZmrQvq89tFDWpenJiYJMATZ5bovdiRhRPabYu+T0WZg1ymmuchCsvifqW8lHGrpt
	 +LTviJnY8tqpg==
Message-ID: <f7f8f3de-b701-40b2-918b-ba34452d0e1b@kernel.org>
Date: Wed, 23 Dec 2026 21:20:30 +0900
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
Subject: Re: [PATCH v4] block: handle zone write plug errors when the bio
 fails
To: Miroslav Cimerman <mc@raidlab.org>
Cc: Jens Axboe <axboe@kernel.dk>, "Martin K. Petersen" <mkp@kernel.org>,
 Hannes Reinecke <hare@suse.de>, Bart Van Assche <bvanassche@acm.org>,
 Christoph Hellwig <hch@lst.de>, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261222005327.375214-1-mc@raidlab.org>
 <79a9a831-cad7-4aab-a309-c73652a6f359@kernel.org>
 <lT6sJ6fbbHibr646e5A1BGTIzxIynMi_v3xUFdsM0SsMbPH121MaFn7NeyykCLiisRpBiLf5mmKiqo2h4gyhCaRklsL3BBpK3gM-OvRq8Ik=@raidlab.org>
 <b0899082-52f6-4f92-8749-82d7bc68aebf@kernel.org>
 <HxgdFEj2crbX7zWO4J8jiY4m19TGnN6WLJC9zCw3spXEwZnsIlUKbZ9pCF7yY4lmLFwhWjxEVdViKWymKwbsyV4UDF-Lh6ahdLS8m7A-KVc=@raidlab.org>
 <0dfc5268-7c95-43f3-b491-01ae59677f01@kernel.org>
 <ACDJR79fcULcgG2wnsiqi4x1OvBstNJxsIOp56SMIlXDy1ntER5LRIrvGqVQtiIf4OYDV45qnH2NmuYgC0Iek4N2ywHZuJmTbTwe2DR2Glc=@raidlab.org>
 <67c984d2-cda4-47d6-aba4-e50cafa54626@kernel.org>
 <iE-M0UM7ehq_d_hm7gq7CgQ8kVBMB_FDeFPW6MrzZbr3eVntHSKg4gODB6fDOfW2ATQ5isHlAdBaAioebNREI80xTa3XSGRVgSaDUsWSA8E=@raidlab.org>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <iE-M0UM7ehq_d_hm7gq7CgQ8kVBMB_FDeFPW6MrzZbr3eVntHSKg4gODB6fDOfW2ATQ5isHlAdBaAioebNREI80xTa3XSGRVgSaDUsWSA8E=@raidlab.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 20:54, Miroslav Cimerman wrote:
> Damien Le Moal <dlemoal@kernel.org> wrote:
> 
>> That should be easy to catch before allocating and adding such buggy plug. We
>> can just reject the BIO that does that and not add the plug with the bad value.
>> Then nothing to fix. zone capacity is known.
> 
> I will do it like this in v5, thanks.
> 
>> And if we do not have a plug, we
>> should assume that we are going to write to an empty zone, so that first BIO
>> offset should always be aligned to the zone start.
> 
> Checking only the capacity would make more sense, because a zone that
> was partially written with native zone append has no plug and then a
> normal write does not necessarily need to be aligned to the zone start.

Doh! Yes, of course! I keep forgetting that case :)

-- 
Damien Le Moal
Western Digital Research
